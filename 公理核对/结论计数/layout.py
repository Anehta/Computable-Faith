"""Article and table layout for the Chinese output audit."""
import sys
from pathlib import Path
from html import escape
from audit import H, P, R
sys.path.insert(0,str(P))
from pages import tab,h,p,cite,note,lead,step
from inventory import answers
TITLE="122 项前提推出了多少条结论？"
PDF=R/"output/pdf/122项前提推出了多少结论.pdf"
HTML=H/"结论计数.html"
CSV=H/"逐项核对.csv"

def rows(groups,names):
    titles=[v.split('|') for v in (H/"目标短释.txt").read_text(encoding="utf-8").splitlines()]
    assert len(titles)==len(names)==44
    links={5:"06 与 13",9:"04、08 与 13",39:"前提 F09",42:"19 的末项",43:"14、40 与 41",44:"前提 113"}
    for i,(label,summary) in enumerate(titles,1):
        status="保留" if i in groups["small"] else "可推回" if i in groups["goals"] else "前提" if i in groups["direct"] else "重复"
        full=answers[i-1] if i<=31 else summary
        yield [f'{i:02}',label,summary,status,"是" if i in groups["goals"] else "否",
               "是" if i in groups["small"] else "否",links.get(i,""),names[i],full]

def page(n,tag,title,body):
    return (f'<article id="q{n}" class="sheet"><div class="running"><a href="#q1">道与证明　 /　结论计数</a>'
        f'<span>{tag}</span></div><div class="content"><h2>{title}</h2>'+body+
        f'</div><div class="folio"><span>形式化圣经证明　 ·　 第五册补篇</span><span>Lean 4.14.0　 /　 2026.12.29</span>'
        f'<strong>0{n} / 04</strong></div></article>')

def doc(table):
    text=[]
    text.append(page(1,"研究进度　 /　 计数结果",TITLE,
        '<div class="hero"><div class="number">41 <span>项</span></div>'
        +p('<b>按这套题目的分法，122 项前提可以推出 41 项有条件的结论。</b>'
            '把推导出来的结论单独列成一张表，最少保留其中 38 项，就能把另外 3 项推回来。')+'</div>'+
        h("先看我们到底问了什么")+
        p("保留原来的 31 道题，每题算一项。把增补问题按内容分开，又得到 13 项。Lean 核对了这 44 项与前册总目标的等价性。扣掉两条照用的前提和一条已经出现过的结论，留下 41 项。")+
        tab(["目标组别","原列","计入","这一组回答什么"],[22,10,10,58],[
          ["原来 31 题","31","31","从共同根据、三位一体、受难和复活，到教会与新创造。"],
          ["基督的身份","2","2","耶稣是否是唯一的基督，西面生前是否见过他。"],
          ["职分与权柄","5","5","传讲、祭司、君王三项职分，以及主称和权柄。"],
          ["再来与亲见","5","3","计入今天以后、首次满足亲见条件、最终中保唯一。"],
          ["有人蒙接纳","1","0","前提 113 已经直接要求至少有一人蒙接纳。"],
          ["合计","44","41","第 2、3 页逐项列出。第 4 页解释哪些结论能互相推出。"]],"overview")+
        h("为什么 121 项也能推出这 41 项？")+
        p("第 31 题承诺，凡蒙接纳的人都将同住、长存、无泪无死。假如无人蒙接纳，这句话仍然成立。第 31 题还说有人会长存，却没有说这人蒙了接纳。")+
        note('<b>少一项的差别</b>　删去前提 113，余下 121 项已够，且在这套候选表里不能更少。若还要保证至少有一位蒙接纳者实际享有这份应许，连同 41 项一起证明，最少需要 122 项。')+
        h("为什么不说一共只有 41 条定理？")+
        p("第 21 题说耶稣从升天日起天天在位。升天后第 1 天、第 2 天、任意第 n 天，都能单独写出一个结论。这样的实例有无限多个，这里只计为一道题。")+
        cite('这次重放核对了 12 个模块中的 232 个定理声明，其中还包括辅助引理、反例和计数证明。一题可含多个判断，换一种分题方法，计数也会变。')))
    for n,a,b,title,intro,foot in [
      (2,1,22,"从共同根据到持续掌权",
       "“保留”表示列入可恢复全部 41 项的 38 项。“可推回”也计入 41 项，但只利用其他结论就能证明。每行是原题的短释，范围限于模型所讨论的对象。",
       '第 08 项用“只有这三个位格”和“共有同一本体”表达三位一体。前提 21 已限制位格数。第 17 项也要用见证和生命判据。'),
      (3,23,44,"从圣灵与教会到再来",
       "原来的 31 道题到第 31 项为止。第 39、44 项直接复述了前提。第 42 项已是第 19 项的一部分。这三项不再计数。",
       '第 32 项借助关于王位和西面的前提。B04 已经保证西面若离世，生前便见过某一位基督。第 41 项也要用 F07 对亲身相见的保证。')]:
        part=table[a-1:b]
        code={"保留":"keep","可推回":"again","前提":"skip","重复":"skip"}
        text.append(page(n,f'逐项核对　 /　 {a:02d} 至 {b:02d}',title,
           lead(intro)+tab(["序号","主题","用日常话说","处理"],[8,15,66,11],
             [[i,escape(j),escape(v),st] for i,j,v,st,*_ in part],"topics",
             [code[r[3]] for r in part])+note(foot,True)))
    text.append(page(4,"推导与反例　 /　 核对方法","少了哪三项，为什么还能推回来？",
      lead("这一步把 122 项前提暂时放在一边。假设手里只有第 2、3 页标为“保留”的 38 项结论，在符合它们的每个模型里，下面这三项也都成立。")+
      step("05","第 06、13 项推出耶稣与道的关系",
        "第 13 项说耶稣就是道，并且受生。第 06 项说受生者只有一位。所以凡是受生者，都与耶稣是同一位。")+
      step("09","第 04、08、13 项推出受生与受造的区别",
        "第 04 项把根源与一切受造物区分开。第 08 项说耶稣的本体就是这一根源，第 13 项说他受生。因此他受生，而他的本体没有受造。")+
      step("43","第 14、40、41 项推出最终中保的唯一性",
        "第 14 项说普遍中保只有耶稣。第 40、41 项把合乎生命条件的亲见放在今天以后，并且指向耶稣。于是至少有一位符合两项要求，也不可能有第二位。")+
      h("再少一项会怎样？")+
      p("对其余 38 项中的每一项，Lean 都检查了一个反例。在这个例子里，另外 43 项全部成立，唯独所挑的那一项不成立。所以，只从这张清单里选结论，保留 37 项一定不够。")+
      h("一个时间条件为什么还得用？")+
      p("即使不把“升天不晚于今天”当成新结论，推导第 20 项审判仍需要时间顺序。在 142 项候选中，若既不选 F09，也不选前提 78，就能让再来日在第 9 天、升天在第 10 天。第 9 天王位空着，其余条件都成立，审判却可以不发生。数字仅用于构造反例。")+
      note("<b>只给存在会怎样？</b>　有一个非空模型，44 项全部不成立。它说明单凭存在不能推出这些目标。另有模型满足全部 122 项前提和所有目标。这两次检验都不裁定现实中的历史事实。")+
      h("为什么要做形式化证明？")+
      p("说一项结论“由这些前提推出”，意思是无论怎样设想一个世界，只要前提全都成立，那项结论就必须成立。Lean 帮我们检查这一步。至于前提本身是否可信，还要逐条考察见证和解释。")+
      cite("Lean 4 核对位置　Consequences.lean 拆分目标　·　Separation.lean 构造反例　·　Tally.lean 证明最少项数　·　Price.lean 核对 121 与 122　·　Bare.lean 检验仅给存在的情形")))
    css=(P/'style.css').read_text(encoding="utf-8-sig").split('#app{')[0]
    css+="""
    #document{display:block}
    .sheet .overview {margin-top:3.2mm;font-size:10.35pt}
    .overview td:nth-child(2), .overview td:nth-child(3), .overview th:nth-child(2), .overview th:nth-child(3){text-align:center;font-weight:700}
    .sheet .overview td:first-child{font:600 10.3pt var(--sans)}
    .sheet .overview tr:last-child td {background:#e6eeea;color:var(--ink);font-weight:700}
    .sheet .overview td{line-height:1.55;padding-block:1.8mm}
    .sheet .hero .number{font-size:52pt}
    .sheet .hero p{font-size:11.2pt;line-height:1.85}
    .sheet .topics{font-size:10.05pt}
    .sheet .topics td{line-height:1.55;padding:1.03mm 1.2mm}
    .sheet .topics td:first-child,.sheet .topics th:first-child,.sheet .topics td:last-child,.sheet .topics th:last-child{text-align:center}
    .sheet .topics td:first-child{font-size:10.65pt}
    .sheet .topics td:nth-child(2){color:#224747;font-weight:600;font-size:9.85pt}
    .sheet .topics td:last-child{font-size:9.3pt;color:#47605d}
    .sheet .topics tr.again td:last-child{color:#8e4225;font-weight:700}
    .sheet .topics tr.skip td{background:#fbf0e2;color:#774024}
    .sheet .topics tr.skip td:last-child{font-weight:700}
    .sheet .topics+.note {font-size:10.1pt;margin-top:4mm;padding:3mm 4mm}
    .sheet .proof .digit{font-size:14.8pt}
    @media print{html,body{background:white;-webkit-print-color-adjust:exact;print-color-adjust:exact} .sheet{margin:0;box-shadow:none}}
    """
    return ('<!doctype html><html lang="zh-CN"><head><meta charset="utf-8"><title>'+TITLE+'</title><style>'+css+
            '</style></head><body class="reading"><main id="document">'+''.join(text)+'</main></body></html>')
