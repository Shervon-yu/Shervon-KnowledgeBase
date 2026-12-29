# -*- coding: utf-8 -*-
"""覆盖率门（v3.26）：引用覆盖 + 台账覆盖。

用法：
  python 90-tool/scripts/coverage.py -Book "<入库夹名>"                    # 引用覆盖报告
  python 90-tool/scripts/coverage.py -Book "<入库夹名>" --strict            # 未引用 >0 则 exit 1
  python 90-tool/scripts/coverage.py -Book "<入库夹名>" --judged            # 台账覆盖报告
  python 90-tool/scripts/coverage.py -Book "<入库夹名>" --judged --strict   # 台账有问题则 exit 1
  python 90-tool/scripts/coverage.py -Book "<入库夹名>" --suspect          # 疑似未细读（照目录切页）提示
  python 90-tool/scripts/coverage.py -Book "<入库夹名>" --suspect --strict # 有疑似则 exit 1

引用覆盖：wiki 页（含该书名的页）里出现的 #L 行号，落在该节 [start,end] 区间内即算覆盖（原逻辑，未改）。

台账覆盖（--judged，rules.md §16 第 8 条，v3.26 起新书强制）：
  1. 本书 md 每个 ### 小节在 sources 页台账里有记录（区间相交）；
  2. 「建页/并入」行「去向」非空、指向已存在的页面文件，且行范围被去向页 sources.lines 覆盖；
  3. 「未建」行「摘要」（原因）非空；
  4. 每页 sources.lines 非空、格式 #L起-#L止、起 <= 止、止 <= md 行数。

疑似未细读（--suspect，仅提示，防「照目录切页」）：
  1. 单页 sources.lines 合计 > 1200 行（一页吃整章的特征；主题总览页豁免，见 rules.md §12.1）；
  2. 台账「摘要」与所在小节标题（去编号/标点后）完全相同（抄节名当摘要）；
  3. 台账 未建+并入 占比 < 15%（真书必有导语、附录表、思考题要判未建）。
"""
import io, os, re, sys, glob, json, argparse

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
PAGE_DIRS = ('pages', 'notes', 'comparisons', 'openq')
JUDGE_VALUES = ('建页', '并入', '未建')
SUSPECT_SPAN = 1200      # 单页 sources.lines 跨度告警阈值（行）
SUSPECT_UNBUILT = 0.15   # 未建+并入 占比下限


def find_md(book):
    """在 20-md 根及主题子目录（排除 _quarantine）定位 <入库夹名>.md。"""
    direct = os.path.join(ROOT, '20-md', book + '.md')
    if os.path.isfile(direct):
        return direct
    hits = []
    for base, dirs, files in os.walk(os.path.join(ROOT, '20-md')):
        dirs[:] = [d for d in dirs if d != '_quarantine']
        if book + '.md' in files:
            hits.append(os.path.join(base, book + '.md'))
    if len(hits) > 1:
        raise SystemExit('20-md 下有多个同名 md：%s（%s）' % (book, '、'.join(sorted(hits))))
    return sorted(hits)[0] if hits else None


def md_lines(book):
    p = find_md(book)
    if not p:
        return None
    return io.open(p, encoding='utf-8').read().split('\n')


def sections(lines):
    secs = []
    for i, l in enumerate(lines, 1):
        m2 = re.match(r'^## (.+)$', l)
        m3 = re.match(r'^### (.+)$', l)
        if m2 or m3:
            secs.append({'level': 2 if m2 else 3,
                         'title': (m2 or m3).group(1).strip(),
                         'start': i})
    for k, s in enumerate(secs):
        s['end'] = secs[k + 1]['start'] - 1 if k + 1 < len(secs) else len(lines)
        body = '\n'.join(lines[s['start'] - 1:s['end']])
        s['tables'] = body.count('|---')
        s['images'] = len(re.findall(r'!\[[^\]]*\]\([^)]*图片/', body))
    return secs


def parse_range(text):
    """'L5100-L5140' / '#L5100-#L5140' / 'L5100' -> (a,b)。"""
    m = re.search(r'L(\d+)\s*#?\s*[-\u2014~]\s*#?\s*L(\d+)', text)
    if m:
        a, b = int(m.group(1)), int(m.group(2))
        return (a, b) if a <= b else (b, a)
    m = re.search(r'L(\d+)', text)
    if m:
        return (int(m.group(1)), int(m.group(1)))
    return None


def find_sources_page(book):
    key = book.split('_')[0]
    exact = os.path.join(ROOT, '30-wiki', 'sources', key + '.md')
    if os.path.isfile(exact):
        return exact, io.open(exact, encoding='utf-8').read()
    for f in glob.glob(os.path.join(ROOT, '30-wiki', 'sources', '*.md')):
        t = io.open(f, encoding='utf-8').read()
        if key in os.path.basename(f) or key in t[:2000]:
            return f, t
    return None, ''


def parse_judge_table(text):
    """解析 sources 页台账，返回 [[节, 行范围, 判定, 摘要, 去向], ...]。"""
    rows = []
    in_tbl = False
    for l in text.split('\n'):
        s = l.strip()
        if not s.startswith('|'):
            if in_tbl and rows:
                break
            continue
        cells = [c.strip() for c in s.strip('|').split('|')]
        joined = ' '.join(cells)
        if '行范围' in joined and '判定' in joined:
            in_tbl = True
            continue
        if in_tbl and re.match(r'^[\s|:\-]+$', s):
            continue
        if in_tbl and len(cells) >= 5:
            rows.append(cells[:5])
    return rows


def page_files(book):
    key = book.split('_')[0]
    out = []
    for d in PAGE_DIRS:
        for f in glob.glob(os.path.join(ROOT, '30-wiki', d, '**', '*.md'), recursive=True):
            t = io.open(f, encoding='utf-8').read()
            if key in t or key in os.path.basename(f):
                out.append((f, t))
    return out


def source_entries(fm):
    """把 frontmatter 的 sources 列表拆成条目，每条纹一条。"""
    entries = []
    cur = None
    for line in fm.split('\n'):
        if re.match(r'\s*-\s*book\s*:', line):
            if cur is not None:
                entries.append(cur)
            cur = [line]
        elif cur is not None:
            cur.append(line)
    if cur is not None:
        entries.append(cur)
    return entries


def check_judged(book, h3, total):
    issues = []
    sp, st = find_sources_page(book)
    if not sp:
        issues.append('找不到 sources 页（台账必须写在该页）')
        rows = []
    else:
        rows = parse_judge_table(st)
        if not rows:
            issues.append('%s 没有台账（格式见 AGENTS.wiki.md §5.1）' % os.path.relpath(sp, ROOT))
    rngs = []
    for r in rows:
        rng = parse_range(r[1])
        if not rng:
            issues.append('台账行范围非法：%s' % ' | '.join(r))
            continue
        rngs.append(rng)
        if r[2] not in JUDGE_VALUES:
            issues.append('判定值非法（应为 建页/并入/未建）：%s' % ' | '.join(r))
        if r[2] in ('建页', '并入'):
            dest = r[4]
            if not dest or dest in ('—', '-', '–', '?'):
                issues.append('「建页/并入」行缺去向：%s' % ' | '.join(r))
            else:
                m = re.search(r'\[\[([^\]]+)\]\]', dest)
                if m:
                    name = m.group(1).split('|')[0].split('#')[0].strip()
                    hit = glob.glob(os.path.join(ROOT, '30-wiki', '**', name + '.md'), recursive=True)
                    if not hit:
                        issues.append('去向页不存在：[[%s]]（%s）' % (name, ' | '.join(r)))
        if r[2] == '未建' and not r[3]:
            issues.append('「未建」行缺原因：%s' % ' | '.join(r))
    for s in h3:
        s['judged'] = any(a <= s['end'] and b >= s['start'] for a, b in rngs)
    key = book.split('_')[0]
    page_rngs = {}
    for f, t in page_files(book):
        rel = os.path.relpath(f, ROOT)
        parts = t.split('---')
        if len(parts) < 3:
            continue
        rngs_of_page = []
        for entry in source_entries(parts[1]):
            if key not in entry[0]:
                continue
            found = False
            for line in entry[1:]:
                m = re.search(r'lines\s*:\s*(.+)', line)
                if not m:
                    continue
                found = True
                v = m.group(1).strip().strip('"').strip("'")
                if not v or v in ('[]', '~', 'null'):
                    issues.append('%s sources.lines 为空' % rel)
                    continue
                pairs = re.findall(r'#?L(\d+)\s*-\s*#?L(\d+)', v)
                if not pairs:
                    issues.append('%s sources.lines 格式非法：%s' % (rel, v))
                    continue
                for sa, sb in pairs:
                    a, b = int(sa), int(sb)
                    if not (1 <= a <= b <= total):
                        issues.append('%s sources.lines 越界：%s（md 共 %d 行）' % (rel, v, total))
                    rngs_of_page.append((a, b))
            if not found:
                issues.append('%s 缺 sources.lines（新建页必填，见 rules-page.md §4）' % rel)
        page_rngs[rel] = rngs_of_page
    for r in rows:
        if r[2] not in ('建页', '并入'):
            continue
        rng = parse_range(r[1])
        if not rng:
            continue
        m = re.search(r'\[\[([^\]]+)\]\]', r[4])
        if not m:
            continue
        name = m.group(1).split('|')[0].split('#')[0].strip()
        hit = glob.glob(os.path.join(ROOT, '30-wiki', '**', name + '.md'), recursive=True)
        if not hit:
            continue
        rel = os.path.relpath(hit[0], ROOT)
        if not any(a <= rng[1] and b >= rng[0] for a, b in page_rngs.get(rel, [])):
            issues.append('去向页 sources.lines 未覆盖该行范围：%s（%s）' % (rel, ' | '.join(r)))
    return rows, issues, page_rngs


def _norm_title(s):
    """去编号与标点，用于判断摘要是否只是节标题复述。"""
    s = re.sub(r'^[\s§\d.．、]+', '', s)
    return re.sub(r'[\s，。、；：:（）()\-—/]', '', s)


def suspect(book, h3, rows, page_rngs):
    """疑似未细读：只看结果形态，不断言过程（--suspect）。"""
    msgs = []
    for rel, rngs in sorted(page_rngs.items()):
        if not rngs:
            continue
        if os.path.basename(rel).endswith('总览.md'):
            continue
        total = sum(b - a + 1 for a, b in rngs)
        if total > SUSPECT_SPAN:
            msgs.append('单页合计引用 %d 行（> %d）：%s' % (total, SUSPECT_SPAN, rel))
    if rows:
        for r in rows:
            rng = parse_range(r[1])
            if not rng or not r[3]:
                continue
            title = ''
            for s in h3:
                if s['start'] <= rng[0] <= s['end']:
                    title = s['title']
                    break
            if title and _norm_title(r[3]) == _norm_title(title):
                msgs.append('台账摘要疑为节标题复述：%s | %s' % (r[1], r[3]))
        unbuilt = sum(1 for r in rows if r[2] in ('未建', '并入'))
        ratio = unbuilt / float(len(rows))
        if ratio < SUSPECT_UNBUILT:
            msgs.append('未建+并入占比 %.0f%%（< %.0f%%）：全书疑未逐节判断' %
                        (ratio * 100, SUSPECT_UNBUILT * 100))
    return msgs


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('-Book', required=True)
    ap.add_argument('--strict', action='store_true')
    ap.add_argument('--judged', action='store_true')
    ap.add_argument('--suspect', action='store_true')
    ap.add_argument('--json', default='')
    a = ap.parse_args()

    book = a.Book
    lines = md_lines(book)
    if lines is None:
        print('md 不存在：20-md 下（含主题子目录，排除 _quarantine）找不到 ' + book + '.md')
        return 2
    secs = sections(lines)
    h3 = [s for s in secs if s['level'] == 3]

    cited = set()
    for f in glob.glob(os.path.join(ROOT, '30-wiki', '**', '*.md'), recursive=True):
        name = os.path.basename(f)
        if name in ('index.md', 'log.md', '_lint.md', 'glossary.md') or name.startswith('index-'):
            continue
        t = io.open(f, encoding='utf-8').read()
        if book.split('_')[0] not in t:
            continue
        for m in re.finditer(r'#L(\d+)', t):
            cited.add(int(m.group(1)))

    for s in h3:
        s['hits'] = sum(1 for c in cited if s['start'] <= c <= s['end'])
        s['covered'] = s['hits'] > 0
    cov = sum(1 for s in h3 if s['covered'])
    print('book=%s sections=%d covered=%d uncovered=%d' % (book, len(h3), cov, len(h3) - cov))
    for s in h3:
        if not s['covered']:
            print('  UNCOVERED %s | L%d-%d | tab=%d img=%d' %
                  (s['title'], s['start'], s['end'], s['tables'], s['images']))

    bad = 0
    suspect_msgs = []
    if a.judged or a.suspect:
        rows, issues, page_rngs = check_judged(book, h3, len(lines))
        if a.judged:
            unjudged = [s for s in h3 if not s['judged']]
            bad = len(issues)
            print('judged: rows=%d judged_sections=%d unjudged=%d bad=%d' %
                  (len(rows), len(h3) - len(unjudged), len(unjudged), bad))
            for s in unjudged:
                print('  UNJUDGED %s | L%d-%d' % (s['title'], s['start'], s['end']))
            for msg in issues:
                print('  BAD ' + msg)
        if a.suspect:
            suspect_msgs = suspect(book, h3, rows, page_rngs)
            print('suspect: %d' % len(suspect_msgs))
            for msg in suspect_msgs:
                print('  SUSPECT ' + msg)

    if a.json:
        json.dump(h3, io.open(a.json, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)

    if a.strict:
        if cov < len(h3):
            return 1
        if a.judged and bad:
            return 1
        if a.suspect and suspect_msgs:
            return 1
    return 0


if __name__ == '__main__':
    sys.exit(main())
