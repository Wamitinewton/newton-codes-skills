/* ============================================================
   Carousel engine — runs in the page at render time.
   - Auto-appends the photo OUTRO slide (unless <body data-no-outro>)
   - Auto-injects the footer (progress bar + NN / TT) on every slide
   - Shows the slide named by ?s=N  (defaults to 1)
   Authors only write the content <section class="slide" data-n="N">
   ... </section> blocks. Footers and the outro are added here so
   numbering and the progress bar can never drift out of sync.
   ============================================================ */
(function () {
  var body = document.body;
  var handle = body.dataset.handle || 'newton_codes';
  var pad = function (n) { return String(n).padStart(2, '0'); };

  // 1. append the outro unless disabled
  if (!('noOutro' in body.dataset)) {
    var authored = document.querySelectorAll('.slide').length;
    var title = body.dataset.outro || 'Found this useful?';
    var photo = body.dataset.photo || '';
    var s = document.createElement('section');
    s.className = 'slide outro';
    s.dataset.n = authored + 1;
    s.innerHTML =
      '<div class="frame"><main>' +
        '<div class="portrait"><img src="' + photo + '" alt="' + handle + '"></div>' +
        '<div class="outro-h">' + title + '</div>' +
        '<div class="handle">@' + handle + '</div>' +
        '<div class="outro-cta">' +
          '<span class="oc"><b>Follow</b> for more</span>' +
          '<span class="oc"><b>Repost</b> to help another dev</span>' +
          '<span class="oc"><b>Save</b> it for later</span>' +
        '</div>' +
      '</main></div>';
    var firstScript = document.querySelector('script');
    body.insertBefore(s, firstScript);
  }

  // 2. inject footers now that the full slide set is known
  var slides = Array.prototype.slice.call(document.querySelectorAll('.slide'));
  var total = slides.length;
  slides.forEach(function (slide) {
    var n = parseInt(slide.dataset.n, 10);
    var frame = slide.querySelector('.frame');
    if (!frame || frame.querySelector('footer')) return;
    var f = document.createElement('footer');
    f.innerHTML =
      '<div class="bar"><i style="width:' + (n / total * 100).toFixed(1) + '%"></i></div>' +
      '<div class="foot-row">' +
        '<span class="sig">&lt;/&gt; <b>' + handle + '</b></span>' +
        '<span class="pageno">' + pad(n) + ' / ' + pad(total) + '</span>' +
      '</div>';
    frame.appendChild(f);
  });

  // 3. show only the requested slide
  var sel = new URLSearchParams(location.search).get('s') || '1';
  slides.forEach(function (slide) {
    slide.style.display = (String(slide.dataset.n) === sel) ? 'block' : 'none';
  });

  // expose the count so the renderer can read it back
  window.__slideCount = total;
})();
