"""Write per-language jobs files from the English Play jobs + captions.

    python tools/store_shots/make_localized_jobs.py
    STORE_SHOT_PLAY=1 python tools/store_shots/gen_store_shots.py tools/store_shots/localized/jobs_phone_fr.json

Android sets use captures taken in that language: screenshots/<lang>/ and
tablet_screenshots/<lang>/, same file names as the English ones. Never put a
translated caption over an English capture (owner, 2026-12-28).

Outputs go next to the English sets, one folder per language:
play_store_screenshots/<lang>/, tablet_play_store_screenshots/<size>/<lang>/.
With STORE_SHOT_DEST=<absolute folder>, only the App Store sets are written and
they go to <folder>/<slot>/<lang>/ instead (English too), out of the repo.
The jobs files land in <folder>/jobs/.
The App Store sets have a ninth picture, Race Your Best. Its caption is the
game's own text, from lib/l10n.
"""
import json
import os
import re

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, 'localized')
SETS = {
    'phone': 'jobs_play_2026_12_phone.json',
    'tablet7': 'jobs_play_2026_12_tablet7.json',
    'tablet10': 'jobs_play_2026_12_tablet10.json',
    # App Store (iOS captures; render iphone as-is, ipad with STORE_SHOT_IPAD=1)
    'iphone': 'jobs_appstore_2026_12_iphone.json',
    'ipad': 'jobs_appstore_2026_12_ipad.json',
}

DEST = os.environ.get('STORE_SHOT_DEST')
JOBS = os.path.join(DEST, 'jobs') if DEST else OUT


def race_caption(lang):
    arb = json.load(open(os.path.join(HERE, f'../../lib/l10n/app_{lang}.arb'), encoding='utf-8'))
    title = arb['raceTitle']
    title = (title.replace('i', 'İ') if lang == 'tr' else title).upper()
    words = title.split()
    # Two lines of about the same length: one long line gets tiny.
    cut = min(range(1, len(words)), key=lambda i: abs(len(' '.join(words[:i])) - len(' '.join(words[i:]))))
    return {
        'head': [' '.join(words[:cut]), ' '.join(words[cut:])],
        'accent': 1,
        'sub': re.match(r'.+?[.\u0964]', arb['raceLine']).group(0),
    }


captions = json.load(open(os.path.join(HERE, 'captions_2026_12.json'), encoding='utf-8'))
os.makedirs(JOBS, exist_ok=True)
for lang, shots in captions.items():
    if lang.startswith('_'):
        continue
    for name, file in SETS.items():
        store_ios = name in ('iphone', 'ipad')
        if DEST and not store_ios:
            continue
        # uz and fa have no App Store page, so no iOS captures.
        if store_ios and lang in ('uz', 'fa'):
            continue
        base = json.load(open(os.path.join(HERE, file), encoding='utf-8'))
        caps = shots + [race_caption(lang)] if store_ios else shots
        assert len(base) == len(caps), (lang, name)
        jobs = []
        for job, cap in zip(base, caps):
            j = dict(job)
            j['src'] = '../' + job['src']
            folder, shot = os.path.split(j['src'])
            if store_ios:
                folder = os.path.dirname(folder)  # drop en/
            j['src'] = folder + '/' + lang + '/' + shot
            if not os.path.exists(os.path.join(OUT, j['src'])):
                raise SystemExit('no capture: ' + j['src'])
            head, tail = os.path.split(job['out'])
            j['out'] = '../' + head + '/' + lang + '/' + tail
            if DEST:
                j['src'] = os.path.normpath(os.path.join(OUT, j['src']))
                j['out'] = os.path.join(DEST, os.path.basename(head), lang, tail)
            j['head'] = cap['head']
            j['sub'] = cap['sub']
            j.pop('accent', None)
            if 'accent' in cap:
                j['accent'] = cap['accent']
            j['lang'] = lang
            jobs.append(j)
        path = os.path.join(JOBS, f'jobs_{name}_{lang}.json')
        json.dump(jobs, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
        print('wrote', path)
if DEST:
    for name in ('iphone', 'ipad'):
        jobs = json.load(open(os.path.join(HERE, SETS[name]), encoding='utf-8'))
        for j in jobs:
            head, tail = os.path.split(j['out'])
            j['src'] = os.path.normpath(os.path.join(HERE, j['src']))
            j['out'] = os.path.join(DEST, os.path.basename(head), 'en', tail)
        json.dump(jobs, open(os.path.join(JOBS, f'jobs_{name}_en.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
