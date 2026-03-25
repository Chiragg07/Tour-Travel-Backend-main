<!DOCTYPE html>
<html lang="en" data-theme="three">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Ananda Holidays</title>

<script type="module" crossorigin src="assets/main-C7XYgASq.js"></script>
<link rel="stylesheet" crossorigin href="assets/main-DDi0A8kK.css">





<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>


* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: 'Plus Jakarta Sans', sans-serif;
    color: #1a2a3a;
    background: #ffffff;
    overflow-x: hidden;
}

@keyframes fadeUp {
    from {
        opacity: 0;
        transform: translateY(40px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes fadeDown {
    from {
        opacity: 0;
        transform: translateY(-40px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes zoomIn {
    from {
        opacity: 0;
        transform: scale(0.8);
    }

    to {
        opacity: 1;
        transform: scale(1);
    }
}

@keyframes flipInX {
    from {
        opacity: 0;
        transform: rotateX(60deg) translateY(20px);
    }

    to {
        opacity: 1;
        transform: rotateX(0deg) translateY(0);
    }
}

@keyframes popIn {
    0% {
        opacity: 0;
        transform: scale(0.5) rotate(-10deg);
    }

    70% {
        transform: scale(1.1) rotate(3deg);
    }

    100% {
        opacity: 1;
        transform: scale(1) rotate(0deg);
    }
}

@keyframes floatY {

    0%,
    100% {
        transform: translateY(0px);
    }

    50% {
        transform: translateY(-10px);
    }
}

@keyframes pulseBadge {

    0%,
    100% {
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2), 0 0 0 0 rgba(92, 184, 92, 0.5);
    }

    50% {
        box-shadow: 0 8px 24px rgba(0, 0, 0, 0.2), 0 0 0 10px rgba(92, 184, 92, 0);
    }
}

@keyframes revealWidth {
    from {
        clip-path: inset(0 100% 0 0);
    }

    to {
        clip-path: inset(0 0% 0 0);
    }
}

.anim {
    opacity: 0;
    transition: none;
}

.anim.visible {
    animation-fill-mode: both;
    animation-timing-function: cubic-bezier(0.22, 1, 0.36, 1);
    animation-duration: 0.8s;
}

.anim-fade-up.visible {
    animation-name: fadeUp;
}

.anim-fade-down.visible {
    animation-name: fadeDown;
}

.anim-zoom.visible {
    animation-name: zoomIn;
}

.anim-flip.visible {
    animation-name: flipInX;
}

.anim-pop.visible {
    animation-name: popIn;
}

.delay-1 {
    animation-delay: 0.1s;
}

.delay-2 {
    animation-delay: 0.2s;
}

.delay-3 {
    animation-delay: 0.3s;
}

.delay-4 {
    animation-delay: 0.4s;
}

.delay-5 {
    animation-delay: 0.5s;
}

.delay-6 {
    animation-delay: 0.6s;
}

.hero {
    position: relative;
    height: 420px;
    background: url('https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=1600&q=80') center/cover no-repeat;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
}

.hero::before {
    content: '';
    position: absolute;
    inset: 0;
    background: linear-gradient(135deg, rgba(13, 42, 74, 0.72) 0%, rgba(13, 42, 74, 0.45) 100%);
}

.hero-content {
    position: relative;
    z-index: 1;
    animation: fadeDown 1s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.hero h1 {
    font-family: 'Fraunces', serif;
    font-size: 3.4rem;
    color: #fff;
    letter-spacing: -0.5px;
    line-height: 1.1;
}

.breadcrumb {
    margin-top: 14px;
    font-size: 0.95rem;
    color: rgba(255, 255, 255, 0.72);
    display: flex;
    gap: 8px;
    align-items: center;
    justify-content: center;
    animation: fadeUp 1s 0.3s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.breadcrumb a {
    color: rgba(255, 255, 255, 0.72);
    text-decoration: none;
}

.breadcrumb span {
    color: rgba(255, 255, 255, 0.5);
}

.about-section {
    display: flex;
    gap: 60px;
    align-items: center;
    padding: 90px 80px;
    max-width: 1280px;
    margin: 0 auto;
}

.about-images {
    flex: 1.1;
    position: relative;
    min-height: 460px;
    flex-shrink: 0;
}

.img-main {
    width: 330px;
    height: 340px;
    object-fit: cover;
    border-radius: 18px;
    position: absolute;
    top: 0;
    left: 0;
    box-shadow: 0 20px 60px rgba(0, 0, 0, 0.14);
    animation: zoomIn 0.9s 0.2s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.img-family {
    width: 270px;
    height: 200px;
    object-fit: cover;
    border-radius: 14px;
    position: absolute;
    top: 160px;
    left: 280px;
    box-shadow: 0 16px 40px rgba(0, 0, 0, 0.14);
    border: 4px solid #fff;
    animation: zoomIn 0.9s 0.4s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.img-great-wall {
    width: 300px;
    height: 220px;
    object-fit: cover;
    border-radius: 14px;
    position: absolute;
    top: 250px;
    left: 20px;
    box-shadow: 0 16px 40px rgba(0, 0, 0, 0.14);
    border: 4px solid #fff;
    animation: zoomIn 0.9s 0.6s cubic-bezier(0.22, 1, 0.36, 1) both;
}

.video-badge {
    position: absolute;
    bottom: -20px;
    left: -10px;
    width: 66px;
    height: 66px;
    border-radius: 50%;
    background: #0d2a4a;
    border: 3px solid #fff;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    z-index: 2;
    animation: popIn 0.7s 0.8s cubic-bezier(0.22, 1, 0.36, 1) both, pulseBadge 2s 1.5s ease-in-out infinite;
}

.video-badge svg {
    color: #fff;
    width: 22px;
    height: 22px;
}

.camera-badge {
    position: absolute;
    top: 330px;
    left: 220px;
    width: 72px;
    height: 72px;
    background: #fff;
    border: 2.5px solid #5cb85c;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.1);
    z-index: 3;
    transform: rotate(-8deg);
    animation: popIn 0.7s 1s cubic-bezier(0.22, 1, 0.36, 1) both, floatY 3s 1.7s ease-in-out infinite;
}

.camera-badge svg {
    color: #5cb85c;
    width: 28px;
    height: 28px;
}

.about-text {
    flex: 1;
}

.tag-line {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    color: #5cb85c;
    font-weight: 700;
    font-size: 0.9rem;
    letter-spacing: 0.3px;
    margin-bottom: 14px;
}

.tag-line svg {
    width: 16px;
    height: 16px;
}

.about-text h2 {
    font-family: 'Fraunces', serif;
    font-size: 2.5rem;
    color: #0d2a4a;
    line-height: 1.2;
    margin-bottom: 22px;
}

.about-text p {
    color: #6b7c8d;
    font-size: 0.97rem;
    line-height: 1.75;
    margin-bottom: 30px;
}

.about-feats {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
    margin-bottom: 36px;
}

.feat-item {
    display: flex;
    align-items: flex-start;
    gap: 10px;
    font-size: 0.88rem;
    color: #1a2a3a;
    font-weight: 600;
}

.feat-item svg {
    color: #5cb85c;
    flex-shrink: 0;
    margin-top: 2px;
}

.btn-primary {
    display: inline-flex;
    align-items: center;
    gap: 10px;
    background: #F7921F;
    color: #fff;
    padding: 14px 28px;
    border-radius: 50px;
    font-weight: 700;
    font-size: 0.95rem;
    text-decoration: none;
    border: none;
    cursor: pointer;
    transition: 0.2s, transform 0.2s;
}

.btn-primary:hover {
    background: black;
    transform: translateY(-2px);
}

.btn-primary .arrow-box {
    background: rgba(255, 255, 255, 0.25);
    border-radius: 50%;
    width: 32px;
    height: 32px;
    display: flex;
    align-items: center;
    justify-content: center;
}

.stats {
    background: #f4f6f8;
    padding: 60px 80px;
}

.stats-inner {
    max-width: 1280px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 2px;
    background: #e0e6eb;
    border-radius: 20px;
    overflow: hidden;
}

.stat-card {
    background: #fff;
    padding: 44px 20px;
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 8px;
}

.stat-icon {
    color: #c9d4de;
    margin-bottom: 4px;
}

.stat-icon svg {
    width: 44px;
    height: 44px;
}

.stat-num {
    font-family: 'Fraunces', serif;
    font-size: 2.8rem;
    font-weight: 700;
    color: #0d2a4a;
    line-height: 1;
}

.stat-label {
    font-size: 0.93rem;
    color: #6b7c8d;
    font-weight: 500;
}

.why-us {
    background: #f0f3f7;
    padding: 90px 80px;
    position: relative;
    overflow: hidden;
}

.deco-signpost {
    position: absolute;
    left: 32px;
    top: 50%;
    transform: translateY(-50%);
    opacity: 0.18;
}

.deco-tree {
    position: absolute;
    right: 32px;
    top: 50%;
    transform: translateY(-50%);
    opacity: 0.18;
}

.deco-umbrella {
    position: absolute;
    left: 48px;
    bottom: 48px;
    opacity: 0.18;
}

.why-header {
    text-align: center;
    margin-bottom: 60px;
}

.why-header h2 {
    font-family: 'Fraunces', serif;
    font-size: 2.4rem;
    color: #0d2a4a;
    margin-bottom: 10px;
}

.why-header p {
    color: #6b7c8d;
    font-size: 0.95rem;
}

.why-layout {
    max-width: 1100px;
    margin: 0 auto;
    display: grid;
    grid-template-columns: 1fr auto 1fr;
    gap: 32px;
    align-items: center;
}

.why-col {
    display: flex;
    flex-direction: column;
    gap: 40px;
}

.why-item {
    max-width: 280px;
}

.why-item.right {
    text-align: right;
    margin-left: auto;
}

.why-item h4 {
    font-size: 1.05rem;
    font-weight: 700;
    color: #0d2a4a;
    margin-bottom: 6px;
}

.why-item p {
    font-size: 0.85rem;
    color: #6b7c8d;
    line-height: 1.6;
}

.why-item-icon {
    width: 48px;
    height: 48px;
    border-radius: 50%;
    background: #e4eaf0;
    border: 1px solid #d0d8e2;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 10px;
}

.why-item.right .why-item-icon {
    margin-left: auto;
}

.why-item-icon svg {
    width: 22px;
    height: 22px;
    color: #1a3d5c;
}

.why-center-img {
    width: 240px;
    height: 300px;
    position: relative;
}

.triangle-clip {
    width: 240px;
    height: 280px;
    clip-path: polygon(50% 0%, 0% 100%, 100% 100%);
    overflow: hidden;
}

.triangle-clip img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transform: scale(1.4) translateY(10%);
}

.recognition {
    background: url('https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=1600&q=80') center/cover no-repeat;
    position: relative;
    padding: 80px;
}

.recognition::before {
    content: '';
    position: absolute;
    inset: 0;
    background: rgba(13, 42, 74, 0.82);
}

.recognition-inner {
    max-width: 1280px;
    margin: 0 auto;
    display: flex;
    align-items: center;
    justify-content: space-between;
    position: relative;
    z-index: 1;
    gap: 40px;
}

.recognition-text h2 {
    font-family: 'Fraunces', serif;
    font-size: 2.5rem;
    color: #fff;
    line-height: 1.2;
    margin-bottom: 12px;
}

.recognition-text p {
    color: rgba(255, 255, 255, 0.6);
    font-size: 0.95rem;
}

.awards {
    display: flex;
    gap: 16px;
    flex-shrink: 0;
}

.award-badge {
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 16px;
    padding: 24px 28px;
    text-align: center;
    min-width: 160px;
    backdrop-filter: blur(8px);
    transition: transform 0.3s;
}

.award-badge:hover {
    transform: translateY(-4px);
    background: rgba(255, 255, 255, 0.18);
}

.award-badge .award-org {
    font-size: 0.68rem;
    font-weight: 700;
    color: #5cb85c;
    letter-spacing: 1px;
    text-transform: uppercase;
    margin-bottom: 10px;
}

.award-badge svg {
    color: rgba(255, 255, 255, 0.5);
    width: 44px;
    height: 44px;
    margin-bottom: 10px;
}

.award-badge .award-name {
    font-size: 0.82rem;
    font-weight: 600;
    color: #fff;
    line-height: 1.35;
}

@media (max-width: 1024px) {
    .about-section {
        padding: 60px 40px;
        gap: 40px;
    }

    .about-images {
        min-height: 400px;
    }

    .img-main {
        width: 280px;
        height: 290px;
    }

    .img-family {
        width: 220px;
        height: 170px;
        left: 240px;
    }

    .img-great-wall {
        width: 250px;
        height: 190px;
    }

    .camera-badge {
        left: 180px;
    }

    .stats {
        padding: 50px 40px;
    }

    .services {
        padding: 70px 40px;
    }

    .why-us {
        padding: 70px 40px;
    }

    .team {
        padding: 70px 40px;
    }

    .recognition {
        padding: 60px 40px;
    }
}

@media (max-width: 768px) {
    .hero {
        height: 320px;
    }

    .hero h1 {
        font-size: 2.4rem;
    }

    .about-section {
        flex-direction: column;
        padding: 50px 24px;
        gap: 320px;
    }

    .about-images {
        width: 100%;
        min-height: 380px;
    }

    .img-main {
        width: 260px;
        height: 270px;
    }

    .img-family {
        width: 200px;
        height: 160px;
        left: 200px;
        top: 140px;
    }

    .img-great-wall {
        width: 230px;
        height: 175px;
        top: 230px;
    }

    .camera-badge {
        left: 160px;
        top: 310px;
    }

    .about-text {
        width: 100%;
    }

    .about-text h2 {
        font-size: 2rem;
    }

    .about-feats {
        grid-template-columns: 1fr;
    }

    .stats {
        padding: 40px 20px;
    }

    .stats-inner {
        grid-template-columns: 1fr;
        gap: 2px;
    }

    .stat-card {
        padding: 30px 20px;
    }

    .stat-num {
        font-size: 2.2rem;
    }

    .why-us {
        padding: 50px 20px;
    }

    .why-layout {
        grid-template-columns: 1fr;
        gap: 40px;
    }

    .why-center-img {
        margin: 0 auto;
    }

    .why-item.right {
        text-align: left;
        margin-left: 0;
    }

    .why-item.right .why-item-icon {
        margin-left: 0;
    }

    .deco-signpost,
    .deco-tree,
    .deco-umbrella {
        display: none;
    }

    .recognition {
        padding: 50px 20px;
    }

    .recognition-inner {
        flex-direction: column;
        text-align: center;
    }

    .recognition-text h2 {
        font-size: 2rem;
    }

    .awards {
        flex-direction: column;
        align-items: center;
    }
}

@media (max-width: 480px) {
    .hero h1 {
        font-size: 1.9rem;
    }

    .about-section {
        gap: 280px;
    }

    .img-main {
        width: 220px;
        height: 230px;
    }

    .img-family {
        width: 170px;
        height: 140px;
        left: 170px;
        top: 130px;
    }

    .img-great-wall {
        width: 200px;
        height: 155px;
        top: 210px;
    }

    .camera-badge {
        left: 136px;
        top: 280px;
        width: 58px;
        height: 58px;
    }

    .video-badge {
        width: 54px;
        height: 54px;
    }

    .why-header h2 {
        font-size: 1.8rem;
    }

    .recognition-text h2 {
        font-size: 1.7rem;
    }
}


.footer-top-content{
    display:flex;
    justify-content:space-between;
    align-items:flex-start;
    gap:40px;
    flex-wrap:wrap;
}

.ft-item{
    display:flex;
    align-items:flex-start;
    gap:15px;
    flex:1;
    min-width:250px;
}

@media(max-width:768px){

.footer-top-content{
    flex-direction:column;
    gap:30px;
}

}






.social-wrapper {
    position: fixed;
    bottom: 30px;
    right: 30px;
    z-index: 999;
}

/* Keep your original button styles intact */
#scrollTopButton {
    position: relative;
    z-index: 2;
}

/* Social icons hidden by default */
.social-icons {
    position: absolute;
    bottom: 60px;
    right: 0;
    display: flex;
    flex-direction: column;
    gap: 10px;

    opacity: 0;
    transform: translateY(20px);
    pointer-events: none;
    transition: 0.3s ease;
}

/* Show on hover */
.social-wrapper:hover .social-icons {
    opacity: 1;
    transform: translateY(0);
    pointer-events: auto;
}

/* Icon style */
.social-icons a {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 16px;
    text-decoration: none;
}

/* Colors */
.whatsapp { background: #25D366; }
.facebook { background: #1877F2; }
.instagram { background: #E4405F; }
.youtube { background: #FF0000; }

.social-icons a:hover {
    transform: scale(1.1);
}
     







</style>

</head>

<body>








 <!-- ====== Preloader ====== -->
    <div class="preloader" id="preloader">
      <div class="spinner-grow" role="status">
        <span class="visually-hidden">Loading...</span>
      </div>
    </div>

    <!-- ====== Popup Video Container ====== -->
    <div id="videoPopup" class="video-popup-iframe">
      <div class="video-content">
        <span class="close-btn" id="videoCloseButton"
          ><i class="ti ti-x"></i
        ></span>
        <div class="ratio ratio-16x9">
          <iframe id="videoFrame" allowfullscreen></iframe>
        </div>
      </div>
    </div>

<%@ include file="rightsideoffcanvas.jsp" %>
<%@ include file="header.jsp" %>

<div id="smooth-wrapper">
<div id="smooth-content">



        <!-- ====== Breadcrumb Section ====== -->
        <div
          class="breadcrumb-section bg-img jarallax"
          style="background-image: url('assets/97-4pYTyMSj.jpg')"
        >
          <div class="container">
            <!-- Breadcrumb Content -->
            <div class="breadcrumb-content">
              <div class="divider"></div>
              <h2>About Us</h2>
              <ul class="list-unstyled">
                <li><a href="/index">Home</a></li>
                <li>About Us</li>
              </ul>
            </div>
          </div>

          <!-- Divider -->
          <div class="divider"></div>
        </div>
        
        
        
        
        
        
        <section class="about-section">
        <div class="about-images">
            <img class="img-main" src="./gallery-images/photo-1527004013197-933c4bb611b3.jpg"
                alt="Mountain landscape" />
            <img class="img-family" src="./gallery-images/photo-1528360983277-13d401cdc186.jpg"
                alt="Happy family" />
            <img class="img-great-wall" src="./gallery-images/photo-1508804185872-d7badad00f7d.jpg"
                alt="Great Wall" />
            <div class="video-badge" id="playBtn">
                <svg viewBox="0 0 24 24" fill="currentColor">
                    <path d="M8 5v14l11-7z" />
                </svg>
            </div>
            <div class="camera-badge">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M23 19a2 2 0 01-2 2H3a2 2 0 01-2-2V8a2 2 0 012-2h4l2-3h6l2 3h4a2 2 0 012 2z" />
                    <circle cx="12" cy="13" r="4" />
                </svg>
            </div>
        </div>

        <div class="about-text">
            <div class="tag-line anim anim-fade-up" style="color:#F7921F;">
    <svg viewBox="0 0 24 24" fill="currentColor">
        <path d="M12 2l2.09 6.41H21l-5.47 3.97 2.09 6.41L12 14.82l-5.62 3.97 2.09-6.41L3 8.41h6.91z" />
    </svg>
    Behind the Adventure
</div>
            <h2 class="anim anim-fade-up delay-1">Inspired by the World,<br>Designed for You Naturally</h2>
            <p class="anim anim-fade-up delay-2">Every journey we craft is rooted in the beauty of global cultures and
                tailored with care to match your unique travel style &mdash; making each trip feel natural, personal, and
                unforgettable from start to finish.</p>
            <div class="about-feats">
                <div class="feat-item anim anim-flip delay-2"><svg viewBox="0 0 24 24" fill="currentColor" width="18"
                        height="18" style="color:#F7921F;">
                        <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" />
                    </svg> Curated With Care</div>
                <div class="feat-item anim anim-flip delay-3"><svg viewBox="0 0 24 24" fill="currentColor" width="18"
                        height="18"  style="color:#F7921F;">
                        <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" />
                    </svg> Explore With Ease</div>
                <div class="feat-item anim anim-flip delay-4"><svg viewBox="0 0 24 24" fill="currentColor" width="18"
                        height="18"  style="color:#F7921F;">
                        <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" />
                    </svg> Global Network</div>
                <div class="feat-item anim anim-flip delay-5"><svg viewBox="0 0 24 24" fill="currentColor" width="18"
                        height="18"   style="color:#F7921F;">
                        <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z" />
                    </svg> 24/7 Support</div>
            </div>
            <a href="#" class="btn-primary anim anim-zoom delay-5">
                Explore More
                <span class="arrow-box">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" width="14" height="14">
                        <path d="M5 12h14M12 5l7 7-7 7" />
                    </svg>
                </span>
            </a>
        </div>
    </section>

    <section class="stats">
        <div class="stats-inner">
            <div class="stat-card anim anim-flip delay-1">
                <div class="stat-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                        <path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2" />
                        <circle cx="9" cy="7" r="4" />
                        <path d="M23 21v-2a4 4 0 00-3-3.87M16 3.13a4 4 0 010 7.75" />
                    </svg>
                </div>
                <div class="stat-num"><span id="count1">0</span><span style="font-size:2rem">k</span></div>
                <div class="stat-label">Happy Travelers</div>
            </div>
            <div class="stat-card anim anim-flip delay-2">
                <div class="stat-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                        <circle cx="12" cy="12" r="10" />
                        <path d="M2 12h20M12 2a15.3 15.3 0 010 20M12 2a15.3 15.3 0 000 20" />
                    </svg>
                </div>
                <div class="stat-num"><span id="count2">0</span><span style="font-size:2rem">+</span></div>
                <div class="stat-label">Language Support</div>
            </div>
            <div class="stat-card anim anim-flip delay-3">
                <div class="stat-icon">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5">
                        <path
                            d="M14 9V5a3 3 0 00-3-3l-4 9v11h11.28a2 2 0 002-1.7l1.38-9a2 2 0 00-2-2.3zM7 22H4a2 2 0 01-2-2v-7a2 2 0 012-2h3" />
                    </svg>
                </div>
                <div class="stat-num"><span id="count3">0</span><span style="font-size:2rem">%</span></div>
                <div class="stat-label">Satisfied Travelers</div>
            </div>
        </div>
    </section>


    <section class="why-us">
        <svg class="deco-signpost" width="80" height="120" viewBox="0 0 80 120" fill="none">
            <rect x="36" y="0" width="8" height="120" rx="4" fill="#2e7d32" />
            <rect x="10" y="20" width="60" height="26" rx="6" fill="#5cb85c" />
            <rect x="0" y="56" width="60" height="26" rx="6" fill="#5cb85c" />
        </svg>
        <svg class="deco-tree" width="100" height="130" viewBox="0 0 100 130" fill="none">
            <rect x="46" y="80" width="8" height="50" rx="4" fill="#5cb85c" />
            <ellipse cx="50" cy="50" rx="42" ry="55" fill="#5cb85c" />
            <ellipse cx="50" cy="30" rx="30" ry="38" fill="#2e7d32" />
        </svg>
        <svg class="deco-umbrella" width="80" height="80" viewBox="0 0 80 80" fill="none">
            <path d="M40 10 C10 10 5 45 40 45 C75 45 70 10 40 10Z" fill="#5cb85c" />
            <line x1="40" y1="45" x2="40" y2="72" stroke="#5cb85c" stroke-width="4" />
            <path d="M40 72 C40 72 30 78 30 72" stroke="#5cb85c" stroke-width="4" fill="none" />
        </svg>

        <div class="why-header">
            <div class="tag-line anim anim-zoom" style="justify-content:center;color:#F7921F;">
                <svg viewBox="0 0 24 24" fill="currentColor" width="16" height="16"  style="color:#F7921F;">
                    <path d="M12 2l2.09 6.41H21l-5.47 3.97 2.09 6.41L12 14.82l-5.62 3.97 2.09-6.41L3 8.41h6.91z" />
                </svg>
                Why Ananda Holidays
            </div>
            <h2 class="anim anim-fade-up delay-1">Your Trusted Travel Partner</h2>
            <p class="anim anim-fade-up delay-2">Guiding you to unforgettable experiences across the world's wonders.
            </p>
        </div>

        <div class="why-layout">
            <div class="why-col">
                <div class="why-item anim anim-flip delay-1">
                    <div class="why-item-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="2">
                            <path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2" />
                            <circle cx="9" cy="7" r="4" />
                        </svg></div>
                    <h4>Expert Travel Planners</h4>
                    <p>Keep more of your profits with zero commission.</p>
                </div>
                <div class="why-item anim anim-flip delay-3">
                    <div class="why-item-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="2">
                            <rect x="3" y="11" width="18" height="11" rx="2" />
                            <path d="M7 11V7a5 5 0 0110 0v4" />
                        </svg></div>
                    <h4>Secure &amp; Easy Booking</h4>
                    <p>Trade forex, commodities, indices &amp; more on one platform.</p>
                </div>
            </div>

            <div class="why-center-img anim anim-zoom delay-2">
                <div class="triangle-clip">
                    <img src="./gallery-images/photo-1516939884455-1445c8652f83.jpg"
                        alt="Adventure" />
                </div>
            </div>

            <div class="why-col">
                <div class="why-item right anim anim-flip delay-2">
                    <div class="why-item-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="2">
                            <circle cx="12" cy="12" r="10" />
                            <path d="M12 8v4l3 3" />
                        </svg></div>
                    <h4>Iconic Curated Destinations</h4>
                    <p>Trade with our secure, stable, and trusted protection.</p>
                </div>
                <div class="why-item right anim anim-flip delay-4">
                    <div class="why-item-icon"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
                            stroke-width="2">
                            <path d="M9 11l3 3L22 4" />
                            <path d="M21 12v7a2 2 0 01-2 2H5a2 2 0 01-2-2V5a2 2 0 012-2h11" />
                        </svg></div>
                    <h4>Flexible Travel Plans</h4>
                    <p>Instant help from trading experts whenever you need it.</p>
                </div>
            </div>
        </div>
    </section>


<!--     <section class="recognition">
        <div class="recognition-inner">
            <div class="recognition-text anim anim-fade-up">
                <h2>Recognized for<br>Excellence in Travel</h2>
                <p>Celebrated by travelers and trusted worldwide.</p>
            </div>
            <div class="awards">
                <div class="award-badge anim anim-pop delay-2">
                    <div class="award-org">TripAdvisor</div>
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.3">
                        <circle cx="12" cy="8" r="6" />
                        <path d="M15.477 12.89L17 22l-5-3-5 3 1.523-9.11" />
                    </svg>
                    <div class="award-name">Traveler's Choice Award</div>
                </div>
                <div class="award-badge anim anim-pop delay-3">
                    <div class="award-org">ITA Certified</div>
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.3">
                        <circle cx="12" cy="8" r="6" />
                        <path d="M15.477 12.89L17 22l-5-3-5 3 1.523-9.11" />
                    </svg>
                    <div class="award-name">Trusted Travel Partner</div>
                </div>
            </div>
        </div>
    </section> -->

    <div id="videoModal"
        style="display:none;position:fixed;inset:0;background:rgba(0,0,0,0.88);z-index:9999;align-items:center;justify-content:center;">
        <span id="closeModal"
            style="position:absolute;top:20px;right:30px;font-size:2.5rem;color:#fff;cursor:pointer;user-select:none;">&times;</span>
        <video id="myVideo" controls
            style="width:80%;max-width:900px;border-radius:16px;box-shadow:0 30px 80px rgba(0,0,0,0.5);">
            <source src="your-video.mp4" type="video/mp4" />
        </video>
    </div>
    
    
  


    



<%@ include file="footer.jsp" %>

</div>
</div>



 <!-- ====== Scroll To Top ====== -->
     <!--  <button id="scrollTopButton" class="touria-scrolltop scrolltop-hide">
      <i class="icon-arrow-up"></i>
      </button> -->
      
      
      
      
      
          <div class="social-wrapper">
    
    <button id="scrollTopButton" class="touria-scrolltop scrolltop-hide">
<!--         <i class="icon-arrow-up"></i> -->
 <i class="fa-solid fa-earth-americas"></i>
    </button>

    <div class="social-icons">
        <a href="https://wa.me/9810611011" target="_blank" class="icon whatsapp">
            <i class="fab fa-whatsapp"></i>
        </a>

        <a href="https://facebook.com" target="_blank" class="icon facebook">
            <i class="fab fa-facebook-f"></i>
        </a>

        <a href="https://instagram.com" target="_blank" class="icon instagram">
            <i class="fab fa-instagram"></i>
        </a>

        <a href="https://www.youtube.com/@anandaholidays" target="_blank" class="icon youtube">
            <i class="fab fa-youtube"></i>
        </a>
    </div>

</div>
      <!-- ====== Main JS ====== -->
      <%@ include file="emailjs.jsp" %>
      
      
      
      
      
   <script>
   
   
   const animEls = document.querySelectorAll('.anim');
   const observer = new IntersectionObserver((entries) => {
       entries.forEach(entry => {
           if (entry.isIntersecting) {
               entry.target.classList.add('visible');
               observer.unobserve(entry.target);
           }
       });
   }, { threshold: 0.15 });
   animEls.forEach(el => observer.observe(el));

   /* ── COUNTER ANIMATION (scroll trigger) ── */
   function startCount(id, end, duration) {
       let startTime = null;
       const el = document.getElementById(id);
       function step(ts) {
           if (!startTime) startTime = ts;
           const progress = Math.min((ts - startTime) / duration, 1);
           el.textContent = Math.floor(progress * end);
           if (progress < 1) requestAnimationFrame(step);
           else el.textContent = end;
       }
       requestAnimationFrame(step);
   }
   const statsSection = document.querySelector('.stats');
   const counterObserver = new IntersectionObserver((entries) => {
       entries.forEach(entry => {
           if (entry.isIntersecting) {
               startCount('count1', 10, 2000);
               startCount('count2', 35, 2000);
               startCount('count3', 98, 2000);
               counterObserver.unobserve(entry.target);
           }
       });
   }, { threshold: 0.3 });
   counterObserver.observe(statsSection);

   /* ── VIDEO MODAL ── */
   const playBtn = document.getElementById('playBtn');
   const modal = document.getElementById('videoModal');
   const video = document.getElementById('myVideo');
   const closeBtn = document.getElementById('closeModal');
   playBtn.addEventListener('click', () => { modal.style.display = 'flex'; video.play(); });
   closeBtn.addEventListener('click', () => { modal.style.display = 'none'; video.pause(); video.currentTime = 0; });
   modal.addEventListener('click', (e) => { if (e.target === modal) { modal.style.display = 'none'; video.pause(); video.currentTime = 0; } });
   document.addEventListener('keydown', (e) => { if (e.key === 'Escape') { modal.style.display = 'none'; video.pause(); video.currentTime = 0; } });

   
   
   
   
   </script>
      



</body>
</html>