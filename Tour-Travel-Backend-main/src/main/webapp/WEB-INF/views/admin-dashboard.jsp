<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="true"%>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Ananda Holidays · Dashboard</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=DM+Sans:wght@300;400;500;600&family=Satisfy&display=swap" rel="stylesheet" />
  <style>
    *,*::before,*::after{margin:0;padding:0;box-sizing:border-box}
    :root{
      --orange:#f7921f;--orange-deep:#e07810;--orange-glow:rgba(247,146,31,.18);--orange-faint:rgba(247,146,31,.07);
      --dark:#141414;--mid:#3a3a3a;--muted:#6b7280;--border:#e8e2d9;--bg:#faf7f3;--white:#ffffff;
      --card-shadow:0 32px 80px -16px rgba(20,14,5,.13),0 8px 24px -6px rgba(20,14,5,.07);
      --field-radius:14px;--tr:0.25s cubic-bezier(.4,0,.2,1);
      --success:#22c55e;--danger:#ef4444;--info:#3b82f6;
    }
    body{font-family:"DM Sans",sans-serif;background:#f0f2f5;display:flex;height:100vh;overflow:hidden}
    body::before{content:"";display:none;position:fixed;inset:0;background:rgba(0,0,0,.52);backdrop-filter:blur(2px);z-index:90;opacity:0;transition:opacity .3s}
    body.nav-open::before{display:block;opacity:1}
    .wrap{position:relative;flex-shrink:0;z-index:100}
    nav{width:clamp(200px,25vw,250px);height:100vh;background:linear-gradient(160deg,#495055 0%,#2d3437 60%,#303639 100%);display:flex;flex-direction:column;overflow:hidden;transition:width .3s ease;box-shadow:4px 0 24px rgba(0,0,0,.45)}
    nav.closed{width:64px}
    .logo{display:flex;align-items:center;justify-content:center;gap:15px;padding:16px 14px;min-height:70px;background:rgba(6,6,6,.25);border-bottom:1px solid rgba(255,255,255,.08)}
    .logo img{width:100px;height:47px;border-radius:10px;flex-shrink:0;object-fit:cover;box-shadow:0 3px 10px rgba(0,0,0,.25);border:2px solid rgba(247,146,31,.5);transition:width .3s,opacity .25s;background:linear-gradient(135deg,var(--orange),var(--orange-deep))}
    nav.closed .logo img{width:0;opacity:0}
    .logo-text{overflow:hidden;white-space:nowrap;transition:opacity .25s,width .25s}
    nav.closed .logo-text{opacity:0;width:0}
    .logo-text h2{font-size:.92rem;font-weight:700;color:#fff;letter-spacing:.02em;font-family:"Satisfy",sans-serif}
    .logo-text small{font-size:.56rem;color:var(--orange);letter-spacing:.12em;text-transform:uppercase;font-weight:500}
    .tog{position:absolute;top:20px;right:-14px;width:28px;height:28px;border-radius:50%;background:#fff;border:2px solid var(--orange);color:var(--orange);cursor:pointer;display:grid;place-items:center;font-size:.72rem;z-index:10;box-shadow:0 2px 10px rgba(247,146,31,.35);transition:background .2s,transform .2s}
    .tog:hover{background:var(--orange);color:#fff;transform:scale(1.1)}
    .links{flex:1;padding:10px 8px;overflow-y:auto;scrollbar-width:none}
    .links::-webkit-scrollbar{display:none}
    .grp{font-size:.52rem;letter-spacing:.14em;text-transform:uppercase;color:rgba(255,255,255,.3);padding:14px 12px 5px;white-space:nowrap;font-weight:600;transition:opacity .2s,height .2s,padding .2s}
    nav.closed .grp{opacity:0;height:0;padding:0}
    nav a{display:flex;align-items:center;gap:12px;padding:10px 12px;border-radius:10px;color:rgba(255,255,255,.65);text-decoration:none;font-size:.81rem;font-weight:500;white-space:nowrap;position:relative;margin-bottom:2px;transition:background .2s,color .2s,transform .15s;cursor:pointer}
    nav a:hover{background:rgba(255,255,255,.1);color:#fff;transform:translateX(3px)}
    nav a.active{background:linear-gradient(135deg,var(--orange),var(--orange-deep));color:#fff;font-weight:600;box-shadow:0 4px 14px rgba(247,146,31,.4);transform:translateX(0)}
    nav a i{width:20px;text-align:center;flex-shrink:0;font-size:14px}
    .text{flex:1;overflow:hidden;transition:opacity .2s}
    nav.closed .text{opacity:0}
    .arr{font-size:10px!important;transition:transform .25s;width:auto!important}
    nav.closed .arr{display:none}
    .arr.open{transform:rotate(180deg)}
    .drop{max-height:0;overflow:hidden;transition:max-height .35s ease}
    .drop.open{max-height:200px}
    nav.closed .drop{display:none}
    .drop a{padding:8px 12px 8px 44px;font-size:.77rem;color:rgba(255,255,255,.45);font-weight:400;margin-bottom:0}
    .drop a:hover{color:#fff;background:rgba(255,255,255,.07);transform:none}
    .drop a.active{background:rgba(247,146,31,.25);color:var(--orange);box-shadow:none}
    nav.closed a:hover::after{content:attr(data-t);position:absolute;left:74px;top:50%;transform:translateY(-50%);background:#3d4448;color:#fff;padding:5px 12px;border-radius:8px;font-size:.73rem;white-space:nowrap;box-shadow:0 4px 16px rgba(0,0,0,.25);pointer-events:none;z-index:99;border-left:3px solid var(--orange)}
    .bottom{padding:10px 8px;border-top:1px solid rgba(255,255,255,.08);background:rgba(0,0,0,.1)}
    main{flex:1;display:flex;flex-direction:column;overflow:hidden;min-width:0}
    header{height:70px;background:#fff;display:flex;align-items:center;justify-content:space-between;padding:0 clamp(16px,3vw,28px);border-bottom:1px solid rgba(83,91,95,.1);flex-shrink:0;box-shadow:0 10px 20px rgba(16,0,0,.65);gap:12px}
    .title h3{font-size:clamp(1.4rem,4vw,2.2rem);font-weight:700;color:#1c1d1d;font-family:"Satisfy",sans-serif;line-height:1.1}
    .title span{font-size:clamp(.6rem,1.5vw,.78rem);color:rgba(231,146,10,.94);font-weight:900;text-transform:uppercase;letter-spacing:.1em;display:block}
    .hright{display:flex;align-items:center;gap:8px}
    .ibtn{width:38px;height:38px;background:#f5f6f7;border:1px solid rgba(83,91,95,.12);border-radius:10px;display:grid;place-items:center;color:#535b5f;cursor:pointer;transition:.2s;font-size:14px}
    .ibtn:hover{background:var(--orange-glow);border-color:var(--orange);color:var(--orange)}
    .btn{display:flex;flex-direction:column;align-items:center;gap:3px;background:linear-gradient(135deg,var(--orange),var(--orange-deep));border:none;border-radius:12px;padding:8px 20px 8px 16px;cursor:pointer;transition:.2s;box-shadow:0 4px 14px rgba(247,146,31,.35);white-space:nowrap}
    .btn:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(247,146,31,.45)}
    .btn b{font-size:.8rem;color:#fff;font-weight:600}
    .btn span{font-size:.58rem;color:rgba(255,255,255,.75)}
    .content{flex:1;overflow-y:auto;background:var(--bg);background-image:radial-gradient(ellipse 80% 60% at 70% -10%,rgba(247,146,31,.07) 0%,transparent 60%),radial-gradient(ellipse 50% 40% at 0% 80%,rgba(247,146,31,.05) 0%,transparent 55%);padding:clamp(16px,3vw,32px)}
    .view{display:none}
    .view.active{display:block}
    .card{background:var(--white);max-width:960px;width:100%;margin:0 auto;border-radius:24px;box-shadow:var(--card-shadow);overflow:hidden;animation:cardIn .5s cubic-bezier(.22,.8,.3,1) both}
    @keyframes cardIn{from{opacity:0;transform:translateY(24px)}to{opacity:1;transform:translateY(0)}}
    .card-hero{position:relative;background:linear-gradient(160deg,#495055 0%,#2d3437 60%,#303639 100%);padding:2.4rem 2.6rem 2rem;overflow:hidden}
    .card-hero::before{content:"";position:absolute;inset:0;background:radial-gradient(ellipse 55% 80% at 100% 50%,rgba(247,146,31,.22) 0%,transparent 65%),url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='%23f7921f' fill-opacity='0.04'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/svg%3E");pointer-events:none}
    .hero-badge{display:inline-flex;align-items:center;gap:7px;background:rgba(247,146,31,.18);border:1px solid rgba(247,146,31,.35);color:#ffc97a;font-size:.72rem;font-weight:600;letter-spacing:.12em;text-transform:uppercase;padding:.35rem .9rem;border-radius:40px;margin-bottom:1rem}
    .hero-title{font-family:"Playfair Display",serif;color:#fff;font-size:2.2rem;font-weight:700;line-height:1.15;letter-spacing:-.01em}
    .hero-title span{color:var(--orange)}
    .hero-sub{color:rgba(255,255,255,.52);font-size:.88rem;margin-top:.5rem;font-weight:300}
    .hero-deco{position:absolute;right:2.6rem;top:50%;transform:translateY(-50%);font-size:5rem;color:rgba(247,146,31,.75);line-height:1;pointer-events:none}
    .card-body{padding:2.2rem 2.6rem 2.6rem}
    .section-head{display:flex;align-items:center;gap:10px;margin:2rem 0 1.3rem;color:var(--dark);font-family:"Playfair Display",serif;font-size:1rem;font-weight:600}
    .section-head:first-child{margin-top:0}
    .section-head .sh-icon{width:30px;height:30px;background:var(--orange-faint);border:1px solid rgba(247,146,31,.22);border-radius:8px;display:grid;place-items:center;font-size:.75rem;color:var(--orange);flex-shrink:0}
    .section-head::after{content:"";flex:1;height:1px;background:var(--border);margin-left:6px}
    .grid-2{display:grid;grid-template-columns:1fr 1fr;gap:1.3rem 1.6rem}
    .col-2{grid-column:span 2}
    .field{display:flex;flex-direction:column;gap:7px}
    .field label{font-size:.82rem;font-weight:600;color:var(--mid);letter-spacing:.02em;display:flex;align-items:center;gap:7px}
    .field label i{color:var(--orange);font-size:.8rem;width:16px;text-align:center}
    .field input,.field select,.field textarea{font-family:"DM Sans",sans-serif;font-size:.95rem;color:var(--dark);background:#fdfaf7;border:1.5px solid var(--border);border-radius:var(--field-radius);padding:.76rem 1.05rem;transition:border-color var(--tr),box-shadow var(--tr),background var(--tr);outline:none;width:100%;resize:none}
    .field input:focus,.field select:focus,.field textarea:focus{border-color:var(--orange);background:var(--white);box-shadow:0 0 0 4px var(--orange-glow)}
    .field input::placeholder,.field textarea::placeholder{color:#b8b0a5;font-weight:300}
    .field select{appearance:none;background-image:url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='14' height='14' viewBox='0 0 24 24' fill='none' stroke='%236b7280' stroke-width='2'%3E%3Cpolyline points='6 9 12 15 18 9'/%3E%3C/svg%3E");background-repeat:no-repeat;background-position:right 1rem center;padding-right:2.4rem;cursor:pointer}
    .field textarea{min-height:100px;line-height:1.6}
    .hint{font-size:.76rem;color:var(--muted);display:flex;align-items:center;gap:5px}
    .num-pair{display:grid;grid-template-columns:1fr 1fr;gap:.9rem}
    .upload-box{border:2px dashed #d9cfc3;border-radius:16px;padding:1.8rem 1.4rem;text-align:center;background:#fdf9f4;transition:border-color var(--tr),box-shadow var(--tr)}
    .upload-box:hover{border-color:var(--orange);box-shadow:0 6px 24px -6px var(--orange-glow)}
    .upload-icon-wrap{width:52px;height:52px;background:var(--orange-faint);border:1px solid rgba(247,146,31,.25);border-radius:50%;display:inline-grid;place-items:center;font-size:1.3rem;color:var(--orange);margin-bottom:.85rem}
    .upload-box h4{font-size:.9rem;font-weight:600;color:var(--dark);margin-bottom:.3rem}
    .upload-box p{font-size:.8rem;color:var(--muted);margin-bottom:1rem}
    .url-row{display:flex;gap:.7rem;max-width:520px;margin:0 auto}
    .url-row input{flex:1;font-family:"DM Sans",sans-serif;font-size:.88rem;color:var(--dark);background:var(--white);border:1.5px solid var(--border);border-radius:10px;padding:.65rem 1rem;outline:none;transition:border-color var(--tr),box-shadow var(--tr)}
    .url-row input:focus{border-color:var(--orange);box-shadow:0 0 0 3px var(--orange-glow)}
    .url-row input::placeholder{color:#bbb5ae;font-weight:300}
    .btn-add{background:var(--orange);color:#fff;border:none;padding:.65rem .8rem;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:.88rem;font-weight:600;cursor:pointer;display:flex;align-items:center;gap:6px;transition:background var(--tr),transform var(--tr),box-shadow var(--tr);white-space:nowrap}
    .btn-add:hover{background:var(--orange-deep);transform:translateY(-1px);box-shadow:0 6px 18px -4px rgba(247,146,31,.45)}
    .upload-note{font-size:.73rem;color:#bbb5ae;margin-top:.8rem}
    .image-preview-list{display:flex;flex-wrap:wrap;gap:.6rem;margin-top:.9rem;justify-content:center}
    .image-preview-item{position:relative;border-radius:8px;overflow:hidden;border:2px solid var(--border)}
    .image-preview-item img{width:80px;height:60px;object-fit:cover;display:block}
    .image-preview-item .remove-img{position:absolute;top:3px;right:3px;background:rgba(239,68,68,.9);color:#fff;border:none;width:18px;height:18px;border-radius:50%;font-size:9px;cursor:pointer;display:grid;place-items:center}
    .form-footer{margin-top:2.2rem;display:flex;align-items:center;justify-content:space-between;gap:1rem;flex-wrap:wrap}
    .footer-note{font-size:.8rem;color:var(--muted);display:flex;align-items:center;gap:6px}
    .footer-note i{color:var(--orange)}
    .btn-submit{display:inline-flex;align-items:center;gap:10px;background:var(--dark);color:var(--white);border:2px solid var(--dark);border-radius:50px;padding:.82rem 2rem;font-family:"DM Sans",sans-serif;font-size:.95rem;font-weight:600;cursor:pointer;letter-spacing:.01em;transition:background var(--tr),border-color var(--tr),box-shadow var(--tr),transform var(--tr)}
    .btn-submit i{transition:transform var(--tr);font-size:.88rem}
    .btn-submit:hover{background:var(--orange);border-color:var(--orange);box-shadow:0 14px 30px -8px rgba(247,146,31,.45);transform:translateY(-2px)}
    .btn-submit:hover i{transform:translateX(3px) rotate(-20deg)}
    .btn-submit:disabled{opacity:.6;cursor:not-allowed;transform:none}
    .brand-strip{border-top:1px solid var(--border);margin-top:2.2rem;padding-top:1rem;display:flex;gap:1.6rem;flex-wrap:wrap;align-items:center}
    .brand-pill{display:inline-flex;align-items:center;gap:6px;font-size:.77rem;color:#a79e95;font-weight:500}
    .brand-pill i{color:var(--orange);font-size:.7rem}
    #toast-container{position:fixed;bottom:24px;right:24px;z-index:9999;display:flex;flex-direction:column;gap:10px}
    .toast{display:flex;align-items:center;gap:10px;padding:12px 18px;border-radius:14px;font-size:.85rem;font-weight:500;color:#fff;box-shadow:0 8px 24px rgba(0,0,0,.2);animation:toastIn .3s ease;min-width:220px;max-width:340px}
    .toast.success{background:linear-gradient(135deg,#22c55e,#16a34a)}
    .toast.error{background:linear-gradient(135deg,#ef4444,#dc2626)}
    .toast.info{background:linear-gradient(135deg,#3b82f6,#2563eb)}
    @keyframes toastIn{from{opacity:0;transform:translateX(30px)}to{opacity:1;transform:translateX(0)}}
    .toast-out{animation:toastOut .3s ease forwards}
    @keyframes toastOut{to{opacity:0;transform:translateX(30px)}}
    .list-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:1.4rem;flex-wrap:wrap;gap:.8rem}
    .list-header h2{font-family:"Playfair Display",serif;font-size:1.5rem;color:var(--dark);font-weight:700}
    .badge-count{background:var(--orange-faint);border:1px solid rgba(247,146,31,.3);color:var(--orange);font-size:.72rem;font-weight:700;padding:.2rem .65rem;border-radius:20px;margin-left:.5rem}
    .filter-tabs{display:flex;gap:.5rem;flex-wrap:wrap}
    .filter-tab{background:#f5f6f7;border:1px solid var(--border);color:var(--mid);border-radius:8px;padding:.45rem 1rem;font-size:.78rem;font-weight:600;cursor:pointer;transition:.2s;font-family:"DM Sans",sans-serif}
    .filter-tab:hover,.filter-tab.active{background:var(--orange);border-color:var(--orange);color:#fff}
    .tours-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(280px,1fr));gap:1.2rem}
    .tour-card{background:var(--white);border-radius:18px;border:1.5px solid var(--border);overflow:hidden;transition:box-shadow .2s,transform .2s;position:relative}
    .tour-card:hover{box-shadow:0 12px 36px rgba(20,14,5,.12);transform:translateY(-3px)}
    .tour-card-img{height:150px;background:linear-gradient(135deg,#495055,#2d3437);position:relative;overflow:hidden}
    .tour-card-img img{width:100%;height:100%;object-fit:cover}
    .tour-card-img .no-img{display:flex;align-items:center;justify-content:center;height:100%;font-size:2.5rem;color:rgba(247,146,31,.5)}
    .status-badge{position:absolute;top:10px;right:10px;padding:.25rem .7rem;border-radius:20px;font-size:.65rem;font-weight:700;letter-spacing:.06em;text-transform:uppercase}
    .status-badge.upcoming{background:rgba(59,130,246,.15);color:#3b82f6;border:1px solid rgba(59,130,246,.3)}
    .status-badge.ongoing{background:rgba(34,197,94,.15);color:#16a34a;border:1px solid rgba(34,197,94,.3)}
    .status-badge.completed{background:rgba(107,114,128,.15);color:#4b5563;border:1px solid rgba(107,114,128,.3)}
    .tour-card-body{padding:1rem 1.1rem 1.1rem}
    .tour-card-name{font-weight:700;font-size:.92rem;color:var(--dark);margin-bottom:.3rem;font-family:"Playfair Display",serif}
    .tour-card-meta{display:flex;flex-wrap:wrap;gap:.4rem .8rem;margin-bottom:.7rem}
    .tour-meta-item{font-size:.72rem;color:var(--muted);display:flex;align-items:center;gap:4px}
    .tour-meta-item i{color:var(--orange);font-size:.65rem}
    .tour-price{font-size:1.05rem;font-weight:700;color:var(--orange);margin-bottom:.8rem}
    .tour-card-actions{display:flex;gap:.6rem}
    .action-btn{flex:1;border:none;border-radius:9px;padding:.5rem;font-size:.75rem;font-weight:600;cursor:pointer;transition:.2s;font-family:"DM Sans",sans-serif;display:flex;align-items:center;justify-content:center;gap:5px}
    .action-btn.edit{background:var(--orange-faint);border:1px solid rgba(247,146,31,.25);color:var(--orange-deep)}
    .action-btn.edit:hover{background:var(--orange);color:#fff}
    .action-btn.del{background:rgba(239,68,68,.07);border:1px solid rgba(239,68,68,.2);color:#ef4444}
    .action-btn.del:hover{background:#ef4444;color:#fff}
    .loading-state{text-align:center;padding:3rem 1rem;color:var(--muted)}
    .loading-state i{font-size:2rem;color:var(--orange);margin-bottom:.8rem;display:block;animation:spin 1s linear infinite}
    @keyframes spin{to{transform:rotate(360deg)}}
    .empty-state{text-align:center;padding:3rem 1rem}
    .empty-state i{font-size:3rem;color:rgba(247,146,31,.35);margin-bottom:.8rem;display:block}
    .empty-state h3{font-size:1rem;color:var(--mid);margin-bottom:.3rem;font-family:"Playfair Display",serif}
    .empty-state p{font-size:.82rem;color:var(--muted)}
    .modal-overlay{display:none;position:fixed;inset:0;background:rgba(0,0,0,.55);backdrop-filter:blur(3px);z-index:1000;align-items:center;justify-content:center;padding:1rem}
    .modal-overlay.open{display:flex}
    .modal{background:var(--white);border-radius:22px;width:100%;max-width:680px;max-height:90vh;overflow-y:auto;box-shadow:0 40px 80px rgba(0,0,0,.2);animation:modalIn .3s cubic-bezier(.22,.8,.3,1)}
    @keyframes modalIn{from{opacity:0;transform:scale(.95)}to{opacity:1;transform:scale(1)}}
    .modal-head{padding:1.4rem 1.8rem 1rem;border-bottom:1px solid var(--border);display:flex;align-items:center;justify-content:space-between}
    .modal-head h3{font-family:"Playfair Display",serif;font-size:1.2rem;color:var(--dark);font-weight:700}
    .modal-close{width:34px;height:34px;background:#f5f6f7;border:none;border-radius:50%;cursor:pointer;font-size:.85rem;color:var(--muted);transition:.2s}
    .modal-close:hover{background:#ef4444;color:#fff}
    .modal-body{padding:1.4rem 1.8rem 1.8rem}
    .modal-footer{padding:1rem 1.8rem;border-top:1px solid var(--border);display:flex;justify-content:flex-end;gap:.7rem}
    .modal-btn{border:none;border-radius:10px;padding:.6rem 1.4rem;font-family:"DM Sans",sans-serif;font-size:.85rem;font-weight:600;cursor:pointer;transition:.2s}
    .modal-btn.cancel{background:#f5f6f7;color:var(--mid)}
    .modal-btn.cancel:hover{background:#e5e7eb}
    .modal-btn.save{background:var(--orange);color:#fff;box-shadow:0 4px 14px rgba(247,146,31,.3)}
    .modal-btn.save:hover{background:var(--orange-deep);transform:translateY(-1px)}
    .modal-btn:disabled{opacity:.6;cursor:not-allowed;transform:none}
    .del-modal{max-width:420px;text-align:center}
    .del-modal .del-icon{font-size:3rem;color:#ef4444;margin-bottom:1rem;display:block}
    .del-modal h3{font-family:"Playfair Display",serif;font-size:1.2rem;margin-bottom:.5rem;color:var(--dark)}
    .del-modal p{font-size:.85rem;color:var(--muted);line-height:1.5}
    .modal-btn.confirm-del{background:#ef4444;color:#fff}
    .modal-btn.confirm-del:hover{background:#dc2626}
    .api-config-bar{background:linear-gradient(135deg,rgba(247,146,31,.08),rgba(247,146,31,.04));border:1px solid rgba(247,146,31,.2);border-radius:14px;padding:.8rem 1.2rem;margin-bottom:1.4rem;display:flex;align-items:center;gap:.8rem;flex-wrap:wrap}

    /* ── FIXED IMAGE PREVIEW ── */
    .image-preview-item{position:relative;display:inline-block;border-radius:10px;overflow:hidden;border:2px solid var(--border);background:#fff;padding:4px}
    #add-main-preview .image-preview-item,#edit-main-preview .image-preview-item{width:160px;height:110px}
    .image-preview-list .image-preview-item{width:90px;height:70px}
    .image-preview-item img{width:100%;height:100%;object-fit:cover;border-radius:6px}
    .image-preview-item .remove-img{position:absolute;top:5px;right:5px;width:20px;height:20px;border-radius:50%;background:#ef4444;color:#fff;border:none;font-size:12px;font-weight:bold;cursor:pointer;display:flex;align-items:center;justify-content:center;line-height:1;box-shadow:0 2px 6px rgba(0,0,0,.2);transition:.2s}
    .image-preview-item .remove-img:hover{background:#dc2626;transform:scale(1.1)}

    /* existing images in edit modal */
    .existing-images-grid{display:flex;flex-wrap:wrap;gap:.5rem;margin-bottom:.5rem}
    .existing-img-thumb{position:relative;width:80px;height:60px;border-radius:8px;overflow:hidden;border:2px solid var(--border)}
    .existing-img-thumb img{width:100%;height:100%;object-fit:cover;display:block}
    .existing-img-thumb .remove-existing{position:absolute;top:3px;right:3px;width:18px;height:18px;border-radius:50%;background:rgba(239,68,68,.9);color:#fff;border:none;font-size:9px;cursor:pointer;display:grid;place-items:center}
    .existing-img-thumb .remove-existing:hover{background:#ef4444}

    @media(max-width:1024px){nav{width:clamp(180px,22vw,220px)}nav.closed{width:58px}.title h3{font-size:1.8rem}}
    @media(max-width:768px){
      body{overflow:hidden}
      .wrap{position:fixed;top:0;left:0;height:100%;z-index:100}
      nav{width:270px;height:100%;transform:translateX(-100%);transition:transform .3s ease,width .3s ease;box-shadow:none}
      nav.mobile-open{transform:translateX(0);box-shadow:6px 0 32px rgba(0,0,0,.45)}
      nav.closed{width:270px;transform:translateX(-100%)}
      nav.closed.mobile-open{transform:translateX(0)}
      nav.closed .text,nav.mobile-open .text{opacity:1}
      nav.closed .grp,nav.mobile-open .grp{opacity:1;height:auto;padding:14px 12px 5px}
      nav.closed .arr,nav.mobile-open .arr{display:inline-block}
      nav.closed .drop{display:block}
      nav.closed .logo img{width:100px;opacity:1}
      nav.closed .logo-text{opacity:1;width:auto}
      nav.closed a:hover::after{display:none}
      .tog{position:fixed;top:18px;left:14px;right:auto;width:36px;height:36px;border-radius:10px;font-size:.85rem;z-index:200;box-shadow:0 2px 12px rgba(247,146,31,.4)}
      header{height:64px;padding-left:62px;justify-content:center}
      .title h3{font-size:1.3rem}.title span{font-size:.6rem}.hright{display:none}
      main{width:100vw}
      .card-body{padding:1.6rem 1.2rem 2rem}.card-hero{padding:1.8rem 1.2rem 1.6rem}
      .hero-title{font-size:1.7rem}.hero-deco{display:none}
      .grid-2{grid-template-columns:1fr}.col-2{grid-column:span 1}
      .form-footer{flex-direction:column;align-items:flex-start}
      .btn-submit{width:100%;justify-content:center}
      .tours-grid{grid-template-columns:1fr}
      .modal{margin:.5rem}
    }
    @media(max-width:410px){.url-row{flex-direction:column}.btn-add{width:100%;justify-content:center}}
    @media(max-width:300px){
      header{height:58px;padding-left:58px;padding-right:12px;gap:8px}
      .title h3{font-size:1.1rem}.hright{gap:6px}
      .ibtn{width:34px;height:34px;font-size:13px}.hero-title{font-size:1.45rem}
      .num-pair{grid-template-columns:1fr}.url-row{flex-direction:column}
      .btn-add{width:100%;justify-content:center}.content{padding:12px}.btn{display:none}
    }
  </style>
</head>
<body>

<div class="wrap">
  <nav id="nav">
    <div class="logo">
       <img src="images/ananda-image.jpeg" alt="Ananda Holidays">
      <div class="logo-text">
        <h2>Ananda Holidays</h2>
        <small>Admin Panel</small>
      </div>
    </div>
    <div class="links">
      <div class="grp">Management</div>
      <a href="#" class="active" data-t="Add Tour" onclick="showView('add-tour',this)">
        <i class="fa-solid fa-plus"></i><span class="text">Add Tour</span>
      </a>
      <a href="#" data-t="Update Tour" onclick="showView('update-tour',this)">
        <i class="fa-solid fa-pen-to-square"></i><span class="text">Update Tour</span>
      </a>
      <a href="#" data-t="Delete Tour" onclick="showView('delete-tour',this)">
        <i class="fa-solid fa-trash"></i><span class="text">Delete Tour</span>
      </a>
      <div class="grp">Tours</div>
      <a href="#" onclick="toggleDrop(event)" data-t="All Tours">
        <i class="fa-solid fa-suitcase"></i><span class="text">All Tours</span>
        <i class="fa-solid fa-chevron-down arr" id="arr"></i>
      </a>
      <div class="drop" id="drop">
        <a href="#" onclick="showView('all-tours',this)"><i class="fa-solid fa-route"></i> All</a>
        <a href="#" onclick="showView('upcoming-tours',this)"><i class="fa-solid fa-calendar-days"></i> Upcoming</a>
        <a href="#" onclick="showView('ongoing-tours',this)"><i class="fa-solid fa-person-walking"></i> Ongoing</a>
        <a href="#" onclick="showView('completed-tours',this)"><i class="fa-solid fa-circle-check"></i> Completed</a>
      </div>
    </div>
    <div class="bottom">
      <a href="#" id="signout-btn" data-t="Sign Out" style="color:rgba(244,63,94,.85)">
        <i class="fa-solid fa-right-from-bracket"></i><span class="text">Sign Out</span>
      </a>
    </div>
  </nav>
  <button class="tog" onclick="toggleNav()">
    <i class="fa-solid fa-angle-left" id="ico"></i>
  </button>
</div>

<main>
  <header>
    <div class="title">
      <h3>Ananda Holidays</h3>
      <span id="header-sub">Add Tour</span>
    </div>
    <div class="hright">
      <button class="ibtn" title="Refresh" onclick="refreshCurrentView()"><i class="fa-solid fa-rotate-right"></i></button>
      <div class="btn" onclick="showView('add-tour', document.querySelector('nav a'))">
        <b>Add Tour</b><span>New tour</span>
      </div>
    </div>
  </header>

  <div class="content">
    <div id="api-bar" style="display:none!important">
      <div class="api-dot" id="api-dot"></div>
      <input type="text" id="api-base-input" style="display:none!important" />
    </div>

    <!-- Add Tour View -->
    <div class="view active" id="view-add-tour">
      <div class="card">
        <div class="card-hero">
          <div class="hero-badge"><i class="fa-solid fa-compass"></i> Add New Tour</div>
          <h1 class="hero-title">Create a <span>Tour</span></h1>
          <p class="hero-sub">Fill in all the details to publish a new tour package</p>
          <div class="hero-deco"><i class="fa-solid fa-umbrella-beach"></i></div>
        </div>
        <div class="card-body">
          <form id="add-tour-form" onsubmit="submitAddTour(event)">
            <div class="section-head"><span class="sh-icon"><i class="fa-solid fa-suitcase"></i></span>Basic Information</div>
            <div class="grid-2">
              <div class="field">
                <label><i class="fa-solid fa-tag"></i>Tour Name <span style="color:#ef4444">*</span></label>
                <input name="tourName" type="text" placeholder="e.g. Himalayan Highlights" required />
              </div>
              <div class="field">
                <label><i class="fa-solid fa-indian-rupee-sign"></i>Tour Price (₹) <span style="color:#ef4444">*</span></label>
                <input name="tourPrice" type="number" placeholder="e.g. 25999" min="0.01" step="0.01" required />
              </div>
              <div class="field">
                <label><i class="fa-solid fa-map-pin"></i>Tour Destination <span style="color:#ef4444">*</span></label>
                <input name="tourDestination" type="text" placeholder="e.g. Manali, Dharamshala, Spiti" required />
              </div>
              <div class="field">
                <label><i class="fa-solid fa-location-dot"></i>Tour Location <span style="color:#ef4444">*</span></label>
                <input name="tourLocation" type="text" placeholder="e.g. North India" required />
              </div>
              <div class="field">
                <label><i class="fa-solid fa-layer-group"></i>Days &amp; Nights <span style="color:#ef4444">*</span></label>
                <div class="num-pair">
                  <input name="tourDays" type="number" placeholder="Days" min="1" required />
                  <input name="tourNights" type="number" placeholder="Nights" min="0" required />
                </div>
              </div>
              <div class="field">
                <label><i class="fa-solid fa-umbrella-beach"></i>Tour Type <span style="color:#ef4444">*</span></label>
                <select name="tourType" required>
                  <option value="">Select type…</option>
                  <option value="ADVENTURE">Adventure</option>
                  <option value="RELIGIOUS">Religious</option>
                  <option value="BEACH">Beach</option>
                  <option value="HILL_STATION">Hill Station</option>
                  <option value="WILDLIFE">Wildlife</option>
                  <option value="HERITAGE">Heritage</option>
                  <option value="FAMILY">Family</option>
                  <option value="HONEYMOON">Honeymoon</option>
                </select>
              </div>
            </div>
            <div class="section-head"><span class="sh-icon"><i class="fa-solid fa-calendar-days"></i></span>Schedule</div>
            <div class="grid-2">
              <div class="field">
                <label><i class="fa-solid fa-calendar-check"></i>Starting Date <span style="color:#ef4444">*</span></label>
                <input name="tourStartingDate" type="date" required />
              </div>
              <div class="field">
                <label><i class="fa-solid fa-calendar-xmark"></i>Ending Date <span style="color:#ef4444">*</span></label>
                <input name="tourEndingDate" type="date" required />
              </div>
            </div>
            <div class="section-head"><span class="sh-icon"><i class="fa-solid fa-images"></i></span>Tour Images</div>
            <div class="upload-box">
              <div class="upload-icon-wrap"><i class="fa-solid fa-cloud-arrow-up"></i></div>
              <h4>Main Image</h4>
              <p>This is the primary thumbnail shown on tour cards</p>
              <label class="btn-add" style="cursor:pointer;display:inline-flex;align-items:center;gap:6px;margin-bottom:.5rem">
                <i class="fa-solid fa-image"></i> Choose Main Image
                <input type="file" id="add-main-image" accept="image/*" style="display:none" onchange="previewMainImage(this,'add')" />
              </label>
              <div id="add-main-preview" style="margin-top:.6rem"></div>
              <hr style="border:none;border-top:1px solid var(--border);margin:1.2rem 0" />
              <h4>Additional Images</h4>
              <p>Add more photos to showcase the full experience</p>
              <label class="btn-add" style="cursor:pointer;display:inline-flex;align-items:center;gap:6px;margin-bottom:.5rem">
                <i class="fa-solid fa-images"></i> Choose Additional Images
                <input type="file" id="add-extra-images" accept="image/*" multiple style="display:none" onchange="previewExtraImages(this,'add')" />
              </label>
              <div class="upload-note"><i class="fa-regular fa-circle-info"></i>&nbsp;JPG, PNG, WEBP · Multiple images supported</div>
              <div class="image-preview-list" id="add-img-preview"></div>
            </div>
            <div class="section-head"><span class="sh-icon"><i class="fa-solid fa-align-left"></i></span>Tour Details</div>
            <div class="grid-2">
              <div class="field col-2">
                <label><i class="fa-solid fa-pen-to-square"></i>Tour Description</label>
                <textarea name="tourDescription" placeholder="Describe the experience, highlights, special moments…"></textarea>
              </div>
              <div class="field">
                <label><i class="fa-solid fa-circle-check"></i>Inclusions <span class="hint">(one per line)</span></label>
                <textarea name="tourInclusions" placeholder="Meals&#10;Hotel stay&#10;Airport transfers&#10;Guide" style="min-height:100px"></textarea>
              </div>
              <div class="field">
                <label><i class="fa-solid fa-circle-xmark"></i>Exclusions <span class="hint">(one per line)</span></label>
                <textarea name="tourExclusions" placeholder="Flights&#10;Personal expenses&#10;Tips" style="min-height:100px"></textarea>
              </div>
              <div class="field">
                <label><i class="fa-solid fa-concierge-bell"></i>Services <span class="hint">(one per line)</span></label>
                <textarea name="tourServices" placeholder="Private cab&#10;Certified guide&#10;24x7 support" style="min-height:100px"></textarea>
              </div>
              <div class="field">
                <label><i class="fa-solid fa-phone"></i>Helpline Number</label>
                <input name="tourHelplineNumber" type="tel" placeholder="+91 98765 43210" />
              </div>
              <div class="field col-2">
                <label><i class="fa-solid fa-map"></i>Map Embed URL</label>
                <input name="tourMapEmbedUrl" type="text" placeholder="https://maps.google.com/embed?..." />
              </div>
            </div>
            <div class="form-footer">
              <p class="footer-note"><i class="fa-solid fa-shield-halved"></i> Fields marked <span style="color:#ef4444">*</span> are required.</p>
              <button type="submit" class="btn-submit" id="add-submit-btn">
                <i class="fa-solid fa-paper-plane"></i> Create Tour
              </button>
            </div>
          </form>
          <div class="brand-strip">
            <span class="brand-pill"><i class="fa-solid fa-circle-dot"></i> Apply Now</span>
            <span class="brand-pill"><i class="fa-solid fa-circle-dot"></i> Enjoy Life</span>
            <span class="brand-pill"><i class="fa-solid fa-circle-dot"></i> Holidays</span>
            <span class="brand-pill"><i class="fa-solid fa-circle-dot"></i> Explore</span>
          </div>
        </div>
      </div>
    </div>

    <!-- Update Tour View -->
    <div class="view" id="view-update-tour">
      <div class="list-header">
        <div><h2>Update Tour <span class="badge-count" id="update-count">0</span></h2></div>
        <button class="filter-tab active" onclick="loadToursForList('update')"><i class="fa-solid fa-rotate-right"></i> Refresh</button>
      </div>
      <div class="tours-grid" id="update-tours-grid">
        <div class="loading-state"><i class="fa-solid fa-spinner"></i><p>Loading tours…</p></div>
      </div>
    </div>

    <!-- Delete Tour View -->
    <div class="view" id="view-delete-tour">
      <div class="list-header">
        <div><h2>Delete Tour <span class="badge-count" id="delete-count">0</span></h2></div>
        <button class="filter-tab active" onclick="loadToursForList('delete')"><i class="fa-solid fa-rotate-right"></i> Refresh</button>
      </div>
      <div class="tours-grid" id="delete-tours-grid">
        <div class="loading-state"><i class="fa-solid fa-spinner"></i><p>Loading tours…</p></div>
      </div>
    </div>

    <!-- All / Upcoming / Ongoing / Completed Tour Views -->
    <div class="view" id="view-all-tours">
      <div class="list-header">
        <div><h2>All Tours <span class="badge-count" id="all-count">0</span></h2></div>
        <button class="filter-tab active" onclick="loadAllTours()"><i class="fa-solid fa-rotate-right"></i> Refresh</button>
      </div>
      <div class="tours-grid" id="all-tours-grid"><div class="loading-state"><i class="fa-solid fa-spinner"></i><p>Loading tours…</p></div></div>
    </div>
    <div class="view" id="view-upcoming-tours">
      <div class="list-header">
        <div><h2>Upcoming Tours <span class="badge-count" id="upcoming-count">0</span></h2></div>
        <button class="filter-tab active" onclick="loadUpcomingTours()"><i class="fa-solid fa-rotate-right"></i> Refresh</button>
      </div>
      <div class="tours-grid" id="upcoming-tours-grid"><div class="loading-state"><i class="fa-solid fa-spinner"></i><p>Loading tours…</p></div></div>
    </div>
    <div class="view" id="view-ongoing-tours">
      <div class="list-header">
        <div><h2>Ongoing Tours <span class="badge-count" id="ongoing-count">0</span></h2></div>
        <button class="filter-tab active" onclick="loadOngoingTours()"><i class="fa-solid fa-rotate-right"></i> Refresh</button>
      </div>
      <div class="tours-grid" id="ongoing-tours-grid"><div class="loading-state"><i class="fa-solid fa-spinner"></i><p>Loading tours…</p></div></div>
    </div>
    <div class="view" id="view-completed-tours">
      <div class="list-header">
        <div><h2>Completed Tours <span class="badge-count" id="completed-count">0</span></h2></div>
        <button class="filter-tab active" onclick="loadCompletedTours()"><i class="fa-solid fa-rotate-right"></i> Refresh</button>
      </div>
      <div class="tours-grid" id="completed-tours-grid"><div class="loading-state"><i class="fa-solid fa-spinner"></i><p>Loading tours…</p></div></div>
    </div>

  </div>
</main>

<!-- Edit Modal -->
<div class="modal-overlay" id="edit-modal">
  <div class="modal">
    <div class="modal-head">
      <h3><i class="fa-solid fa-pen-to-square" style="color:var(--orange);margin-right:.5rem"></i>Edit Tour</h3>
      <button class="modal-close" onclick="closeModal('edit-modal')"><i class="fa-solid fa-xmark"></i></button>
    </div>
    <div class="modal-body">
      <form id="edit-tour-form">
        <input type="hidden" name="tourId" id="edit-id" />
        <div class="grid-2" style="margin-bottom:1.2rem">
          <div class="field"><label><i class="fa-solid fa-tag"></i>Tour Name *</label><input name="tourName" type="text" required /></div>
          <div class="field"><label><i class="fa-solid fa-indian-rupee-sign"></i>Tour Price (₹) *</label><input name="tourPrice" type="number" min="0.01" step="0.01" required /></div>
          <div class="field"><label><i class="fa-solid fa-map-pin"></i>Tour Destination *</label><input name="tourDestination" type="text" required /></div>
          <div class="field"><label><i class="fa-solid fa-location-dot"></i>Tour Location *</label><input name="tourLocation" type="text" required /></div>
          <div class="field">
            <label><i class="fa-solid fa-layer-group"></i>Days &amp; Nights *</label>
            <div class="num-pair">
              <input name="tourDays" type="number" placeholder="Days" min="1" required />
              <input name="tourNights" type="number" placeholder="Nights" min="0" required />
            </div>
          </div>
          <div class="field"><label><i class="fa-solid fa-umbrella-beach"></i>Tour Type *</label>
            <select name="tourType" required>
              <option value="">Select…</option>
              <option value="ADVENTURE">Adventure</option>
              <option value="RELIGIOUS">Religious</option>
              <option value="BEACH">Beach</option>
              <option value="HILL_STATION">Hill Station</option>
              <option value="WILDLIFE">Wildlife</option>
              <option value="HERITAGE">Heritage</option>
              <option value="FAMILY">Family</option>
              <option value="HONEYMOON">Honeymoon</option>
            </select>
          </div>
          <div class="field"><label><i class="fa-solid fa-calendar-check"></i>Starting Date *</label><input name="tourStartingDate" type="date" required /></div>
          <div class="field"><label><i class="fa-solid fa-calendar-xmark"></i>Ending Date *</label><input name="tourEndingDate" type="date" required /></div>
          <div class="field col-2"><label><i class="fa-solid fa-pen-to-square"></i>Description</label><textarea name="tourDescription" style="min-height:80px"></textarea></div>
          <div class="field"><label><i class="fa-solid fa-circle-check"></i>Inclusions <span class="hint">(one per line)</span></label><textarea name="tourInclusions" style="min-height:75px"></textarea></div>
          <div class="field"><label><i class="fa-solid fa-circle-xmark"></i>Exclusions <span class="hint">(one per line)</span></label><textarea name="tourExclusions" style="min-height:75px"></textarea></div>
          <div class="field"><label><i class="fa-solid fa-concierge-bell"></i>Services <span class="hint">(one per line)</span></label><textarea name="tourServices" style="min-height:75px"></textarea></div>
          <div class="field"><label><i class="fa-solid fa-phone"></i>Helpline Number</label><input name="tourHelplineNumber" type="tel" /></div>

          <!-- ── FIXED: Edit Main Image Section ── -->
          <div class="field col-2">
            <label><i class="fa-solid fa-image"></i>Main Image</label>
            <!-- shows existing thumbnail; thumbnails marked for removal are crossed out -->
            <div id="edit-main-current" class="existing-images-grid"></div>
            <label class="btn-add" style="cursor:pointer;display:inline-flex;align-items:center;gap:6px;font-size:.8rem;margin-top:.4rem">
              <i class="fa-solid fa-image"></i> Replace Main Image
              <input type="file" id="edit-main-image" accept="image/*" style="display:none" onchange="previewMainImage(this,'edit')" />
            </label>
            <div id="edit-main-preview" style="margin-top:.5rem"></div>
          </div>

          <!-- ── FIXED: Edit Additional Images Section ── -->
          <div class="field col-2">
            <label><i class="fa-solid fa-images"></i>Additional Images</label>
            <!-- shows existing thumbnails with individual remove buttons -->
            <div id="edit-extra-current" class="existing-images-grid"></div>
            <label class="btn-add" style="cursor:pointer;display:inline-flex;align-items:center;gap:6px;font-size:.8rem;margin-top:.4rem">
              <i class="fa-solid fa-images"></i> Add More Images
              <input type="file" id="edit-extra-images" accept="image/*" multiple style="display:none" onchange="previewExtraImages(this,'edit')" />
            </label>
            <div class="image-preview-list" id="edit-img-preview"></div>
          </div>

          <div class="field col-2"><label><i class="fa-solid fa-map"></i>Map Embed URL</label><input name="tourMapEmbedUrl" type="text" /></div>
        </div>
      </form>
    </div>
    <div class="modal-footer">
      <button class="modal-btn cancel" onclick="closeModal('edit-modal')">Cancel</button>
      <button class="modal-btn save" id="edit-save-btn" onclick="submitEditTour()"><i class="fa-solid fa-floppy-disk"></i> Save Changes</button>
    </div>
  </div>
</div>

<!-- Delete Confirm Modal -->
<div class="modal-overlay" id="delete-modal">
  <div class="modal del-modal">
    <div class="modal-head">
      <h3>Confirm Delete</h3>
      <button class="modal-close" onclick="closeModal('delete-modal')"><i class="fa-solid fa-xmark"></i></button>
    </div>
    <div class="modal-body" style="text-align:center;padding:2rem 1.8rem 1rem">
      <i class="fa-solid fa-triangle-exclamation del-icon"></i>
      <h3>Delete this tour?</h3>
      <p id="delete-tour-name" style="font-weight:600;color:var(--dark);margin:.5rem 0"></p>
      <p>This action is permanent and cannot be undone.</p>
    </div>
    <div class="modal-footer" style="justify-content:center;gap:.8rem">
      <button class="modal-btn cancel" onclick="closeModal('delete-modal')">Cancel</button>
      <button class="modal-btn confirm-del" id="confirm-del-btn" onclick="confirmDelete()"><i class="fa-solid fa-trash"></i> Delete</button>
    </div>
  </div>
</div>

<div id="toast-container"></div>

<script>
/* ─── AUTH GUARD ─── */
const TOKEN = localStorage.getItem('token');
if (!TOKEN) { window.location.href = 'login.jsp'; }

/* ─── STATE ─── */
let API_BASE = localStorage.getItem('api_base') || 'http://localhost:8081';
let currentView = 'add-tour';
let deleteTargetId = null;
const desktopClosed_nav = { v: false };

/*
 * ─────────────────────────────────────────────────────────────────
 *  IMAGE STATE  — separate buckets for Add-form vs Edit-modal
 *  This was the root cause: a single global pair of variables was
 *  shared between both contexts, so stale files from the Add form
 *  leaked into Edit submissions (and vice-versa).
 * ─────────────────────────────────────────────────────────────────
 */
const imgState = {
  add: {
    mainFile: null,       // File | null
    extraFiles: []        // File[]
  },
  edit: {
    mainFile: null,       // File | null  (newly chosen replacement)
    extraFiles: [],       // File[]       (newly chosen additions)
    keepMainUrl: null,    // string | null (existing URL to keep; null = remove)
    keepExtraUrls: []     // string[]     (existing extra URLs to keep)
  }
};

/* ─── AUTH HELPERS ─── */
function authHeaders() {
  return { 'Authorization': `Bearer ${localStorage.getItem('token')}` };
}
function jsonHeaders() {
  return { 'Content-Type': 'application/json', 'Authorization': `Bearer ${localStorage.getItem('token')}` };
}
function handle401() {
  localStorage.removeItem('token');
  localStorage.removeItem('adminName');
  showToast('Session expired. Redirecting to login…', 'error');
  setTimeout(() => { window.location.href = 'login.jsp'; }, 1800);
}

/* ─── ADMIN NAME ─── */
const adminName = localStorage.getItem('adminName');
if (adminName) {
  const sub = document.getElementById('header-sub');
  if (sub) sub.textContent = 'Welcome, ' + adminName;
}

/* ─── SIGN OUT ─── */
document.getElementById('signout-btn').addEventListener('click', function(e) {
  e.preventDefault();
  localStorage.removeItem('token');
  localStorage.removeItem('adminName');
  window.location.href = 'login';
});

/* ─── NAV ─── */
const navEl = document.getElementById('nav');
const icoEl = document.getElementById('ico');
const isMobile = () => window.innerWidth <= 768;

function toggleNav() {
  if (isMobile()) {
    const isOpen = navEl.classList.toggle('mobile-open');
    document.body.classList.toggle('nav-open', isOpen);
    icoEl.className = isOpen ? 'fa-solid fa-xmark' : 'fa-solid fa-bars';
  } else {
    desktopClosed_nav.v = !desktopClosed_nav.v;
    navEl.classList.toggle('closed', desktopClosed_nav.v);
    icoEl.className = desktopClosed_nav.v ? 'fa-solid fa-angle-right' : 'fa-solid fa-angle-left';
  }
}
document.body.addEventListener('click', e => {
  if (!isMobile()) return;
  const togEl = document.querySelector('.tog');
  if (navEl.classList.contains('mobile-open') && !navEl.contains(e.target) && !togEl.contains(e.target)) {
    navEl.classList.remove('mobile-open');
    document.body.classList.remove('nav-open');
    icoEl.className = 'fa-solid fa-bars';
  }
});
window.addEventListener('resize', () => {
  if (!isMobile()) {
    navEl.classList.remove('mobile-open');
    document.body.classList.remove('nav-open');
    navEl.classList.toggle('closed', desktopClosed_nav.v);
    icoEl.className = desktopClosed_nav.v ? 'fa-solid fa-angle-right' : 'fa-solid fa-angle-left';
  } else {
    navEl.classList.remove('closed');
    icoEl.className = navEl.classList.contains('mobile-open') ? 'fa-solid fa-xmark' : 'fa-solid fa-bars';
  }
});

function toggleDrop(e) {
  e.preventDefault();
  document.getElementById('drop').classList.toggle('open');
  document.getElementById('arr').classList.toggle('open');
}

/* ─── VIEW SWITCHER ─── */
const viewMeta = {
  'add-tour':       { label: 'Add Tour',       showApiBar: false },
  'update-tour':    { label: 'Update Tour',     showApiBar: true, load: () => loadToursForList('update') },
  'delete-tour':    { label: 'Delete Tour',     showApiBar: true, load: () => loadToursForList('delete') },
  'all-tours':      { label: 'All Tours',       showApiBar: true, load: loadAllTours },
  'upcoming-tours': { label: 'Upcoming Tours',  showApiBar: true, load: loadUpcomingTours },
  'ongoing-tours':  { label: 'Ongoing Tours',   showApiBar: true, load: loadOngoingTours },
  'completed-tours':{ label: 'Completed Tours', showApiBar: true, load: loadCompletedTours },
};

function showView(id, el) {
  if (el && el.preventDefault) el.preventDefault();
  document.querySelectorAll('.view').forEach(v => v.classList.remove('active'));
  const view = document.getElementById('view-' + id);
  if (view) view.classList.add('active');
  currentView = id;
  const meta = viewMeta[id] || {};
  document.getElementById('header-sub').textContent = meta.label || id;
  document.getElementById('api-bar').style.display = meta.showApiBar ? 'flex' : 'none';
  document.querySelectorAll('nav a').forEach(a => a.classList.remove('active'));
  if (el && el.classList) el.classList.add('active');
  if (meta.load) meta.load();
  if (isMobile()) {
    navEl.classList.remove('mobile-open');
    document.body.classList.remove('nav-open');
    icoEl.className = 'fa-solid fa-bars';
  }
}
document.getElementById('api-bar').style.display = 'none';

function refreshCurrentView() {
  const meta = viewMeta[currentView];
  if (meta && meta.load) meta.load();
}

/* ─── TOAST ─── */
function showToast(msg, type = 'info') {
  const c = document.getElementById('toast-container');
  const t = document.createElement('div');
  t.className = `toast ${type}`;
  const icons = { success: 'fa-circle-check', error: 'fa-circle-xmark', info: 'fa-circle-info' };
  t.innerHTML = `<i class="fa-solid ${icons[type]||'fa-circle-info'}"></i> ${msg}`;
  c.appendChild(t);
  setTimeout(() => { t.classList.add('toast-out'); setTimeout(() => t.remove(), 350); }, 3200);
}

/* ─── MODAL ─── */
function openModal(id) { document.getElementById(id).classList.add('open'); }
function closeModal(id) { document.getElementById(id).classList.remove('open'); }
document.querySelectorAll('.modal-overlay').forEach(o => {
  o.addEventListener('click', e => { if (e.target === o) o.classList.remove('open'); });
});

/* ─────────────────────────────────────────────────────────────────
 *  IMAGE PREVIEW HELPERS  — ctx is 'add' or 'edit'
 * ─────────────────────────────────────────────────────────────────
 */
function previewMainImage(input, ctx) {
  const file = input.files[0];
  if (!file) return;

  // Store in the correct context bucket
  imgState[ctx].mainFile = file;

  const previewEl = document.getElementById(`${ctx}-main-preview`);
  const reader = new FileReader();
  reader.onload = e => {
    previewEl.innerHTML = `
      <div class="image-preview-item">
        <img src="${e.target.result}" />
        <button type="button" class="remove-img" onclick="removeMainImage('${ctx}')">×</button>
      </div>`;
  };
  reader.readAsDataURL(file);
}

function removeMainImage(ctx) {
  imgState[ctx].mainFile = null;
  document.getElementById(`${ctx}-main-preview`).innerHTML = '';
  document.getElementById(`${ctx}-main-image`).value = '';
}

function previewExtraImages(input, ctx) {
  const files = Array.from(input.files);
  if (!files.length) return;

  // APPEND new files to the context bucket (don't replace — "Add More" behaviour)
  imgState[ctx].extraFiles = [...imgState[ctx].extraFiles, ...files];
  renderNewExtraImages(ctx);
}

function renderNewExtraImages(ctx) {
  const container = document.getElementById(`${ctx}-img-preview`);
  container.innerHTML = '';
  imgState[ctx].extraFiles.forEach((file, index) => {
    const reader = new FileReader();
    reader.onload = e => {
      const div = document.createElement('div');
      div.className = 'image-preview-item';
      div.innerHTML = `
        <img src="${e.target.result}" />
        <button type="button" class="remove-img" onclick="removeNewExtraImage(${index},'${ctx}')">×</button>`;
      container.appendChild(div);
    };
    reader.readAsDataURL(file);
  });
}

function removeNewExtraImage(index, ctx) {
  imgState[ctx].extraFiles.splice(index, 1);
  renderNewExtraImages(ctx);
}

/* ─── EDIT-MODAL: existing image thumbnails ─── */
function renderExistingMainImage(ctx) {
  const el = document.getElementById('edit-main-current');
  el.innerHTML = '';
  const url = imgState.edit.keepMainUrl;
  if (!url) return;
  const resolved = resolveImageUrl(url);
  el.innerHTML = `
    <div class="existing-img-thumb">
      <img src="${resolved}" alt="current main" onerror="this.src=''" />
      <button type="button" class="remove-existing" title="Remove" onclick="removeExistingMain()">×</button>
    </div>`;
}

function removeExistingMain() {
  imgState.edit.keepMainUrl = null;
  renderExistingMainImage('edit');
}

function renderExistingExtraImages() {
  const el = document.getElementById('edit-extra-current');
  el.innerHTML = '';
  imgState.edit.keepExtraUrls.forEach((url, idx) => {
    const resolved = resolveImageUrl(url);
    const div = document.createElement('div');
    div.className = 'existing-img-thumb';
    div.innerHTML = `
      <img src="${resolved}" alt="img ${idx+1}" onerror="this.src=''" />
      <button type="button" class="remove-existing" title="Remove" onclick="removeExistingExtra(${idx})">×</button>`;
    el.appendChild(div);
  });
}

function removeExistingExtra(idx) {
  imgState.edit.keepExtraUrls.splice(idx, 1);
  renderExistingExtraImages();
}

/* ─── HELPERS ─── */
function toList(str) {
  if (!str) return [];
  return str.split('\n').map(s => s.trim()).filter(Boolean);
}

/* function validateTourDates(startingDate, endingDate) {
  const start = new Date(startingDate);
  const end = new Date(endingDate);
  const today = new Date();
  today.setHours(0, 0, 0, 0);
  if (end <= today) { showToast('Tour ending date must be in the future', 'error'); return false; }
  if (start >= end) { showToast('Starting date must be before ending date', 'error'); return false; }
  return true;
} */


function validateTourDates(startingDate, endingDate) {
	  const start = new Date(startingDate);
	  const end = new Date(endingDate);

	  // Only check logical correctness
	  if (start >= end) {
	    showToast('Starting date must be before ending date', 'error');
	    return false;
	  }

	  return true;
	}

/* ─────────────────────────────────────────────────────────────────
 *  BUILD FormData — reads from imgState[ctx] NOT from globals
 * ─────────────────────────────────────────────────────────────────
 */
function buildFormData(formEl, ctx) {
  const d = new FormData(formEl);
  const tourData = {
    tourName: d.get('tourName') || '',
    tourPrice: parseFloat(d.get('tourPrice')) || 0,
    tourDestination: d.get('tourDestination') || '',
    tourLocation: d.get('tourLocation') || '',
    tourDays: parseInt(d.get('tourDays')) || 1,
    tourNights: parseInt(d.get('tourNights')) || 0,
    tourType: d.get('tourType') || '',
    tourStartingDate: d.get('tourStartingDate') || null,
    tourEndingDate: d.get('tourEndingDate') || null,
    tourDescription: d.get('tourDescription') || '',
    tourInclusions: toList(d.get('tourInclusions')),
    tourExclusions: toList(d.get('tourExclusions')),
    tourServices: toList(d.get('tourServices')),
    tourHelplineNumber: d.get('tourHelplineNumber') || '',
    tourMapEmbedUrl: d.get('tourMapEmbedUrl') || ''
  };

  // For edit: pass along which existing images to keep so the backend can preserve them
  if (ctx === 'edit') {
    tourData.keepMainImageUrl = imgState.edit.keepMainUrl || null;
    tourData.keepExtraImageUrls = imgState.edit.keepExtraUrls;
  }

  const fd = new FormData();
  fd.append('tour', new Blob([JSON.stringify(tourData)], { type: 'application/json' }));

  const state = imgState[ctx];
  if (state.mainFile) fd.append('tourImage', state.mainFile);
  state.extraFiles.forEach(f => fd.append('additionalImages', f));

  return fd;
}

function buildJsonData(formEl, ctx) {
  const d = new FormData(formEl);
  const obj = {
    tourName: d.get('tourName') || '',
    tourPrice: parseFloat(d.get('tourPrice')) || 0,
    tourDestination: d.get('tourDestination') || '',
    tourLocation: d.get('tourLocation') || '',
    tourDays: parseInt(d.get('tourDays')) || 1,
    tourNights: parseInt(d.get('tourNights')) || 0,
    tourType: d.get('tourType') || '',
    tourStartingDate: d.get('tourStartingDate') || null,
    tourEndingDate: d.get('tourEndingDate') || null,
    tourDescription: d.get('tourDescription') || '',
    tourInclusions: toList(d.get('tourInclusions')),
    tourExclusions: toList(d.get('tourExclusions')),
    tourServices: toList(d.get('tourServices')),
    tourHelplineNumber: d.get('tourHelplineNumber') || '',
    tourMapEmbedUrl: d.get('tourMapEmbedUrl') || ''
  };

  // For edit with no new images: tell backend which existing ones to keep
  if (ctx === 'edit') {
    obj.keepMainImageUrl = imgState.edit.keepMainUrl || null;
    obj.keepExtraImageUrls = imgState.edit.keepExtraUrls;
  }

  return obj;
}

/* ─────────────────────────────────────────────────────────────────
 *  RESET helpers — called after successful submit
 * ─────────────────────────────────────────────────────────────────
 */
function resetAddForm() {
  document.getElementById('add-tour-form').reset();
  imgState.add.mainFile = null;
  imgState.add.extraFiles = [];
  document.getElementById('add-main-preview').innerHTML = '';
  document.getElementById('add-img-preview').innerHTML = '';
  document.getElementById('add-main-image').value = '';
  document.getElementById('add-extra-images').value = '';
}

function resetEditModal() {
  imgState.edit.mainFile = null;
  imgState.edit.extraFiles = [];
  imgState.edit.keepMainUrl = null;
  imgState.edit.keepExtraUrls = [];
  document.getElementById('edit-main-image').value = '';
  document.getElementById('edit-extra-images').value = '';
  document.getElementById('edit-main-preview').innerHTML = '';
  document.getElementById('edit-img-preview').innerHTML = '';
  document.getElementById('edit-main-current').innerHTML = '';
  document.getElementById('edit-extra-current').innerHTML = '';
}

/* ─── POST /api/admin/tours or /api/admin/tours-image ─── */
async function submitAddTour(e) {
  e.preventDefault();
  const f = e.target;
  if (!f.tourType.value) { showToast('Please select a Tour Type.', 'error'); f.tourType.focus(); return; }
  if (!validateTourDates(f.tourStartingDate.value, f.tourEndingDate.value)) return;

  const state = imgState.add;
  const hasImages = state.mainFile || state.extraFiles.length > 0;

  const btn = document.getElementById('add-submit-btn');
  btn.disabled = true;
  btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Creating…';

  try {
    let url, options;
    if (hasImages) {
      url = `${API_BASE}/api/admin/tours-image`;
      options = {
        method: 'POST',
        headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}` },
        body: buildFormData(f, 'add')
      };
    } else {
      url = `${API_BASE}/api/admin/tours`;
      options = {
        method: 'POST',
        headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Content-Type': 'application/json' },
        body: JSON.stringify(buildJsonData(f, 'add'))
      };
    }

    const res = await fetch(url, options);
    if (res.status === 401) { handle401(); return; }
    const ct = res.headers.get('content-type');
    const body = ct && ct.includes('application/json') ? await res.json() : await res.text();
    if (!res.ok) throw new Error(`Server error (${res.status})` + (body && body.message ? `: ${body.message}` : (typeof body === 'string' && body ? `: ${body}` : '')));

    showToast('Tour created successfully! 🎉', 'success');
    resetAddForm();
    if (currentView !== 'add-tour') refreshCurrentView();

  } catch (err) {
    console.error('Add error:', err);
    showToast('Failed to create tour: ' + err.message, 'error');
  } finally {
    btn.disabled = false;
    btn.innerHTML = '<i class="fa-solid fa-paper-plane"></i> Create Tour';
  }
}

/* ─── PUT /api/admin/tours/{id} or /api/admin/tours-image/{id} ─── */
async function submitEditTour() {
  const f = document.getElementById('edit-tour-form');
  const id = f.tourId.value;
  if (!id) return;
  if (!f.tourType.value) { showToast('Please select a Tour Type.','error'); f.tourType.focus(); return; }
  if (!f.tourName.value.trim()) { showToast('Tour Name is required.','error'); return; }
  if (!f.tourPrice.value || parseFloat(f.tourPrice.value) <= 0) { showToast('Tour Price must be positive.','error'); return; }
  if (!f.tourStartingDate.value || !f.tourEndingDate.value) { showToast('Both dates are required.','error'); return; }
  if (!validateTourDates(f.tourStartingDate.value, f.tourEndingDate.value)) return;

  const state = imgState.edit;
  // hasImages = TRUE only if the user actually chose NEW files this session
  const hasImages = state.mainFile || state.extraFiles.length > 0;

  const btn = document.getElementById('edit-save-btn');
  btn.disabled = true;
  btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Saving…';

  try {
    let url, options;
    if (hasImages) {
      url = `${API_BASE}/api/admin/tours-image/${id}`;
      options = {
        method: 'PUT',
        headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}` },
        body: buildFormData(f, 'edit')
      };
    } else {
      url = `${API_BASE}/api/admin/tours/${id}`;
      options = {
        method: 'PUT',
        headers: { 'Authorization': `Bearer ${localStorage.getItem('token')}`, 'Content-Type': 'application/json' },
        body: JSON.stringify(buildJsonData(f, 'edit'))
      };
    }

    const res = await fetch(url, options);
    if (res.status === 401) { handle401(); return; }
    const ct = res.headers.get('content-type');
    const body = ct && ct.includes('application/json') ? await res.json() : await res.text();
    if (!res.ok) throw new Error(`Server error (${res.status})` + (body && body.message ? `: ${body.message}` : (typeof body === 'string' && body ? `: ${body}` : '')));

    showToast('Tour updated successfully!','success');
    closeModal('edit-modal');
    resetEditModal();
    refreshCurrentView();

  } catch (err) {
    console.error('Edit error:', err);
    showToast('Failed to update tour: ' + err.message, 'error');
  } finally {
    btn.disabled = false;
    btn.innerHTML = '<i class="fa-solid fa-floppy-disk"></i> Save Changes';
  }
}

/* ─── FETCH HELPERS ─── */
async function fetchTours(endpoint) {
  const res = await fetch(`${API_BASE}${endpoint}`, { headers: jsonHeaders() });
  if (res.status === 401) { handle401(); throw new Error('Unauthorized'); }
  if (!res.ok) throw new Error(`HTTP ${res.status}`);
  return res.json();
}

function getTourStatus(tour) {
  const now = new Date();
  const s = tour.tourStartingDate ? new Date(tour.tourStartingDate) : null;
  const e = tour.tourEndingDate   ? new Date(tour.tourEndingDate)   : null;
  if (e && e < now) return 'completed';
  if (s && s > now) return 'upcoming';
  if (s && e && s <= now && e >= now) return 'ongoing';
  return 'upcoming';
}

function fmtDate(d) {
  if (!d) return '—';
  return new Date(d).toLocaleDateString('en-IN', { day: '2-digit', month: 'short', year: 'numeric' });
}
function fmtPrice(p) {
  if (!p && p !== 0) return '—';
  return '₹' + Number(p).toLocaleString('en-IN');
}
function resolveImageUrl(img) {
  if (!img) return null;
  if (img.startsWith('http')) return img;
  const filename = img.split('/').pop();
  return `${API_BASE}/api/images/tours/${filename}`;
}

/* ─── TOUR CARD ─── */
function buildTourCard(tour, mode) {
  const status = getTourStatus(tour);
  const firstImg = tour.tourImages && tour.tourImages[0] ? resolveImageUrl(tour.tourImages[0]) : null;
  const img = firstImg
    ? `<img src="${firstImg}" alt="" onerror="this.parentElement.innerHTML='<div class=\\'no-img\\'><i class=\\'fa-solid fa-umbrella-beach\\'></i></div>'" />`
    : `<div class="no-img"><i class="fa-solid fa-umbrella-beach"></i></div>`;

  window._tourMap = window._tourMap || {};
  const tourKey = 'tour_' + (tour.id || Math.random().toString(36).slice(2));
  window._tourMap[tourKey] = tour;

  const actions = mode === 'update'
    ? `<button class="action-btn edit" onclick="openEditModal(window._tourMap['${tourKey}'])"><i class="fa-solid fa-pen-to-square"></i> Edit</button>`
    : mode === 'delete'
    ? `<button class="action-btn del" onclick="openDeleteModal(${tour.id},'${(tour.tourName||'').replace(/'/g,"\\'")}')"><i class="fa-solid fa-trash"></i> Delete</button>`
    : `<button class="action-btn edit" onclick="openEditModal(window._tourMap['${tourKey}'])"><i class="fa-solid fa-pen-to-square"></i> Edit</button>
       <button class="action-btn del" onclick="openDeleteModal(${tour.id},'${(tour.tourName||'').replace(/'/g,"\\'")}')"><i class="fa-solid fa-trash"></i> Delete</button>`;

  return `
    <div class="tour-card">
      <div class="tour-card-img">${img}<span class="status-badge ${status}">${status}</span></div>
      <div class="tour-card-body">
        <div class="tour-card-name">${tour.tourName || 'Untitled Tour'}</div>
        <div class="tour-card-meta">
          ${tour.tourDestination ? `<span class="tour-meta-item"><i class="fa-solid fa-map-pin"></i>${tour.tourDestination}</span>` : ''}
          ${tour.tourDays ? `<span class="tour-meta-item"><i class="fa-solid fa-clock"></i>${tour.tourDays}D/${tour.tourNights||0}N</span>` : ''}
          ${tour.tourType ? `<span class="tour-meta-item"><i class="fa-solid fa-tag"></i>${tour.tourType}</span>` : ''}
          <span class="tour-meta-item"><i class="fa-solid fa-calendar"></i>${fmtDate(tour.tourStartingDate)}</span>
        </div>
        <div class="tour-price">${fmtPrice(tour.tourPrice)}</div>
        <div class="tour-card-actions">${actions}</div>
      </div>
    </div>`;
}

function renderGrid(gridId, countId, tours, mode) {
  const grid = document.getElementById(gridId);
  const countEl = document.getElementById(countId);
  if (countEl) countEl.textContent = tours.length;
  if (!tours.length) {
    grid.innerHTML = `<div class="empty-state" style="grid-column:1/-1"><i class="fa-solid fa-suitcase-rolling"></i><h3>No tours found</h3><p>There are no tours in this category yet.</p></div>`;
    return;
  }
  grid.innerHTML = tours.map(t => buildTourCard(t, mode)).join('');
}

function setLoading(gridId) {
  document.getElementById(gridId).innerHTML = `<div class="loading-state" style="grid-column:1/-1"><i class="fa-solid fa-spinner"></i><p>Loading…</p></div>`;
}

/* ─── LOAD TOURS ─── */
async function loadAllTours() {
  setLoading('all-tours-grid');
  try { renderGrid('all-tours-grid','all-count', await fetchTours('/api/admin/tours/all'),'both'); }
  catch(err) { showToast('Could not load tours: '+err.message,'error'); }
}
async function loadUpcomingTours() {
  setLoading('upcoming-tours-grid');
  try { renderGrid('upcoming-tours-grid','upcoming-count', await fetchTours('/api/admin/tours/upcoming'),'both'); }
  catch(err) { showToast('Could not load upcoming tours: '+err.message,'error'); }
}
async function loadOngoingTours() {
  setLoading('ongoing-tours-grid');
  try { renderGrid('ongoing-tours-grid','ongoing-count', await fetchTours('/api/admin/tours/ongoing'),'both'); }
  catch(err) { showToast('Could not load ongoing tours: '+err.message,'error'); }
}
async function loadCompletedTours() {
  setLoading('completed-tours-grid');
  try { renderGrid('completed-tours-grid','completed-count', await fetchTours('/api/admin/tours/completed'),'both'); }
  catch(err) { showToast('Could not load completed tours: '+err.message,'error'); }
}
async function loadToursForList(mode) {
  const gridId = `${mode}-tours-grid`;
  const countId = `${mode}-count`;
  setLoading(gridId);
  try { renderGrid(gridId, countId, await fetchTours('/api/admin/tours/all'), mode); }
  catch(err) { showToast('Could not load tours: '+err.message,'error'); }
}

/* ─── NORMALIZE tourType ─── */
const VALID_TOUR_TYPES = ['ADVENTURE','RELIGIOUS','BEACH','HILL_STATION','WILDLIFE','HERITAGE','FAMILY','HONEYMOON'];
function normalizeTourType(val) {
  if (!val) return '';
  const upper = val.toUpperCase().trim().replace(/\s+/g,'_');
  return VALID_TOUR_TYPES.includes(upper) ? upper : val.toUpperCase().trim();
}

/* ─────────────────────────────────────────────────────────────────
 *  EDIT MODAL — populate
 *  FIX: existing images are now shown as removable thumbnails
 *       instead of plain text.  imgState.edit is fully reset first
 *       so no stale data from a previous session leaks in.
 * ─────────────────────────────────────────────────────────────────
 */
function openEditModal(tour) {
  // 1. Reset all edit-context image state first
  resetEditModal();

  const f = document.getElementById('edit-tour-form');
  f.tourId.value = tour.id || '';
  f.tourName.value = tour.tourName || '';
  f.tourPrice.value = tour.tourPrice ?? '';
  f.tourDestination.value = tour.tourDestination || '';
  f.tourLocation.value = tour.tourLocation || '';
  f.tourDays.value = tour.tourDays ?? '';
  f.tourNights.value = tour.tourNights ?? '';
  f.tourStartingDate.value = (tour.tourStartingDate || '').substring(0,10);
  f.tourEndingDate.value = (tour.tourEndingDate || '').substring(0,10);
  f.tourDescription.value = tour.tourDescription || '';
  f.tourInclusions.value = Array.isArray(tour.tourInclusions) ? tour.tourInclusions.join('\n') : '';
  f.tourExclusions.value = Array.isArray(tour.tourExclusions) ? tour.tourExclusions.join('\n') : '';
  f.tourServices.value = Array.isArray(tour.tourServices) ? tour.tourServices.join('\n') : '';
  f.tourHelplineNumber.value = tour.tourHelplineNumber || '';
  f.tourMapEmbedUrl.value = tour.tourMapEmbedUrl || '';
  f.tourType.value = normalizeTourType(tour.tourType || '');

  // 2. Populate existing image state from tour data
  const imgs = tour.tourImages || [];
  if (imgs.length > 0) {
    imgState.edit.keepMainUrl = imgs[0];           // first image = main
    imgState.edit.keepExtraUrls = imgs.slice(1);   // rest = additional
  }

  // 3. Render existing thumbnails with remove buttons
  renderExistingMainImage('edit');
  renderExistingExtraImages();

  openModal('edit-modal');
}

/* ─── DELETE MODAL ─── */
function openDeleteModal(id, name) {
  deleteTargetId = id;
  document.getElementById('delete-tour-name').textContent = name;
  openModal('delete-modal');
}

async function confirmDelete() {
  if (!deleteTargetId) return;
  const btn = document.getElementById('confirm-del-btn');
  btn.disabled = true;
  btn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Deleting…';
  try {
    const res = await fetch(`${API_BASE}/api/admin/tours/${deleteTargetId}`, {
      method: 'DELETE',
      headers: authHeaders(),
    });
    if (res.status === 401) { handle401(); return; }
    if (!res.ok && res.status !== 204) {
      const errorText = await res.text();
      throw new Error(`Server error: ${res.status} — ${errorText}`);
    }
    showToast('Tour deleted successfully.','success');
    closeModal('delete-modal');
    refreshCurrentView();
    deleteTargetId = null;
  } catch (err) {
    console.error('Delete error:', err);
    showToast('Failed to delete: ' + err.message, 'error');
  } finally {
    btn.disabled = false;
    btn.innerHTML = '<i class="fa-solid fa-trash"></i> Delete';
  }
}

window.addEventListener('load', function() {
  const meta = viewMeta[currentView];
  if (meta && meta.load) meta.load();
});
</script>
</body>
</html>
