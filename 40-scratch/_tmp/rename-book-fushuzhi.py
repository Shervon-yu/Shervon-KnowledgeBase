# -*- coding: utf-8 -*-
"""按版权页修正《氟树脂及其应用》书籍标识：夹名/md 名/图夹名/frontmatter，四处同步。
版权页依据（md p4，#L63-#L89）：化学工业出版社，2014年1月北京第1版第1次印刷。
CIP 标 2013.8（申报时间），以版权页印刷信息为准：第1版 / 2014。"""
import os, sys

ROOT = r"D:\Shervon_KnowledgeBase"
OLD = "氟树脂及其应用_江建安_NA_NA"
NEW = "氟树脂及其应用_江建安_第1版_2014"

def ren(src, dst):
    if os.path.exists(dst):
        sys.exit("目标已存在：%s" % dst)
    os.rename(src, dst)
    print("renamed:", os.path.basename(src), "->", os.path.basename(dst))

# 1) 10-source 原件夹
ren(os.path.join(ROOT, "10-source", OLD), os.path.join(ROOT, "10-source", NEW))
# 2) 图片夹
ren(os.path.join(ROOT, "20-md", OLD + "---图片"), os.path.join(ROOT, "20-md", NEW + "---图片"))
# 3) md 文件
ren(os.path.join(ROOT, "20-md", OLD + ".md"), os.path.join(ROOT, "20-md", NEW + ".md"))

# 4) md 内容：图链/路径 + frontmatter
md = os.path.join(ROOT, "20-md", NEW + ".md")
with open(md, encoding="utf-8") as f:
    t = f.read()
n_links = t.count(OLD)
t = t.replace(OLD, NEW)
reps = [
    ('edition: "NA"', 'edition: "第1版"'),
    ('year: "NA"', 'year: "2014"'),
    ('missing: "edition,year"', 'missing: ""'),
]
for a, b in reps:
    if a not in t:
        sys.exit("frontmatter 未命中：%r" % a)
    t = t.replace(a, b, 1)
with open(md, "w", encoding="utf-8", newline="\n") as f:
    f.write(t)
print("md links/paths replaced:", n_links)
print("frontmatter updated")