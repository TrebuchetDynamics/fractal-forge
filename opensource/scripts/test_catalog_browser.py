"""Exercise the local comparison page and its downloads in offline Chromium."""

import csv
import json
import sys
from pathlib import Path

from playwright.sync_api import sync_playwright


SCRIPTS = Path(__file__).resolve().parent
PROJECT_COLUMNS = 'project revision category license action topic module experiment source renderer'.split()
ENTRY_COLUMNS = 'label module catalogId category aliases renderer'.split()


def check_sources(projects):
    directory = (SCRIPTS.parent / 'REPOSITORIES.md').read_text(encoding='utf-8').splitlines()
    matrix = (SCRIPTS.parent / 'MATRIX.md').read_text(encoding='utf-8')
    lines = [line for line in matrix.splitlines() if line.startswith('| [')]
    for row, line in zip(projects, lines, strict=True):
        name, sha = row['project'], row['revision']
        prefix = f'| [{name}](https://github.com/{name}/tree/{sha}) | '
        record = next(item for item in directory if item.startswith(prefix))
        assert f"`{row['category']}/" in record and record.split(' | ')[3] == row['license']
        target = f"[`{row['module']}`](../{row['renderer']})" if row['module'] else '—'
        assert line == (f"| [{name}]({row['source']}) | {row['action']} | {row['topic']} | "
                        f"{target} | {row['experiment']} |"), name


def check_download(page, columns, rows):
    with page.expect_download() as download:
        page.get_by_role('button', name='Export CSV').press('Enter')
    with download.value.path().open(encoding='utf-8', newline='') as stream:
        reader = csv.DictReader(stream)
        assert reader.fieldnames == columns, reader.fieldnames
        assert list(reader) == rows


def check_layout(page, width, titles):
    assert page.get_by_role('status').inner_text().startswith(f'{len(titles)} of ')
    assert page.locator('article h2').all_text_contents() == titles
    assert page.evaluate('document.documentElement.scrollWidth') <= width


def check_page(page, width, data):
    projects, entries = data['projects'], data['entries']
    dataset = page.get_by_label('Dataset')
    category = page.get_by_label('Category')
    action = page.get_by_label('Action')
    search = page.get_by_role('searchbox', name='Search')
    export = page.get_by_role('button', name='Export CSV')
    reset = page.get_by_role('button', name='Reset')
    titles = [row['project'] for row in projects]
    check_layout(page, width, titles)
    assert category.locator('option').count() == 1 + len({row['category'] for row in projects})
    assert page.get_by_role('link', name='Ranked findings').get_attribute('href') == (
        '../opensource/docs/catalog-opportunities.md')
    action.select_option('Add')
    additions = [row for row in projects if row['action'] == 'Add']
    check_layout(page, width, [row['project'] for row in additions])
    check_download(page, PROJECT_COLUMNS, additions)
    category.select_option('renderers')
    check_layout(page, width, ['paulrobello/par-fractal'])
    row = next(row for row in additions if row['project'] == 'paulrobello/par-fractal')
    assert page.locator('article h2 a').get_attribute('href') == row['source']
    check_download(page, PROJECT_COLUMNS, [row])
    search.fill('not-a-real-project')
    check_layout(page, width, [])
    assert page.get_by_text('No matching rows', exact=False).is_visible()
    assert export.is_disabled()
    reset.press('Space')
    check_layout(page, width, titles)
    assert export.is_enabled()
    search.fill('SIERPIŃSKI')
    matches = [row for row in projects if 'sierpiński' in row['topic'].lower()]
    assert matches
    check_layout(page, width, [row['project'] for row in matches])
    check_download(page, PROJECT_COLUMNS, matches)
    action.select_option('Add')
    category.select_option('renderers')
    dataset.select_option('entries')
    assert action.is_hidden() and not category.input_value() and not search.input_value()
    check_layout(page, width, [entry['label'] for entry in entries])
    ant = next(entry for entry in entries if entry['module'] == 'langton_ant')
    assert ant['renderer'] == 'lib/features/viewer/langton_ant_view.dart'
    category.select_option(ant['category'])
    search.fill('langton_ant')
    check_layout(page, width, ["Langton's Ant"])
    assert page.locator('article a').get_attribute('href') == '../' + ant['renderer']
    check_download(page, ENTRY_COLUMNS, [ant])
    dataset.select_option('projects')
    check_layout(page, width, titles)


def check_template(page, project):
    # Exercise hostile cells without editing the tracked study or the generated file.
    topic = '"Orbit", π\n<img src=x onerror=alert(1)>'
    rows = [dict(project, topic=topic, experiment=prefix + '1')
            for prefix in ('=', '+', '-', '@', '  =', '\t+', '\r-')]
    template = (SCRIPTS / 'catalog_matrix.html').read_text(encoding='utf-8')
    page.goto('about:blank')
    page.set_content(template.replace('@@CATALOG@@', json.dumps({'projects': rows, 'entries': []})))
    assert page.locator('article img').count() == 0
    assert topic in page.locator('article').first.text_content()
    check_download(page, PROJECT_COLUMNS, [dict(row, experiment="'" + row['experiment']) for row in rows])


def main(path):
    if not path.is_file():
        sys.exit(f'{path} missing: generate it with --dart-define=WRITE_CATALOG_MATRIX=true')
    errors = []
    with sync_playwright() as playwright:
        browser = playwright.chromium.launch(headless=True)
        context = browser.new_context(offline=True)
        page = context.new_page()
        page.set_default_timeout(5000)
        page.on('pageerror', lambda error: errors.append(str(error)))
        page.on('console', lambda msg: errors.append(msg.text) if msg.type == 'error' else None)
        page.on('request', lambda req: errors.append(req.url) if req.url.startswith('http') else None)
        page.goto(path.resolve().as_uri())
        data = json.loads(page.locator('#catalog').text_content())
        check_sources(data['projects'])
        for width in (375, 1340):
            page.set_viewport_size({'width': width, 'height': 900})
            check_page(page, width, data)
        check_template(page, data['projects'][0])
        assert not errors, errors
        browser.close()
    print(f"Offline catalog passed: {len(data['projects'])} projects, {len(data['entries'])} entries")


if __name__ == '__main__':
    main(Path(sys.argv[1]))
