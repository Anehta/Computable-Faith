"""Static, local-only reading and omission experiments. No network calls."""
import json
from html import escape as e
from records import H,PDF,code

def workbench(g,inputs,targets,cross,verses):
    book=[dict(id=v["编号"],title=v["类别"],text=v["中文前提"],notes=v["备注"],source=v["经文线索"],
               prop=v["形式表达或定义"],ref=v["Lean 定位"],ordinal=int(v["定本内序"])) for v in inputs]
    qs=[dict(id=v["题号"],title=v["主题"],text=v["中文短释"],note=v["详细说明"],
            source=v["可由哪些结论推回"],ref=v["Lean目标"],needs=[code(i) for i in g.get("need"+v["题号"],[])])
        for v in targets]
    vrefs={}
    for x in verses:
        vrefs.setdefault(x['前提编号'],[]).append([x['经文键'].replace("_"," "),x['本地经文']])
    routes={k:[code(z) for z in g[k]] for k in ("simeon","signs","unique")}
    data=dict(routes=routes,book=book,qs=qs,vs=vrefs,meet=[code(i) for i in g['same']])
    return """<style>"""+(H/"reader.css").read_text(encoding="utf-8")+"""</style>
    <header class="screen bar">
      <nav aria-label="阅读和核对">
        <a href="#p1" class="brand">道与证明 <small>144</small></a>
        <a href="#p1" data-key="read">阅读</a>
        <a href="#title" data-key="title">查称号</a>
        <a href="#test" data-key="test">删项试验</a>
        <a href="#inputs" data-key="inputs">查公理</a>
        <a href="#answers" data-key="answers">查结论</a>
        <a class="pdf" href="../output/pdf/"""+e(PDF.name)+"""">打开 PDF ↗</a>
      </nav>
    </header>
    <section class="screen tool" id="identity" hidden>
      <div class="kicker">公理定本　/　身份与唯一性</div>
      <h1>不用西面的见证，能认出基督吗？</h1>
      <p>先看只用职分与记号的 20 条。再加 B02、B03，观察第二问如何改变。也可以撤掉 H03，看看还能凭什么作出认定。</p>
      <div id="presets">
        <button type="button" data-route="signs">职分与记号　20 条</button>
        <button type="button" data-route="unique">另加王位限制　22 条</button>
        <button type="button" data-route="simeon">西面见证　16 条</button>
        <button type="button" data-route="both">合看两条路线</button>
      </div>
      <div class="idgrid">
        <div class="selections" id="people"></div>
        <div class="rightbox" id="answersPanel">
          <div id="verdict" aria-live="polite"></div>
          <div class="caution"><b>怎样读“不能推出”？</b>
            <p>存在一种符合当前选择的解释，让这个结论落空。若没有勾选 H03，西面路线仍可独自成立。若放下西面见证，又删去 H03，就缺少从职分和记号到基督称号的依据。</p>
            <p>H03 需要独立的解释理由。机器检验推导，不能替人确立判据的可信性。</p>
            <p class="micro">只检查与称号相关的 24 条，A0 计入。其余条目补不齐缺失的环节。支持清单来自 Paths.positive 和 Paths.unique。<a href="#p3">读第 3 页</a></p>
          </div>
        </div>
      </div>
    </section>
    <section class="screen tool" id="trial" hidden>
      <div class="toolintro">
        <div><div class="kicker">公理定本　/　逐条核对</div>
        <h1>少接受一条，哪些结论还在？</h1>
        <p>固定原 122 条。在新增的 22 条中任选，检验第 45 至 52 题。试验只影响此页显示，公理定本仍为 144 条。</p></div>
      </div>
      <div class="compactStatus"><span id="progress"></span><button type="button" id="readResult">查看结果 ↓</button></div>\n      <div class="desk">
        <div class="control">
          <div class="pair"><h2>新增前提</h2><span><button type="button" id="clear">只留原表</button><button type="button" id="reset">全部恢复</button></span></div>
          <div id="controls"></div>
          <p class="micro">勾选表示这次推理采用该条。点击编号可查看原意、公式与经文。去掉一条只表示暂不采用它。</p>
        </div>
        <div class="responses">
          <div class="score" aria-live="polite" aria-atomic="true">
            <div><span><b id="num">144</b> / 144</span><small>试用的前提数</small></div>
            <div><span><b id="score">49</b> / 49</span><small>仍有保证的结论</small></div>
            <div><span><b id="extra">8</b> / 8</span><small>仍有保证的新增项</small></div>
          </div>
          <div class="info" id="same"></div>
          <div id="chips"></div>
          <p class="micro">原 41 项始终保留。“缺少”表示至少有一个符合当前选择的反例，并不表示结论一定为假。判定依据见 <a href="#p7">定本第 7 页</a> 与 Lean 定理 Detail.precise。页面读取已验证的依赖清单。</p>
        </div>
      </div>
    </section>
    <section class="screen tool" id="catalog" hidden>
      <div class="kicker">公理定本　/　逐条查阅</div>
      <h1 id="catTitle"></h1>
      <div class="filters"><label for="query" class="vh">查找编号或文字</label><input id="query" type="search" placeholder="输入编号、经文或关键词" autocomplete="off"><select id="range" aria-label="范围"></select><span id="numItems" aria-live="polite"></span></div>
      <div class="pagesplit"><div id="menu" aria-label="查询结果"></div><div id="entry"></div></div>
    </section>
    <script type="application/json" id="values">"""+json.dumps(data,ensure_ascii=False,separators=(',',':')).replace('<', r'\u003c')+"""</script>
    <script>"""+(H/"reader.js").read_text(encoding='utf-8')+"""</script>"""
