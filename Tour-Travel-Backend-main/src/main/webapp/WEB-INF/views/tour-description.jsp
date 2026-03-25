<!DOCTYPE html>
<html lang="en" data-theme="three">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <title>Ananda Holidays</title>
    
    
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <script type="module" crossorigin src="assets/main-C7XYgASq.js"></script>
    <link rel="stylesheet" crossorigin href="assets/main-DDi0A8kK.css" />
    
    
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
      .destination-image {
        width: 100%;
        height: 450px; 
        overflow: hidden;
        border-radius: 10px;
      }

      .destination-image img {
        width: 100%;
        height: 100%;
        object-fit: cover; 
        display: block;
      }
      .destination-content {
        text-align: center;
      }
      .destination-content ul {
        justify-content: center;
      }
      .destination-rattiing {
        justify-content: center;
      }
      
      
      
      
      #tourDescription{
/* line-height:1.8; */
font-size:16px;
color:#555;
}







/* .contact-box {
  margin-top: 15px;
  padding: 12px 16px;
  background: #fff7ed;
  border: 1px solid #f7921f;
  border-radius: 10px;
  font-size: 14px;
  font-weight: 500;
  color: #333;
  display: flex;
  align-items: center;
  gap: 10px;
}

.contact-box i {
  color: #f7921f;
} */




/* 
.tour-single-meta {
    margin-right: 40px;
} */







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





.tour-date {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  font-weight: 500;
  color: #fff;
  background: rgba(0,0,0,0.6);
  padding: 6px 14px;
  border-radius: 20px;
  backdrop-filter: blur(6px);
  transition: 0.3s ease;
}

.tour-date i {
  font-size: 16px;
}

.tour-date:hover {
  background: linear-gradient(135deg, #ff7e5f, #feb47b);
  transform: scale(1.05);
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

 <%@ include file="/WEB-INF/views/rightsideoffcanvas.jsp" %>

   
     
     <%@ include file="/WEB-INF/views/header.jsp" %>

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
                  <!--  <h2>Tour Details</h2> -->
                  
                  <h2 id="tourTitle"></h2>
                   <ul class="list-unstyled">
                     <li><a href="#0">Home</a></li>
                     <li>Tour Details</li>
                   </ul>
                 </div>
               </div>

               <!-- Divider -->
               <div class="divider"></div>
             </div>

             <!-- ====== Tour Details Section ====== -->
             <div class="tour-details-section">
               <!-- Divider -->
               <div class="divider"></div>

               <div class="container">
                 <!-- Tour Details Header -->
                 <div
                   class="tour-details-header d-flex flex-wrap gap-4 align-items-end justify-content-between"
                 >
                   <div>
                     <!-- <h2 class="mb-3">Do Dham Yatra &#45; Amazing Tour Destination</h2> -->
                     
                     <h2 class="mb-3" id="tourName"></h2>
                     <p class="mb-0 d-flex flex-wrap align-items-center gap-2">
                       <span>(100+ Reviews)</span>
                       <span class="text-primary">
                         <i class="ti ti-star-filled"></i>
                         <i class="ti ti-star-filled"></i>
                         <i class="ti ti-star-filled"></i>
                         <i class="ti ti-star-filled"></i>
                         <i class="ti ti-star-filled"></i>
                       </span>
                   <!--     <span
                         ><i class="ti ti-map-pin text-primary"></i> Do Dham
                         Yatra</span
                       > -->
                       
                       <span id="tourLocationTop">
  <i class="ti ti-map-pin text-primary"></i>
</span>
                     </p>
                   </div>
              <!--      <div>
                     <a href="#" class="btn btn-share"
                       >Share <i class="ti ti-share"></i
                     ></a>
                   </div> -->
                   
                   
                   <div>
  <span class="tour-date" id="tourDateTop">
    <i class="ti ti-calendar"></i> Loading...
  </span>
</div>
                   
                   
                   
                   
                   
                 </div>

                 <div class="divider-sm"></div>

                 <div class="tour-details-meta">
                   <div class="divider-sm"></div>

                   <div
                     class="d-flex flex-wrap align-items-center justify-content-between gap-4"
                   >
                     <!-- Tour Single Meta -->
                     <div class="tour-single-meta">
                       <div class="icon">
                         <svg
                           xmlns="http://www.w3.org/2000/svg"
                           width="40"
                           height="40"
                           viewBox="0 0 40 40"
                           fill="none"
                         >
                           <path
                             d="M20.0766 3.12502C19.6446 3.1219 19.2922 3.46955 19.2891 3.9008C19.286 4.33205 19.6328 4.6844 20.0649 4.68752C20.4961 4.69065 20.8485 4.34377 20.8516 3.91252C20.8547 3.48127 20.5078 3.12893 20.0766 3.12502Z"
                             fill="#3CB371"
                           />
                           <path
                             d="M20.0411 7.81288C17.0246 7.79148 14.5542 10.225 14.5314 13.2406C14.5087 16.2559 16.9435 18.7275 19.9591 18.7503C19.9731 18.7503 19.987 18.7504 20.0009 18.7504C22.9973 18.7504 25.4461 16.3242 25.4688 13.3226C25.4915 10.3073 23.0567 7.83562 20.0411 7.81288ZM20.0008 17.188C19.9909 17.188 19.9806 17.1879 19.9708 17.1878C17.8168 17.1716 16.0776 15.4061 16.0938 13.2523C16.11 11.1081 17.8591 9.37515 19.9994 9.37515C20.0092 9.37515 20.0195 9.37523 20.0294 9.37531C22.1834 9.39156 23.9226 11.157 23.9063 13.3109C23.8901 15.455 22.1411 17.188 20.0008 17.188Z"
                             fill="#3CB371"
                           />
                           <path
                             d="M23.4097 3.717C23.0033 3.57279 22.5565 3.78568 22.4123 4.1924C22.2681 4.59912 22.481 5.0456 22.8877 5.18982C26.3288 6.40943 28.6222 9.68686 28.5947 13.3452C28.5915 13.7766 28.9386 14.1291 29.3701 14.1323C29.3721 14.1323 29.3741 14.1323 29.3761 14.1323C29.8047 14.1323 30.1539 13.7864 30.1572 13.3569C30.1897 9.03295 27.4781 5.15896 23.4097 3.717Z"
                             fill="#3CB371"
                           />
                           <path
                             d="M24.7938 29.4096C29.9902 22.7209 33.2376 19.233 33.2814 13.3811C33.3364 6.01837 27.3613 0 19.9991 0C12.7228 0 6.77451 5.89282 6.7192 13.1819C6.67451 19.1925 9.98225 22.6756 15.2144 29.4085C10.0094 30.1863 6.7192 32.1408 6.7192 34.5313C6.7192 36.1327 8.19936 37.5696 10.8871 38.5774C13.3334 39.4948 16.5699 40 20.0003 40C23.4307 40 26.6672 39.4948 29.1135 38.5774C31.8013 37.5695 33.2814 36.1326 33.2814 34.5312C33.2814 32.142 29.9943 30.188 24.7938 29.4096ZM8.28162 13.1937C8.33037 6.76173 13.5784 1.5625 19.9992 1.5625C26.496 1.5625 31.7675 6.87408 31.719 13.3695C31.6775 18.9268 28.2335 22.3516 22.7353 29.519C21.7546 30.7969 20.854 32.005 20.0015 33.1868C19.1515 32.0043 18.2688 30.8178 17.2734 29.5186C11.548 22.0511 8.23928 18.8851 8.28162 13.1937ZM20.0003 38.4376C13.2932 38.4376 8.28162 36.3753 8.28162 34.5313C8.28162 33.1638 11.2776 31.4363 16.3149 30.8381C17.4284 32.2991 18.4047 33.6265 19.3622 34.9821C19.5084 35.1891 19.7461 35.3124 19.9996 35.3126C19.9998 35.3126 20.0001 35.3126 20.0003 35.3126C20.2536 35.3126 20.4912 35.1898 20.6377 34.9831C21.5861 33.6451 22.5891 32.2851 23.6931 30.839C28.7257 31.4378 31.719 33.1648 31.719 34.5314C31.7189 36.3753 26.7074 38.4376 20.0003 38.4376Z"
                             fill="#3CB371"
                           />
                         </svg>
                       </div>
                       <div>
                         <h4>Location</h4>
                        <!--  <p class="mb-0">Kedarnath, Badrinath</p> -->
                        
                        <p class="mb-0" id="tourLocationMeta"></p>
                       </div>
                     </div>

                     <!-- Tour Single Meta -->
                     <div class="tour-single-meta">
                       <div class="icon">
                         <svg
                           xmlns="http://www.w3.org/2000/svg"
                           width="40"
                           height="40"
                           viewBox="0 0 40 40"
                           fill="none"
                         >
                           <path
                             d="M39.8816 35.9798L35.1965 28.4662C35.1973 28.452 35.1977 28.4378 35.1977 28.4235V26.772C37.8821 26.3913 39.9533 24.0781 39.9533 21.2901V11.9372C39.9533 8.88412 37.4695 6.40037 34.4163 6.40037C31.3633 6.40037 28.8795 8.88412 28.8795 11.9372V18.3356L20.9808 5.66857L22.4895 4.15982C22.7946 3.85475 22.7946 3.36006 22.4895 3.05498C22.1845 2.7499 21.6899 2.7499 21.3846 3.05498L20.0192 4.42037L18.6538 3.05498C18.3488 2.7499 17.8541 2.7499 17.549 3.05498C17.2439 3.36006 17.2439 3.85475 17.5491 4.15982L19.0579 5.6685L2.97531 31.46C2.94664 31.506 2.92328 31.5539 2.90516 31.6029C2.6743 32.0085 2.51211 32.458 2.43445 32.9355C1.02633 33.3472 0 34.6601 0 36.1753C0 36.2687 0.00398438 36.3637 0.0117188 36.4577C0.0453125 36.8628 0.383828 37.1744 0.790313 37.1744H39.2188C39.5027 37.1744 39.7641 37.0205 39.9019 36.7722C40.0396 36.524 40.0319 36.2207 39.8816 35.9798ZM30.442 11.9372C30.442 9.74576 32.2248 7.96287 34.4166 7.96287C36.608 7.96287 38.3908 9.74576 38.3908 11.9372V21.2901C38.3908 23.2142 37.0164 24.8233 35.1977 25.1873V21.3371C35.218 21.3204 35.2378 21.3026 35.2569 21.2836L37.015 19.5255C37.3201 19.2204 37.3201 18.7258 37.015 18.4207C36.71 18.1156 36.2155 18.1156 35.9101 18.4207L35.1977 19.1331V11.824C35.1977 11.3925 34.8478 11.0427 34.4164 11.0427C33.985 11.0427 33.6352 11.3925 33.6352 11.824V14.0665L33.1503 13.5504C32.855 13.2359 32.3605 13.2204 32.046 13.5158C31.7316 13.8113 31.7161 14.3057 32.0115 14.6201L33.6351 16.3484V25.1872C33.4356 25.147 33.2395 25.0912 33.0475 25.0201L31.0084 21.7499L30.442 20.8415L30.442 11.9372ZM20.0193 7.07967L23.554 12.7479H16.4846L20.0193 7.07967ZM15.5101 14.3108H24.5285L26.5855 17.6097H13.453L15.5101 14.3108ZM1.65344 35.6119C1.87672 34.938 2.48844 34.4294 3.22656 34.3701C3.63242 34.3374 3.94516 33.9985 3.94516 33.5913C3.94516 33.5851 3.94508 33.5788 3.94492 33.5726C3.95 32.2249 5.04805 31.1301 6.39711 31.1301C6.85469 31.1301 7.30109 31.2572 7.68836 31.4977C8.01758 31.7022 8.44695 31.6345 8.69719 31.3384C9.22867 30.7098 10.0044 30.3493 10.8255 30.3493C12.3617 30.3493 13.6115 31.599 13.6115 33.1352C13.6115 33.3237 13.5926 33.512 13.5553 33.6951C13.5121 33.9071 13.5588 34.1274 13.6841 34.3037C13.8095 34.48 14.0023 34.5965 14.2166 34.6253C14.8091 34.7051 15.298 35.0921 15.5308 35.6119H1.65344ZM20.8005 35.6119V29.7589L26.1305 35.6119H20.8005ZM28.2437 35.6119L20.8005 27.4382V25.449C20.8005 25.0175 20.4507 24.6677 20.0193 24.6677C19.5878 24.6677 19.238 25.0175 19.238 25.449V35.6119H17.1665C16.9355 34.5499 16.1802 33.6658 15.172 33.2703C15.1734 33.2253 15.174 33.1803 15.174 33.1352C15.174 30.7375 13.2232 28.7868 10.8255 28.7868C9.7557 28.7868 8.73555 29.1784 7.94547 29.8779C7.45742 29.6737 6.93172 29.5675 6.39711 29.5675C6.2575 29.5675 6.11945 29.5747 5.98352 29.5887L12.4785 19.1725H27.5601L37.8109 35.6119H28.2437V35.6119Z"
                             fill="#3CB371"
                           />
                           <path
                             d="M20.0187 22.7173C19.6922 22.7173 19.3932 22.5056 19.2831 22.1989C19.1743 21.8957 19.2682 21.5489 19.5133 21.3405C19.769 21.1232 20.1457 21.0951 20.431 21.2723C20.7036 21.4418 20.8478 21.7737 20.7843 22.0884C20.7117 22.4487 20.3873 22.7173 20.0187 22.7173Z"
                             fill="#3CB371"
                           />
                         </svg>
                       </div>
                       <div>
                         <h4>Activities Type</h4>
                         <!-- <p class="mb-0">Devotional Yatra</p> -->
                         
                         <p class="mb-0" id="tourType"></p>
                       </div>
                     </div>

                     <!-- Tour Single Meta -->
                     <div class="tour-single-meta">
                       <div class="icon">
                         <svg
                           xmlns="http://www.w3.org/2000/svg"
                           width="40"
                           height="40"
                           viewBox="0 0 40 40"
                           fill="none"
                         >
                           <g clip-path="url(#clip0_1_36846)">
                             <path
                               d="M35.7321 7.65131H36.968C37.3991 7.65131 37.7487 7.30169 37.7487 6.87057C37.7487 6.43945 37.3991 6.08983 36.968 6.08983H34.0012C33.5701 6.08983 33.2205 6.43945 33.2205 6.87057V9.83737C33.2205 10.2685 33.5701 10.6181 34.0012 10.6181C34.4323 10.6181 34.7819 10.2685 34.7819 9.83737V8.97833C37.1509 12.1498 38.4385 15.9978 38.4385 20C38.4385 30.1671 30.1671 38.4385 20 38.4385C9.83292 38.4385 1.56148 30.1671 1.56148 20C1.56148 9.83292 9.83292 1.56148 20 1.56148C20.7519 1.56148 21.5087 1.60715 22.2495 1.69717C22.6769 1.74885 23.0667 1.44444 23.1187 1.01636C23.1708 0.588364 22.866 0.199088 22.4379 0.147091C21.6349 0.0494988 20.8147 0 20 0C14.6578 0 9.63532 2.08035 5.85787 5.85787C2.08035 9.63532 0 14.6578 0 20C0 25.3422 2.08035 30.3647 5.85787 34.1421C9.63532 37.9196 14.6578 40 20 40C25.3422 40 30.3647 37.9196 34.1421 34.1421C37.9196 30.3647 40 25.3422 40 20C40 15.4919 38.494 11.1642 35.7321 7.65131Z"
                               fill="#3CB371"
                             />
                             <path
                               d="M8.46993 11.7892C8.10556 11.5586 7.62329 11.6671 7.39259 12.0313C5.61024 14.8463 4.82123 18.2317 5.17092 21.564C5.52577 24.9457 7.04781 28.1347 9.4567 30.5436C12.3638 33.4507 16.1824 34.9043 20.0012 34.9043C23.8199 34.9043 27.6385 33.4508 30.5457 30.5436C36.3599 24.7294 36.3599 15.2689 30.5457 9.45474C28.1405 7.0496 24.9567 5.5281 21.5806 5.17052C18.2545 4.81802 14.8728 5.60087 12.0589 7.37447C11.6941 7.6044 11.5848 8.0865 11.8147 8.45126C12.0446 8.8161 12.5267 8.92533 12.8915 8.69548C18.1957 5.35236 25.0011 6.11849 29.4415 10.5589C34.6469 15.7643 34.6469 24.234 29.4415 29.4394C24.2361 34.6449 15.7662 34.6449 10.5609 29.4394C6.1819 25.0604 5.40428 18.0906 8.71196 12.8666C8.94251 12.5023 8.83422 12.0199 8.46993 11.7892Z"
                               fill="#3CB371"
                             />
                             <path
                               d="M30.1499 20.7939H31.1127C31.5438 20.7939 31.8934 20.4443 31.8934 20.0132C31.8934 19.582 31.5438 19.2324 31.1127 19.2324H30.1499C29.7188 19.2324 29.3691 19.582 29.3691 20.0132C29.3691 20.4443 29.7187 20.7939 30.1499 20.7939Z"
                               fill="#3CB371"
                             />
                             <path
                               d="M8.10547 19.9878C8.10547 20.4189 8.45508 20.7685 8.88621 20.7685H9.84901C10.2801 20.7685 10.6298 20.4189 10.6298 19.9878C10.6298 19.5566 10.2801 19.207 9.84901 19.207H8.88621C8.45508 19.207 8.10547 19.5566 8.10547 19.9878Z"
                               fill="#3CB371"
                             />
                             <path
                               d="M20.7919 9.85097V8.88816C20.7919 8.45704 20.4423 8.10742 20.0112 8.10742C19.5801 8.10742 19.2305 8.45704 19.2305 8.88816V9.85097C19.2305 10.2821 19.5801 10.6317 20.0112 10.6317C20.4423 10.6317 20.7919 10.2821 20.7919 9.85097Z"
                               fill="#3CB371"
                             />
                             <path
                               d="M19.207 30.1499V31.1127C19.207 31.5438 19.5566 31.8934 19.9878 31.8934C20.4189 31.8934 20.7685 31.5438 20.7685 31.1127V30.1499C20.7685 29.7188 20.4189 29.3691 19.9878 29.3691C19.5566 29.3691 19.207 29.7187 19.207 30.1499Z"
                               fill="#3CB371"
                             />
                             <path
                               d="M16.0868 14.9821C15.7818 14.6773 15.2876 14.6773 14.9826 14.9821C14.6777 15.2869 14.6777 15.7813 14.9826 16.0863L17.6286 18.7323C17.4258 19.1101 17.3105 19.5417 17.3105 19.9996C17.3105 21.4827 18.517 22.6893 20.0001 22.6893C21.4832 22.6893 22.6898 21.4827 22.6898 19.9996C22.6898 19.5417 22.5744 19.1101 22.3717 18.7323L27.7106 13.3933C28.0155 13.0885 28.0155 12.5941 27.7106 12.2891C27.4057 11.9843 26.9115 11.9843 26.6064 12.2891L21.2675 17.6281C20.8896 17.4253 20.4581 17.31 20.0001 17.31C19.5422 17.31 19.1106 17.4254 18.7328 17.6281L16.0868 14.9821ZM21.1283 19.9996C21.1283 20.6217 20.6222 21.1278 20.0001 21.1278C19.378 21.1278 18.872 20.6217 18.872 19.9996C18.872 19.3775 19.378 18.8715 20.0001 18.8715C20.6222 18.8715 21.1283 19.3775 21.1283 19.9996Z"
                               fill="#3CB371"
                             />
                             <path
                               d="M10.5593 10.5593C10.7053 10.4141 10.7887 10.2126 10.7887 10.0073C10.7887 9.80197 10.7053 9.60132 10.5593 9.45532C10.4141 9.31018 10.2133 9.22656 10.0073 9.22656C9.80197 9.22656 9.60054 9.3101 9.45532 9.45532C9.31018 9.60054 9.22656 9.80197 9.22656 10.0073C9.22656 10.2134 9.3101 10.4141 9.45532 10.5593C9.60054 10.7044 9.80197 10.788 10.0073 10.788C10.2133 10.788 10.4141 10.7044 10.5593 10.5593Z"
                               fill="#3CB371"
                             />
                             <path
                               d="M25.4077 2.33296C25.6139 2.33296 25.8153 2.25012 25.9605 2.1042C26.1057 1.95899 26.1893 1.75826 26.1893 1.55222C26.1893 1.34689 26.1057 1.14546 25.9605 1.00024C25.8153 0.855101 25.6139 0.771484 25.4077 0.771484C25.2024 0.771484 25.0009 0.855023 24.8558 1.00024C24.7106 1.14546 24.627 1.34689 24.627 1.55222C24.627 1.75834 24.7105 1.95899 24.8558 2.1042C25.0009 2.25012 25.2024 2.33296 25.4077 2.33296Z"
                               fill="#3CB371"
                             />
                           </g>
                           <defs>
                             <clipPath id="clip0_1_36846">
                               <rect width="40" height="40" fill="white" />
                             </clipPath>
                           </defs>
                         </svg>
                       </div>
                       <div>
                         <h4>Activate Day</h4>
                         <!-- <p class="mb-0">6 days 5 Nights</p> -->
                         
                         <p class="mb-0" id="tourDuration"></p>
                       </div>
                       
                       
                       
                       <!-- Tour Date Meta -->
<!-- <div class="tour-single-meta">
  <div class="icon">
    <i class="fa-solid fa-calendar-days" style="font-size:30px;color:#3CB371;"></i>
  </div>
  <div>
    <h4>Travel Date</h4>
    <p class="mb-0" id="tourDates"></p>
  </div>
</div>
 -->                     </div>

                     <!-- Button -->
                  <!--    <a href="#" class="btn btn-primary"
                       >Rs. 31797/- Per Person <i class="icon-arrow-right"></i
                     ></a> -->
                     
                     
                     <a href="#" class="btn btn-primary" id="tourPriceBtn"></a>
                   </div>

                   <div class="divider-sm"></div>
                 </div>

                 <div class="divider-sm"></div>

                 <div class="row g-5">
                   <div class="col-12 col-lg-8">
                     <!-- Tour Details Content -->
                     <div class="tour-details-content">
                       <h2>Overview</h2>
                       
                       
                       <!-- <p id="tourDescription"></p> -->
                       
                       <div id="tourDescription"></div>
                       
                       <!-- <p>
                         Join Ananda Holidays on a spiritually uplifting journey to
                         the sacred shrines of Kedarnath and Badrinath, nestled in
                         the serene Himalayas. This Do Dham Yatra package offers a
                         harmonious blend of devotion, comfort, and scenic beauty.
                         With expert guidance, smooth transport, hygienic food, and
                         quality accommodation, every detail is taken care of.
                         Whether you're seeking divine blessings or a soulful
                         retreat, this pilgrimage promises peace, purity, and
                         unforgettable spiritual moments in the lap of nature.
                       </p>
                       <p>
                         Enjoy deluxe accommodations, hygienic meals, experienced
                         tour guides, and optional helicopter services for Kedarnath.
                         24/7 travel assistance, medical aid, and comfortable
                         transport ensure a safe and relaxed journey.
                       </p> -->

                       <h2>Experience the Inclusions</h2>
                      <!--  <ul class="list-unstyled"> -->
                       <ul class="list-unstyled" id="tourInclusions"></ul>
                       
        <!--                  <li>
                           <i class="ti ti-rosette-discount-check"></i>
                           1 Night Stay in Haridwar/Rishikesh
                         </li>
                         <li>
                           <i class="ti ti-rosette-discount-check"></i>
                           2 Nights Stay in Guptkashi
                         </li>
                         <li>
                           <i class="ti ti-rosette-discount-check"></i>
                           1 Night Stay in Badrinath
                         </li>
                         <li>
                           <i class="ti ti-rosette-discount-check"></i> 1 Night Stay
                           in Rudraprayag
                         </li>
                         <li>
                           <i class="ti ti-rosette-discount-check"></i> 05 Breakfasts
                           & 05 Dinners
                         </li>
                         <li>
                           <i class="ti ti-rosette-discount-check"></i> Non-AC
                           Vehicle for all transfers & sightseeing
                         </li>
                         <li>
                           <i class="ti ti-rosette-discount-check"></i> Kedarnath
                           Helicopter Ticket (Subject to availability)
                         </li> -->
                       </ul>

                       <!-- <div class="row g-4">
                         <div class="col-6">
                           <img src="./shubham/dodham.webp" alt="" />
                         </div>
                         <div class="col-6">
                           <img src="./shubham/dodham.webp" alt="" />
                         </div>
                       </div> -->
                       
                       
                       <h2 id="exclusionTitle" style="display:none;">Tour Exclusions</h2>

<ul class="list-unstyled" id="tourExclusions"></ul>
                       
                       
                       <h2 id="servicesTitle" style="display:none;">Tour Services</h2>
<ul class="list-unstyled" id="tourServices"></ul>
                       
                       <div class="row g-4" id="tourImages"></div>
                     </div>
                     
                     
                     
                     
<!--                      <div class="contact-box">
  <i class="fa-solid fa-phone"></i>
  <span id="tour-phone"></span>
</div> -->







                     <div class="divider-sm"></div>
                   </div>

                   <div class="col-12 col-lg-4">
                     <div class="d-flex flex-column gap-5">
                       <!-- Widget -->
                       <div class="sidebar-widget">
                         <div class="h4 fw-bold mb-4">Tour Booking</div>

                        <!-- <form id="bookingForm">
                          <div class="row g-4">

                            <div class="col-12">
                              <div class="d-flex align-items-center gap-2">
                                <label class="form-label mb-0 text-heading">Name</label>
                                <input
                                  type="text"
                                  name="user_name"
                                  class="form-control p-0"
                                  style="height:35px;background-color:transparent;border:1px solid rgb(219,217,217);"
                                  required
                                />
                              </div>
                            </div>

                            <div class="col-12">
                              <div class="d-flex align-items-center gap-2">
                                <label class="form-label mb-0 text-heading">Phone</label>
                                <input
                                  type="text"
                                  name="user_phone"
                                  class="form-control p-0 bg-transparent"
                                  required
                                />
                              </div>
                            </div>

                            <div class="col-12">
                              <div class="d-flex align-items-center justify-content-between gap-2">
                                <label class="form-label mb-0 text-heading">Tickets</label>
                                <select
                                  name="tickets"
                                  class="touria-select2 bg-transparent"
                                  required
                                >
                                  <option value="">Select</option>
                                  <option value="1">1</option>
                                  <option value="2">2</option>
                                  <option value="3">3</option>
                                  <option value="4">4</option>
                                  <option value="5">5</option>
                                </select>
                              </div>
                            </div>

                            <div class="col-12">
                              <button type="submit" class="btn btn-primary w-100">
                                Book Now <i class="icon-arrow-right"></i>
                              </button>
                            </div>

                          </div>
                        </form> -->
                        
                        
                        
                        
                        
                        
                        
                        
                        
                       <form id="bookingForm">

<input type="hidden" id="tourId" name="tourId">

<div class="row g-4">

<div class="col-12">
<label>Name</label>
<input type="text" name="userName" class="form-control" required>
</div>

<div class="col-12">
<label>Email</label>
<input type="email" name="userEmail" class="form-control" required>
</div>

<div class="col-12">
<label>Phone</label>
<input type="text" name="userPhone" class="form-control" required>
</div>

<div class="col-12">
<label>Tickets</label>
<select name="tickets" class="form-control" required>
<option value="">Select</option>
<option value="1">1</option>
<option value="2">2</option>
<option value="3">3</option>
<option value="4">4</option>
<option value="5">5</option>
</select>
</div>

<div class="col-12">
<button type="submit" class="btn btn-primary w-100">
Book Now
</button>
</div>

</div>
</form>
                       </div>

                       <!-- Widget -->
                       <!-- <div class="map-widget">
                         <iframe
                           src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d179910.88752413213!2d78.89000000000001!3d30.7346267!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x39068aa6b8a9015d%3A0x7d59cc1f5d2c0abc!2sKedarnath%2C%20Uttarakhand%2C%20India!5e0!3m2!1sen!2sin!4v1746429272896!5m2!1sen!2sin"
                           allowfullscreen=""
                           loading="lazy"
                           referrerpolicy="no-referrer-when-downgrade"
                         ></iframe>
                       </div> 
                        -->
                        
                        
                        <div class="map-widget">
  <iframe id="tourMapFrame"></iframe>
</div>

                       
                       
                       
                       
                       
                       
                       
                       
                       
                     </div>
                   </div>
                 </div>
               </div>

               <!-- Divider -->
               <div class="divider"></div>
             </div>

<%@ include file="/WEB-INF/views/footer.jsp" %>

   

           </div>
         </div>

         <!-- ====== Scroll To Top ====== -->
         <!-- <button id="scrollTopButton" class="touria-scrolltop scrolltop-hide">
           <i class="icon-arrow-up"></i>
         </button> 
         
 -->
 
 
 <div class="social-wrapper">
    
    <button id="scrollTopButton" class="touria-scrolltop scrolltop-hide">
       <!--  <i class="icon-arrow-up"></i> -->
       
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
        
         
         <%@ include file="/WEB-INF/views/emailjs.jsp" %>
         
         
         
         
         
    <script>
    
    
    function isTourExpired(endDateStr) {
    	  if (!endDateStr) return false;

    	  const today = new Date();
    	  const endDate = new Date(endDateStr);

    	  today.setHours(0,0,0,0);
    	  endDate.setHours(0,0,0,0);

    	  return endDate < today;
    	}


    
    

 async function loadTourDetails() {

   const params = new URLSearchParams(window.location.search);
   const id = params.get("id");

   if (!id) {
     console.error("Tour ID missing from URL");
     return;
   }

   try {
     const response = await fetch("http://localhost:8081/api/tours/" + id);
     if (!response.ok) throw new Error("HTTP " + response.status);
     const tour = await response.json();
     
     
     const isExpired = isTourExpired(tour.tourEndingDate);

     const bookingBtn = document.querySelector("#bookingForm button");
     const form = document.getElementById("bookingForm");

     if (isExpired) {

       bookingBtn.disabled = true;
       bookingBtn.innerText = "Booking Closed";
       bookingBtn.style.background = "#ccc";
       bookingBtn.style.cursor = "not-allowed";

       const msg = document.createElement("p");
       msg.style.color = "red";
       msg.style.marginTop = "10px";
       msg.innerText = "This tour is no longer available for booking.";

       form.appendChild(msg);
     }
     
    

     console.log("✅ Tour loaded:", tour);
     
     
     window.currentTour = tour;

     /* ── IDs ── */
     document.getElementById("tourId").value = tour.id;

     /* ── Title & Name ── */
     document.getElementById("tourTitle").innerText  = tour.tourName || "";
     document.getElementById("tourName").innerText   = tour.tourName || "";

     /* ── Meta ── */
     document.getElementById("tourLocationMeta").innerText = tour.tourLocation || "";
     document.getElementById("tourLocationTop").innerHTML =
    	  '<i class="ti ti-map-pin text-primary"></i> ' + (tour.tourLocation || "");
     
     
     document.getElementById("tourType").innerText         = formatTourType(tour.tourType || "");
     document.getElementById("tourDuration").innerText     =
       (tour.tourDays || 0) + " Days " + (tour.tourNights || 0) + " Nights";
     
     
     
     /* ── Travel Dates ── */
     function formatDate(dateStr) {
       if (!dateStr) return "";
       const date = new Date(dateStr);
       return date.toLocaleDateString("en-IN", {
         day: "numeric",
         month: "short",
         year: "numeric"
       });
     }

     const startDate = formatDate(tour.tourStartingDate);
     const endDate   = formatDate(tour.tourEndingDate);

     const dateElement = document.getElementById("tourDates");

     if (dateElement) {
       if (startDate && endDate) {
         dateElement.innerText = startDate + " - " + endDate;
       } else {
         dateElement.innerText = "Dates not available";
       }
     }
     
     
     
     
     

  // ✅ ADD THIS (for top header date)
  const topDateEl = document.getElementById("tourDateTop");

  if (topDateEl) {
    if (startDate && endDate) {
      topDateEl.innerHTML =
        '<i class="ti ti-calendar"></i> ' + startDate + " - " + endDate;
    } else {
      topDateEl.innerHTML =
        '<i class="ti ti-calendar"></i> Dates not available';
    }
  }

     /* ── Price button ── */
     const priceBtn = document.getElementById("tourPriceBtn");
     if (priceBtn) {
       priceBtn.innerHTML =
         "&#8377; " + Number(tour.tourPrice).toLocaleString("en-IN") +
         " / Per Person <i class='icon-arrow-right'></i>";
     }

     /* ── Description ── */
     const descEl = document.getElementById("tourDescription");
     if (descEl) {
       descEl.innerHTML = tour.tourDescription
         ? tour.tourDescription.replace(/\n/g, "<br><br>")
         : "<p>No description available.</p>";
     }

     /* ── Inclusions (dynamic) ── */
     renderList("tourInclusions", tour.tourInclusions);
     
     renderList("tourExclusions", tour.tourExclusions, "exclusionTitle");
     
     renderList("tourServices", tour.tourServices, "servicesTitle");
     
     


     /* ── Images ──
        API may return field as "tourImages" or "imageUrls" — handle both */
/*      const images = tour.tourImages || tour.imageUrls || [];
     const imageContainer = document.getElementById("tourImages");
     if (imageContainer) {
       if (images.length === 0) {
         imageContainer.innerHTML = ""; // nothing — keep layout clean
       } else {
         imageContainer.innerHTML = images.map(function(url) {
           return (
             '<div class="col-6 col-md-4">' +
               '<div class="destination-image">' +
                 '<img src="' + escHtml(url) + '" ' +
                      'alt="Tour image" ' +
                      'loading="lazy" ' +
                      'onerror="this.parentElement.parentElement.style.display=\'none\'">' +
               '</div>' +
             '</div>'
           );
         }).join("");
       }
     } */
     
     
    
     
     const API_BASE = "http://localhost:8081";

     function resolveImg(raw) {
       if (!raw) return null;
       if (raw.startsWith("http")) return raw;
       const filename = raw.split("/").pop();
       return API_BASE + "/api/images/tours/" + filename;
     }

     const images = tour.tourImages || tour.imageUrls || [];
     const imageContainer = document.getElementById("tourImages");
     if (imageContainer) {
       if (images.length === 0) {
         imageContainer.innerHTML = "";
       } else {
         imageContainer.innerHTML = images.map(function(raw) {
           const url = resolveImg(raw);
           return (
             '<div class="col-6 col-md-4">' +
               '<div class="destination-image">' +
                 '<img src="' + escHtml(url) + '" ' +
                      'alt="Tour image" ' +
                      'loading="lazy" ' +
                      'onerror="this.parentElement.parentElement.style.display=\'none\'">' +
               '</div>' +
             '</div>'
           );
         }).join("");
       }
     }
     
     
       
    /*  document.getElementById("tour-phone").innerText = tour.tourHelplineNumber || "Not Available"; */
    
    
    
    


     /* ── Map embed ── */
     /* if (tour.tourMapEmbedUrl) {
       const mapFrame = document.querySelector(".map-widget iframe");
       if (mapFrame) mapFrame.src = tour.tourMapEmbedUrl;
     } */
     
     
     
     const mapFrame = document.getElementById("tourMapFrame");

     if (mapFrame && tour.tourMapEmbedUrl) {
         mapFrame.src = tour.tourMapEmbedUrl;
     }

   } catch (error) {
     console.error("❌ Tour load error:", error);
   }
 }

 /* ── Helpers ── */
 function escHtml(str) {
   return String(str)
     .replace(/&/g, "&amp;")
     .replace(/"/g, "&quot;")
     .replace(/</g, "&lt;")
     .replace(/>/g, "&gt;");
 }

 function formatTourType(type) {
   // "HILL_STATION" → "Hill Station"
   return type.replace(/_/g, " ").replace(/\w\S*/g, function(w) {
     return w.charAt(0).toUpperCase() + w.slice(1).toLowerCase();
   });
 }

/*  function renderList(containerId, items) {
   const el = document.getElementById(containerId);
   if (!el || !Array.isArray(items) || items.length === 0) return;
   el.innerHTML = items.map(function(item) {
     return '<li><i class="ti ti-rosette-discount-check"></i> ' + escHtml(item) + '</li>';
   }).join("");
 } */
 
 
 
 function renderList(containerId, items, titleId) {

	  const el = document.getElementById(containerId);

	  if (!el || !Array.isArray(items) || items.length === 0) {
	      if(titleId){
	          document.getElementById(titleId).style.display = "none";
	      }
	      return;
	  }

	  if(titleId){
	      document.getElementById(titleId).style.display = "block";
	  }

	  el.innerHTML = items.map(function(item) {
	    return '<li><i class="ti ti-rosette-discount-check"></i> ' + escHtml(item) + '</li>';
	  }).join("");
	}
 
 
 
 
 
 
 
 
 
 
 
 

 window.addEventListener("load", loadTourDetails);


 /* ══════════════════════════════════════════════════
    BOOKING FORM — unchanged except error logging
 ══════════════════════════════════════════════════ */
 document.getElementById("bookingForm").addEventListener("submit", async function(e) {
	 
	 
	 
	 const tour = window.currentTour;
	 
	 
	 
	 
	  if (isTourExpired(tour.tourEndingDate)) {
		    e.preventDefault();

		    Swal.fire({
		      title: "Booking Closed",
		      text: "This tour has already ended. You cannot book it.",
		      icon: "warning"
		    });

		    return;
		  }

   e.preventDefault();
   const form = e.target;

   const bookingData = {
     customerName:     form.userName.value,
     /* customerEmail:    "test@gmail.com", */
     
     
     customerEmail: form.userEmail.value,
     customerPhone:    form.userPhone.value,
     numberOfAdults:   parseInt(form.tickets.value),
     numberOfChildren: 0,
    /*  tourId:           parseInt(document.getElementById("tourId").value), */
     
     
     tourId: window.currentTour.id,
     specialRequests:  ""
   };

   console.log("📤 Booking Data:", bookingData);

   try {
     const response = await fetch("http://localhost:8081/api/bookings", {
       method: "POST",
       headers: { "Content-Type": "application/json" },
       body: JSON.stringify(bookingData)
     });

     if (response.ok) {
    /*    alert("Booking Successful!"); */
    
    Swal.fire({
    title: "Booking Successful!",
    text: "Your tour has been booked successfully.",
    icon: "success",
    confirmButtonText: "Awesome!",
    background: "#ffffff",
    /* backdrop: `
        rgba(0,0,0,0.6)
        url("https://media.giphy.com/media/111ebonMs90YLu/giphy.gif")
        center top
        no-repeat
    `, */
    showClass: {
        popup: 'animate__animated animate__zoomIn'
    },
    hideClass: {
        popup: 'animate__animated animate__fadeOut'
    }
});
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
       form.reset();
     } else {
       const err = await response.text();
       console.error("❌ Booking failed:", err);
       alert("Booking Failed: " + err);
     }

   } catch (error) {
     console.error("❌ Booking error:", error);
     alert("Server error");
   }

 });
 
 
 
 
 
 
 


</script>
       </body>
     </html>
