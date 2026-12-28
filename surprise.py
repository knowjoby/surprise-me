#!/usr/bin/env python3
"""Surprise Me: plays a random English movie or series in Chrome (Netflix, BBC Player on Prime, JioHotstar).

  surprise.py            anything        surprise.py movie | series     only that kind
  surprise.py --dry-run  show the pick without playing it

Skips what the watchlist says you watched, dropped, paused or rated 5 or less, and the last 40 picks.
A series you are part-way through resumes where you left it.
"""
import json,random,re,subprocess,sys,time
from pathlib import Path
HERE=Path(__file__).resolve().parent;HIST=HERE/'history.json';LIST=Path.home()/'watchlist/watchlist.json'
def norm(t):
    t=re.sub(r'\s*[-,:–(]*\s*\b(season|series|s)\s*\d+.*$','',t.lower())
    return re.sub(r'[^a-z0-9]','',re.sub(r'^the\s+','',t))
def load(p,default):
    try:return json.loads(p.read_text())
    except (OSError,ValueError):return default
def choose(kind=None,rng=random):
    seen={}
    for i in load(LIST,{}).get('items',[]):seen.setdefault(norm(i['title']),[]).append(i)
    hist=load(HIST,[]);recent={h['title'] for h in hist[-40:]};pool=[]
    for t in load(HERE/'titles.json',[]):
        mine=seen.get(norm(t['title']),[])
        if kind and t['type']!=kind:continue
        if any(i.get('status') in ('watched','dropped','paused') or 0<(i.get('rating') or 10)<=5 for i in mine):continue
        site=re.search(r'netflix|primevideo|hotstar',t['url'])[0]
        # Resume only on the service this title is listed under; skipped picks start fresh.
        back=next((i['resume'] for i in mine if i.get('status')=='watching' and site in i.get('resume','') and '/title/' not in i['resume']),None)
        if back:t={**t,'url':back+('?autoplay=1' if site=='primevideo' and '?' not in back else '')}
        pool.append(t)
    fresh=[t for t in pool if t['title'] not in recent] or pool
    if not fresh:raise SystemExit('Nothing left to pick.')
    # Service first, so each gets an equal share; then a title, favouring your taste.
    p=rng.choice(sorted({t['platform'] for t in fresh}));fresh=[t for t in fresh if t['platform']==p]
    return rng.choices(fresh,[t['weight'] for t in fresh])[0],hist
def main():
    kind=next((a for a in sys.argv[1:] if a in ('movie','series')),None);t,hist=choose(kind)
    print(f"{t['title']} · {t['platform']}")
    if '--dry-run' in sys.argv:print(t['url']);return
    HIST.write_text(json.dumps(hist+[{'title':t['title'],'platform':t['platform'],'at':time.strftime('%Y-%m-%dT%H:%M:%S')}],indent=1,ensure_ascii=False))
    subprocess.run(['/usr/bin/open','-a','Google Chrome',t['url']],check=True)
if __name__=='__main__':main()
