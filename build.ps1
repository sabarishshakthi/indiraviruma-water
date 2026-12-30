# Rebuilds the pages. Edit text here, then run:  powershell -ExecutionPolicy Bypass -File build.ps1
$root = $PSScriptRoot
$site = 'https://indiraviruma.com'
$utf8 = New-Object Text.UTF8Encoding($false)

function New-Img($name, $alt, $extra) {
  if ($null -eq $extra) { $extra = 'loading="lazy"' }
  $b = [IO.File]::ReadAllBytes("$root\assets\img\$name.webp"); $dim = ''
  $kind = [Text.Encoding]::ASCII.GetString($b, 12, 4)
  if ($kind -eq 'VP8 ') { $dim = "width=`"$([BitConverter]::ToUInt16($b,26) -band 0x3fff)`" height=`"$([BitConverter]::ToUInt16($b,28) -band 0x3fff)`"" }
  elseif ($kind -eq 'VP8X') { $dim = "width=`"$(1 + $b[24] + 256*$b[25])`" height=`"$(1 + $b[27] + 256*$b[28])`"" }
  "<img src=`"{{R}}assets/img/$name.webp`" alt=`"$alt`" $dim $extra decoding=`"async`">"
}
function New-Logo($class, $id) {
  "<svg class=`"$class`" viewBox=`"0 0 100 90`" aria-hidden=`"true`"><defs><linearGradient id=`"$id`"><stop stop-color=`"#e94a35`"/><stop offset=`"1`" stop-color=`"#f9a23c`"/></linearGradient></defs><path class=`"v`" d=`"M13 31 L31 29 L47 60 L68 14 Q72 5 82 5 L98 5 L57 87 L37 87 Z`" fill=`"url(#$id)`"/><circle class=`"ball`" cx=`"22`" cy=`"22`" r=`"18`" fill=`"#fff`"/><path class=`"swoosh`" d=`"M7 37 C-1 27 17 13 37 11`" fill=`"none`" stroke=`"#ee6a36`" stroke-width=`"3`" stroke-linecap=`"round`"/><path class=`"star`" d=`"M40 2 L42 8 L48 10 L42 12 L40 18 L38 12 L32 10 L38 8 Z`" fill=`"#ee5a36`"/></svg>"
}

# installation number, date on the company's own photo card
$trail = @(@(1150,'10 Jan 2025'),@(1100,'20 Aug 2024'),@(1000,'20 Aug 2024'),@(950,'20 Jul 2024'),@(700,'20 May 2024'),@(670,'30 Apr 2024'),@(625,'10 Apr 2024'),@(600,'25 Mar 2024'),@(550,'20 Feb 2024'),@(490,'26 Jan 2024'),@(425,'1 Jan 2024'),@(398,'25 Dec 2023'),@(350,'19 Nov 2023'),@(300,'11 Nov 2023'),@(250,'28 Oct 2023'),@(200,'6 Oct 2023'),@(150,'25 Sep 2023'),@(125,'4 Sep 2023'),@(100,'20 Aug 2023'),@(50,'2 Aug 2023'))

function New-Shot($img, $title, $sub, $hidden) {
  $h = 'tabindex="0"'; $alt = "Alkara water softener installed by Indira Viruma, $title"
  if ($hidden) { $h = 'aria-hidden="true"'; $alt = '' }
  "<figure class=`"shot`" $h>$(New-Img $img $alt)<figcaption>$title<span>$sub</span></figcaption></figure>"
}
function New-Row($items, $class) {
  $a = ($items | ForEach-Object { New-Shot "n$($_[0])" "#$($_[0])" $_[1] }) -join ''
  $b = ($items | ForEach-Object { New-Shot "n$($_[0])" "#$($_[0])" $_[1] $true }) -join ''
  "<div class=`"row $class`">$a$b</div>"
}

$waIcon = '<svg viewBox="0 0 32 32" aria-hidden="true"><path d="M16 3a13 13 0 0 0-11 19.800L3 29l6.400-1.900A13 13 0 1 0 16 3zm0 23.600c-2 0-3.900-.6-5.500-1.600l-.4-.2-3.8 1.100 1.100-3.700-.3-.4A10.600 10.600 0 1 1 16 26.600zm5.800-7.900c-.3-.2-1.900-.9-2.200-1s-.5-.2-.7.200-.8 1-1 1.200-.4.2-.7.1a8.700 8.700 0 0 1-4.300-3.8c-.3-.5.3-.5.9-1.7.1-.2 0-.4 0-.6l-1-2.4c-.3-.6-.5-.5-.7-.5h-.6a1.200 1.200 0 0 0-.9.4 3.600 3.600 0 0 0-1.100 2.700c0 1.600 1.200 3.100 1.300 3.300s2.300 3.500 5.600 4.900c2.100.9 2.900 1 3.9.8.6-.1 1.900-.8 2.2-1.5s.3-1.400.2-1.500-.3-.2-.6-.4z"/></svg>'
$ico = @(
 @('Facebook','https://www.facebook.com/p/IndiraViruma-Sanitz-Home-100087304896834/','<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M14 8.500V6.800c0-.8.2-1.300 1.400-1.300H17V2.600c-.8-.1-1.600-.1-2.400-.1-2.4 0-4 1.500-4 4.100v1.900H8v3.200h2.600v9.800H14v-9.800h2.700l.4-3.2z"/></svg>'),
 @('Instagram','https://www.instagram.com/indiraviruma_business_services','<svg viewBox="0 0 24 24" aria-hidden="true"><path fill="none" stroke="currentColor" stroke-width="2" d="M7.500 3h9A4.500 4.500 0 0 1 21 7.500v9a4.500 4.500 0 0 1-4.500 4.500h-9A4.500 4.500 0 0 1 3 16.500v-9A4.500 4.500 0 0 1 7.500 3zM12 8a4 4 0 1 0 0 8 4 4 0 0 0 0-8z"/><circle cx="17.200" cy="6.800" r="1.300"/></svg>'),
 @('YouTube','https://www.youtube.com/@indiraviruma','<svg viewBox="0 0 24 24" aria-hidden="true"><path d="M22.500 7.200a2.800 2.800 0 0 0-2-2C18.800 4.700 12 4.700 12 4.700s-6.800 0-8.5.5a2.800 2.800 0 0 0-2 2C1 8.900 1 12 1 12s0 3.100.5 4.8a2.800 2.800 0 0 0 2 2c1.700.5 8.5.5 8.5.5s6.800 0 8.500-.5a2.800 2.800 0 0 0 2-2c.5-1.700.5-4.8.5-4.8s0-3.1-.5-4.8zM9.800 15.100V8.900l5.700 3.100z"/></svg>'),
 @('WhatsApp','https://wa.me/918946049411',$waIcon))
$social = ($ico | ForEach-Object { "<li><a href=`"$($_[1])`" aria-label=`"$($_[0])`" target=`"_blank`" rel=`"noopener`">$($_[2])</a></li>" }) -join ''

$business = @{
  '@context'='https://schema.org'; '@type'='LocalBusiness'; name='Indira Viruma Business Services Pvt. Ltd.'; url="$site/"; image="$site/assets/img/n1150.webp"
  telephone='+91-89460-49411'; email='contact@indiraviruma.com'; foundingDate='2018'; openingHours='Mo-Su 09:00-22:00'; areaServed='Tamil Nadu'
  address=@(
    @{ '@type'='PostalAddress'; streetAddress='41, Ground Floor (Viji Complex), Vasan Nagar, Podumbu Main Road'; addressLocality='Madurai'; postalCode='625018'; addressCountry='IN' },
    @{ '@type'='PostalAddress'; streetAddress='23/5, Yadaval Street, Kadaperi, West Tambaram'; addressLocality='Chennai'; postalCode='600045'; addressCountry='IN' })
} | ConvertTo-Json -Depth 5 -Compress

function Save-Page($path, $title, $desc, $body, $extraLd, [switch]$Intro) {
  $rel = ''; $home_ = './'; $anchor = ''; if ($path) { $rel = '../'; $home_ = '../'; $anchor = '../' }
  $nav = @(@("$anchor#proof",'Our installations'), @("$anchor#how",'How it works'), @("$anchor#products",'Softeners'), @("$anchor#faq",'FAQ'))
  $links = ($nav | ForEach-Object { "<li><a href=`"$($_[0])`">$($_[1])</a></li>" }) -join ''
  $introHead = ''; $introHtml = ''
  if ($Intro) {
    $introHead = "<script>try{if(!sessionStorage.iv&&!matchMedia('(prefers-reduced-motion: reduce)').matches&&!location.hash){document.documentElement.classList.add('intro');sessionStorage.iv=1}}catch(e){}</script>"
    $introHtml = "<div id=`"intro`" aria-hidden=`"true`">$(New-Logo 'logo' 'gi')<strong>IndiraViruma</strong><em>TRUST ACROSS BORDERS</em><svg class=`"water`" viewBox=`"0 0 1440 200`" preserveAspectRatio=`"none`"><path d=`"M0 30Q180 0 360 30T720 30T1080 30T1440 30V200H0Z`"/></svg></div>"
  }
  $extra = ''; if ($extraLd) { $extra = "<script type=`"application/ld+json`">$extraLd</script>" }
  $html = @"
<!doctype html>
<html lang="en-IN">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">
<title>$title</title>
<meta name="description" content="$desc">
<link rel="canonical" href="$site/$path">
<meta name="theme-color" content="#020d1c">
<meta property="og:type" content="website"><meta property="og:locale" content="en_IN"><meta property="og:title" content="$title"><meta property="og:description" content="$desc"><meta property="og:url" content="$site/$path"><meta property="og:image" content="$site/assets/img/n1150.webp">
<meta name="twitter:card" content="summary_large_image">
<link rel="icon" href="{{R}}assets/favicon.svg" type="image/svg+xml">
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&amp;family=Sora:wght@600;700;800&amp;display=swap" rel="stylesheet">
<link rel="stylesheet" href="{{R}}assets/style.css">
<script>document.documentElement.classList.add('js')</script>$introHead
<script type="application/ld+json">$business</script>$extra
</head>
<body>
$introHtml
<a class="skip" href="#main">Skip to content</a>
<header><div class="wrap bar">
<a class="brand" href="$home_" aria-label="Indira Viruma home">$(New-Logo 'mark' 'g1')<span><b>IndiraViruma</b><small>Water Solutions</small></span></a>
<button class="burger" aria-label="Menu" aria-expanded="false"><span></span><span></span><span></span></button>
<nav aria-label="Main"><ul>$links<li><a class="btn" href="$anchor#demo">Free demo</a></li></ul></nav>
</div><i class="progress"></i></header>
<main id="main">
$body
</main>
<dialog aria-label="Enlarged photo"><img alt="" src="data:,"></dialog>
<footer><div class="wrap">
<div class="f-top"><a class="brand" href="$home_">$(New-Logo 'mark' 'g2')<span><b>IndiraViruma</b><small>Business Services Pvt. Ltd.</small></span></a><ul class="social">$social</ul></div>
<div class="f-base"><span>&copy; 2026 Indira Viruma &middot; Madurai &amp; Chennai &middot; 9 am to 10 pm</span><span><a href="tel:+918946049411">+91 89460 49411</a> &middot; <a href="mailto:contact@indiraviruma.com">contact@indiraviruma.com</a></span></div>
</div></footer>
<a class="wa" href="https://wa.me/918946049411" aria-label="Chat on WhatsApp" rel="noopener">$waIcon</a>
<div class="dock"><a href="tel:+918946049411">Call now</a><a href="https://wa.me/918946049411" rel="noopener">WhatsApp</a></div>
<script src="{{R}}assets/app.js" defer></script>
</body>
</html>
"@
  $dir = Join-Path $root $path
  New-Item -ItemType Directory -Force $dir | Out-Null
  [IO.File]::WriteAllText((Join-Path $dir 'index.html'), $html.Replace('{{R}}', $rel), $utf8)
}

# ---------------- home ----------------
$reel = ((@('n550','n1000','n625')) | ForEach-Object { $x = 'loading="lazy"'; if ($_ -eq 'n550') { $x = 'fetchpriority="high"' }; New-Img $_ '' $x }) -join ''
$i = 0
$stack = (@(@('n1150','#1150','10 Jan 2025'),@('n425','#425','1 Jan 2024'),@('n490','#490','26 Jan 2024'),@('n100','#100','20 Aug 2023')) | ForEach-Object {
  $s = "<figure data-pos=`"$i`">$(New-Img $_[0] "Installation $($_[1])" 'loading="eager"')<figcaption>Installation $($_[1])<span>$($_[2])</span></figcaption></figure>"; $i++; $s }) -join ''
$faces = ((@('h2','h3','n425','n600')) | ForEach-Object { New-Img $_ '' 'loading="eager"' }) -join ''
$rail = ($trail | ForEach-Object { New-Shot "n$($_[0])" "#$($_[0])" $_[1] }) -join ''
$towns = (@(@('inst-1','Tiruparankundram','Madurai'),@('c-coimbatore','Edayarpalayam','Coimbatore'),@('c-thanjavur','Orathanadu','Thanjavur'),@('inst-2','Chinnathirupathi','Salem'),@('inst-3','Avinashi','Tiruppur'),@('inst-8','Gobichettipalayam','Erode'),@('inst-9','Kovilpatti','Thoothukudi'),@('c-kochadai','Kochadai','Madurai'),@('inst-7','Pattukottai','Thanjavur')) | ForEach-Object { New-Shot $_[0] $_[1] $_[2] }) -join ''

$products = (@(
 @('softeners','Water Conditioner + 5 Micron Filters','For the whole house. Includes two filters.','&#8377;48,500 <s>&#8377;61,963</s>'),
 @('alka-g2','Tap Soft','Whole-villa hard water conditioner.',''),
 @('alka-w3','Bathroom &amp; Shower Soft','Compact unit for one washroom.',''),
 @('uf-system','Ultrafiltration','For mud, sand and odour in apartment supplies.','')) | ForEach-Object {
  $p = 'Price on request'; if ($_[3]) { $p = $_[3] }
  "<article class=`"card rv`">$(New-Img $_[0] "Alkara $($_[1])")<h3>$($_[1])</h3><p>$($_[2])</p><div class=`"price`">$p</div><a href=`"https://wa.me/918946049411?text=$([Uri]::EscapeDataString('Please send details of ' + [Net.WebUtility]::HtmlDecode($_[1])))`" rel=`"noopener`">Ask on WhatsApp &rarr;</a></article>" }) -join ''

$faq = @(
 @('Does the softener need salt or electricity?','No. The Alkara EP conditioner works from the flow of water. It needs no salt, chemicals or power, and wastes no water.'),
 @('How is it different from a salt softener?','There is no salt tank to refill and no regeneration cycle. It conditions the water so limescale is less likely to stick to pipes and fittings.'),
 @('Which homes is it for?','One to eight bedroom houses, villas, apartments and individual buildings.'),
 @('Can I use it for farm irrigation?','Yes. It helps reduce limescale blockages in drip and sprinkler lines.'),
 @('Is the demo free?','Yes. Call or WhatsApp +91 89460 49411 to book a visit.'))
$faqHtml = ($faq | ForEach-Object { "<details class=`"rv`"><summary>$($_[0])</summary><p>$($_[1])</p></details>" }) -join ''
$faqLd = @{ '@context'='https://schema.org'; '@type'='FAQPage'; mainEntity=@($faq | ForEach-Object { @{ '@type'='Question'; name=$_[0]; acceptedAnswer=@{ '@type'='Answer'; text=$_[1] } } }) } | ConvertTo-Json -Depth 6 -Compress

$viz = @'
<div class="viz" aria-hidden="true"><svg viewBox="0 0 400 440" preserveAspectRatio="xMidYMid meet" font-family="Inter,sans-serif" font-size="14" font-weight="600" fill="#fff">
<path d="M90 110V200H200V250M200 300V340H320V370" fill="none" stroke="#1b4f7c" stroke-width="14" stroke-linejoin="round"/>
<path class="flow" d="M90 110V200H200V250M200 300V340H320V370" fill="none" stroke="#5fe3f5" stroke-width="4" stroke-linejoin="round"/>
<g class="node on"><rect x="40" y="30" width="100" height="90" rx="12" fill="#0d3d66" stroke="#5fe3f5" stroke-width="2"/><rect class="level" x="46" y="44" width="88" height="70" rx="6" fill="#2aa8c9" opacity=".7" style="transform-box:fill-box;transform:scaleY(.35)"/><text x="156" y="72">Overhead tank</text></g>
<g class="node"><g fill="#eef6fb"><rect x="118" y="168" width="34" height="80" rx="10"/><rect x="162" y="168" width="34" height="80" rx="10"/></g><rect x="112" y="164" width="90" height="12" rx="4" fill="#111"/><text x="224" y="186">Jumbo bag filter</text><text x="224" y="206" font-weight="400" fill="#9fc3df">0.5 micron</text></g>
<g class="node"><rect x="150" y="266" width="100" height="30" rx="14" fill="#cfd9e2"/><rect x="172" y="262" width="7" height="38" fill="#7b8b99"/><rect x="221" y="262" width="7" height="38" fill="#7b8b99"/><text x="262" y="286">Alkara EP</text></g>
<g class="node"><path d="M320 372c-14 20-22 30-22 40a22 22 0 0 0 44 0c0-10-8-20-22-40z" fill="#5fe3f5"/><text x="150" y="412">Every tap at home</text></g>
</svg></div>
'@

$body = @"
<section class="hero"><div class="reel" aria-hidden="true">$reel</div><canvas aria-hidden="true"></canvas>
<div class="wrap split"><div>
<div class="proof"><div class="faces">$faces</div><div><b>1,150+ installations</b>photographed, numbered and dated</div></div>
<h1>Hard water stops <span class="sea">at your gate.</span></h1>
<p class="lead">Alkara salt-free water softeners, installed across Tamil Nadu by Indira Viruma. No salt. No power. No wasted water.</p>
<div class="btns"><a class="btn" href="#demo">Book a free demo</a><a class="btn glass" href="#proof">See real installations</a></div></div>
<div class="stack">$stack</div></div></section>

<div class="stats"><div><b data-count="5000" data-suffix="+">5,000+</b><span>Happy customers</span></div><div><b data-count="1150" data-suffix="+">1,150+</b><span>Numbered installations</span></div><div><b data-count="15" data-suffix="+">15+</b><span>Skilled team members</span></div><div><b data-count="2018" data-plain>2018</b><span>Serving since</span></div></div>

<section class="wall" id="proof"><div class="wrap" style="text-align:center"><span class="eyebrow">Proof, not promises</span><h2>Real homes. Real people.</h2></div>
$(New-Row $trail[0..9] '')$(New-Row $trail[10..19] 'rev')
<p style="text-align:center;margin-top:30px"><a class="btn glass" href="installations/">View all installation photos</a></p></section>

<section class="light"><div class="wrap"><span class="eyebrow">Drag to compare</span><h2>Hard water, or soft water?</h2><p class="lead">Slide across to see what changes at home.</p>
<div class="compare rv">
<div class="before"><h3>Hard water</h3><ul><li>White scale on taps</li><li>Dry skin and hair fall</li><li>Stiff, dull clothes</li><li>Slow geysers</li><li>Blocked showers</li></ul></div>
<div class="after"><h3>With Alkara</h3><ul><li>Fittings stay cleaner</li><li>Softer skin and hair</li><li>Better lather, less soap</li><li>Heaters work better</li><li>Water flows freely</li></ul></div>
<span class="handle"></span><input type="range" min="0" max="100" value="50" aria-label="Compare hard water and soft water"></div></div></section>

<section id="how"><div class="wrap"><span class="eyebrow">The water journey</span><h2>From your tank to every tap</h2>
<div class="journey">$viz<div>
<div class="step"><i>01</i><h3>Water arrives hard</h3><p>Borewell and tanker water carries calcium and magnesium that settle as white scale.</p></div>
<div class="step"><i>02</i><h3>The filter catches dirt</h3><p>A 20 inch jumbo bag filter holds back sand and sediment before the water moves on.</p></div>
<div class="step"><i>03</i><h3>EP technology conditions it</h3><p>As water flows past the Alkara alloys, hardness minerals are broken into fine particles that are less likely to stick. No salt, no plug.</p></div>
<div class="step"><i>04</i><h3>Softer water, everywhere</h3><p>Bathrooms, kitchen, washing machine and geyser all get the benefit. Old scale loosens gradually.</p></div>
</div></div></div></section>

<section class="light" style="padding-inline:0"><div class="wrap head"><div><span class="eyebrow">The trail</span><h2>From installation #50 to #1150</h2><p class="lead">Swipe through our own milestone photos, newest first.</p></div>
<div class="arrows"><button data-dir="-1" aria-label="Previous photos">&larr;</button><button data-dir="1" aria-label="More photos">&rarr;</button></div></div>
<div class="rail">$rail</div></section>

<section><div class="wrap"><span class="eyebrow">Near you</span><h2>Working in your town</h2><div class="grid towns">$towns</div></div></section>

<section class="light" id="products"><div class="wrap"><span class="eyebrow">Alkara range</span><h2>Pick your softener</h2><p class="lead">Not sure which? The free demo settles it.</p><div class="grid g4">$products</div></div></section>

<section><div class="wrap"><span class="eyebrow">Hear it from them</span><h2>Customers feel the difference</h2>
<div class="grid g3">
<div class="quote rv"><p>&#8220;Installed Alkara water softeners from Indiraviruma. We can really feel the water being soft compared to the previous hard water.&#8221;</p><b>Yuvaraj</b></div>
<div class="quote rv"><p>&#8220;Before using this product I was facing a lot of issues. Once I started using it, my long-term skin and hair problems stopped.&#8221;</p><b>Suresh</b></div>
<div class="quote rv"><p>&#8220;Their quality, innovation and reliability make them my go-to choice for water management. Highly recommended.&#8221;</p><b>Ramasamy</b></div></div>
<button class="video rv" aria-label="Play our introduction video"><img src="https://i.ytimg.com/vi/bArxQbzJ3MM/hqdefault.jpg" alt="Indira Viruma introduction video" loading="lazy" width="480" height="360"><span>&#9654;</span></button></div></section>

<section class="light" id="faq"><div class="wrap" style="max-width:820px"><h2>Questions people ask</h2>$faqHtml</div></section>

<section class="contact" id="demo"><div class="wrap split"><div><span class="eyebrow">Free demo</span><h2>Let us show you at your own tap</h2><p class="lead">Send your details and our team will arrange a visit.</p>
<div class="btns"><a class="btn glass" href="tel:+918946049411">Call +91 89460 49411</a></div></div>
<form id="enquiry"><label>Your name<input name="name" autocomplete="name" required></label><label>Phone<input name="phone" type="tel" inputmode="tel" autocomplete="tel" pattern="[0-9+ \-]{10,}" required></label><label>Town<input name="town" autocomplete="address-level2"></label><label>Your water problem<textarea name="message" rows="3"></textarea></label><button class="btn" type="submit">Send on WhatsApp</button><p id="sent" role="status"></p></form></div></section>
"@
Save-Page '' 'Salt-Free Water Softener in Madurai &amp; Tamil Nadu | Indira Viruma' 'Alkara salt-free water softeners with 1,150+ numbered installations across Tamil Nadu. No salt, no electricity. Free demo: +91 89460 49411.' $body $faqLd -Intro

# ---------------- all installations ----------------
$extra = 'h1','h2','h3','h4','h5','h6','c-madurai','inst-4'
$all = (($trail | ForEach-Object { New-Shot "n$($_[0])" "#$($_[0])" $_[1] }) + ($extra | ForEach-Object { New-Shot $_ 'Customer home' 'Tamil Nadu' })) -join ''
$body = @"
<div class="page-head"><div class="wrap"><span class="eyebrow">Gallery</span><h1>Our <span class="sea">installations</span></h1><p class="lead">Water softener installations at customer sites. Tap any photo to enlarge.</p></div></div>
<section style="padding-top:20px"><div class="wrap"><div class="grid all">$all</div>
<p style="text-align:center;margin-top:40px"><a class="btn" href="../#demo">Book a free demo</a></p></div></section>
"@
Save-Page 'installations/' 'Water Softener Installation Photos, Tamil Nadu | Indira Viruma' 'Dated, numbered photos of Alkara water softener installations by Indira Viruma in Madurai, Coimbatore, Salem, Thanjavur and more.' $body

$fav = (New-Logo 'f' 'g').Replace('<svg class="f"', '<svg xmlns="http://www.w3.org/2000/svg"').Replace(' aria-hidden="true"', '')
[IO.File]::WriteAllText("$root\assets\favicon.svg", $fav, $utf8)
[IO.File]::WriteAllText("$root\sitemap.xml", "<?xml version=`"1.0`" encoding=`"UTF-8`"?><urlset xmlns=`"http://www.sitemaps.org/schemas/sitemap/0.9`"><url><loc>$site/</loc></url><url><loc>$site/installations/</loc></url></urlset>", $utf8)
[IO.File]::WriteAllText("$root\robots.txt", "User-agent: *`nAllow: /`nSitemap: $site/sitemap.xml`n", $utf8)
'Built 2 pages'
