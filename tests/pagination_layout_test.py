#!/usr/bin/env python3
"""
Regression check: the pagination footer must never be a direct child of a
multi-column CSS grid.

A fixed-column grid (for example `xl:grid-cols-[1fr_360px]`) auto-places its
children row by row. When the pagination partial is a direct grid child it is
placed in the *second* column - the narrow sidebar slot - so the pager text is
squeezed into 360px and the sidebar form drops to the next row.

Correct markup wraps the table and the pager in one grid column:

    <div class="grid gap-6 xl:grid-cols-[1fr_360px]">
      <div>                          <- column 1
        <div class="table-wrap">...</div>
        <?php partial('pagination', ...) ?>   <- inside column 1
      </div>
      <aside class="card h-fit p-6">...</aside>   <- column 2
    </div>

Usage: python tests/pagination_layout_test.py [base_url]
"""
import http.cookiejar
import re
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = (sys.argv[1] if len(sys.argv) > 1
        else 'http://127.0.0.1:8080/E-Learning%20Academy%20Management%20System/public').rstrip('/')
results = []

# The pagination partial root carries: mt-5 flex flex-col gap-3 sm:flex-row ...
PAGER_CLASS_MARKERS = ('mt-5', 'flex-col', 'sm:flex-row', 'sm:items-center')
# Grid containers with an explicit column template, e.g. xl:grid-cols-[1fr_360px]
GRID_TEMPLATE_RE = re.compile(r'^(?:xl|lg|md|sm):grid-cols-\[(.+)\]$')
VOID_TAGS = ('area', 'base', 'br', 'col', 'embed', 'hr', 'img', 'input',
             'link', 'meta', 'param', 'source', 'track', 'wbr')


def client():
    jar = http.cookiejar.CookieJar()
    return urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))


def fetch(opener, query):
    req = urllib.request.Request(BASE + '/index.php?' + query)
    try:
        with opener.open(req, timeout=20) as response:
            return response.status, response.read().decode('utf-8', 'replace')
    except urllib.error.HTTPError as err:
        return err.code, err.read().decode('utf-8', 'replace')


def csrf(html):
    match = re.search(r'name="_token" value="([^"]+)"', html)
    return match.group(1) if match else ''


def login(opener, email, password):
    _, html = fetch(opener, 'r=login')
    req = urllib.request.Request(
        BASE + '/index.php?r=login',
        data=urllib.parse.urlencode({'_token': csrf(html), 'email': email,
                                     'password': password}).encode(),
    )
    try:
        with opener.open(req, timeout=20) as response:
            return 'dashboard' in response.geturl().lower()
    except urllib.error.HTTPError:
        return False


def check(name, condition, detail=''):
    results.append((name, bool(condition), detail))
    print(('PASS  ' if condition else 'FAIL  ') + name + (' — ' + detail if detail else ''))


def tag_of(chunk):
    """Return (name, is_closing, is_self_closing) for an HTML tag chunk."""
    if chunk.startswith('/'):
        return chunk[1:].split()[0].lower() if chunk[1:].split() else '', True, False
    name = chunk.split()[0].lower() if chunk.split() else ''
    return name, False, chunk.rstrip().endswith('/')


def grid_children(html):
    """
    Yield (grid_class, column_count, direct_child_tags) for every element in
    `html` that carries an explicit responsive column template.
    """
    # Match opening tags with a grid-template class.
    open_tag_re = re.compile(r'<(\w+)([^>]*\bclass="([^"]*)"[^>]*)>')
    for match in open_tag_re.finditer(html):
        classes = match.group(3).split()
        template = None
        for cls in classes:
            found = GRID_TEMPLATE_RE.match(cls)
            if found:
                template = found.group(1)
        if template is None:
            continue

        columns = len(template.split('_'))
        start = match.end()
        depth = 0
        children = []
        pos = start
        tag_re = re.compile(r'<(/?)([a-zA-Z][\w-]*)([^>]*)>')
        while pos < len(html):
            tag = tag_re.search(html, pos)
            if tag is None:
                break
            closing = tag.group(1) == '/'
            name = tag.group(2).lower()
            self_closing = tag.group(3).rstrip().endswith('/')
            if name in VOID_TAGS or self_closing:
                if depth == 0:
                    children.append((name, tag.group(0)))
                pos = tag.end()
                continue
            if closing:
                if depth == 0:
                    break
                depth -= 1
            else:
                if depth == 0:
                    children.append((name, tag.group(0)))
                depth += 1
            pos = tag.end()
        yield match.group(3), columns, children


def is_pager(tag_html):
    if 'class="' not in tag_html:
        return False
    classes = re.search(r'class="([^"]*)"', tag_html).group(1).split()
    return all(marker in classes for marker in PAGER_CLASS_MARKERS)


def pager_direct_children(html):
    """Return list of (grid_class, columns, child_count, pager_count)."""
    found = []
    for grid_class, columns, children in grid_children(html):
        pager_count = sum(1 for _, chunk in children if is_pager(chunk))
        if pager_count:
            found.append((grid_class, columns, len(children), pager_count))
    return found


admin = client()
instructor = client()
student = client()

check('Admin login', login(admin, 'admin@ycbn.org', 'Admin@123'))
check('Instructor login', login(instructor, 'sarah.wanjiku@ycbn.org', 'Instructor@123'))
check('Student login', login(student, 'brian.okello@ycbn.org', 'Student@123'))

# Pages that use a fixed two-column grid together with a pagination footer.
targets = [
    ('instructor/materials', instructor, 'r=instructor/materials'),
    ('instructor/questions', instructor, 'r=instructor/questions&exam=1'),
    ('admin/announcements', admin, 'r=admin/announcements'),
    ('instructor/classroom', instructor, 'r=instructor/classroom'),
    ('instructor/messages', instructor, 'r=instructor/messages'),
    ('student/messages', student, 'r=student/messages'),
]

for label, opener, query in targets:
    status, html = fetch(opener, query)
    offenders = pager_direct_children(html)
    check('%s: pager is not a direct grid child' % label,
          status == 200 and not offenders,
          'offending grids: %s' % offenders if offenders else '')

# The pager must sit inside the same grid cell as its table.
for label, opener, query, table_marker in [
    ('instructor/materials', instructor, 'r=instructor/materials', 'table-wrap'),
    ('instructor/questions', instructor, 'r=instructor/questions&exam=1', 'table-wrap'),
    ('admin/announcements', admin, 'r=admin/announcements', 'table-wrap'),
]:
    _, html = fetch(opener, query)
    # The pager markup must appear after the table closes but inside a wrapper
    # that also opens the table-wrap, i.e. a single column holds both.
    wrapper = re.search(
        r'<div>\s*<div class="' + table_marker + r'">.*?</table>\s*</div>\s*'
        r'<div class="[^"]*' + PAGER_CLASS_MARKERS[0] + r'[^"]*">',
        html, re.S)
    check('%s: table and pager share one grid column' % label,
          wrapper is not None,
          'wrapper <div> around table-wrap + pager not found' if wrapper is None else '')

passed = sum(1 for _, ok, _ in results if ok)
print('\n%d/%d checks passed' % (passed, len(results)))
sys.exit(0 if passed == len(results) else 1)
