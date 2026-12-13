"""Write per-language jobs files from the English Play jobs + captions.

    python tools/store_shots/make_localized_jobs.py
    STORE_SHOT_PLAY=1 python tools/store_shots/gen_store_shots.py tools/store_shots/localized/jobs_phone_fr.json

Outputs go next to the English sets, one folder per language:
play_store_screenshots/<lang>/, tablet_play_store_screenshots/<size>/<lang>/.
"""
import json
import os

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

captions = json.load(open(os.path.join(HERE, 'captions_2026_12.json'), encoding='utf-8'))
os.makedirs(OUT, exist_ok=True)
for lang, shots in captions.items():
    if lang.startswith('_'):
        continue
    for name, file in SETS.items():
        base = json.load(open(os.path.join(HERE, file), encoding='utf-8'))
        assert len(base) == len(shots), (lang, name)
        jobs = []
        for job, cap in zip(base, shots):
            j = dict(job)
            j['src'] = '../' + job['src']
            head, tail = os.path.split(job['out'])
            j['out'] = '../' + head + '/' + lang + '/' + tail
            j['head'] = cap['head']
            j['sub'] = cap['sub']
            j.pop('accent', None)
            if 'accent' in cap:
                j['accent'] = cap['accent']
            j['lang'] = lang
            jobs.append(j)
        path = os.path.join(OUT, f'jobs_{name}_{lang}.json')
        json.dump(jobs, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
        print('wrote', path)
