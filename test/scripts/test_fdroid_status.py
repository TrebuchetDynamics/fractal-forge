import sys
from pathlib import Path
from unittest.mock import patch

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / 'scripts'))
import fdroid_status as status


def catalog():
    return {'packageName': status.APP_ID, 'suggestedVersionCode': 1353,
            'packages': [{'versionCode': code, 'versionName': '1.1.135'} for code in (1351, 1352, 1353)]}


@pytest.mark.parametrize('target', [134, 135])
def test_current_catalog_needs_no_gitlab(target):
    with patch.object(status, 'read_json', return_value=catalog()) as read:
        assert status.main(['--build', str(target)]) == 0
        assert read.call_count == 1
        assert read.call_args.args[-1] == status.CATALOG


def test_behind_shows_actual_pipeline_not_stale_mr_title(capsys):
    mr = {'state': 'opened', 'head_pipeline': {'id': 321, 'status': 'failed', 'web_url': 'https://example.org/321'}}
    jobs = [{'name': 'fdroid build', 'web_url': 'https://example.org/456', 'allow_failure': False},
            {'name': 'optional check', 'web_url': 'https://example.org/789', 'allow_failure': True}]
    with patch.object(status, 'read_json', side_effect=[catalog(), [{'iid': 123}], mr, jobs]) as read:
        assert status.main(['--build', '141']) == 1
    assert read.call_args_list[2].args[2] == status.MRS + '/123'
    assert '/pipelines/321/jobs?' in read.call_args.args[2]
    output = capsys.readouterr().out
    assert '1353' in output and '1413' in output
    assert 'pipeline: failed https://example.org/321' in output
    assert 'Failed job: fdroid build https://example.org/456' in output
    assert 'optional check' not in output


def test_missing_split_not_hidden_by_suggested_code_or_missing_glab(capsys):
    partial = catalog()
    partial['packages'].pop(1)
    with patch.object(status, 'read_json', side_effect=[partial, FileNotFoundError('glab')]):
        assert status.main(['--build', '135']) == 1
    result = capsys.readouterr()
    assert '1352' in result.out
    assert 'diagnostics unavailable' in result.err


@pytest.mark.parametrize('data', [OSError('offline'), {}, dict(catalog(), packageName='other'),
                                  dict(catalog(), suggestedVersionCode=1413)])
def test_unreadable_catalog_is_not_a_stale_or_successful_release(data):
    with patch.object(status, 'read_json', side_effect=[data, []]) as read:
        assert status.main(['--build', '141']) == 2
        assert read.call_args.args[0] == 'glab'
