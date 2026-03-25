<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trip Glow Login</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,700;1,400&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
    
    
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
  <style>


*{
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: 'DM Sans', sans-serif;
        overflow: hidden;
        position: relative;
    }

    .bg {
        position: fixed;
        inset: 0;
        z-index: 0;
        animation: slowZoom 22s ease-in-out infinite alternate;
        transition: background-image 0.8s ease;
    }

    .bg.login-bg {
        background: url("images/photo-1469854523086-cc02fe5d8800.jpg.jpeg");
        background-position: center;
        background-repeat: no-repeat;
        background-size: cover;
    }

    .bg.signup-bg {
        background: url("images/logo-old.jpeg");
         background-position: center;
        background-repeat: no-repeat;
        background-size: cover;
    }

    @keyframes slowZoom {
        from {
            transform: scale(1);
        }

        to {
            transform: scale(1.07);
        }
    }

    .bg::after {
        content: '';
        position: absolute;
        inset: 0;
        background:
            radial-gradient(ellipse at 25% 65%, rgba(13, 110, 138, 0.3) 0%, transparent 55%),
            linear-gradient(155deg, rgba(0, 0, 0, 0.52) 0%, rgba(0, 35, 20, 0.58) 100%);
    }

    .bokeh {
        position: fixed;
        inset: 0;
        z-index: 1;
        pointer-events: none;
        overflow: hidden;
    }

    .bokeh span {
        position: absolute;
        border-radius: 50%;
        background: rgba(255, 255, 255, 0.05);
        animation: floatUp linear infinite;
    }

    .bokeh span:nth-child(1) {
        width: 7px;
        height: 7px;
        left: 8%;
        animation-duration: 13s;
        top: 90%;
    }

    .bokeh span:nth-child(2) {
        width: 11px;
        height: 11px;
        left: 22%;
        animation-duration: 17s;
        animation-delay: 3s;
        top: 95%;
    }

    .bokeh span:nth-child(3) {
        width: 5px;
        height: 5px;
        left: 50%;
        animation-duration: 11s;
        animation-delay: 1s;
        top: 92%;
    }

    .bokeh span:nth-child(4) {
        width: 9px;
        height: 9px;
        left: 70%;
        animation-duration: 15s;
        animation-delay: 5s;
        top: 88%;
    }

    .bokeh span:nth-child(5) {
        width: 6px;
        height: 6px;
        left: 85%;
        animation-duration: 19s;
        animation-delay: 2s;
        top: 96%;
    }

    @keyframes floatUp {
        to {
            transform: translateY(-110vh) rotate(360deg);
            opacity: 0;
        }
    }

    .wrapper {
        position: relative;
        z-index: 10;
        width: 1060px;
        max-width: 96vw;
        display: flex;
        border-radius: 28px;
        overflow: hidden;
        box-shadow: 0 40px 100px rgba(0, 0, 0, 0.6), 0 0 0 1px rgba(255, 255, 255, 0.1);
        animation: rise 0.9s cubic-bezier(0.16, 1, 0.3, 1) both;
    }

    @keyframes rise {
        from {
            opacity: 0;
            transform: translateY(40px) scale(0.97);
        }

        to {
            opacity: 1;
            transform: translateY(0) scale(1);
        }
    }

    .left {
        flex: 1.1;
        padding: 54px 50px;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        color: white;
        position: relative;
        background: linear-gradient(160deg, rgba(0, 0, 0, 0.18), rgba(0, 40, 30, 0.3));
        backdrop-filter: blur(14px);
        -webkit-backdrop-filter: blur(14px);
        border-right: 1px solid rgba(255, 255, 255, 0.1);
        transition: all 0.5s ease;
    }

    .left::before {
        content: '';
        position: absolute;
        top: 0;
        right: 0;
        width: 2px;
        height: 100%;
        background: linear-gradient(to bottom, transparent, #2ecc71, transparent);
    }

    .left-content {
        transition: opacity 0.4s ease, transform 0.4s ease;
    }

    .left-content.hidden {
        opacity: 0;
        pointer-events: none;
        position: absolute;
        transform: translateY(10px);
    }

    .left-content.visible {
        opacity: 1;
        pointer-events: auto;
        position: relative;
        transform: translateY(0);
    }

    .pill {
        display: inline-flex;
        align-items: center;
        gap: 8px;
        background: rgba(46, 204, 113, 0.16);
        border: 1px solid rgba(46, 204, 113, 0.45);
        color: #7ef5a8;
        font-size: 10px;
        font-weight: 600;
        letter-spacing: 2.5px;
        text-transform: uppercase;
        padding: 7px 16px;
        border-radius: 50px;
        width: fit-content;
        margin-bottom: 22px;
    }

    .pill i {
        font-size: 8px;
        animation: blink 2s infinite;
    }

    @keyframes blink {

        0%,
        100% {
            opacity: 1
        }

        50% {
            opacity: 0.3
        }
    }

    .left h1 {
        font-family: 'Playfair Display', serif;
        font-size: 50px;
        font-weight: 700;
        line-height: 1.13;
        margin-bottom: 18px;
    }

    .left h1 em {
        font-style: italic;
        font-weight: 400;
        color: #2ecc71;
    }

    .wave-line {
        width: 55px;
        height: 3px;
        background: linear-gradient(90deg, #2ecc71, transparent);
        border-radius: 2px;
        margin-bottom: 18px;
    }

    .tagline {
        font-size: 13px;
        font-weight: 300;
        opacity: 0.62;
        line-height: 1.8;
        margin-bottom: 24px;
    }

    .icons-strip {
        display: flex;
        gap: 10px;
        flex-wrap: wrap;
    }

    .icon-chip {
        display: flex;
        align-items: center;
        gap: 7px;
        background: rgba(255, 255, 255, 0.07);
        border: 1px solid rgba(255, 255, 255, 0.12);
        border-radius: 8px;
        padding: 8px 13px;
        font-size: 11px;
        color: rgba(255, 255, 255, 0.72);
        font-weight: 500;
    }

    .icon-chip i {
        color: #2ecc71;
        font-size: 12px;
    }

    .left footer {
        font-size: 11px;
        opacity: 0.32;
        letter-spacing: 0.3px;
    }

    .right {
        flex: 1;
        background: rgba(255, 255, 255, 0.96);
        display: flex;
        align-items: center;
        justify-content: center;
        position: relative;
        overflow: hidden;
        padding: 36px 0;
    }

    .right::before {
        content: '';
        position: absolute;
        bottom: -70px;
        right: -70px;
        width: 230px;
        height: 230px;
        border-radius: 50%;
        background: radial-gradient(circle, rgba(46, 204, 113, 0.08), transparent 70%);
    }

    .right::after {
        content: '';
        position: absolute;
        top: -40px;
        left: -40px;
        width: 160px;
        height: 160px;
        border-radius: 50%;
        background: radial-gradient(circle, rgba(13, 110, 138, 0.06), transparent 70%);
    }

    .login-box {
        width: 360px;
        position: relative;
        z-index: 1;
    }

    .form-panel {
        transition: opacity 0.35s ease, transform 0.35s ease;
    }

    .form-panel.hidden {
        opacity: 0;
        pointer-events: none;
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        transform: translateY(12px);
    }

    .form-panel.visible {
        opacity: 1;
        pointer-events: auto;
        position: relative;
        transform: translateY(0);
    }

    .logo-upload-area {
        display: flex;
        flex-direction: column;
        align-items: center;
        margin-bottom: 20px;
    }

    .logo-drop {
        display: flex;
        align-items: center;
        justify-content: center;
        filter: invert(1);
    }

    .logo-drop img {
        width: 130px;
        height: auto;
        object-fit: contain;
        display: block;
        transition: opacity 0.4s ease;
    }

    .logo-label {
        margin-top: 10px;
        font-size: 11px;
        color: #bbb;
        letter-spacing: 1px;
        text-transform: uppercase;
        font-weight: 500;
    }

    .brand-name {
        margin-top: 6px;
        font-family: 'Playfair Display', serif;
        font-size: 20px;
        font-weight: 700;
        letter-spacing: 3px;
        color: #1a1a1a;
    }

    .brand-name span {
        color: #2ecc71;
        font-style: italic;
    }

    .brand-sub {
        font-size: 9px;
        letter-spacing: 5px;
        color: #aaa;
        margin-top: 2px;
    }

    .box-heading {
        display: flex;
        align-items: center;
        gap: 10px;
        margin-bottom: 18px;
    }

    .box-heading::before,
    .box-heading::after {
        content: '';
        flex: 1;
        height: 1px;
        background: linear-gradient(to right, transparent, #e8e8e8, transparent);
    }

    .box-heading span {
        font-size: 10px;
        font-weight: 600;
        letter-spacing: 2.5px;
        color: #aaa;
        white-space: nowrap;
    }

    .field {
        position: relative;
        margin-bottom: 13px;
    }

    .field .ico {
        position: absolute;
        left: 14px;
        top: 50%;
        transform: translateY(-50%);
        color: #ccc;
        font-size: 13px;
        transition: color 0.3s;
        pointer-events: none;
    }

    .field input {
        width: 100%;
        padding: 13px 14px 13px 40px;
        border: 1.5px solid #efefef;
        border-radius: 12px;
        font-family: 'DM Sans', sans-serif;
        font-size: 13px;
        color: #333;
        background: #f9f9f9;
        outline: none;
        transition: all 0.3s;
    }

    .field input::placeholder {
        color: #c5c5c5;
    }

    .field input:focus {
        border-color: #2ecc71;
        background: #fff;
        box-shadow: 0 0 0 4px rgba(46, 204, 113, 0.1);
    }

    .field:focus-within .ico {
        color: #2ecc71;
    }

    .login-btn {
        width: 100%;
        padding: 14px;
        background: linear-gradient(135deg, #2ecc71, #1a9e50);
        color: white;
        border: none;
        border-radius: 12px;
        font-family: 'DM Sans', sans-serif;
        font-weight: 600;
        font-size: 13px;
        letter-spacing: 2px;
        cursor: pointer;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        transition: all 0.3s;
        box-shadow: 0 6px 22px rgba(46, 204, 113, 0.35);
        position: relative;
        overflow: hidden;
    }

    .login-btn::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.15), transparent);
        transition: left 0.5s;
    }

    .login-btn:hover::before {
        left: 100%;
    }

    .login-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 12px 30px rgba(46, 204, 113, 0.4);
    }

    .login-btn:active {
        transform: translateY(0);
    }

    .create {
        font-size: 12px;
        text-align: center;
        color: #aaa;
        margin-top: 16px;
    }

    .create a {
        color: #1a9e50;
        text-decoration: none;
        font-weight: 600;
        cursor: pointer;
    }

    .create a:hover {
        text-decoration: underline;
    }

    /* ═══════════════════════════
       RESPONSIVE — TABLET (≤768px)
    ═══════════════════════════ */
    @media (max-width: 768px) {

        body {
            align-items: flex-start;
            overflow-y: auto;
            padding: 20px 0;
        }

        .wrapper {
            flex-direction: column;
            width: 92vw;
            border-radius: 20px;
            margin: 16px auto;
        }

        .left {
            padding: 32px 28px 24px;
            border-right: none;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            min-height: unset;
        }

        .left::before {
            width: 100%;
            height: 2px;
            top: unset;
            bottom: 0;
            right: 0;
            background: linear-gradient(to right, transparent, #2ecc71, transparent);
        }

        .left h1 {
            font-size: 32px;
        }

        .tagline {
            font-size: 12px;
            margin-bottom: 16px;
        }

        .icons-strip {
            gap: 8px;
        }

        .icon-chip {
            padding: 6px 10px;
            font-size: 10px;
        }

        .left footer {
            margin-top: 20px;
        }

        .right {
            padding: 28px 20px;
        }

        .login-box {
            width: 100%;
        }

        .logo-drop img {
            width: 100px;
        }

        .brand-name {
            font-size: 17px;
        }
    }

    /* ═══════════════════════════
       RESPONSIVE — MOBILE (≤480px)
    ═══════════════════════════ */
    @media (max-width: 480px) {

        body {
            padding: 12px 0;
        }

        .wrapper {
            width: 96vw;
            border-radius: 16px;
            margin: 8px auto;
        }

        .left {
            padding: 24px 20px 20px;
        }

        .left h1 {
            font-size: 26px;
        }

        .pill {
            font-size: 9px;
            padding: 5px 12px;
            letter-spacing: 1.8px;
        }

        .tagline {
            font-size: 11.5px;
        }

        .wave-line {
            margin-bottom: 12px;
        }

        .icons-strip {
            gap: 6px;
        }

        .icon-chip {
            padding: 5px 9px;
            font-size: 10px;
            gap: 5px;
        }

        .right {
            padding: 24px 16px;
        }

        .logo-drop img {
            width: 85px;
        }

        .brand-name {
            font-size: 15px;
            letter-spacing: 2px;
        }

        .brand-sub {
            letter-spacing: 3px;
        }

        .box-heading span {
            font-size: 9px;
            letter-spacing: 2px;
        }

        .field input {
            font-size: 13px;
            padding: 12px 12px 12px 38px;
        }

        .field .ico {
            font-size: 12px;
            left: 12px;
        }

        .login-btn {
            font-size: 12px;
            padding: 13px;
            letter-spacing: 1.5px;
        }

        .terms-row label {
            font-size: 11px;
        }

        .create {
            font-size: 11.5px;
        }
    }
    
    
    
    
    
    
    
    
    
    
    
    
    /* SweetAlert Custom Theme */

.swal2-popup {
    border-radius: 15px !important;
    padding: 30px !important;
    font-family: 'Poppins', sans-serif;
}

.swal2-title {
    font-size: 26px !important;
    font-weight: 600;
    color: #2c3e50;
}

.swal2-html-container {
    font-size: 16px;
    color: #555;
}

.swal2-confirm {
    background: linear-gradient(45deg,#ff7a18,#ffb347) !important;
    border: none !important;
    padding: 10px 25px !important;
    font-size: 16px !important;
    border-radius: 25px !important;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
}

.swal2-confirm:hover {
    transform: scale(1.05);
    transition: 0.3s;
}
  </style>
</head>

<body>

    <div class="bg login-bg"></div>
    <div class="bokeh">
        <span></span><span></span><span></span><span></span><span></span>
    </div>

    <div class="wrapper">

        <!-- LEFT -->
        <div class="left">
            <div class="left-content visible">
                <div>
                    <div class="pill"><i class="fas fa-circle"></i> Discover Tours</div>
                    <h1>EXPLORE<br><em>Ananda Holidays</em><br>WITH<br>Endless Adventures</h1>
                    <div class="wave-line"></div>
                    <p class="tagline">Crystal beaches, ancient temples &<br>misty highlands — your journey begins here.</p>
                    <div class="icons-strip">
                        <div class="icon-chip"><i class="fas fa-umbrella-beach"></i> Beaches</div>
                        <div class="icon-chip"><i class="fas fa-mountain"></i> Highlands</div>
                        <div class="icon-chip"><i class="fas fa-torii-gate"></i> Temples</div>
                    </div>
                </div>
            </div>
      <!--       <footer>© 2026 TripGlow™. All Rights Reserved.</footer> -->
        </div>

        <!-- RIGHT -->
        <div class="right">
            <div class="login-box">

                <div class="logo-upload-area">
                    <div class="logo-drop">
                        <img src="images/logo-old.jpeg" alt="Trip Glow">
                    </div>
                </div>

                <div class="box-heading"><span>LOGIN TO YOUR ACCOUNT</span></div>

                <div class="field">
    <i class="fas fa-envelope ico"></i>
    <input type="text" id="username" placeholder="Username">
</div>

<div class="field">
    <i class="fas fa-lock ico"></i>
    <input type="password" id="password" placeholder="Password">
</div>

<button class="login-btn" id="loginBtn" style="margin-top:6px;">
    <i class="fas fa-right-to-bracket"></i> LOG IN
</button>
            </div>
        </div>
    </div>








    <script>



document.getElementById("loginBtn").addEventListener("click", async function(){

const username = document.getElementById("username").value;
const password = document.getElementById("password").value;

const loginData = {
username: username,
password: password
};

console.log("Login Data:", loginData);

try{

const response = await fetch("http://localhost:8081/api/auth/login",{
method:"POST",
headers:{
"Content-Type":"application/json"
},
body: JSON.stringify(loginData)
});

if(response.ok){

const data = await response.json();

console.log("Login Success:", data);

// store token
localStorage.setItem("token", data.token);
localStorage.setItem("adminName", data.username);

/* alert("Login Successful"); */
 
 
Swal.fire({
    title: "Welcome Back!",
    text: "Login successful",
    icon: "success",
    confirmButtonText: "Explore Tours",
    background: "#ffffff",
    /* backdrop: `
        rgba(0,0,0,0.6)
        url("https://media.giphy.com/media/3o7btPCcdNniyf0ArS/giphy.gif")
        center top
        no-repeat
    `, */
    showClass: {
        popup: 'animate__animated animate__zoomIn'
    },
    hideClass: {
        popup: 'animate__animated animate__fadeOut'
    }
}).then(() => {
    /* window.location.href = "admin-dashboard.jsp"; */
    
	window.location.href = "admin-dashboard";
});


}else{

	Swal.fire({
	    title: "Login Failed",
	    text: "Invalid Username or Password",
	    icon: "error",
	    confirmButtonText: "Try Again",
	    background: "#ffffff",
/* 	    backdrop: `
	        rgba(0,0,0,0.6)
	        url("https://media.giphy.com/media/26tPghhb310muUkEw/giphy.gif")
	        center top
	        no-repeat
	    `, */
	    showClass: {
	        popup: 'animate__animated animate__shakeX'
	    },
	    hideClass: {
	        popup: 'animate__animated animate__fadeOut'
	    }
	});

}

}catch(error){

console.error("Login error:",error);
alert("Server Error");

}

});


    </script>

</body>
</html>