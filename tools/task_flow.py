"""Capture task-list behavior or replay it in a fresh Chromium context."""
import argparse
import json
from pathlib import Path
from urllib.parse import urlparse
from playwright.sync_api import sync_playwright

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('mode', choices=['observe', 'verify'])
parser.add_argument('url')
parser.add_argument('contract', type=Path)
parser.add_argument('--video', type=Path)
parser.add_argument('--browser')
parser.add_argument('--width', type=int, default=1280)
args = parser.parse_args()
verify = args.mode == 'verify'
if verify and urlparse(args.url).hostname not in ('127.0.0.1', 'localhost'):
    parser.error('Replay requires a local rebuild')
labels = ['Cut trailer', 'Mix guitars'] if not verify else ['Print posters', 'Book studio']
trace = []
with sync_playwright() as pw:
    browser = pw.chromium.launch(executable_path=args.browser, args=['--disable-gpu'])
    size = dict(width=args.width, height=720)
    opts = dict(record_video_dir=args.video.parent, record_video_size=size) if args.video else {}
    ctx = browser.new_context(viewport=size, service_workers='block', **opts)
    if verify:
        origin = urlparse(args.url).netloc
        ctx.route('**/*', lambda r: r.continue_() if urlparse(r.request.url).netloc == origin else r.abort())
    p = ctx.new_page()
    p.set_default_timeout(5000)
    p.goto(args.url, timeout=20000)
    box = p.get_by_role('textbox').first
    toggle = p.get_by_role('checkbox', name='Toggle Todo', exact=True)

    def state(action):
        p.wait_for_timeout(160)
        rows = []
        for task in labels:
            if p.get_by_text(task, exact=True).is_visible():
                rows.append('done' if p.get_by_role('listitem').filter(has=p.get_by_text(task, exact=True)).get_by_role('checkbox').is_checked() else 'open')
            else:
                rows.append('hidden')
        if toggle.count() != sum(r != 'hidden' for r in rows):
            raise ValueError('Unexpected task count')
        trace.append(action + ':' + ','.join(rows))
        print(trace[-1], flush=True)
        if args.video:
            p.wait_for_timeout(810)

    box.wait_for()
    if toggle.count():
        raise ValueError('Use an empty demo workspace')
    for label in labels:
        box.press_sequentially(label, delay=46 if args.video else 0)
        box.press('Enter')
        state('add')
    toggle.first.click()
    state('toggle')
    for name in ['Active', 'Completed', 'All']:
        p.get_by_role('link', name=name, exact=True).click()
        state(name.lower())
    p.reload()
    toggle.first.wait_for()
    state('reload')
    p.get_by_role('button', name='Clear completed', exact=True).click()
    state('clear')
    p.reload()
    box.wait_for()
    state('reload')
    if p.evaluate('document.documentElement.scrollWidth > innerWidth'):
        raise ValueError('Horizontal overflow')
    video = p.video
    ctx.close()
    if video:
        video.save_as(args.video)
        video.delete()
    browser.close()
result = dict(schema='tasks/v1', steps=trace)
if verify:
    if result != json.loads(args.contract.read_text()):
        raise SystemExit('Behavior diverged')
    print(f'{len(trace)} matching transitions')
else:
    with args.contract.open('x') as out:
        json.dump(result, out, indent=2)
