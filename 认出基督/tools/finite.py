"""Independent checks of finite examples. Infinite cases are proved in Lean."""
from collections import Counter
from itertools import product
from math import comb

def ensure(condition,context):
    if not condition:
        raise ValueError(context)

def bits(n):
    return product((False,True), repeat=n)

def reports():
    first=Counter()
    second=Counter()
    for row in bits(7):
        king,decree,source1,person1,source2,son,name=row
        labels=[0]
        for keep in [king,decree]:
            labels.append(labels[-1]+int(not keep))
        # Copy a poetic part only when that connection is licensed.
        r1=labels[-1] if source1 else None
        r2=labels[-1] if source2 else None
        x1=0 if person1 else 1
        x2=int(not name)+int(not son)
        a=(r1,x1)==(0,0)
        b=(r2,x2)==(0,0)
        ensure(a==all(row[:4]) and b==all(row[:2]+row[4:]),row)
        first["both" if a and b else "acts" if a else "hebrews" if b else "neither"]+=1
        for v in bits(6):
            occurred,qualified,operative,what,who,law=v
            grants=set()
            # Two exercise records. Verify each route separately.
            for i,(r,x,want) in enumerate([(r1,x1,a),(r2,x2,b)]):
                if occurred and qualified and operative and law:
                    grants.add((i,r if what else 8,x if who else 8))
                z=(i,0,0) in grants
                ensure(z==(all(v) and want),(v,row,i))
                second[("acts" if i==0 else "hebrews")+("_yes" if z else "_no")]+=1
    ensure(first==dict(acts=7,hebrews=3,both=1,neither=117),first)
    ensure(second["acts_yes"]==8 and second["hebrews_yes"]==4,second)
    return dict(textual=dict(first),assignments=sum(first.values()),
                combined=2**13,by_route=dict(second))

def run_once(r,s,flip):
    up,after,living,permanent,honor,install,keep=s
    # Monotone labels suppress unintended shortcuts across a missing link.
    roles=[0]
    for link in r:
        roles.append(roles[-1]+int(not link))
    x,y,z=0,1,2
    went=x if up else y
    hailed=went if honor else z
    died=1 if after else 3
    def alive(p,t):
        if t==1 and p==z:
            return True
        if t==3 and p==went:
            return living
        if p==x and t>3:
            return (permanent and up and after and living) or (t==5 and not permanent)
        return False
    def roll(role,t):
        if t>=7 and flip:
            return x
        if role!=roles[-1]:
            return None
        if t==0 and not keep:
            return z
        if t==3 and install:
            return hailed
        if t>3 and all(s):
            return x
        return None
    def chair(t):
        return roll(roles[-1],t)
    # The tail is constant from t=7. Check stability and the last transition.
    for role in roles:
        ensure(roll(role,7)==roll(role,8)==roll(role,9),(role,r,s,flip))
    for p in range(3):
        ensure(alive(p,7)==alive(p,8)==alive(p,9),(p,r,s,flip))
    actual=(went==x,died<3,alive(went,3),
        all(not alive(x,t) or alive(x,t+1) for t in range(died+1,9)),went==hailed,
        chair(3)==hailed,all(chair(t) is None or not alive(chair(t),t+1)
                            or chair(t)==chair(t+1) for t in range(9)))
    ensure(actual==s,(actual,s,flip))
    edges=tuple(a==b for a,b in zip(roles[:-1],roles[1:],strict=True))
    ensure(edges==r,(roles,r))
    answer=roll(roles[0],7)==x
    ensure(answer==(flip or (all(r) and all(s))),(r,s,flip))
    return edges+actual+(answer,)

def calendars():
    seen=set()
    for b in bits(11):
        for f in (False,True):
            seen.add(run_once(b[:4],b[4:],f))
    target=set(bits(12))-{(True,)*11+(False,)}
    ensure(seen==target,len(seen))
    for i in range(11):
        r=tuple(k!=i for k in range(11))
        ensure({row[-1] for row in seen if row[:-1]==r}=={False,True},i)
    return dict(assignments=2048,realizations=4096,distinct=len(seen),
        with_answer=sum(row[-1] for row in seen),without_answer=sum(not row[-1] for row in seen),
        remaining_ten_fixed=11)


def patterns():
    relevant={1,4,5,6,8,9,13}
    seen=set()
    for row in bits(7):
        a,b,c,d,e,f,g=row
        if d and g and not c: continue
        if b and (a or e) and (c or g) and not f: continue
        seen.add(row)
    ensure(len(seen)==97,len(seen))
    full=len(seen)*2**(31-len(relevant))
    ensure(full==1627389952,full)
    base=[1,2,3,6,7,11,12,13,14,15,16,19,20,21,24,25,26,27,28,29,30,31]
    def close(xs):
        s=set(xs)
        if {6,13}<=s: s.add(5)
        if 4 in s and s&{1,8} and s&{5,13}: s.add(9)
        return s
    ensure(close(base)==set(base)|{5} and
        all(i not in close(set(base)-{i}) for i in base),base)
    indispensable=[i for i in range(1,32) if i not in close(set(range(1,32))-{i})]
    ensure(len(indispensable)==29 and len(close(indispensable))==31,indispensable)
    return dict(core=len(seen),full=full,mandatory=indispensable,prior=base,extra=[5])

def components(n,edges):
    # Connected components of an undirected finite graph.
    color=list(range(n))
    for i,j in edges:
        a,b=color[i],color[j]
        color=[a if t==b else t for t in color]
    return color

def offices():
    # Vertex order: anointed, Zion, sceptre, addressee, exalted, David, song.
    sides=[(0,1),(1,2),(2,3),(3,4),(1,5),(5,4),(6,5)]
    records=set()
    minima=[[],[],[]]
    valid=set()
    for row in bits(7):
        selected=[e for e,q in zip(sides,row) if q]
        group=components(7,selected)
        a,b,c=(group[i] for i in [4,0,6])
        for i,ok in enumerate([a==b,a==c,a==b==c]):
            if ok:
                item=frozenset(j for j,flag in enumerate(row) if flag)
                if not any(other<=item for other in minima[i]):
                    minima[i]=[v for v in minima[i] if not item<v]+[item]
        # Negative answers to links are genuine inequalities.
        if tuple(group[i]==group[j] for i,j in sides)!=row: continue
        valid.add(row)
        labels=list(dict.fromkeys([a,b,c]))
        for yes in bits(len(labels)):
            by_role=dict(zip(labels,yes))
            records.add(row+(by_role[a],by_role[b],by_role[c]))
    minima=[sorted("".join("KABCHOS"[i] for i in sorted(s)) for s in l) for l in minima]
    ensure(minima==[['KABC','KHO'],['ABCHS','OS'],['KABCHS','KABCOS','KHOS']],minima)
    ensure(len(valid)==108 and len(records)==702,(len(valid),len(records)))
    ensure(sum(q[-3] for q in records)==351,records)
    dated=set()
    reduced=[set(),set()]
    old=0
    for days in bits(6):
        permitted=days[0] or days[1]
        for r in records:
            if all(days) and not r[-3]: continue
            dated.add(days+r)
            old+=int(permitted)
            key=days+(r[6],r[5],r[-1])
            reduced[1].add(key)
            if permitted: reduced[0].add(key)
    ensure(len(dated)==44577 and old==33345 and list(map(len,reduced))==[383,511],old)
    for group in reduced:
        ensure(all((r+(True,) in group and (r+(False,) in group)==(not all(r)))
            for r in {x[:-1] for x in group}),len(group))
    return dated,dict(minimal=minima,valid=len(valid),labeled=len(records),with_exalted=351,
        conditional=old,direct=len(dated),eight_conditional=len(reduced[0]),eight_direct=len(reduced[1]))

def evidence(dated):
    from pathlib import Path
    names="ascended alive deathless honored installed continued k a b c h o s crown two eighteen first second exchange called bare".split()
    lines=(Path(__file__).resolve().parents[1]/"docs/判断.txt").read_text("utf8").splitlines()
    rules=[]
    for line in lines:
        a,b=line.split("|")
        rules.append(([names.index(n) for n in a.split()],names.index(b)))
    # Enumerate every 16-bit row; compare against the graph model, not only a total.
    ensure(len(rules)==19 and all(max(u+[v])<16 for u,v in rules[:-1]),rules)
    for row in bits(16):
        ok=all(row[y] or not all(row[j] for j in x) for x,y in rules[:-1])
        ensure(ok==(row in dated),row)
    ensure(rules[-1]==([16,17,18],19) and all(20 not in a+[b] for a,b in rules),rules)
    lexical=[r for r in bits(4) if r[-1] or not all(r[:3])]
    total=len(dated)*len(lexical)*2
    ensure(total==1337310,total)
    def expand(start,laws):
        s=set(start)
        while True:
            now=s|{y for x,y in laws if set(x)<=s}
            if now==s: return s
            s=now
    # Compare the reduced basis with every rule of the longer one.
    dropped=[i+1 for i,(xs,y) in enumerate(rules) if y in expand(xs,rules[:i]+rules[i+1:])]
    ensure(dropped==[13,14,17,18],dropped)
    core=[r for i,r in enumerate(rules) if i+1 not in dropped]
    lean=(Path(__file__).resolve().parents[1]/"docs/核.txt").read_text("utf8").splitlines()
    ensure(lean==[s for i,s in enumerate(lines,1) if i not in dropped],lean)
    for xs,y in rules: ensure(y in expand(xs,core),xs)
    for i,(xs,y) in enumerate(core):
        ensure(expand(xs,core[:i]+core[i+1:])==set(xs),xs)
        ensure(expand(xs,core)==set(xs)|{y},xs)
        for k in xs:
            s=set(xs)-{k}
            ensure(expand(s,core)==s,(i,k))
    for x,u in core:
        for y,v in core:
            if (x,u)!=(y,v):
                meet=set(x)&set(y)
                ensure(expand(meet,core)==meet,(x,y))
    own=[([20],21),([21],22),([22],20)]
    ensure(20 not in expand(range(20),rules+own),"circular path")
    ensure(20 in expand(range(20),rules+own+[([15],21)]),"missing entry")
    return dict(combinations=2**21,allowed=total,lexical=len(lexical),necessary=len(core),before=len(rules),dropped=dropped)

def unity():
    from itertools import combinations
    def groups(n):
        pairs=list(combinations(range(n),2))
        cnt=Counter()
        for row in bits(len(pairs)):
            chosen=[pair for pair,r in zip(pairs,row) if r]
            if len(set(components(n,chosen)))==1: cnt[len(chosen)]+=1
        return cnt
    people,missions=groups(5),groups(3)
    ensure(sum(people.values())==728 and sum(missions.values())==4,(people,missions))
    ensure(people[4]==125 and missions[2]==3 and min(people)==4 and min(missions)==2,people)
    triples=0
    binary=set()
    for row in bits(13):
        u,l,d,h,i,t,s,o,p,q,r,a,b=row
        force=(p and q and r,l and d and a and b,all(row[:8]))
        for labels in bits(3):
            if all(v or not k for v,k in zip(labels,force)):
                triples+=1
                binary.add(row+(all(labels),))
    ensure(binary==set(bits(14))-{(True,)*13+(False,)},len(binary))
    ensure(triples==59415,triples)
    return dict(person={str(k):people[k] for k in sorted(people)},task={str(k):missions[k] for k in sorted(missions)},
        sufficient=sum(people.values())*sum(missions.values()),trees=people[4]*missions[2],
        inputs=2**13,triples=triples,with_answer=len(binary),with_prices=1+13+min(people)+min(missions))

def senses():
    def groupings(prefix):
        if len(prefix)==8:
            yield prefix
        else:
            for x in range(max(prefix)+2):
                yield from groupings(prefix+(x,))
    # Coordinates: five actions, Spirit, dynasty, staff. Other seven are identical.
    counts=Counter()
    accepted=Counter()
    p,q,x=0b00111111,0b11000000,0b00100000
    def copies(markers,a,b,v):
        return all(v&m in (a&m,b&m) for m in markers)
    for g in groupings((0,)):
        masks=[sum(1<<i for i,k in enumerate(g) if k==j) for j in set(g)]
        counts[len(masks)]+=1
        good=copies(masks,p,q,x)
        ensure(good==set(g[:5]).isdisjoint(g[5:]),g)
        if good: accepted[len(masks)]+=1
    ensure(sum(counts.values())==4140 and sum(accepted.values())==260,accepted)
    marks=[31,32,192]
    profiles=[i for i in range(2**15) if i>>8==127 and copies(marks,p,q,i)]
    ensure(len(profiles)==8 and x|127<<8 in profiles,profiles)
    # Complete any missing entries, holding all recorded positives true.
    def extensions(i):
        return [v for v in range(256) if (v&i)==i]
    seen=0
    total=0
    robust=set(extensions(x))
    for a in extensions(p):
        for b in extensions(q):
            possible=[v for v in extensions(x) if copies(marks,a,b,v)]
            total+=len(extensions(x))
            seen+=len(possible)
            robust.intersection_update(possible)
    ensure(robust=={255} and seen==882 and total==32768,robust)
    return dict(partitions=sum(counts.values()),separated=sum(accepted.values()),
        by_size={str(k):[counts[k],accepted[k]] for k in sorted(counts)},profiles=len(profiles),
        completions=total,licenses=seen,universal=len(robust),missing=7)

def titles():
    forced=full=0
    mandatory=[1,4,5,7,8,9,*range(14,24)]
    mask=sum(1<<(i-1) for i in mandatory)
    # Truth table of observed conditions. Counts apply separately to each
    # consequent, not to treating the two answers as freely interchangeable.
    for row in range(1<<23):
        if row&mask==mask:
            forced+=1
            if row==(1<<23)-1:
                full+=1
    ensure((forced,full)==(128,1),forced)
    total=2**23
    # Union of the lower sets required by the two recombined positive profiles.
    # Five deeds, Spirit, dynasty, staff, and seven shared marks.
    base=(1<<15)-256
    p,q=base+63,base+192
    families={p,q,(p&31)|(q&~31),(q&31)|(p&~31)}
    ok=0
    for x in range(1<<15):
        res=any(x&c==c for c in families)
        ensure(res==(x>>8==127 and bool(x&32 or (x&192)==192)),x)
        ok+=int(res)
    ensure(ok==160,ok)
    free=retained=0
    for r in range(1<<22):
        free+=1
        # 21 is the 14th of 22 prior questions.
        if r&(1<<13):
            retained+=1
    ensure(free==4194304 and retained==2097152,free)
    return dict(positive=len(mandatory),all=23,rows=total,force_title=forced,
        force_full=full,with_title=2*total-forced,with_full=2*total-full,actual=ok,
        patterns=free,patterns21=retained)

def meeting():
    # Enumerate total answers to the named questions first.
    def possibilities(n,require_death):
        out=[]
        for row in bits(n):
            if require_death and not row[-1] and not row[-2]:
                continue
            for result in (False,True):
                if all(row) and not result:
                    continue
                out.append((row,result))
        observed=Counter(x for x,y in out)
        ensure(set(x for x in observed if observed[x]==1)=={(True,)*n},n)
        for j in range(n):
            pair=[x for x in out if not x[0][j] and all(x[0][:j]+x[0][j+1:])]
            ensure(len(pair)==2,pair)
        return [len(observed),len(out)]
    a=possibilities(11,False)
    b=possibilities(11,True)
    c=possibilities(5,True)
    ensure([a,b,c]==[[2048,4095],[1536,3071],[24,47]],(a,b,c))
    # Given uniqueness of the possible holder, vary M, witnesses, death.
    # Do not force the meeting. The other two people may both be seen.
    observed=set()
    for death,m,seen0,seen1,seen2 in bits(5):
        promise=(not death) or any(see and holder for see,holder in
            zip((seen0,seen1,seen2),(m,False,False)))
        if death and seen1 and seen2:
            observed.add((int(m),int(seen0),int(promise)))
    ensure(sorted(observed)==[(0,0,0),(0,1,0),(1,0,0),(1,1,1)],observed)
    return dict(general=a,simeon=b,five=c,four=[list(x) for x in sorted(observed)])

def monarchy():
    # 16 positions. Derive eligibility of a positive case by propagating
    # up from old accepted uses, independently of the displayed three lists.
    # order: seven date columns, king,later,saul,david,cyrus,grant,spirit,oil,shared.
    out={}
    for use_oil in (False,True):
        keep=15 if use_oil else 11
        want=[7,15,1]
        answers=[]
        for m in range(1<<16):
            dates=m&127==127
            old=(m>>9)&7
            now=((m>>12)&7)|8
            witnesses=[j for j,p in enumerate(want) if old>>j&1 and (p&keep&now)==p&keep]
            verified=dates and (m>>15)&1 and bool(witnesses)
            laws=m&384==384
            answers.append((bool(verified),bool(verified and laws)))
        kinds=[]
        for i in range(2):
            enough={s for s,a in enumerate(answers) if a[i]}
            bases=sorted(s for s in enough if not any(s^(1<<j) in enough for j in range(16) if s>>j&1))
            sizes=sorted(s.bit_count() for s in bases)
            expected=[127 | (384 if i else 0) | 1<<(j+9) | 1<<15 |
              ((p&keep&7)<<12) for j,p in enumerate(want)]
            ensure(bases==sorted(expected),(bases,expected))
            kinds.append(dict(sufficient=len(enough),minimal=bases,sizes=sizes))
        out["oil" if use_oil else "without"]=kinds
    # All increasing truth functions on four positive signs. No inference
    # from uniformity alone if the two oil facts are still undetermined.
    def monotone(t):
        return all((t>>(r|1<<j))&1 for r in range(16) if t>>r&1 for j in range(4))
    valid=[m for m in range(1<<16) if monotone(m)]
    ensure(len(valid)==168,len(valid))
    out["monotone"]=len(valid)
    oil={}
    for c,j in bits(2):
        accepted=[t for t in valid if all(t>>a&1 for a in (7,15,1+4*c))]
        yes=sum(t>>(11+4*j)&1 for t in accepted)
        ensure(yes>0 and (yes==len(accepted))==(not c or j),(c,j,yes))
        oil[str(int(c))+str(int(j))]=[yes,len(accepted)]
    out["completions"]=oil
    return out


def steps():
    edges=[(0,2),(1,3),(0,1),(2,3),(4,5),(2,4),(3,5)]
    laws=[3,28,96]
    valid=[]
    for v in range(64):
        bad=sum((1<<i) for i,(a,b) in enumerate(edges) if (v>>a)&1 and not (v>>b)&1)
        valid.append(bad)
    yes=set()
    checks=[]
    for s in range(128):
        counter=[v for v,b in enumerate(valid) if v&1 and not v&32 and not s&b]
        if not counter:
            yes.add(s)
        checks.append(len(counter))
    paths=sorted(m for m in yes if all((m^(1<<j)) not in yes for j in range(7) if m>>j&1))
    ensure(paths==sorted([4+2+64,1+8+64,1+32+16]),paths)
    ensure(all(any(p&s==p for p in paths)==(s in yes) for s in range(128)),yes)
    # Keep the other two principles, not just any two arrows.
    groups=[]
    for k in laws:
        row=sorted({(int(not b&k),int(bool(v&32))) for v,b in enumerate(valid) if v&1 and not b&(127^k)})
        ensure(row==[(0,0),(0,1),(1,1)],(k,row))
        groups.append([list(x) for x in row])
    for path in paths:
        tail=path&112
        ensure(tail in (64,16+32),tail)
        final=64 if path&64 else 16
        ensure(all((not b&final)==bool(v&32) for v,b in enumerate(valid) if v&1 and not b&(path^final)),path)
    return dict(valuations=len(valid),masks=len(checks),sufficient=len(yes),minimal=paths,
                counterexamples=checks,groups=groups)


def four_tests():
    # A complete finite replica with four representatives and four needs.
    patterns=Counter()
    for cases in product(range(16),repeat=4):
        passes=all(any((x&p)==p for x in cases) for p in (7,11,13,14))
        universal=15 in cases
        patterns[2*passes+universal]+=1
    ensure(patterns[1]==0 and patterns[2]==24 and patterns[3]>0,patterns)
    return dict(total=sum(patterns.values()),triple_only=patterns[2],complete=patterns[3])


def combined():
    # Compare the failure clauses and the advertised minimal sets for ALL
    # 2^22 menus. Both come from the formal characterization. This finite
    # bookkeeping is not a second proof for arbitrary infinite calendars.
    # columns: 8 source, 4 individuals, 7 days, 2 restrictions, 1 registration.
    names=15
    days=127<<4
    limits=3<<11
    identity=1<<13
    initial=(1+8+16)<<4
    lasting=days^initial
    count=[0,0]
    minimum=[[],[]]
    masks=[names,days|limits,names|limits|lasting|identity]
    union1,union2=[masks[i] for i in (0,1)],[masks[i] for i in (1,2)]
    for rest in range(1<<14):
        # If identity-links and a date are missing, use a change of referent.
        cross=all(rest&(1<<a|1<<b) for a in range(4) for b in range(4,13))
        # Extra defects for uniqueness. An unrecorded start allows a second
        # reading of the register. Four continuing conditions always remain.
        unique=(cross and (rest&limits)==limits and (rest&lasting)==lasting and
               all(rest&(identity|1<<j) for j in (4,7,8)))
        ensure(cross==any(rest&s==s for s in union1) and unique==any(rest&s==s for s in union2),rest)
        for i,result in enumerate([cross,unique]):
            if result:
                count[i]+=1
                if not any(rest&m==m for m in minimum[i]):
                    minimum[i].append(rest)
    # Missing any of 8 sources defeats either goal, whatever else is checked.
    for i,v in enumerate([union1,union2]):
        ensure(sorted(minimum[i])==sorted(v),minimum)
        a,b=v
        ensure(count[i]==(1<<(14-a.bit_count()))+(1<<(14-b.bit_count()))-
            (1<<(14-(a|b).bit_count())),count)
    return dict(choices=1<<22,missing_source=((1<<8)-1)<<14,passed=count,
                costs_with_existence=[sorted(9+m.bit_count() for m in row) for row in minimum])


def challenge():
    # Single utterance with distinct recorded and heard claims, two subjects.
    # First 4 links are independently varied. A distinct speech is allowed to
    # be about the same person. Knowledge covers every possible claim.
    outcomes=set()
    interpreted=set()
    patterns=set()
    for retold,subject,later,eighth,first in bits(5):
        about=first if retold else subject
        links=(retold,about==later,later==eighth,eighth)
        for word in (False,True):
            read=word and first
            if all(links) and word:
                ensure(read,links)
            interpreted.add((sum(1<<k for k,b in enumerate((word,*links)) if b),int(read)))
        patterns.add((links,first))
    ensure(all((31^(1<<i),0) in interpreted for i in range(5)),interpreted)
    for links,child in patterns:
        for word,sense,occurs,commission in bits(4):
            record=2*int(not(word and sense))+int(child)
            for heard,source in product(range(4),repeat=2):
                for reject,truth in product(range(16),repeat=2):
                    honest=not(occurs and commission and reject>>source&1)
                    knows=(reject|truth)==15
                    flags=(word,*links,sense,occurs,commission,record==heard,heard==source,honest,knows)
                    m=sum(1<<i for i,k in enumerate(flags) if k)
                    outcomes.add((m,truth>>1&1))
    ensure((4095,1) in outcomes and (4095,0) not in outcomes,"unsound")
    ensure(all((4095^(1<<i),q) in outcomes for i in range(12) for q in range(2)),"missing switches")
    return dict(five=len(interpreted),pairs=len(outcomes),only_defect=24,
                true_sum=sum(q for _,q in outcomes))

def fourteen():
    # Reconstruct a second family with two messages, four people and
    # three types of claim. Hold the entire record fixed while varying
    # the truth of the named title only. 3 denotes an outside person.
    ok=set()
    counts=[0,0]
    def turn(y,v): return y if v else 2 if y==1 else 1
    def switch(k,v): return k if v else 2 if k==1 else 1
    for row in bits(14):
        word,again,points,child,name,sense,event,charge,cwhat,cwho,gwhat,gwho,honest,aware=row
        eighth=turn(0,name)
        found=turn(eighth,child)
        repeat=turn(found,points)
        first=turn(repeat,again)
        spoken=0 if word and sense else 1
        heard=(switch(spoken,cwhat),turn(first,cwho))
        origin=(switch(heard[0],gwhat),turn(heard[1],gwho))
        true={(k,y) for k,y in product(range(3),range(4)) if (y!=0 if not k else y!=3)}
        all_claims=set(product(range(3),range(4)))
        forbidden=all_claims-true
        refused={(2,3)} | (forbidden-{(0,0)} if all(row) else forbidden if aware else set())
        good=(honest and not (event and charge and origin in refused))
        for named in (False,True):
            if not named and all(row):
                continue
            notices=not ((forbidden-{(0,0)} if named else forbidden)-refused)
            reads=(word,again,(first if again else repeat)==found,found==eighth,eighth==0,
                   sense,event,charge,spoken==heard[0],first==heard[1],
                   heard[0]==origin[0],heard[1]==origin[1],good,notices)
            ensure(row==reads,(row,named,reads))
            counts[int(named)]+=1
            ok.add((reads[:8]+(cwhat and cwho,gwhat and gwho,good,notices),named))
    ensure(counts==[16383,16384] and len(ok)==8191,counts)
    return dict(twelve=len(ok),fourteen=sum(counts),with_name=counts[1],against=counts[0])


def dialogues():
    # Bit order: uptake, honesty, discernment, well 8, court 8.
    # Derive the reported and historical claims from concrete fields.
    hist=Counter()
    routes=Counter()
    for m in range(1<<19):
        uptake,honest,knows=m&1,m&2,m&4
        acts=[]
        for b in (3,11):
            part=m>>b
            term="title" if part&1 else "other"
            scope="target" if part&2 and part&4 else "ordinary"
            presented=bool(uptake and part&8 and term=="title" and scope=="target")
            printed=0 if part&16 else 1
            actor=printed if part&64 else 2
            uttered=bool(presented and part&128)
            ascribed=printed==0 and presented
            live=bool(part&32) and actor==0 and uttered
            acts.append((ascribed,live))
        fact=bool(honest and any(y for x,y in acts))
        warranted=bool(fact and knows)
        predicted=((m&7)==7) and ((m>>3)&255==255 or (m>>11)&255==255)
        ensure(warranted==predicted,m)
        hist[sum(y for x,y in acts)]+=1
        routes[warranted]+=1
    ensure(routes[True]==511 and hist[2]==4,(hist,routes))
    # Factor over the twelve separate birth checks. Never assume statistical independence.
    all_read=1<<19
    total=all_read<<12
    valid=all_read+routes[True]*((1<<12)-1)
    ensure(valid==2616833 and total==2147483648,(valid,total))
    # Every minimal hitting set is an inclusion-minimal union of one failed
    # check from each of the three viable paths, with duplicate checks merged.
    paths=[set(range(12)),set(range(12,23)),set(range(12,15))|set(range(23,31))]
    candidates={frozenset(t) for t in product(*paths)}
    best={f for f in candidates if all(not all((f-{k})&p for p in paths) for k in f)}
    split=Counter(map(len,best))
    ensure(split=={2:36,3:768} and all(len(f&paths[0])==1 for f in best),split)
    return dict(all=total,forced=valid,open=total-valid,dialogues=routes[True],
                records=[hist[i] for i in range(3)],pairs=split[2],triples=split[3],
                with_old22=total*(1<<22),possible_triples=(total*2-valid)*(1<<22))


def role_paths():
    # Generate the equivalence relation from the selected links by closure,
    # then infer roles without using the listed seven plans.
    tallies=[0]*6
    good=[]
    for m in range(1<<17):
        eq=[1,2,4]
        for j,(a,b) in enumerate([(0,1),(0,2),(1,2)],13):
            if (m>>j)&1:
                eq[a]|=1<<b
                eq[b]|=1<<a
        for k in range(3):
            for i in range(3):
                if eq[i]>>k&1:
                    eq[i]|=eq[k]
        spirit,fire=0,0
        if m&31==31: spirit|=eq[0]
        if m&224==224:
            if (m>>8)&1: spirit|=eq[1]
            if m&1536==1536: fire|=eq[1]
        if m&6144==6144: fire|=eq[2]
        result=bool(spirit&fire and m>>16)
        if result: good.append(m)
        for j,x in enumerate([spirit,fire,spirit and fire,spirit&fire,result,
                              spirit and fire and not (spirit&fire)]):
            tallies[j]+=bool(x)
    success=set(good)
    small=sorted((m for m in success if not any(m^(1<<j) in success for j in range(17)
                   if m>>j&1)),key=lambda m:(m.bit_count(),m))
    lengths=[x.bit_count() for x in small]
    ensure(lengths==[7,8,9,9,10,12,13] and len(success)==1823,(small,tallies))
    ensure(all((m in success)==any(m&x==x for x in small) for m in range(1<<17)),small)
    ensure(all(x>>16 and (x&31==0 or x&31==31) for x in small),small)
    return dict(size=1<<17,minimal=small,lengths=lengths,counts=tallies,
                open=(1<<17)-len(success),price=[83+8,84+8,101+8])

def grouped_counts():
    from itertools import combinations
    # Group the three comparison episodes followed by the two replies.
    def partitions(p):
        if len(p)==5:
            yield p
        else:
            for k in range(max(p,default=-1)+2):
                yield from partitions(p+(k,))
    cases={}
    for labels in partitions(()):
        pairs=[{labels[j],labels[i]} for j in range(3) for i in (3,4)]
        fixed=[]
        for m in range(64):
            used=[x for j,x in enumerate(pairs) if m>>j&1]
            values=[]
            for k in range(3):
                # Exhaust all sets of bad sources of size at most k.
                values.append(all(any(edge.isdisjoint(bad) for edge in used)
                                for j in range(k+1) for bad in combinations(set(labels),j)))
            ensure(values[0]==bool(m) and not values[2],(labels,m))
            if labels[3]==labels[4]:
                ensure(not values[1],labels)
            if labels==(0,1,2,3,4):
                ensure(values[1]==any(p.isdisjoint(q) for p,q in combinations(used,2)),m)
            if values[1]: fixed.append(m)
        cases["".join(map(str,labels))]=fixed
    total=sum(len(x) for x in cases.values())
    ensure((len(cases),total,len(cases["01234"]))==(52,1117,46),total)
    return dict(total=len(cases)*64,accepted=total,partitions=len(cases),simple=len(cases["01234"]),
        distribution={str(n):t for n,t in sorted(Counter(map(len,cases.values())).items())},
        detail={p:len(v) for p,v in cases.items()})

def finite_columns():
    # Actual 3-column matrices up to five rows, grouped by margins.
    # Compare all feasible intersection cardinalities to the bounds.
    from collections import defaultdict
    checked=matrices=0
    for n in range(6):
        got=defaultdict(set)
        for a,b,c in product(range(1<<n),repeat=3):
            got[(a.bit_count(),b.bit_count(),c.bit_count())].add((a&b&c).bit_count())
            matrices+=1
        for s in product(range(n+1),repeat=3):
            checked+=1
            ensure(got[s]==set(range(max(0,sum(s)-2*n),min(s)+1)),(n,s))
    for n in range(1,101):
        for a in range(n+1):
            ensure((max(0,3*a-2*n)>n-a)==(4*a>3*n),(n,a))
    examples=[{"111":1,"110":3,"101":3,"011":3},{"111":3,"000":7},
              {"111":7,"000":3},{"111":1,"100":2,"010":2,"001":2,"000":3}]
    for row,value in zip(examples,[7,3,7,3],strict=True):
        ensure(sum(row.values())==10 and all(sum(v for k,v in row.items() if k[i]=="1")==value
            for i in range(3)),row)
    return dict(matrices=matrices,margins=checked,examples=examples,totals=[x["111"] for x in examples])

def coverage83():
    from pathlib import Path
    doc=Path(__file__).resolve().parents[1]/"docs"
    rows=[r.split("|") for r in (doc/"局部.txt").read_text("utf8").splitlines()]
    index={r.split("|")[0]:i for i,r in enumerate((doc/"起点.txt").read_text("utf8").splitlines())}
    ensure(len(index)==83,"inputs")
    def all_or(masks):
        out=[0]
        for m in masks:
            out+=[x|m for x in out]
        return out
    summaries=[]
    for real,many in product((False,True),repeat=2):
        route={}
        for i,name,thm,a,b,*_ in rows:
            if i=="05":
                continue
            order=b if (i=="20" and many or i in ("01","25") and real) else a
            route[i]=sum(1<<index[k] for k in order.split())
        unique={}
        for j in range(83):
            uses=[i for i,m in route.items() if m>>j&1]
            if len(uses)==1: unique[j]=uses[0]
        core=sorted(set(unique.values()))
        year=all_or(route[i] for i in core)
        other=all_or(route[i] for i in route if i not in core)
        # A private input distinguishes any two different core selections.
        # Count distinct unions in each of their disjoint fibres separately.
        ensure(len(core)==16+many and year[-1]==2**83-1,core)
        uniqueBills=0
        hist=[0]*84
        for x in year:
            local=set()
            for y in other:
                bill=x|y
                hist[bill.bit_count()]+=1
                local.add(bill)
            uniqueBills+=len(local)
        ensure(hist[-1]==1<<(22-len(core)) and sum(hist)==2**22,hist)
        ensure(sum(x.bit_count() for x in route.values())==162-2*real-many,"route sizes")
        summaries.append(dict(world=real,people=many,unique=uniqueBills,all=hist[-1],
              total=sum(hist),hist=hist,core=core,private_inputs=len(unique)))
    ensure(sum(((j>>7 & 1)==0 or (j>>8 & 1)==1) for j in range(512))==384,"calendar")
    tests=[sum(a==2**n-1 or b==2**n-1 for a,b in product(range(2**n),repeat=2)) for n in (5,4)]
    ensure(tests==[63,31],tests)
    return dict(selections=summaries,pairs=tests,patterns=[384,128])


def coverage82():
    from pathlib import Path
    doc=Path(__file__).resolve().parents[1]/"docs"
    rows=[r.split("|") for r in (doc/"新局部.txt").read_text("utf8").splitlines()]
    index={r.split("|")[0]:i for i,r in enumerate((doc/"辨认.txt").read_text("utf8").splitlines())}
    ensure(len(index)==82,"inputs")
    def all_or(masks):
        out=[0]
        for m in masks:
            out+=[x|m for x in out]
        return out
    summaries=[]
    for real,many in product((False,True),repeat=2):
        route={}
        for i,name,thm,a,b,*_ in rows:
            if i=="05":
                continue
            order=b if (i=="20" and many or i in ("01","25") and real) else a
            route[i]=sum(1<<index[k] for k in order.split())
        unique={}
        for j in range(82):
            uses=[i for i,m in route.items() if m>>j&1]
            if len(uses)==1: unique[j]=uses[0]
        core=sorted(set(unique.values()))
        year=all_or(route[i] for i in core)
        other=all_or(route[i] for i in route if i not in core)
        # A private input distinguishes any two different core selections.
        # Count distinct unions in each of their disjoint fibres separately.
        ensure(len(core)==16+many and year[-1]==2**82-1,core)
        uniqueBills=0
        hist=[0]*83
        for x in year:
            local=set()
            for y in other:
                bill=x|y
                hist[bill.bit_count()]+=1
                local.add(bill)
            uniqueBills+=len(local)
        ensure(hist[-1]==1<<(22-len(core)) and sum(hist)==2**22,hist)
        ensure(sum(x.bit_count() for x in route.values())==182-2*real-many,"route sizes")
        summaries.append(dict(world=real,people=many,unique=uniqueBills,all=hist[-1],
              total=sum(hist),hist=hist,core=core,private_inputs=len(unique)))
    ensure(sum(((j>>7 & 1)==0 or (j>>8 & 1)==1) for j in range(512))==384,"calendar")
    tests=[sum(a==2**n-1 or b==2**n-1 for a,b in product(range(2**n),repeat=2)) for n in (5,4)]
    ensure(tests==[63,31],tests)
    return dict(selections=summaries,pairs=tests,patterns=[384,128])


def combinations(roles):
    # The three lists of positions are disjoint. Use convolution over
    # the number of complete families and total number selected. No
    # assumption of independent witnesses or equiprobable selections.
    parts=[]
    for size,paths in [(12,[4095]),(19,[2047,7|(255<<11)]),(17,roles["minimal"])]:
        freq=Counter()
        for mask in range(1<<size):
            ok=any(mask&x==x for x in paths)
            freq[(int(ok),mask.bit_count())]+=1
        parts.append(freq)
    pool=Counter({(0,0):1})
    for freq in parts:
        out=Counter()
        for (n,k),a in pool.items():
            for (m,j),b in freq.items():
                out[(n+m,k+j)]+=a*b
        pool=out
    totals=[sum(pool[n,k] for k in range(49)) for n in range(4)]
    least=[min(k for (n,k),m in pool.items() if n>=r and m) for r in range(1,4)]
    ensure(least==[7,18,30] and sum(totals)==2**48,(least,totals))
    ensure(totals[0]==(2**31-2616833)*(2**17-1823) and totals[3]==511*1823,totals)
    ensure(all(sum(pool[k,n] for k in range(4))==comb(48,n) for n in range(49)),pool)
    ends=[]
    for x in range(1<<10):
        # Deliberately evaluate the steps, not the two subset constants.
        answer=True
        for i in [0,1]: answer &= bool(x&(1<<i))
        file=True
        for i in range(2,10): file &= bool(x&(1<<i))
        if answer or file: ends.append(x)
    minimal=[x for x in ends if not any(y!=x and (x&y)==y for y in ends)]
    ensure(minimal==[3,1020] and len(ends)==259,minimal)
    return dict(classes=totals,forced=sum(totals[1:]),minimum=least,
        sizes=[[pool[n,k] for k in range(49)] for n in range(4)],
        authorities=dict(ends=len(ends),dual=2**32-len(ends),lengths=[22+x.bit_count() for x in minimal]))

def choice_check():
    # Four slots. Enumerate every assertion pattern, every set of
    # permitted alternatives, and every slot. Generate all improving
    # alternatives directly for each truth valuation first.
    checks=0
    holds=0
    for p in range(16):
        masks=[]
        for t in range(16):
            mask=0
            for r in range(16):
                no_loss=(p&t&~r)==0
                no_new=(r&~t&~p)==0
                strict=(p&~t&~r)!=0
                if no_loss and no_new and strict: mask|=1<<r
            masks.append(mask)
        for i in range(4):
            bit=1<<i
            failures=[m for t,m in enumerate(masks) if p&bit and not (t&bit)]
            for options in range(1<<16):
                got=all(options&m for m in failures)
                predicted=not (p&bit) or bool(options&(1<<(p&~bit)))
                ensure(got==predicted,(p,i,options))
                checks+=1
                holds+=got
    ensure(checks==4194304 and holds==3145728,(checks,holds))
    # Test the two possible partitions of two situations, separately
    # for two claims. Withdrawal is by observation AND topic.
    cells=0
    for sharp,p,t in product((0,1),range(16),range(16)):
        groups=[1,2,4,8] if sharp else [5,10]
        edits=[p&~g for g in groups]
        valid=not any((p&t&~r)==0 and (p&~t&~r) for r in edits)
        predicted=all(not (p&g) or (p&g&t) for g in groups)
        ensure(valid==predicted,(sharp,p,t))
        cells+=1
    return dict(queries=checks,guarantees=holds,cells=cells)

def trials():
    # Project two independent inequalities by enumerating the latent
    # inclinations, without substituting the final threshold formula.
    tested=0
    bins=Counter()
    for risk,gain,cap,error in product(range(9),range(7),range(6),range(6)):
        states=set()
        for believes,actually in product((False,True),repeat=2):
            feasible=any(baseline+prior<=0 and risk<=baseline+gain+force
                   and (force==0 or believes) and (actually or force<=error)
                   for baseline in range(-12,3) for prior in range(6) for force in range(cap+1))
            claim=risk<=gain+cap and (risk<=gain or believes) and (risk<=gain+error or actually)
            ensure(feasible==claim,(risk,gain,cap,error,believes,actually))
            if feasible: states.add((believes,actually))
            tested+=1
        bins[len(states)]+=1
    ensure(tested==9072 and set(bins)=={0,1,2,4},bins)
    return dict(cases=tested,spectrum=dict(sorted(bins.items())))

def hope():
    # The samples repeat their final state. Testing the onset plus one
    # later time suffices *only* for these step functions. The universal
    # theorem for arbitrary histories is checked separately in Lean.
    costs=([2,3,5,6],[2,3,5,6,7],[1,2,3,4,5,6,7,11,12],
           [1,2,3,4,5,6,7,8,10,11,12],list(range(1,13)))
    counts=[0]*5
    profile=Counter()
    for mask in range(4096):
        k=lambda j:bool(mask & (1 << (j-1)))
        source=(0,0 if k(1) else 1,0 if k(2) else 2)
        def purpose(e): return e==0 and k(3) and k(5)
        def deposit(e): return k(6) and e==source[2]
        def done(e,t): return k(7) and purpose(e) and deposit(e) and t==day
        def dying(t): return not k(8) or t<day
        def face(p,t): return k(12) and p==1 and k(4) and done(source[p],t)
        for lag in (0,4):
            day=lag+1 if k(8) and k(10) else 0
            times=range(0,lag+3)
            pairs=[(e,t) for e in range(3) for t in times if done(e,t)]
            at=[t for t in times if k(11) and face(1,t)]
            actual=[purpose(0) and deposit(0),any(e==0 for e,t in pairs),bool(at),any(t>0 for t in at),
                    any(t>0 and all(k(9) and not dying(u) for u in times if t<=u) for t in at)]
            rules=[source[0]==source[1],source[0]==source[2],k(3),k(4),
                not k(3) or purpose(0),deposit(source[2]),
                all(not(purpose(e) and deposit(e)) or any(a==e for a,t in pairs) for e in range(3)),
                all(not dying(u) for e,t in pairs for u in times if t<=u),
                all(k(9) for _ in pairs),dying(0),all(k(11) for _ in pairs),
                all(any(d>=t and face(1,d) for d in times) for e,t in pairs if e==source[1] and k(4))]
            ensure(all(not k(i) or r for i,r in enumerate(rules,1)),(mask,rules))
            ensure(actual==[all(k(j) for j in seq) for seq in costs],(mask,actual))
        for i,b in enumerate(actual):
            counts[i]+=int(b)
        profile[sum(actual)]+=1
    ensure(counts==[256,128,8,2,1],counts)
    ensure(sorted(profile.items())==list(enumerate([3840,128,120,6,1,1])),profile)
    return dict(selections=4096,histories=8192,inputs=costs,counts=counts,achieved=[profile[j] for j in range(6)])

def run():
    dated,royal=offices()
    roles=role_paths()
    return dict(hope=hope(),paired=combinations(roles),choice=choice_check(),trial=trials(),screen=coverage82(),
                jordan=roles,groups=grouped_counts(),conditional=finite_columns(),rooted=coverage83(),
                replies=dialogues(),variants=fourteen(),monarchy=monarchy(),moves=steps(),four=four_tests(),combined=combined(),
                challenge=challenge(),titles=titles(),meeting=meeting(),patterns=patterns(),offices=royal,evidence=evidence(dated),unity=unity(),senses=senses(),
                readings=reports(),calendar=calendars(),free_patterns=sum(comb(22,j) for j in range(23)))

if __name__=="__main__":
    print(run())
