"""Read-only F-Droid catalog check with update-bot diagnostics when behind."""
import argparse
import json
import subprocess
import sys

from release_fdroid_mr import APP_ID, RECIPE_PATH


CATALOG = f'https://f-droid.org/api/v1/packages/{APP_ID}'
METADATA = f'https://gitlab.com/fdroid/fdroiddata/-/raw/master/{RECIPE_PATH}'
PROJECT = 'projects/fdroid%2Ffdroiddata'
MRS = f'{PROJECT}/merge_requests'


def read_json(*args):
    result = subprocess.run(args, capture_output=True, text=True, timeout=30, check=True)
    return json.loads(result.stdout)


def catalog_status(data, build):
    if not isinstance(data, dict) or data.get('packageName') != APP_ID:
        raise ValueError('unexpected package identity')
    suggested = data['suggestedVersionCode']
    if type(suggested) is not int or suggested <= 0 or not isinstance(data['packages'], list):
        raise ValueError('invalid catalog response')
    versions = {p['versionCode']: p['versionName'] for p in data['packages']}
    version = versions[suggested]
    if not isinstance(version, str) or not version:
        raise ValueError('invalid suggested version')
    base = suggested // 10 * 10
    missing = [code for code in range(base + 1, base + 4) if versions.get(code) != version]
    print(f'Catalog: {version} (suggested {suggested}); target: {build}3 or newer')
    if missing:
        print('Missing or inconsistent split codes:', *missing)
    return suggested >= build * 10 + 3 and suggested == base + 3 and not missing


def read_metadata():
    import yaml

    result = subprocess.run(['curl', '-fsSL', '--max-time', '10', METADATA],
                            capture_output=True, text=True, timeout=12, check=True)
    try:
        return yaml.safe_load(result.stdout)
    except yaml.YAMLError as error:
        raise ValueError('invalid fdroiddata YAML') from error


def show_metadata(build):
    data = read_metadata()
    current = data['CurrentVersionCode']
    if type(current) is not int or current <= 0:
        raise ValueError('invalid CurrentVersionCode')
    print(f"Official metadata: {data['CurrentVersion']} ({current}); {METADATA}")
    splits = {entry['versionCode']: entry['versionName'] for entry in data['Builds']
              if not entry.get('disable')}
    codes = [build * 10 + abi for abi in (1, 2, 3)]
    version = splits.get(codes[0])
    if version and all(splits.get(code) == version for code in codes):
        print(f'Merged recipe: {version} ({codes[0]}–{codes[-1]}). This does not confirm publication.')
        print('Check production runs before resubmitting: https://monitor.f-droid.org/builds/build '
              'and https://monitor.f-droid.org/builds/publish')
        return True
    if current > codes[-1]:
        print('Metadata has advanced past the target; this does not prove the target was published.')
    else:
        print('No complete target recipe on master. Check the release tag and update MR.')
    return False


def show_updates():
    updates = read_json('glab', 'api', f'{MRS}?state=opened&source_branch={APP_ID}', '--hostname', 'gitlab.com')
    if not isinstance(updates, list):
        raise ValueError('invalid merge request list')
    if not updates:
        print('No open update on the package branch.')
    for update in updates:
        iid = int(update['iid'])
        mr = read_json('glab', 'api', f'{MRS}/{iid}', '--hostname', 'gitlab.com')
        pipeline = mr.get('head_pipeline') or {}
        print(f"Update: https://gitlab.com/fdroid/fdroiddata/-/merge_requests/{iid} "
              f"({mr['state']}); pipeline: {pipeline.get('status', 'unknown')} {pipeline.get('web_url', '')}")
        if pipeline.get('status') == 'failed' and pipeline.get('id'):
            jobs = read_json('glab', 'api',
                             f"{PROJECT}/pipelines/{int(pipeline['id'])}/jobs?scope%5B%5D=failed&per_page=100",
                             '--hostname', 'gitlab.com')
            for job in jobs:
                if not job.get('allow_failure'):
                    print(f"Failed job: {job['name']} {job['web_url']}")


READ_ERRORS = (OSError, subprocess.SubprocessError, ValueError, KeyError, TypeError, AttributeError)


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--build', type=int, required=True, help='base build number, without ABI suffix')
    args = parser.parse_args(argv)
    if args.build < 1:
        parser.error('build must be positive')
    result = 1
    try:
        data = read_json('curl', '-fsSL', '--retry', '2', '--max-time', '8', CATALOG)
        if catalog_status(data, args.build):
            return 0
    except READ_ERRORS as error:
        detail = error.stderr.strip() if isinstance(error, subprocess.CalledProcessError) and error.stderr else error
        print(f'Catalog unknown: {detail}', file=sys.stderr)
        result = 2
    try:
        if show_metadata(args.build):
            return result
    except (*READ_ERRORS, ImportError) as error:
        print(f'Metadata diagnostics unavailable: {error}', file=sys.stderr)
    try:
        show_updates()
    except READ_ERRORS as error:
        print(f'Update diagnostics unavailable: {error}', file=sys.stderr)
    return result


if __name__ == '__main__':
    sys.exit(main())
