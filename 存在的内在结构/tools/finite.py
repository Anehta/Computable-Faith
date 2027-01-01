"""Independent finite checks using bit masks, transition tables and reachable cycles.
These checks are diagnostics. Only the Lean proofs address arbitrary sizes."""
from collections import Counter,defaultdict
from itertools import permutations,product
import json


def require(condition, data):
    if not condition:
        raise RuntimeError(str(data))


def worlds(max_n=4):
    cnt=Counter()
    for n in range(1,max_n+1):
        full=(1<<n)-1
        bits=[1<<i for i in range(n)]
        for code in range(1,1<<full):
            ws=[j+1 for j in range(full) if code>>j&1]
            inevitable=[p for p in range(1,full+1) if all(w&p for w in ws)]
            allprops=full
            for p in inevitable: allprops &= p
            sole=sum(b for b in bits if b in ws)
            require(allprops==sole,("bearer",ws))
            together=all(all(w & p & q for w in ws) for p in inevitable for q in inevitable)
            everything=all(w & sole for w in ws)
            require(together==everything,("finite",ws))
            needs=[]
            for b in bits:
                a=full
                for w in ws:
                    if w&b:a &= w
                needs.append(a)
            shared=all(i&j for i in needs for j in needs)
            everywhere=full
            for w in ws:everywhere &= w
            require(shared==bool(everywhere),("ground",ws))
            require((everywhere & sole).bit_count()<=1,("unique",ws))
            cnt['families']+=1
            cnt['with_bearer']+=bool(sole)
            cnt['fixed']+=bool(sole & everywhere)
            cnt['closed']+=everything
            cnt['with_common_ground']+=shared
    return dict(max_size=max_n,**cnt)


def tables(max_n=4):
    hits={}
    counts={}
    relations={}
    for n in range(1,max_n+1):
        points=range(n)
        pairs=[(a,b) for a in points for b in points if a<=b]
        pos={p:i for i,p in enumerate(pairs)}
        tests=[]
        for perm in permutations(points):
            if list(perm)==list(points):continue
            for i,(a,b) in enumerate(pairs):
                j=pos[tuple(sorted((perm[a],perm[b])))]
                tests.append((i,j,perm))
        good=total=0
        for table in product(points,repeat=len(pairs)):
            total+=1
            for i,j,p in tests:
                if table[j]!=p[table[i]]:break
            else:
                good+=1
        counts[str(n)]=total
        hits[str(n)]=good
        require(good==int(n in (1,3)),("op",n,good))
        swaps=[(a*n+b,p[a]*n+p[b]) for p in permutations(points) for a in points for b in points
               if a!=p[a] or b!=p[b]]
        found=0
        for r in range(1<<(n*n)):
            if all((r>>i&1)==(r>>j&1) for i,j in swaps):found+=1
        require(found==(2 if n==1 else 4),("binary",n))
        relations[str(n)]=found
    return dict(tested=counts,total=sum(counts.values()),legal=hits,relations=relations)


def merges():
    # Relabelling invariance leaves only choices on the two orbits of pairs.
    # Test all those choices across sizes 1, 2, 3 along every surjection.
    maps=[(i,j,f) for i in range(1,4) for j in range(1,4) for f in product(range(j),repeat=i)
          if len(set(f))==j]
    def listed(r,x,y):return bool(r>>(x!=y)&1)
    answers=[]
    for family in product(range(2),range(4),range(4)):
        if all(listed(family[j-1],f[x],b)==any(f[y]==b and listed(family[i-1],x,y)
            for y in range(i)) for i,j,f in maps for x in range(i) for b in range(j)):
            answers.append(list(family))
    require(answers==[[0,0,0],[1,1,1],[1,3,3]],answers)
    return dict(sizes=[1,2,3],surjections=len(maps),families=32,legal=answers)


def orbit(f,x):
    seq=[]
    while x not in seq:
        seq.append(x)
        x=f[x]
    return seq,seq.index(x)


def expanded(seq,start,count):
    return (seq+seq[start:]*(count//(len(seq)-start)+1))[:count]


def clocks(max_n=5):
    stats=Counter()
    smallest={}
    forks=Counter()
    for n in range(1,max_n+1):
        for f in product(range(n),repeat=n):
            stats["laws"]+=1
            obs=[]
            for x in range(n):
                states,loop=orbit(f,x)
                distinct=len(states)
                run=expanded(states,loop,4*n+4)
                stats["starts"]+=1
                possible=set()
                examples=[]
                forced=True
                for mask in range(1<<n):
                    stats["readings"]+=1
                    # Use the first full cycle, plus enough of the loop to see
                    # whether the FIRST positive run after the gap ever ends.
                    if not(mask>>x&1) or mask>>f[x]&1:
                        examples.append(None)
                        continue
                    stats["losses"]+=1
                    alive=[mask>>z&1 for z in run]
                    t=next((i for i in range(2,2*n+2) if alive[i]),None)
                    if t is None:
                        forced=False
                        examples.append((None,0))
                        continue
                    k=t-1
                    end=next((i for i in range(t+1,t+n+1) if not alive[i]),None)
                    if end is None:
                        require(not any(not(mask>>z&1) for z in states[loop:]),("tail",f,x,mask))
                        possible.add(k)
                        stats["lasting"]+=1
                        require(k+2<=distinct and len(set(f))<n,("minimum",f,x,k,mask))
                        smallest[str(k)]=min(smallest.get(str(k),n),distinct)
                        examples.append((k,None))
                    else:
                        m=end-t
                        require(k+m<=distinct,("window",f,x,mask,k,m))
                        examples.append((k,m))
                require(possible==set(range(1,loop)),("criterion",f,x,possible,loop))
                require(forced==(loop==0),("weak",f,x,forced))
                obs.append((set(states),examples))
            for xs,A in obs:
                for ys,B in obs:
                    joint=len(xs|ys)
                    for a,b in zip(A,B):
                        if not a or not b or a[1]!=None:continue
                        k=a[0]
                        if b[0]==k and b[1] is None:continue
                        if b[0] is None or b[0]>=k:
                            require(k+4<=joint,("zero",f,k))
                            forks["before_return"]+=1
                        if b[0]==k:
                            require(2*k+b[1]+2<=joint,("after_return",f,k,b))
                            forks["after_return"]+=1
    require(smallest=={str(k):k+2 for k in range(1,max_n-1)},smallest)
    return dict(max_size=max_n,**stats,smallest=smallest,forks=dict(forks))


def constructions(limit=30):
    total=0
    for k,m in product(range(1,limit+1),repeat=2):
        d=k+m
        n=d+k+2
        line=list(range(1,n))+[n-1]
        light=lambda z: int((z if z<d else z-d) in (0,) or (z if z<d else z-d)>k)
        left=[light(z) for z in expanded(*orbit(line,0),2*n)]
        right=[light(z) for z in expanded(*orbit(line,d),2*n)]
        wheel=list(range(1,d))+[0]
        spin=[int(z==0 or z>k) for z in expanded(*orbit(wheel,0),2*n)]
        require(left[:d+1]==right[:d+1]==spin[:d+1]==[1]+[0]*k+[1]*m,(k,m))
        require(left[d+1]==spin[d+1]==0 and all(right[d+1:]),("edge",k,m))
        total+=1
    return dict(max_k=limit,max_m=limit,positive_pairs=total)


def run():
    return dict(worlds=worlds(),tables=tables(),merges=merges(),clocks=clocks(),constructions=constructions())


if __name__=="__main__":print(json.dumps(run(),indent=2))
