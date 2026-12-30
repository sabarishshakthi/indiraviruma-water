(() => {
  const $ = (s, c = document) => c.querySelector(s), $$ = (s, c = document) => [...c.querySelectorAll(s)];
  const still = matchMedia('(prefers-reduced-motion: reduce)').matches;

  if (location.protocol === 'file:') $$('a[href]').forEach(a => {
    const h = a.getAttribute('href');
    if (!/^(https?|tel|mailto):/.test(h) && /\/(#.*)?$/.test(h)) a.setAttribute('href', h.replace(/\/(#.*)?$/, '/index.html$1'));
  });

  // logo intro: tap to skip
  const intro = $('#intro');
  if (intro) {
    intro.addEventListener('click', () => intro.classList.add('gone'));
    intro.addEventListener('animationend', e => e.animationName === 'lift' && intro.classList.add('gone'));
  }

  const head = $('header'), burger = $('.burger'), bar = $('.progress');
  const menu = open => {
    head.classList.toggle('open', open);
    burger.setAttribute('aria-expanded', open);
    document.body.style.overflow = open ? 'hidden' : '';
  };
  burger.addEventListener('click', () => menu(!head.classList.contains('open')));
  $$('nav a').forEach(a => a.addEventListener('click', () => menu(false)));
  const onScroll = () => {
    head.classList.toggle('stuck', scrollY > 30);
    bar.style.transform = `scaleX(${scrollY / Math.max(1, document.documentElement.scrollHeight - innerHeight)})`;
  };
  addEventListener('scroll', onScroll, { passive: true }); onScroll();

  // hero photo cards shuffle
  const cards = $$('.stack figure');
  if (cards.length && !still) setInterval(() => cards.forEach(c => c.dataset.pos = (+c.dataset.pos + cards.length - 1) % cards.length), 2800);

  const count = el => {
    const end = +el.dataset.count, t0 = performance.now();
    const step = t => {
      const p = Math.min(1, (t - t0) / 1600), v = Math.round(end * (1 - Math.pow(1 - p, 3)));
      el.textContent = (el.dataset.plain !== undefined ? v : v.toLocaleString('en-IN')) + (el.dataset.suffix || '');
      if (p < 1) requestAnimationFrame(step);
    };
    if (!still) requestAnimationFrame(step);
  };
  const io = new IntersectionObserver(es => es.forEach(e => {
    if (!e.isIntersecting) return;
    e.target.classList.add('in');
    if (e.target.dataset.count) count(e.target);
    io.unobserve(e.target);
  }), { threshold: .1 });
  $$('.rv,[data-count]').forEach(el => io.observe(el));

  // water journey: light up the stage being read
  const steps = $$('.step'), nodes = $$('.viz .node'), level = $('.viz .level');
  if (steps.length) {
    const so = new IntersectionObserver(es => es.forEach(e => {
      if (!e.isIntersecting) return;
      const i = steps.indexOf(e.target);
      steps.forEach((s, n) => s.classList.toggle('on', n === i));
      nodes.forEach((s, n) => s.classList.toggle('on', n <= i));
      level.style.transform = `scaleY(${.35 + i * .2})`;
    }), { rootMargin: '-55% 0px -30% 0px' });
    steps.forEach(s => so.observe(s));
    steps[0].classList.add('on');
  }

  const cmp = $('.compare');
  if (cmp) {
    const range = $('input', cmp);
    range.addEventListener('input', () => cmp.style.setProperty('--cut', range.value + '%'));
  }

  const rail = $('.rail');
  $$('.arrows button').forEach(b => b.addEventListener('click', () => rail.scrollBy({ left: +b.dataset.dir * 358, behavior: 'smooth' })));

  const video = $('.video');
  if (video) video.addEventListener('click', () => {
    video.innerHTML = '<iframe src="https://www.youtube-nocookie.com/embed/bArxQbzJ3MM?autoplay=1" title="Indira Viruma video" allow="autoplay; encrypted-media; picture-in-picture" allowfullscreen></iframe>';
  }, { once: true });

  const box = $('dialog');
  if (box) {
    const open = f => { const i = $('img', f), b = $('img', box); b.src = i.src; b.alt = i.alt; box.showModal(); };
    document.addEventListener('click', e => { const f = e.target.closest('.shot'); if (f) open(f); });
    document.addEventListener('keydown', e => { if (e.key === 'Enter' && e.target.matches?.('.shot')) open(e.target); });
    box.addEventListener('click', () => box.close());
  }

  const form = $('#enquiry');
  if (form) form.addEventListener('submit', e => {
    e.preventDefault();
    const f = new FormData(form);
    const msg = `Hello Indira Viruma, I would like a free water softener demo.\nName: ${f.get('name')}\nPhone: ${f.get('phone')}\nTown: ${f.get('town') || '-'}\n${f.get('message') || ''}`;
    window.open('https://wa.me/918946049411?text=' + encodeURIComponent(msg), '_blank', 'noopener');
    $('#sent').textContent = 'WhatsApp is opening. Press send there to reach us.';
  });

  // ripples where the hero is touched, plus a few on their own
  const cv = $('.hero canvas');
  if (cv && !still) {
    const x = cv.getContext('2d'), hero = cv.parentElement;
    let rings = [], w, h, on = true;
    const size = () => { w = cv.width = cv.offsetWidth; h = cv.height = cv.offsetHeight; };
    const drop = (px, py) => rings.push({ x: px, y: py, r: 2, a: .6 });
    let lastMove = 0;
    hero.addEventListener('pointermove', e => {
      if (e.timeStamp - lastMove < 110) return;
      lastMove = e.timeStamp;
      const r = cv.getBoundingClientRect(); drop(e.clientX - r.left, e.clientY - r.top);
    });
    hero.addEventListener('pointerdown', e => { const r = cv.getBoundingClientRect(); drop(e.clientX - r.left, e.clientY - r.top); });
    const draw = () => {
      if (!on) return;
      x.clearRect(0, 0, w, h);
      rings = rings.filter(o => o.a > .01);
      for (const o of rings) {
        o.r += 1.5; o.a *= .97;
        x.strokeStyle = `rgba(120,225,245,${o.a})`; x.lineWidth = 1.5;
        x.beginPath(); x.ellipse(o.x, o.y, o.r, o.r * .55, 0, 0, 7); x.stroke();
      }
      requestAnimationFrame(draw);
    };
    size(); addEventListener('resize', size);
    setInterval(() => on && !document.hidden && drop(Math.random() * w, Math.random() * h), 900);
    new IntersectionObserver(([e]) => { const was = on; on = e.isIntersecting; if (on && !was) draw(); }).observe(cv);
    draw();
  }
})();
