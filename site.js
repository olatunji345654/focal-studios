const menu=document.querySelector(".menu"),nav=document.querySelector(".header nav");if(menu&&nav)menu.addEventListener("click",()=>nav.classList.toggle("open"));
const year=document.getElementById("year");if(year)year.textContent=new Date().getFullYear();
const cfg=window.FOCAL_CONFIG||{},configured=cfg.supabaseUrl&&cfg.supabaseAnonKey&&!cfg.supabaseUrl.includes("PASTE_")&&!cfg.supabaseAnonKey.includes("PASTE_");
let db=null;if(configured&&window.supabase)db=window.supabase.createClient(cfg.supabaseUrl,cfg.supabaseAnonKey);
async function loadPublic(){if(!db)return;const pg=document.getElementById("portfolioGrid"),tg=document.getElementById("teamGrid");
 if(pg){const {data,error}=await db.from("portfolio").select("*").eq("published",true).order("created_at",{ascending:false});if(!error&&data&&data.length)pg.innerHTML=data.map(x=>`<article class="portfolio-card"><img src="${safe(x.image_url)}" alt="${safe(x.title)}" loading="lazy"><div><small>${safe(x.category||"PROJECT")}</small><h3>${safe(x.title)}</h3><p>${safe(x.description||"")}</p></div></article>`).join("");}
 if(tg){const {data,error}=await db.from("team_members").select("*").eq("published",true).order("sort_order",{ascending:true});if(!error&&data&&data.length)tg.innerHTML=data.map(x=>`<article class="team-card"><img src="${safe(x.image_url||"")}" alt="${safe(x.name)}" loading="lazy"><div><h3>${safe(x.name)}</h3><p>${safe(x.title)}</p></div></article>`).join("");}
}
function safe(v){return String(v??"").replace(/[&<>"']/g,c=>({"&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;"}[c]));}
loadPublic();
const bf=document.getElementById("bookingForm");if(bf)bf.addEventListener("submit",async e=>{e.preventDefault();const msg=document.getElementById("bookingMessage"),v=Object.fromEntries(new FormData(bf).entries());if(!db){msg.textContent="Booking database is not connected yet. Please use WhatsApp +234 802 505 2318 for enquiries.";return;}const {error}=await db.from("bookings").insert([{...v,status:"pending"}]);if(error){msg.textContent="We could not send your request. Please contact us on WhatsApp.";return;}msg.textContent="Your enquiry has been received. Your date is not confirmed until Focal Studios contacts you.";bf.reset();});

// Dynamic service pricing: the CEO manages these records from the admin dashboard.
async function loadServicePrices(){if(!db)return;const containers=document.querySelectorAll("[data-service-prices]");for(const el of containers){const key=el.dataset.servicePrices;const {data,error}=await db.from("service_prices").select("item_name,price_text").eq("service_key",key).eq("published",true).order("sort_order");if(!error&&data&&data.length){el.innerHTML=data.map(x=>`<div class="price-card"><span>${safe(x.item_name)}</span><b>${safe(x.price_text)}</b></div>`).join("");}}}
loadServicePrices();
