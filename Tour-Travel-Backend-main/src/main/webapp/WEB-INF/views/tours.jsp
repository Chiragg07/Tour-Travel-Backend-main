<!DOCTYPE html>
<html lang="en" data-theme="three">
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Ananda Holidays</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <script type="module" src="${pageContext.request.contextPath}/assets/main-C7XYgASq.js"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/main-DDi0A8kK.css" />

    <style>
      /* ── Brand overrides ── */
      .header-area .btn,
      .header-area .btn-primary { background:#F7921F !important; border-color:#F7921F !important; }
      .header-area .btn:hover   { background:#e68115 !important; border-color:#e68115 !important; }
      .main-menu ul li a:hover,
      .main-menu ul li.active a { color:#F7921F !important; }
      footer a:hover             { color:#F7921F !important; }
      .btn-primary               { background:#F7921F !important; border-color:#F7921F !important; }
      .btn-primary:hover         { background:#e68115 !important; border-color:#e68115 !important; }
      i, .icon, .theme-color     { color:white; }
      .border-theme,.theme-border{ border-color:#F7921F !important; }

      /* ── Destination card images ── */
      .destination-image         { width:100%; height:450px; overflow:hidden; border-radius:10px; }
      .destination-image img     { width:100%; height:100%; object-fit:cover; display:block; }
      .destination-content       { text-align:center; }
      .destination-content ul    { justify-content:center; }
      .destination-rattiing      { justify-content:center; }

      /* ── Social wrapper ── */
      .social-wrapper            { position:fixed; bottom:30px; right:30px; z-index:999; }
      #scrollTopButton           { position:relative; z-index:2; }
      .social-icons              { position:absolute; bottom:60px; right:0; display:flex; flex-direction:column; gap:10px; opacity:0; transform:translateY(20px); pointer-events:none; transition:.3s ease; }
      .social-wrapper:hover .social-icons { opacity:1; transform:translateY(0); pointer-events:auto; }
      .social-icons a            { width:40px; height:40px; border-radius:50%; display:flex; align-items:center; justify-content:center; color:white; font-size:16px; text-decoration:none; }
      .whatsapp  { background:#25D366; }
      .facebook  { background:#1877F2; }
      .instagram { background:#E4405F; }
      .youtube   { background:#FF0000; }
      .social-icons a:hover      { transform:scale(1.1); }

      /* ══════════════════════════════════════════
         TABS + FILTER SECTION
      ══════════════════════════════════════════ */

      .tour-controls {
        background: #fff;
        border-radius: 16px;
        box-shadow: 0 4px 24px rgba(0,0,0,.08);
        padding: 28px 28px 20px;
        margin-bottom: 36px;
      }

      /* ── Status Tabs ── */
      .tour-tabs {
        display: flex;
        gap: 8px;
        flex-wrap: wrap;
        margin-bottom: 24px;
        border-bottom: 2px solid #f0f0f0;
        padding-bottom: 4px;
      }

      .tour-tab-btn {
        position: relative;
        padding: 10px 22px;
        border: none;
        background: transparent;
        font-size: .9rem;
        font-weight: 600;
        color: #666;
        cursor: pointer;
        border-radius: 8px 8px 0 0;
        transition: color .2s, background .2s;
        display: flex;
        align-items: center;
        gap: 8px;
      }

      .tour-tab-btn .tab-badge {
        background: #e0e0e0;
        color: #555;
        font-size: .72rem;
        font-weight: 700;
        padding: 2px 8px;
        border-radius: 20px;
        transition: background .2s, color .2s;
        min-width: 24px;
        text-align: center;
      }

      .tour-tab-btn:hover { color: #F7921F; background: #fff7f0; }

      .tour-tab-btn.active {
        color: #F7921F;
        background: #fff7f0;
      }
      .tour-tab-btn.active::after {
        content: '';
        position: absolute;
        bottom: -6px;
        left: 0; right: 0;
        height: 3px;
        background: #F7921F;
        border-radius: 2px 2px 0 0;
      }
      .tour-tab-btn.active .tab-badge {
        background: #F7921F;
        color: #fff;
      }

      /* Dot indicators */
      .dot-upcoming  { width:8px; height:8px; border-radius:50%; background:#3b82f6; display:inline-block; flex-shrink:0; }
      .dot-ongoing   { width:8px; height:8px; border-radius:50%; background:#22c55e; display:inline-block; flex-shrink:0; }
      .dot-completed { width:8px; height:8px; border-radius:50%; background:#94a3b8; display:inline-block; flex-shrink:0; }
      .dot-all       { width:8px; height:8px; border-radius:50%; background:#F7921F; display:inline-block; flex-shrink:0; }

      /* ── Filter Row ── */
      .filter-row {
        display: grid;
        grid-template-columns: 1fr 1fr 1fr 1fr auto;
        gap: 12px;
        align-items: end;
      }

      @media (max-width: 991px) {
        .filter-row { grid-template-columns: 1fr 1fr; }
      }
      @media (max-width: 575px) {
        .filter-row { grid-template-columns: 1fr; }
        .tour-tabs  { gap: 4px; }
        .tour-tab-btn { padding: 8px 14px; font-size: .82rem; }
      }

      .filter-group {
        display: flex;
        flex-direction: column;
        gap: 6px;
      }

      .filter-group label {
        font-size: .78rem;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: .05em;
        color: #888;
      }

      .filter-input {
        padding: 10px 14px;
        border: 1.5px solid #e8e8e8;
        border-radius: 10px;
        font-size: .88rem;
        color: #333;
        background: #fafafa;
        transition: border-color .2s, box-shadow .2s;
        outline: none;
        width: 100%;
      }
      .filter-input:focus {
        border-color: #F7921F;
        box-shadow: 0 0 0 3px rgba(247,146,31,.12);
        background: #fff;
      }

      .filter-search-btn {
        padding: 10px 24px;
        background: #F7921F;
        color: #fff;
        border: none;
        border-radius: 10px;
        font-size: .88rem;
        font-weight: 700;
        cursor: pointer;
        display: flex;
        align-items: center;
        gap: 8px;
        white-space: nowrap;
        transition: background .2s, transform .15s;
        align-self: flex-end;
      }
      .filter-search-btn:hover { background: #e68115; transform: translateY(-1px); }

      .filter-reset-link {
        font-size: .8rem;
        color: #F7921F;
        cursor: pointer;
        text-decoration: underline;
        background: none;
        border: none;
        padding: 0;
        margin-top: 8px;
        display: inline-block;
      }

      /* ── Price Range Row ── */
      .price-range-row {
        display: flex;
        gap: 8px;
        align-items: center;
      }
      .price-range-row .filter-input { flex: 1; }
      .price-range-row span { color: #aaa; font-size: .8rem; white-space: nowrap; }

      /* ── No Results ── */
      .no-results {
        grid-column: 1 / -1;
        text-align: center;
        padding: 60px 20px;
        color: #999;
        width: 100%;
      }
      .no-results i { font-size: 3rem; margin-bottom: 16px; display: block; color: #ddd; }
      .no-results p { font-size: 1.05rem; margin: 0; }

      /* ── Loading skeleton ── */
      .skeleton-card {
        background: #fff;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 2px 12px rgba(0,0,0,.06);
      }
      .skeleton-img  { height: 200px; background: linear-gradient(90deg,#f0f0f0 25%,#e0e0e0 50%,#f0f0f0 75%); background-size: 200% 100%; animation: shimmer 1.4s infinite; }
      .skeleton-body { padding: 18px; }
      .skeleton-line { height: 14px; background: linear-gradient(90deg,#f0f0f0 25%,#e0e0e0 50%,#f0f0f0 75%); background-size: 200% 100%; animation: shimmer 1.4s infinite; border-radius: 6px; margin-bottom: 10px; }
      .skeleton-line.short { width: 60%; }
      @keyframes shimmer { 0%{background-position:200% 0} 100%{background-position:-200% 0} }

      /* ── Result count ── */
      .result-meta {
        display: flex;
        align-items: center;
        justify-content: space-between;
        margin-bottom: 20px;
        flex-wrap: wrap;
        gap: 8px;
      }
      .result-count {
        font-size: .88rem;
        color: #888;
      }
      .result-count strong { color: #333; }

      /* ── Tour card status badge ── */
      .trip-card { position: relative; overflow: hidden; }
      .tour-status-badge {
        position: absolute;
        top: 14px;
        left: 14px;
        padding: 4px 12px;
        border-radius: 20px;
        font-size: .72rem;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: .06em;
        z-index: 2;
        backdrop-filter: blur(6px);
      }
      .badge-upcoming  { background: rgba(59,130,246,.85); color: #fff; }
      .badge-ongoing   { background: rgba(34,197,94,.85);  color: #fff; }
      .badge-completed { background: rgba(100,116,139,.85); color: #fff; }
      
      
      
      
      
      
      
      
      
      @media (max-width: 600px) {
  .tour-controls {
    padding: 16px 12px 14px;
  }

  .filter-input {
    padding: 7px 9px;
    font-size: .82rem;
  }

  .filter-search-btn {
    padding: 7px 14px;
    font-size: .82rem;
  }

  .price-range-row {
    gap: 4px;
  }

  .price-range-row span {
    font-size: .72rem;
  }
}





 @media (max-width: 400px) {
  .tour-controls {
    padding: 16px 12px 14px;
  }

  .filter-input {
    padding: 7px 0px;
    font-size: .82rem;
  }

  .filter-search-btn {
    padding: 7px 14px;
    font-size: .82rem;
  }

  .price-range-row {
    gap: 4px;
  }e

  .price-range-row span {
    font-size: .72rem;
  }
}
    </style>
  </head>

  <body>
    <!-- Preloader -->
    <div class="preloader" id="preloader">
      <div class="spinner-grow" role="status">
        <span class="visually-hidden">Loading...</span>
      </div>
    </div>

    <!-- Popup Video -->
    <div id="videoPopup" class="video-popup-iframe">
      <div class="video-content">
        <span class="close-btn" id="videoCloseButton"><i class="ti ti-x"></i></span>
        <div class="ratio ratio-16x9">
          <iframe id="videoFrame" allowfullscreen></iframe>
        </div>
      </div>
    </div>

    <%@ include file="rightsideoffcanvas.jsp" %>
    <%@ include file="header.jsp" %>

    <div id="smooth-wrapper">
      <div id="smooth-content">

        <!-- Breadcrumb -->
        <div class="breadcrumb-section bg-img jarallax" style="background-image:url('assets/97-4pYTyMSj.jpg')">
          <div class="container">
            <div class="breadcrumb-content">
              <div class="divider"></div>
              <h2>Tour List</h2>
              <ul class="list-unstyled">
                <li><a href="/index">Home</a></li>
                <li>Tour List</li>
              </ul>
            </div>
          </div>
          <div class="divider"></div>
        </div>

        <!-- Tour List Section -->
        <section class="tour-list-section">
          <div class="divider"></div>
          <div class="container">

            <!-- ══ CONTROLS: Tabs + Filter ══ -->
            <div class="tour-controls">

              <!-- Status Tabs -->
              <div class="tour-tabs" id="tourTabs">
                <button class="tour-tab-btn active" data-tab="all" onclick="switchTab('all')">
                  <span class="dot-all"></span> All Tours <span class="tab-badge" id="badge-all">0</span>
                </button>
                <button class="tour-tab-btn" data-tab="upcoming" onclick="switchTab('upcoming')">
                  <span class="dot-upcoming"></span> Upcoming <span class="tab-badge" id="badge-upcoming">0</span>
                </button>
                <button class="tour-tab-btn" data-tab="ongoing" onclick="switchTab('ongoing')">
                  <span class="dot-ongoing"></span> Ongoing <span class="tab-badge" id="badge-ongoing">0</span>
                </button>
                <button class="tour-tab-btn" data-tab="completed" onclick="switchTab('completed')">
                  <span class="dot-completed"></span> Completed <span class="tab-badge" id="badge-completed">0</span>
                </button>
              </div>

              <!-- Filter Row -->
              <div class="filter-row">

                <div class="filter-group">
                  <label><i class="fa fa-search" style="color:#F7921F"></i> &nbsp;Search</label>
                  <input id="f-keyword" type="text" class="filter-input" placeholder="Tour name or keyword…" />
                </div>

                <div class="filter-group">
                  <label><i class="fa fa-map-marker-alt" style="color:#F7921F"></i> &nbsp;Destination</label>
                  <input id="f-destination" type="text" class="filter-input" placeholder="e.g. Manali, Goa…" />
                </div>

                <div class="filter-group">
                  <label><i class="fa fa-indian-rupee-sign" style="color:#F7921F"></i> &nbsp;Price Range</label>
                  <div class="price-range-row">
                    <input id="f-minprice" type="number" class="filter-input" placeholder="Min" min="0" />
                    <span>to</span>
                    <input id="f-maxprice" type="number" class="filter-input" placeholder="Max" min="0" />
                  </div>
                </div>

                <div class="filter-group">
                  <label><i class="fa fa-calendar" style="color:#F7921F"></i> &nbsp;Date Range</label>
                  <div class="price-range-row">
                    <input id="f-startdate" type="date" class="filter-input" />
                    <span>–</span>
                    <input id="f-enddate" type="date" class="filter-input" />
                  </div>
                </div>

                <div style="display:flex;flex-direction:column;gap:6px;align-items:flex-start">
                  <label style="visibility:hidden;font-size:.78rem">&nbsp;</label>
                  <button class="filter-search-btn" onclick="applyFilters()">
                    <i class="fa fa-sliders"></i> Filter
                  </button>
                  <button class="filter-reset-link" onclick="resetFilters()">Reset</button>
                </div>

              </div><!-- /filter-row -->
            </div><!-- /tour-controls -->

            <!-- Result meta -->
            <div class="result-meta">
              <p class="result-count" id="resultCount">Showing <strong>0</strong> tours</p>
            </div>

            <!-- Tour Cards Grid -->
            <div class="row g-4" id="tourContainer"></div>

          </div>
          <div class="divider"></div>
        </section>

        <%@ include file="footer.jsp" %>
      </div>
    </div>

    <!-- Social / Scroll -->
    <div class="social-wrapper">
      <button id="scrollTopButton" class="touria-scrolltop scrolltop-hide">
        <i class="fa-solid fa-earth-americas"></i>
      </button>
      <div class="social-icons">
        <a href="https://wa.me/9810611011" target="_blank" class="icon whatsapp"><i class="fab fa-whatsapp"></i></a>
        <a href="https://facebook.com"      target="_blank" class="icon facebook"><i class="fab fa-facebook-f"></i></a>
        <a href="https://instagram.com"     target="_blank" class="icon instagram"><i class="fab fa-instagram"></i></a>
        <a href="https://www.youtube.com/@anandaholidays" target="_blank" class="icon youtube"><i class="fab fa-youtube"></i></a>
      </div>
    </div>

    <%@ include file="emailjs.jsp" %>

    <script>
    /* ═══════════════════════════════════════════════════
       CONFIG — empty string = same origin, no CORS issue
    ═══════════════════════════════════════════════════ */
    const API_BASE = "";   // ✅ relative path — no more localhost:8081

    /* ═══════════════════════════════════════════════════
       STATE
    ═══════════════════════════════════════════════════ */
    let currentTab  = "all";
    let isFiltering = false;

    /* ═══════════════════════════════════════════════════
       IMAGE RESOLVER
    ═══════════════════════════════════════════════════ */
    function resolveImg(tourImages) {
      if (!tourImages || tourImages.length === 0)
        return "https://images.unsplash.com/photo-1507525428034-b723cf961d3e";
      const raw = tourImages[0];
      if (raw.startsWith("http")) return raw;
      const filename = raw.split("/").pop();
      return API_BASE + "/api/images/tours/" + filename;
    }

    /* ═══════════════════════════════════════════════════
       TAB SWITCH
    ═══════════════════════════════════════════════════ */
    function switchTab(tab) {
      currentTab = tab;
      document.querySelectorAll(".tour-tab-btn").forEach(btn => {
        btn.classList.toggle("active", btn.dataset.tab === tab);
      });
      resetFilters(false);
      fetchAndRender();
    }

    /* ═══════════════════════════════════════════════════
       BUILD API URL
    ═══════════════════════════════════════════════════ */
    function buildUrl() {
      const keyword     = document.getElementById("f-keyword").value.trim();
      const destination = document.getElementById("f-destination").value.trim();
      const minPrice    = document.getElementById("f-minprice").value.trim();
      const maxPrice    = document.getElementById("f-maxprice").value.trim();
      const startDate   = document.getElementById("f-startdate").value;
      const endDate     = document.getElementById("f-enddate").value;

      isFiltering = keyword || destination || minPrice || maxPrice || startDate || endDate;

      if (isFiltering) {
        const params = new URLSearchParams();
        if (keyword)     params.set("keyword",     keyword);
        if (destination) params.set("destination", destination);
        if (minPrice)    params.set("minPrice",    minPrice);
        if (maxPrice)    params.set("maxPrice",    maxPrice);
        if (startDate)   params.set("startDate",   startDate);
        if (endDate)     params.set("endDate",      endDate);
        return API_BASE + "/api/tours/search?" + params.toString();
      }

      if (currentTab === "upcoming")  return API_BASE + "/api/tours/upcoming";
      if (currentTab === "ongoing")   return API_BASE + "/api/tours/ongoing";
      if (currentTab === "completed") return API_BASE + "/api/tours/completed";
      return API_BASE + "/api/tours";
    }

    /* ═══════════════════════════════════════════════════
       STATUS BADGE
    ═══════════════════════════════════════════════════ */
    function getStatusBadge(tour) {
      if (!tour.tourStatus) return "";
      const s = tour.tourStatus.toLowerCase();
      if (s === "upcoming")  return '<span class="tour-status-badge badge-upcoming"><i class="fa fa-clock"></i> Upcoming</span>';
      if (s === "ongoing")   return '<span class="tour-status-badge badge-ongoing"><i class="fa fa-circle-dot"></i> Ongoing</span>';
      if (s === "completed") return '<span class="tour-status-badge badge-completed"><i class="fa fa-check-circle"></i> Completed</span>';
      return "";
    }

    /* ═══════════════════════════════════════════════════
       RENDER
    ═══════════════════════════════════════════════════ */
    function renderTours(tours) {
      const container = document.getElementById("tourContainer");
      container.innerHTML = "";

      document.getElementById("resultCount").innerHTML =
        "Showing <strong>" + tours.length + "</strong> tour" + (tours.length !== 1 ? "s" : "");

      if (tours.length === 0) {
        container.innerHTML =
          '<div class="no-results">' +
            '<i class="fa fa-compass"></i>' +
            '<p>No tours found for the selected filters.</p>' +
            '<button class="filter-reset-link mt-2" onclick="resetFilters()">Clear filters</button>' +
          '</div>';
        return;
      }

      tours.forEach(function(tour) {
        const image       = resolveImg(tour.tourImages);
        const name        = tour.tourName        || "";
        const destination = tour.tourDestination || "";
        const days        = tour.tourDays        || 0;
        const nights      = tour.tourNights      || 0;
        const price       = tour.tourPrice       || 0;
        const id          = tour.id;
        const badge       = getStatusBadge(tour);

        const card =
          '<div class="col-12 col-lg-4">' +
            '<div class="trip-card fadeInUp">' +
              badge +
              '<img src="' + image + '" alt="' + name + '" />' +
              '<div class="trip-body">' +
                '<h4 class="mb-4 trip-title">' + name + '</h4>' +
                '<div class="trip-meta d-flex align-items-center justify-content-between gap-3 gap-xxl-4">' +
                  '<ul class="list-unstyled d-flex flex-column gap-3">' +
                    '<li><i class="ti ti-map-pin-filled"></i> ' + destination + '</li>' +
                    '<li><i class="ti ti-clock"></i> ' + days + ' Days - ' + nights + ' Nights</li>' +
                  '</ul>' +
                  '<div class="line"></div>' +
                  '<div class="text-end">' +
                    '<h2 class="mb-0 trip-price">&#8377; ' + price + '</h2>' +
                  '</div>' +
                '</div>' +
                '<a href="/tour-description?id=' + id + '" class="btn btn-light w-100">Book Now</a>' +
              '</div>' +
            '</div>' +
          '</div>';

        container.insertAdjacentHTML("beforeend", card);
      });
    }

    /* ═══════════════════════════════════════════════════
       SKELETON LOADER
    ═══════════════════════════════════════════════════ */
    function showSkeletons() {
      const container = document.getElementById("tourContainer");
      var html = "";
      for (var i = 0; i < 6; i++) {
        html +=
          '<div class="col-12 col-lg-4">' +
            '<div class="skeleton-card">' +
              '<div class="skeleton-img"></div>' +
              '<div class="skeleton-body">' +
                '<div class="skeleton-line"></div>' +
                '<div class="skeleton-line short"></div>' +
                '<div class="skeleton-line"></div>' +
              '</div>' +
            '</div>' +
          '</div>';
      }
      container.innerHTML = html;
    }

    /* ═══════════════════════════════════════════════════
       FETCH & RENDER
    ═══════════════════════════════════════════════════ */
    async function fetchAndRender() {
      showSkeletons();
      try {
        const url      = buildUrl();
        const response = await fetch(url);
        const tours    = await response.json();
        console.log("Tours fetched:", tours.length, "from", url);
        renderTours(tours);
        updateBadges();
      } catch (error) {
        console.error("Error fetching tours:", error);
        document.getElementById("tourContainer").innerHTML =
          '<div class="no-results">' +
            '<i class="fa fa-exclamation-circle"></i>' +
            '<p>Could not load tours. Please try again later.</p>' +
          '</div>';
      }
    }

    /* ═══════════════════════════════════════════════════
       BADGE COUNTS
    ═══════════════════════════════════════════════════ */
    async function updateBadges() {
      const endpoints = {
        "all":       API_BASE + "/api/tours",
        "upcoming":  API_BASE + "/api/tours/upcoming",
        "ongoing":   API_BASE + "/api/tours/ongoing",
        "completed": API_BASE + "/api/tours/completed"
      };
      for (const tab in endpoints) {
        try {
          const r   = await fetch(endpoints[tab]);
          const arr = await r.json();
          const el  = document.getElementById("badge-" + tab);
          if (el) el.textContent = arr.length;
        } catch (e) { /* silently skip */ }
      }
    }

    /* ═══════════════════════════════════════════════════
       FILTER ACTIONS
    ═══════════════════════════════════════════════════ */
    function applyFilters() {
      fetchAndRender();
    }

    function resetFilters(reload) {
      if (reload === undefined) reload = true;
      document.getElementById("f-keyword").value     = "";
      document.getElementById("f-destination").value = "";
      document.getElementById("f-minprice").value    = "";
      document.getElementById("f-maxprice").value    = "";
      document.getElementById("f-startdate").value   = "";
      document.getElementById("f-enddate").value     = "";
      isFiltering = false;
      if (reload) fetchAndRender();
    }

    /* Enter key to search */
    document.querySelectorAll(".filter-input").forEach(function(input) {
      input.addEventListener("keydown", function(e) {
        if (e.key === "Enter") applyFilters();
      });
    });

    /* ═══════════════════════════════════════════════════
       INIT
    ═══════════════════════════════════════════════════ */
    window.onload = function() {
      fetchAndRender();
    };
    </script>
  </body>
</html>
