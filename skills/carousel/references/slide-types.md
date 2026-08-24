# Carousel slide types

Each slide is `<section class="slide [modifier]" data-n="N"><div class="frame"><main> … </main></div></section>`.
Never add `<footer>` — it's injected. The outro is auto-appended as slide N+1.

## cover
```html
<section class="slide cover" data-n="1"><div class="frame"><main>
  <div class="eyebrow">Eyebrow label</div>
  <h1><span class="lead">Blue lead</span><br>rest of the title</h1>
  <div class="sub"><span class="arrow">&rarr;</span> subtitle line</div>
</main></div></section>
```

## statement / framing
```html
<div class="eyebrow">The idea</div>
<div class="big">A bold claim.<br>With one <em>blue</em> word.</div>
<div class="para">Supporting sentence with <strong>emphasis</strong>.</div>
```

## feature (DELETE / USE + editor window)
```html
<div class="feat-head"><span class="fnum">01</span><span class="fname">RestClient</span></div>
<div class="swap">
  <div class="row del"><span class="lbl">DELETE</span><span class="txt"><s>old thing</s> to remove</span></div>
  <div class="row use"><span class="lbl">USE</span><span class="txt"><b>new thing</b> instead</span></div>
</div>
<div class="code-window">
  <div class="win-bar"><span class="dot g"></span><span class="dot"></span><span class="dot"></span><span class="win-file">File.java</span></div>
  <pre class="code"><span class="a">@Annotation</span> <span class="k">interface</span> <span class="s">"string"</span> <span class="c">// comment</span></pre>
</div>
```
Syntax classes: `a` annotation (green) · `k` keyword/type (blue) · `s` string/value (gold) · `c` comment (muted).
Keep code ≤ ~5 lines and ≤ ~34 chars wide so it never clips.

## list / recap (old → new)
```html
<div class="eyebrow">The list</div>
<div class="recap-list">
  <div class="rrow"><span class="rold">old</span><span class="rarrow">&rarr;</span><span class="rnew">new</span></div>
  <!-- up to ~7 rows fit comfortably -->
</div>
```

## flow / topology diagram
Boxes and arrows for architecture, message paths, pipelines.
`.node.bad` = blue (the failure path) · `.node.ok` = green (the safe landing) · plain = neutral.

```html
<!-- horizontal chain -->
<div class="flow">
  <div class="node"><span class="nlab">orders.q</span><span class="nsub">queue</span></div>
  <span class="arr">&rarr;</span>
  <div class="node bad"><span class="nlab">Consumer</span><span class="nsub">throws</span></div>
</div>

<!-- redelivery loop: blue U-turn arrow, sits directly under a .flow -->
<div class="loopback"><span class="lb">nack &rarr; requeue &rarr; redeliver &rarr; throw</span></div>

<!-- vertical chain with labelled arrows; .hot turns an arrow blue -->
<div class="flow vert">
  <div class="node"><span class="nlab">orders.q</span><span class="nsub">main queue</span></div>
  <div class="varr hot"><span class="vl">consumer throws · <b>requeue = false</b></span></div>
  <div class="node ok"><span class="nlab">orders.dlx</span><span class="nsub">dead letter exchange</span></div>
</div>

<!-- fan-in: several causes, one target -->
<div class="flow fan">
  <div class="fan-in">
    <div class="node bad"><span class="nlab">reject / nack</span><span class="nsub">requeue = false</span></div>
    <div class="node bad"><span class="nlab">message TTL</span><span class="nsub">x-message-ttl</span></div>
  </div>
  <span class="arr">&rarr;</span>
  <div class="node ok"><span class="nlab">DLX</span><span class="nsub">dead letter exchange</span></div>
</div>
```
Keep `.nlab` short (it's mono 34px). Max ~4 nodes horizontally, ~3 in a vertical chain.

## cta
```html
<section class="slide cta" data-n="11"><div class="frame"><main>
  <div class="eyebrow">Your turn</div>
  <div class="big">A closing <em>line</em>.</div>
  <div class="q">A question to prompt comments?</div>
</main></div></section>
```

## tech icons
Monochrome logos, recoloured via CSS mask. Recolour: `.blue` `.green` `.muted` `.white`.
```html
<!-- inline in text -->
Built with <i class="ticon i-spring green"></i> Spring Boot

<!-- a row (e.g. a stack showcase) -->
<div class="icon-row">
  <i class="ticon i-docker"></i><i class="ticon i-kubernetes"></i><i class="ticon i-apachekafka"></i>
</div>

<!-- a labelled grid -->
<div class="icon-grid">
  <div class="icon-cell"><i class="ticon i-redis"></i><span class="lab">Redis</span></div>
  <div class="icon-cell"><i class="ticon i-postgresql"></i><span class="lab">Postgres</span></div>
</div>

<!-- an icon + label chip -->
<div class="icon-chip"><i class="ticon i-rabbitmq"></i><span class="lab">RabbitMQ</span></div>

<!-- oversized accent -->
<i class="ticon i-springboot green icon-lg"></i>
```
Class names are `i-<slug>` where `<slug>` is the filename in `assets/tech_icons/`.
Add a new logo: `curl -s "https://cdn.jsdelivr.net/npm/simple-icons@latest/icons/<slug>.svg" > assets/tech_icons/<slug>.svg && scripts/gen-icons.sh`.

## outro (automatic)
Appended by `engine.js` as slide N+1 from the `<body>` attributes:
`data-photo` (circular, blue→green ring), `data-outro` headline, `data-handle`.
Add `data-no-outro` to the body to suppress it.
