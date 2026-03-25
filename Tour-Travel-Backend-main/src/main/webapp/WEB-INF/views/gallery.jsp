<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Gallery - Ananda Holidays</title>


  <script type="module" crossorigin src="assets/main-C7XYgASq.js"></script>
    <link rel="stylesheet" crossorigin href="assets/main-DDi0A8kK.css" />
    
    
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>



/* ===== RESET ONLY FOR GALLERY ===== */
.gallery-section *{
  margin:0;
  padding:0;
  box-sizing:border-box;
}

/* /* ===== GALLERY SECTION ===== */
.gallery-section{
  padding:100px 0 90px;
  background:#FDFAF5;
} 

/* ===== HEADER ===== */
.gallery-head{
  text-align:center;
  padding:0 40px;
  margin-bottom:70px;
}

.eyebrow{
  display:inline-flex;
  align-items:center;
  gap:12px;
  font-size:12px;
  font-weight:500;
  letter-spacing:4px;
  text-transform:uppercase;
  color:#F7921F;
  margin-bottom:18px;
}

.section-title{
  font-family:'Cormorant Garamond', serif;
  font-size:52px;
  font-weight:300;
  line-height:1.1;
  margin-bottom:20px;
}

.section-title em{
  color:#F7921F;
  font-style:italic;
  font-weight:600;
}

.section-sub{
  max-width:500px;
  margin:auto;
  font-size:15px;
  line-height:1.8;
  color:#777;
}

/* ===== GRID ===== */
.gallery-outer{
  padding:0 40px;
}

.gallery-grid{
  display:grid;
  grid-template-columns:repeat(12,1fr);
  gap:12px;
}

/* ===== CARD SIZE ===== */
.g-card{grid-column:span 4;}
.g-card.span-5{grid-column:span 5;}
.g-card.span-7{grid-column:span 7;}
.g-card.span-4{grid-column:span 4;}
.g-card.span-3{grid-column:span 3;}
.g-card.span-6{grid-column:span 6;}

/* ===== CARD ===== */
.g-card{
  position:relative;
  overflow:hidden;
  border-radius:18px;
  cursor:pointer;
  background:#1a1610;
  opacity:0;
  animation:scaleIn 0.6s ease forwards;
}

/* ===== CARD HEIGHTS ===== */
.g-card.h-tall{height:420px;}
.g-card.h-medium{height:320px;}
.g-card.h-short{height:220px;}

/* ===== IMAGE ===== */
.g-card img{
  width:100%;
  height:100%;
  object-fit:cover;
  transition:transform .8s ease, filter .5s ease;
}

.g-card:hover img{
  transform:scale(1.08);
  filter:saturate(1.1) brightness(1.05);
}

/* ===== BORDER EFFECT ===== */
.g-card::before{
  content:'';
  position:absolute;
  inset:0;
  border-radius:18px;
  border:2px solid transparent;
  transition:all .3s ease;
  z-index:4;
}

.g-card:hover::before{
  border-color:#F7921F;
}

/* ===== OVERLAY ===== */
.g-overlay{
  position:absolute;
  inset:0;
  background:linear-gradient(
    to top,
    rgba(0,0,0,.85),
    rgba(0,0,0,.3),
    rgba(0,0,0,0)
  );
  z-index:2;
}

/* ===== INFO ===== */
.g-info{
  position:absolute;
  bottom:0;
  left:0;
  right:0;
  padding:20px;
  z-index:3;
}

.g-location{
  display:flex;
  align-items:center;
  gap:6px;
  font-size:11px;
  letter-spacing:2px;
  text-transform:uppercase;
  color:#F7921F;
  margin-bottom:6px;
}

.g-dot{
  width:4px;
  height:4px;
  background:#F7921F;
  border-radius:50%;
}

.g-name{
  font-family:'Cormorant Garamond', serif;
  font-size:22px;
  font-weight:600;
  color:#fff;
}

/* ===== BADGE ===== */
.g-badge{
  position:absolute;
  top:14px;
  left:14px;
  background:rgba(247,146,31,0.15);
  border:1px solid rgba(247,146,31,0.6);
  color:#F7921F;
  font-size:10px;
  letter-spacing:2px;
  text-transform:uppercase;
  padding:5px 12px;
  border-radius:30px;
  z-index:4;
}

/* ===== NUMBER ===== */
.g-number{
  position:absolute;
  top:14px;
  right:14px;
  font-size:40px;
  font-weight:300;
  color:rgba(255,255,255,0.15);
}

/* ===== FOOTER ===== */
.gallery-footer{
  display:flex;
  align-items:center;
  justify-content:center;
  gap:20px;
  margin-top:60px;
}

.footer-line{
  flex:1;
  max-width:120px;
  height:1px;
  background:linear-gradient(90deg,transparent,#F7921F);
}

.footer-line.right{
  background:linear-gradient(90deg,#F7921F,transparent);
}

.footer-count{
  font-size:13px;
  letter-spacing:3px;
  text-transform:uppercase;
  color:#777;
}

.footer-count strong{
  color:#F7921F;
}

/* ===== MOBILE ===== */
@media(max-width:992px){

.gallery-grid{
grid-template-columns:repeat(6,1fr);
}

.g-card.span-7{grid-column:span 4;}
.g-card.span-5{grid-column:span 2;}
.g-card.span-4{grid-column:span 3;}
.g-card.span-3{grid-column:span 3;}
.g-card.span-6{grid-column:span 6;}

}

@media(max-width:768px){

.gallery-grid{
grid-template-columns:1fr 1fr;
gap:10px;
}

.g-card,
.g-card.span-7,
.g-card.span-5,
.g-card.span-4,
.g-card.span-3,
.g-card.span-6{
grid-column:span 1;
}

.g-card.full-mobile{
grid-column:span 2;
}

.g-card.h-tall{height:220px;}
.g-card.h-medium{height:180px;}
.g-card.h-short{height:160px;}

}

@media(max-width:420px){

.gallery-grid{
grid-template-columns:1fr;
}

.g-card.full-mobile{
grid-column:span 1;
}

}

/* ===== ANIMATION ===== */
@keyframes scaleIn{
from{opacity:0;transform:scale(.96)}
to{opacity:1;transform:scale(1)}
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

    <!-- ====== Smooth Wrapper ====== -->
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
              <h2>Gallery</h2>
              <ul class="list-unstyled">
                <li><a href="/index">Home</a></li>
                <li>Gallery</li>
              </ul>
            </div>
          </div>

          <!-- Divider -->
          <div class="divider"></div>
        </div>


<section class="gallery-section">

  <div class="gallery-head">
    <div class="eyebrow">Visual Journeys</div>
    <h2 class="section-title">Captured Moments,<br><em>Unforgettable</em> Places</h2>
    <p class="section-sub">A curated window into the world's most extraordinary destinations — each frame tells a story worth living.</p>
  </div>

  <div class="gallery-outer">
    <div class="gallery-grid">

      <!-- Dubai -->
      <div class="g-card span-7 h-tall full-mobile">
        <img src="./gallery-images/dubai.jpg" alt="Dubai" loading="lazy">
        <div class="g-shimmer"></div>
        <span class="g-badge">Featured</span>
        <div class="g-number">01</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>Dubai</div>
          <div class="g-name">Dubai Group Tour</div>
        </div>
      </div>

      <!-- Andaman -->
      <div class="g-card span-5 h-tall">
        <img src="./gallery-images/andaman.webp" alt="Andaman" loading="lazy">
        <div class="g-shimmer"></div>
        <div class="g-number">02</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>Andaman</div>
          <div class="g-name">Andaman Group Tour</div>
        </div>
      </div>

      <!-- Do Dham Yatra-->
      <div class="g-card span-4 h-medium">
        <img src="./gallery-images/dodham.webp" alt="Do Dham" loading="lazy">
        <div class="g-shimmer"></div>
        <div class="g-number">03</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>Uttrakhand</div>
          <div class="g-name">Do Dham Yatra</div>
        </div>
      </div>

      <!--Muktinath-->
      <div class="g-card span-4 h-medium">
        <img src="./gallery-images/muktinath.webp" alt="Muktinath" loading="lazy">
        <div class="g-shimmer"></div>
        <span class="g-badge">Religious</span>
        <div class="g-number">04</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>Nepal</div>
          <div class="g-name">Muktinath Yatra</div>
        </div>
      </div>

      <!-- South-Temple-->
      <div class="g-card span-4 h-medium">
        <img src="./gallery-images/southtemple.jpg" alt="South-temple" loading="lazy">
        <div class="g-shimmer"></div>
        <span class="g-badge">Devotional</span>
        <div class="g-number">05</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>Nepal</div>
          <div class="g-name">Dakshin Bharat Mandir Darshan Yatra</div>
        </div>
      </div>

      <!-- Gujrat-->
      <div class="g-card span-3 h-short">
        <img src="./gallery-images/gujrat.jpg" alt="Gujrat" loading="lazy">
        <div class="g-shimmer"></div>
        <div class="g-number">06</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>Gujrat</div>
          <div class="g-name">Gujrat Group Tour</div>
        </div>
      </div>

      <!--pashupatinath-->
      <div class="g-card span-3 h-short">
        <img src="./gallery-images/pashupatinath.png" alt="Pashupatinath" loading="lazy">
        <div class="g-shimmer"></div>
        <div class="g-number">07</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>Nepal</div>
          <div class="g-name">Pashupatinath Yatra</div>
        </div>
      </div>

      <!-- jagannath -->
      <div class="g-card span-3 h-short">
        <img src="./gallery-images/jagannath.jpg" alt="jagannath" loading="lazy">
        <div class="g-shimmer"></div>
       <!--  <span class="g-badge">Wild</span> -->
        <div class="g-number">08</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>Odisha</div>
          <div class="g-name">Jagannath Puri, Gangasagar</div>
        </div>
      </div>

      <!--Gangasagar-->
      <div class="g-card span-3 h-short full-mobile">
        <img src="./gallery-images/gangasagar.jpg" alt="Gangasagr" loading="lazy">
        <div class="g-shimmer"></div>
        <div class="g-number">09</div>
        <div class="g-overlay"></div>
        <div class="g-info">
          <div class="g-location"><span class="g-dot"></span>West Bengal</div>
          <div class="g-name">Gangasagar, Baba Baidyanath Divya Darshan</div>
        </div>
      </div>

    </div>
  </div>

  <div class="gallery-footer">
    <div class="footer-line"></div>
    <p class="footer-count"><strong>9</strong> Destinations Acurated for the Discerning Traveller</p>
    <div class="footer-line right"></div>
  </div>

</section>


<!-- ===== FOOTER ===== -->
<footer>
    <jsp:include page="footer.jsp"/>
</footer>



<div class="social-wrapper">
    
    <button id="scrollTopButton" class="touria-scrolltop scrolltop-hide">
      <!--   <i class="icon-arrow-up"></i> -->
      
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
      


<!-- JS -->
<script src="js/main.js"></script>

</body>
</html>