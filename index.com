<!DOCTYPE html>
<html lang="am">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
  <title>ቢንቶ ትግራይ — Binto Tigray</title>
  <script src="https://telegram.org"></script>
  <script src="https://adsgram.ai"></script>
  <link href="https://googleapis.com" rel="stylesheet">
  <style>
    :root {
      --primary: #0f766e;
      --primary-dark: #115e59;
      --bg: #f1f5f9;
      --card: #ffffff;
      --text: #0f172a;
      --muted: #334155;
      --border: #cbd5e1;
      --boost-yellow: #facc15;
      --boost-border: #eab308;
      --danger: #dc2626;
    }
    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
      font-family: 'Noto Sans Ethiopic', sans-serif;
      font-weight: 700;
    }
    body {
      background-color: var(--bg);
      color: var(--text);
      font-size: 17px;
      line-height: 1.5;
      padding-bottom: 90px;
    }
    header {
      background: linear-gradient(135deg, #0f766e, #0d9488);
      color: #ffffff;
      padding: 16px;
      position: sticky;
      top: 0;
      z-index: 100;
      box-shadow: 0 3px 10px rgba(0,0,0,0.15);
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    header h1 { font-size: 22px; font-weight: 900; }
    .header-actions { display: flex; gap: 8px; }
    .btn-top {
      background: #ffffff;
      color: var(--primary-dark);
      border: none;
      padding: 8px 14px;
      border-radius: 10px;
      font-size: 15px;
      font-weight: 800;
      cursor: pointer;
    }
    .container { max-width: 680px; margin: 0 auto; padding: 14px; }
    .filter-box {
      background: var(--card);
      padding: 14px;
      border-radius: 14px;
      border: 1px solid var(--border);
      margin-bottom: 14px;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }
    .filter-row { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; }
    input, select, textarea {
      width: 100%;
      padding: 12px;
      border: 2px solid var(--border);
      border-radius: 10px;
      font-size: 16px;
      font-weight: 700;
      color: var(--text);
      background: #fff;
    }
    input:focus, select:focus, textarea:focus { outline: none; border-color: var(--primary); }
    .market-tabs { display: grid; grid-template-columns: 1fr 1fr 1fr; gap: 6px; }
    .tab-btn {
      padding: 10px 6px;
      border: 2px solid var(--border);
      background: #f8fafc;
      border-radius: 10px;
      font-size: 15px;
      font-weight: 800;
      cursor: pointer;
      color: var(--text);
    }
    .tab-btn.active { background: var(--primary); color: #ffffff; border-color: var(--primary); }
    .card {
      background: var(--card);
      border-radius: 16px;
      border: 2px solid var(--border);
      padding: 15px;
      margin-bottom: 16px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.06);
      position: relative;
    }
    .card.boosted { border: 3px solid var(--boost-border); background: #fefce8; }
    .badges { display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 8px; }
    .badge { padding: 4px 10px; border-radius: 8px; font-size: 13px; font-weight: 800; }
    .badge-b2b { background: #dbeafe; color: #1e40af; }
    .badge-b2c { background: #fce7f3; color: #9d174d; }
    .badge-role { background: #e2e8f0; color: #0f172a; }
    .badge-boost { background: var(--boost-yellow); color: #000; }
    .card-img-wrap { position: relative; margin: 10px 0; border-radius: 12px; overflow: hidden; background: #e2e8f0; }
    .card-img { width: 100%; max-height: 260px; object-fit: cover; display: block; cursor: zoom-in; }
    .sold-stamp {
      position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%) rotate(-12deg);
      background: rgba(220, 38, 38, 0.92); color: #fff; padding: 10px 18px;
      font-size: 20px; font-weight: 900; border: 3px solid #fff; border-radius: 10px; pointer-events: none;
    }
    .card-title { font-size: 20px; font-weight: 900; margin-bottom: 6px; color: #0f172a; }
    .card-price { font-size: 21px; font-weight: 900; color: var(--primary-dark); margin-bottom: 8px; }
    .card-meta { font-size: 15px; color: var(--muted); margin-bottom: 10px; }
    .btn-boost {
      width: 100%; background: var(--boost-yellow); color: #000000; border: 2px solid var(--boost-border);
      padding: 13px; border-radius: 12px; font-size: 16px; font-weight: 900; cursor: pointer;
      display: flex; align-items: center; justify-content: center; gap: 8px; margin: 10px 0;
      box-shadow: 0 3px 0 var(--boost-border);
    }
    .btn-boost:active { transform: translateY(2px); box-shadow: none; }
    .contact-row { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-top: 10px; }
    .btn-call { background: #16a34a; color: #fff; text-decoration: none; text-align: center; padding: 12px; border-radius: 10px; font-size: 16px; font-weight: 800; }
    .btn-tg { background: #0284c7; color: #fff; text-decoration: none; text-align: center; padding: 12px; border-radius: 10px; font-size: 16px; font-weight: 800; }
    .utility-row { display: flex; justify-content: space-between; margin-top: 10px; padding-top: 10px; border-top: 1px solid var(--border); }
    .btn-util { background: #f1f5f9; border: 1px solid var(--border); padding: 8px 12px; border-radius: 8px; font-size: 15px; font-weight: 800; cursor: pointer; }
    .modal { display: none; position: fixed; inset: 0; background: rgba(0,0,0,0.7); z-index: 200; overflow-y: auto; padding: 16px; }
    .modal-box { background: #fff; max-width: 540px; margin: 20px auto; padding: 18px; border-radius: 16px; display: flex; flex-direction: column; gap: 12px; }
    .btn-submit { background: var(--primary); color: #fff; border: none; padding: 14px; border-radius: 12px; font-size: 18px; font-weight: 900; cursor: pointer; }
    footer { text-align: center; padding: 20px; font-size: 14px; color: var(--muted); }
  </style>
</head>
<body>
  <header>
    <h1>ቢንቶ ትግራይ</h1>
    <div class="header-actions">
      <button class="btn-top" onclick="toggleFavoritesView()" id="favFilterBtn">❤️ ተወዳጆች</button>
      <button class="btn-top" onclick="openModal('postModal')">➕ ማስታወቂያ ለጥፍ</button>
    </div>
  </header>

  <div class="container">
    <div class="filter-box">
      <div class="market-tabs">
        <button class="tab-btn active" onclick="setMarketFilter('ALL', this)">ሁሉም</button>
        <button class="tab-btn" onclick="setMarketFilter('B2B', this)">🏭 B2B (ጅምላ)</button>
        <button class="tab-btn" onclick="setMarketFilter('B2C', this)">🛍 B2C (ችርቻሮ)</button>
      </div>
      <input type="text" id="searchInput" placeholder="🔍 ዕቃ፣ አገልግሎት ወይም ባለሙያ ይፈልጉ..." oninput="renderListings()" />
      <div class="filter-row">
        <select id="filterSector" onchange="renderListings()">
          <option value="">ሁሉም ዘርፎች</option>
          <option value="sales">🛒 ሽያጭ እና ዕቃዎች</option>
          <option value="rent">🏠 ኪራይ (ቤት፣ መኪና፣ ማሽን)</option>
          <option value="service">🛠 ባለሙያ እና አገልግሎት</option>
        </select>
        <select id="filterZone" onchange="updateFilterWoredas(); renderListings()">
          <option value="">ሁሉም ዞኖች</option>
        </select>
      </div>
      <select id="filterWoreda" onchange="renderListings()">
        <option value="">ሁሉም ወረዳዎች</option>
      </select>
    </div>
    <div id="listingsContainer">
      <p style="text-align:center; padding:30px;">መረጃዎችን በመጫን ላይ...</p>
    </div>
  </div>

  <footer>
    <p>© <span id="adminTrigger" onclick="handleSecretAdminTap()">ቢንቶ ትግራይ</span> — የትግራይ ዲጂታል ገበያ</p>
  </footer>

  <!-- Post Listing Modal -->
  <div class="modal" id="postModal">
    <div class="modal-box">
      <div style="display:flex; justify-content:space-between; align-items:center;">
        <h2 style="font-size:21px; font-weight:900;">➕ አዲስ ማስታወቂያ መለጠፊያ</h2>
        <button class="btn-util" onclick="closeModal('postModal')">✖ ዝጋ</button>
      </div>
      <label>የገበያ አይነት ይምረጡ፦</label>
      <select id="postMarketType">
        <option value="B2C">🛍 B2C (ችርቻሮ — ለግለሰብ ተጠቃሚዎች)</option>
        <option value="B2B">🏭 B2B (ጅምላ — ለነጋዴዎችና ድርጅቶች)</option>
      </select>
      <label>ዘርፍ ይምረጡ፦</label>
      <select id="postSector" onchange="updateDynamicRoles()">
        <option value="sales">🛒 ሽያጭ እና ዕቃዎች</option>
        <option value="rent">🏠 ኪራይ (ቤት፣ መኪና፣ ማሽን)</option>
        <option value="service">🛠 ባለሙያ እና አገልግሎት</option>
      </select>
      <label>የእርስዎ ሚና፦</label>
      <select id="postRole"></select>
      <label>ርዕስ (ምን ይሸጣሉ / ይፈልጋሉ?)፦</label>
      <input type="text" id="postTitle" placeholder="ምሳሌ፦ ንፁህ ጤፍ፣ ባለ 2 መኝታ ቤት..." maxlength="80" />
      <div class="filter-row">
        <div>
          <label>ዋጋ (በብር)፦</label>
          <input type="number" id="postPrice" placeholder="ምሳሌ፦ 5000" min="0" />
        </div>
        <div>
          <label>መለኪያ፦</label>
          <select id="postUnit" onchange="toggleCustomInput('postUnit', 'customUnitInput')">
            <option value="ጠቅላላ">ጠቅላላ</option>
            <option value="በኪሎ">በኪሎ</option>
            <option value="በኩንታል">በኩንታል</option>
            <option value="በፍሬ">በፍሬ</option>
            <option value="በሊትር">በሊትር</option>
            <option value="በቢያጆ">በቢያጆ</option>
            <option value="በሜትር">በሜትር</option>
            <option value="በካሬ ሜትር">በካሬ ሜትር</option>
            <option value="በወር">በወር</option>
            <option value="OTHER">ሌላ መለኪያ (በእጅ ይጻፉ)</option>
          </select>
        </div>
      </div>
      <input type="text" id="customUnitInput" placeholder="መለኪያውን እዚህ ይጻፉ..." style="display:none;" maxlength="30" />
      <div class="filter-row">
        <div>
          <label>ዞን፦</label>
          <select id="postZone" onchange="updatePostWoredas()"></select>
        </div>
        <div>
          <label>ወረዳ፦</label>
          <select id="postWoreda" onchange="toggleCustomInput('postWoreda', 'customWoredaInput')"></select>
        </div>
      </div>
      <input type="text" id="customWoredaInput" placeholder="የወረዳውን ስም እዚህ ይጻፉ..." style="display:none;" maxlength="40" />
      <label>ዝርዝር መግለጫ፦</label>
      <textarea id="postDesc" rows="3" placeholder="ስለ ዕቃው ወይም አገልግሎቱ ተጨማሪ መረጃ ይጻፉ..." maxlength="500"></textarea>
      <label>ፎቶ ይምረጡ (JPG, PNG, WEBP እስከ 2MB ብቻ)፦</label>
      <input type="file" id="postImage" accept="image/jpeg, image/png, image/webp" onchange="validateImageFile(this)" />
      <label>ስልክ ቁጥር፦</label>
      <input type="tel" id="postPhone" placeholder="09... ወይም 07..." maxlength="15" />
      <label style="display:flex; align-items:center; gap:8px; font-size:15px;">
        <input type="checkbox" id="hidePhoneCheck" style="width:20px; height:20px;" />
        ስልክ ቁጥሬን ደብቅ (በቴሌግራም ብቻ ያግኙኝ)
      </label>
      <button class="btn-submit" id="submitPostBtn" onclick="submitListing()">✅ ማስታወቂያውን ልቀቅ</button>
    </div>
  </div>

  <!-- Image Zoom Modal -->
  <div class="modal" id="zoomModal" onclick="closeModal('zoomModal')">
    <div style="max-width:95%; margin:40px auto; text-align:center;">
      <img id="zoomedImg" src="" style="max-width:100%; max-height:85vh; border-radius:12px; border:3px solid #fff;" />
      <p style="color:#fff; margin-top:10px;">ለመዝጋት ገጹን ይንኩ</p>
    </div>
  </div>

  <!-- Admin Login & Panel Modal -->
  <div class="modal" id="adminModal">
    <div class="modal-box">
      <div style="display:flex; justify-content:space-between; align-items:center;">
        <h2 style="font-size:20px; font-weight:900;">🔐 የአስተዳዳሪ (Admin) ክፍል</h2>
        <button class="btn-util" onclick="closeModal('adminModal')">✖ ዝጋ</button>
      </div>
      <div id="adminLoginBox" style="display:flex; flex-direction:column; gap:10px;">
        <input type="email" id="adminEmail" placeholder="የአስተዳዳሪ ኢሜይል" />
        <input type="password" id="adminPass" placeholder="የይለፍ ቃል (Password)" />
        <button class="btn-submit" onclick="adminLogin()">ግባ (Login)</button>
      </div>
      <div id="adminControlsBox" style="display:none; flex-direction:column; gap:12px;">
        <p style="color:#16a34a;">✅ በአስተዳዳሪነት ገብተዋል (AdsGram ለእርስዎ ዝግ ነው)</p>
        <div style="background:#f8fafc; padding:12px; border-radius:10px; border:1px solid var(--border);">
          <h3 style="margin-bottom:8px;">📍 ዞን እና ወረዳ መጨመሪያ</h3>
          <div class="filter-row" style="margin-bottom:8px;">
            <input type="text" id="newZoneName" placeholder="አዲስ ዞን ስም..." />
            <button class="btn-top" style="background:var(--primary); color:#fff;" onclick="addNewZone()">+ ዞን ጨምር</button>
          </div>
          <select id="adminZoneSelect" style="margin-bottom:8px;"></select>
          <div class="filter-row">
            <input type="text" id="newWoredaName" placeholder="አዲስ ወረዳ ስም..." />
            <button class="btn-top" style="background:var(--primary); color:#fff;" onclick="addNewWoreda()">+ ወረዳ ጨምር</button>
          </div>
        </div>
        <button class="btn-util" style="background:#fee2e2; color:#991b1b;" onclick="adminLogout()">ውጣ (Logout)</button>
      </div>
    </div>
  </div>
  <script>
    const fbScripts = [
      "https://gstatic.com",
      "https://gstatic.com",
      "https://gstatic.com",
      "https://gstatic.com"
    ];
    fbScripts.forEach(src => document.write('<script src="' + src + '"><\/script>'));
  </script>

  <script>
    // 1. FIREBASE & ADSGRAM CONFIGURATION
    // ማሳሰቢያ፦ ከFirebase Console (binto--tigray -> Project Settings) ያገኘኸውን ቁልፎች እዚህ ተካ
    // For Firebase JS SDK v7.20.0 and later, measurementId is optional
const firebaseConfig = {
  apiKey: "AIzaSyDO8LcqwmtS-ybKNXB-k2JyF_huc8kAq7w",
  authDomain: "binto--tigray.firebaseapp.com",
  projectId: "binto--tigray",
  storageBucket: "binto--tigray.firebasestorage.app",
  messagingSenderId: "223802347831",
  appId: "1:223802347831:web:1c66595ae1d5c940304ab2",
  measurementId: "G-FYND1GTMLJ"
};
    firebase.initializeApp(firebaseConfig);
    const db = firebase.firestore();
    const auth = firebase.auth();
    const storage = firebase.storage();

    const tg = window.Telegram && window.Telegram.WebApp ? window.Telegram.WebApp : null;
    if (tg) { tg.expand(); }

    const ADMIN_TG_ID = 6201044013;
    const currentTgUser = tg && tg.initDataUnsafe ? tg.initDataUnsafe.user : null;
    const AdController = window.Adsgram ? window.Adsgram.init({ blockId: "65208" }) : null;

    // 2. የ7ቱም የትግራይ ዞኖች እና ወረዳዎች ዝርዝር (ነቅሰገን ጨምሮ 14ቱም የደቡብ ዞን ወረዳዎች)
    let tigrayLocations = {
      "ደቡብ ዞን (South Zone)": [
        "ማይጨው (ከተማ)", "አላማጣ (ከተማ)", "ኮረም (ከተማ)", "መኾኒ (ከተማ)",
        "እንዳመኾኒ", "ራያ አላማጣ", "ራያ አዘቦ", "ኦፍላ", "እምባ አላጀ",
        "ነቅሰገ", "ቦራ", "ሰለዋ", "ዛታ", "ጨርጨር"
      ],
      "መቐለ ዞን (Mekelle Zone)": [
        "ሓወልቲ", "ዓዲ ሓቂ", "ቀዳማይ ወያነ", "ኩሓ", "ሰሜን", "ዓይደር", "ሓድነት"
      ],
      "ደቡብ ምስራቅ ዞን (South East Zone)": [
        "እንደርታ", "ሕንጣሎ", "ሳምረ", "ሰሓርቲ", "ደጉዓ ተምቤን"
      ],
      "ምስራቅ ዞን (Eastern Zone)": [
        "ዓዲግራት (ከተማ)", "ውቕሮ (ከተማ)", "ጋንታ አፈሹም", "ጉሎ መኸዳ",
        "ሓውዜን", "ክልተ አውላዕሎ", "ሳዕሲዕ ፃዕዳ እምባ", "ኢሮብ", "አፅቢ ወንበርታ", "ገረዓልታ"
      ],
      "ማዕከላይ ዞን (Central Zone)": [
        "አኽሱም (ከተማ)", "ዓድዋ (ከተማ)", "ዓቢይ ዓዲ (ከተማ)", "እንትጮ (ከተማ)",
        "ላዕላይ ማይጨው", "ታሕታይ ማይጨው", "ናእዴር", "ዓዴት", "ወርዒ ለኸ",
        "ቆላ ተምቤን", "ጣንቋ ምላሽ", "አበርገለ", "እገላ", "ሓሓይለ", "ዓድዋ ገጠር", "አሕፈሮም"
      ],
      "ሰሜን ምዕራብ ዞን (North West Zone)": [
        "ሽረ እንዳስላሰ (ከተማ)", "ሸራሮ (ከተማ)", "ታሕታይ ቆራሮ", "ላዕላይ ዓዲያቦ",
        "ታሕታይ ዓዲያቦ", "መደባይ ዛና", "አስገደ", "ፅምብላ", "ሰየምቲ ዓዲያቦ"
      ],
      "ምዕራብ ዞን (Western Zone)": [
        "ሑመራ (ከተማ)", "ሰቲት ሑመራ", "ቃፍታ ሑመራ", "ወልቃይት", "ፀገዴ"
      ]
    };

    // 3. SECURITY LAYER: XSS & FILE VALIDATION
    function escapeHTML(str) {
      if (!str) return "";
      return String(str)
        .replace(/&/g, "&amp;")
        .replace(/</g, "&lt;")
        .replace(/>/g, "&gt;")
        .replace(/"/g, "&quot;")
        .replace(/'/g, "&#39;");
    }

    function validateImageFile(input) {
      const file = input.files[0];
      if (!file) return true;
      const allowedTypes = ["image/jpeg", "image/png", "image/webp"];
      const fileName = file.name.toLowerCase();
      if (fileName.includes(".php") || fileName.includes(".exe") || fileName.includes(".js") || !allowedTypes.includes(file.type)) {
        alert("⚠️ ደህንነት፦ የተፈቀዱት JPG, PNG ወይም WEBP ፎቶዎች ብቻ ናቸው!");
        input.value = "";
        return false;
      }
      if (file.size > 2 * 1024 * 1024) {
        alert("⚠️ የፎቶው መጠን ከ 2MB መብለጥ የለበትም!");
        input.value = "";
        return false;
      }
      return true;
    }
    // 4. UI HELPERS & DYNAMIC ROLES
    let allListings = [];
    let currentMarketFilter = "ALL";
    let showOnlyFavorites = false;
    let isAdminLoggedIn = false;
    let favorites = JSON.parse(localStorage.getItem("binto_favs") || "[]");

    function openModal(id) { document.getElementById(id).style.display = "block"; }
    function closeModal(id) { document.getElementById(id).style.display = "none"; }

    function toggleCustomInput(selectId, inputId) {
      const val = document.getElementById(selectId).value;
      document.getElementById(inputId).style.display = (val === "OTHER") ? "block" : "none";
    }

    function updateDynamicRoles() {
      const sector = document.getElementById("postSector").value;
      const roleSelect = document.getElementById("postRole");
      let options = [];
      if (sector === "sales") options = ["ሻጭ (እሸጣለሁ)", "ፈላጊ (እገዛለሁ)"];
      else if (sector === "rent") options = ["አከራይ (አከራያለሁ)", "ተከራይ (እከራያለሁ)"];
      else options = ["ባለሙያ / አገልግሎት ሰጪ", "ቀጣሪ / አገልግሎት ፈላጊ"];

      roleSelect.innerHTML = options.map(o => `<option value="${o}">${o}</option>`).join("");
    }

    function populateAllZones() {
      const zones = Object.keys(tigrayLocations);
      const filterZone = document.getElementById("filterZone");
      const postZone = document.getElementById("postZone");
      const adminZone = document.getElementById("adminZoneSelect");

      filterZone.innerHTML = `<option value="">ሁሉም ዞኖች</option>` + zones.map(z => `<option value="${escapeHTML(z)}">${escapeHTML(z)}</option>`).join("");
      const zoneOpts = zones.map(z => `<option value="${escapeHTML(z)}">${escapeHTML(z)}</option>`).join("");
      postZone.innerHTML = zoneOpts;
      adminZone.innerHTML = zoneOpts;

      updatePostWoredas();
    }

    function updateFilterWoredas() {
      const zone = document.getElementById("filterZone").value;
      const wSelect = document.getElementById("filterWoreda");
      if (!zone || !tigrayLocations[zone]) {
        wSelect.innerHTML = `<option value="">ሁሉም ወረዳዎች</option>`;
        return;
      }
      wSelect.innerHTML = `<option value="">ሁሉም ወረዳዎች</option>` +
        tigrayLocations[zone].map(w => `<option value="${escapeHTML(w)}">${escapeHTML(w)}</option>`).join("");
    }

    function updatePostWoredas() {
      const zone = document.getElementById("postZone").value;
      const wSelect = document.getElementById("postWoreda");
      const list = tigrayLocations[zone] || [];
      wSelect.innerHTML = list.map(w => `<option value="${escapeHTML(w)}">${escapeHTML(w)}</option>`).join("") +
        `<option value="OTHER">ሌላ ወረዳ (በእጅ ይጻፉ)</option>`;
      toggleCustomInput("postWoreda", "customWoredaInput");
    }

    async function loadCustomLocations() {
      try {
        const doc = await db.collection("settings").doc("locations").get();
        if (doc.exists && doc.data().zones) {
          const saved = doc.data().zones;
          for (const z in saved) {
            if (!tigrayLocations[z]) tigrayLocations[z] = [];
            saved[z].forEach(w => {
              if (!tigrayLocations[z].includes(w)) tigrayLocations[z].push(w);
            });
          }
        }
      } catch (e) { console.warn("Location sync skipped", e); }
      populateAllZones();
    }

    // 5. SUBMIT LISTING
    async function submitListing() {
      const title = document.getElementById("postTitle").value.trim();
      const price = document.getElementById("postPrice").value.trim();
      const phone = document.getElementById("postPhone").value.trim();
      const desc = document.getElementById("postDesc").value.trim();

      if (!title || !price || !phone) {
        alert("⚠️ እባክዎ ርዕስ፣ ዋጋ እና ስልክ ቁጥር በትክክል ይሙሉ!");
        return;
      }

      const unitSel = document.getElementById("postUnit").value;
      const unit = unitSel === "OTHER" ? document.getElementById("customUnitInput").value.trim() || "ጠቅላላ" : unitSel;

      const zone = document.getElementById("postZone").value;
      const woredaSel = document.getElementById("postWoreda").value;
      const woreda = woredaSel === "OTHER" ? document.getElementById("customWoredaInput").value.trim() : woredaSel;

      if (!woreda) {
        alert("⚠️ እባክዎ ወረዳ ይምረጡ ወይም ይጻፉ!");
        return;
      }

      const btn = document.getElementById("submitPostBtn");
      btn.disabled = true;
      btn.innerText = "በመጫን ላይ...";

      try {
        let imageUrl = "";
        const fileInput = document.getElementById("postImage");
        if (fileInput.files.length > 0 && validateImageFile(fileInput)) {
          const file = fileInput.files[0];
          const ref = storage.ref(`listings/${Date.now()}_${file.name.replace(/[^a-zA-Z0-9.]/g, "_")}`);
          await ref.put(file);
          imageUrl = await ref.getDownloadURL();
        }

        await db.collection("listings").add({
          marketType: document.getElementById("postMarketType").value,
          sector: document.getElementById("postSector").value,
          role: document.getElementById("postRole").value,
          title,
          price: Number(price),
          unit,
          zone,
          woreda,
          desc,
          imageUrl,
          phone,
          hidePhone: document.getElementById("hidePhoneCheck").checked,
          tgUsername: currentTgUser && currentTgUser.username ? currentTgUser.username : "",
          tgUserId: currentTgUser ? currentTgUser.id : 0,
          sold: false,
          boostUntil: 0,
          createdAt: Date.now()
        });

        alert("✅ ማስታወቂያዎ በተሳካ ሁኔታ ተለጥፏል!");
        closeModal("postModal");
        document.getElementById("postTitle").value = "";
        document.getElementById("postPrice").value = "";
        document.getElementById("postDesc").value = "";
        document.getElementById("postImage").value = "";
      } catch (err) {
        alert("❌ ስህተት ተፈጥሯል፦ " + err.message);
      } finally {
        btn.disabled = false;
        btn.innerText = "✅ ማስታወቂያውን ልቀቅ";
      }
    }
    // 6. FILTERS, FAVORITES, SHARE, REPORT & ADSGRAM FREE BOOST
    function setMarketFilter(type, el) {
      currentMarketFilter = type;
      document.querySelectorAll(".tab-btn").forEach(b => b.classList.remove("active"));
      el.classList.add("active");
      renderListings();
    }

    function toggleFavoritesView() {
      showOnlyFavorites = !showOnlyFavorites;
      const btn = document.getElementById("favFilterBtn");
      btn.style.background = showOnlyFavorites ? "#fee2e2" : "#ffffff";
      renderListings();
    }

    function toggleFavorite(id) {
      if (favorites.includes(id)) favorites = favorites.filter(f => f !== id);
      else favorites.push(id);
      localStorage.setItem("binto_favs", JSON.stringify(favorites));
      renderListings();
    }

    function zoomImage(url) {
      document.getElementById("zoomedImg").src = url;
      openModal("zoomModal");
    }

    function shareListing(title, price, unit, zone, woreda) {
      const appLink = "https://t.me";
      const text = `📢 ቢንቶ ትግራይ ገበያ\n\n📌 ${title}\n💰 ዋጋ፦ ${price} ብር (${unit})\n📍 ቦታ፦ ${zone}፣ ${woreda}\n\n👉 ዝርዝሩን ለማየት፦ ${appLink}`;
      if (tg) {
        tg.openTelegramLink(`https://t.me{encodeURIComponent(appLink)}&text=${encodeURIComponent(text)}`);
      } else {
        navigator.clipboard.writeText(text);
        alert("📋 መረጃው ኮፒ ተደርጓል! ለጓደኛዎ ያጋሩት።");
      }
    }

    async function reportListing(id) {
      const reason = prompt("🚩 በዚህ ማስታወቂያ ላይ ያለዎትን ቅሬታ በአጭሩ ይጻፉ፦");
      if (!reason || !reason.trim()) return;
      await db.collection("reports").add({ listingId: id, reason: reason.trim(), createdAt: Date.now() });
      alert("✅ ቅሬታዎ ለአስተዳዳሪዎች ተልኳል። እናመሰግናለን!");
    }

    async function markAsSold(id, currentStatus) {
      await db.collection("listings").doc(id).update({ sold: !currentStatus });
    }

    async function deleteListing(id) {
      if (confirm("እርግጠኛ ነዎት ይህን ማስታወቂያ መሰረዝ ይፈልጋሉ?")) {
        await db.collection("listings").doc(id).delete();
      }
    }

    async function triggerFreeBoost(listingId) {
      if (isAdminLoggedIn || (currentTgUser && currentTgUser.id === ADMIN_TG_ID)) {
        alert("ℹ️ ለአስተዳዳሪ (Admin) የቪዲዮ ማስታወቂያ (AdsGram) ተዘግቷል።");
        return;
      }

      const today = new Date().toISOString().slice(0, 10);
      const boostLog = JSON.parse(localStorage.getItem("binto_boost_log") || "{}");
      const countToday = boostLog[today] || 0;

      if (countToday >= 2) {
        alert("⚠️ በቀን እስከ 2 ጊዜ ብቻ Free Boost ማድረግ ይችላሉ። ነገ እንደገና ይሞክሩ!");
        return;
      }

      if (!AdController) {
        alert("⚠️ የቪዲዮ ማስታወቂያው የሚሰራው በቴሌግራም መተግበሪያ (@BintoTigrayBot) ውስጥ ብቻ ነው።");
        return;
      }

      try {
        await AdController.show();
        boostLog[today] = countToday + 1;
        localStorage.setItem("binto_boost_log", JSON.stringify(boostLog));

        const boostDuration = Date.now() + (6 * 60 * 60 * 1000);
        await db.collection("listings").doc(listingId).update({ boostUntil: boostDuration });
        alert("🎉 እንኳን ደስ ያለዎት! ማስታወቂያዎ ለ6 ሰዓታት ከላይ እንዲታይ (Boost) ተደርጓል!");
      } catch (err) {
        alert("ℹ️ ቪዲዮው ሙሉ በሙሉ ስላልታየ Boost አልተደረገም።");
      }
    }

    // 7. RENDER CARDS
    function renderListings() {
      const container = document.getElementById("listingsContainer");
      const q = document.getElementById("searchInput").value.toLowerCase().trim();
      const sector = document.getElementById("filterSector").value;
      const zone = document.getElementById("filterZone").value;
      const woreda = document.getElementById("filterWoreda").value;
      const now = Date.now();

      let filtered = allListings.filter(item => {
        if (showOnlyFavorites && !favorites.includes(item.id)) return false;
        if (currentMarketFilter !== "ALL" && item.marketType !== currentMarketFilter) return false;
        if (sector && item.sector !== sector) return false;
        if (zone && item.zone !== zone) return false;
        if (woreda && item.woreda !== woreda) return false;
        if (q && !(item.title.toLowerCase().includes(q) || (item.desc && item.desc.toLowerCase().includes(q)))) return false;
        return true;
      });

      filtered.sort((a, b) => {
        const aBoost = (a.boostUntil || 0) > now ? 1 : 0;
        const bBoost = (b.boostUntil || 0) > now ? 1 : 0;
        if (aBoost !== bBoost) return bBoost - aBoost;
        return (b.createdAt || 0) - (a.createdAt || 0);
      });

      if (filtered.length === 0) {
        container.innerHTML = `<div class="card" style="text-align:center; padding:30px;">ምንም ማስታወቂያ አልተገኘም። የመጀመሪያውን ማስታወቂያ ይለጥፉ!</div>`;
        return;
      }

      container.innerHTML = filtered.map(item => {
        const isBoosted = (item.boostUntil || 0) > now;
        const isFav = favorites.includes(item.id);
        const isOwner = currentTgUser && item.tgUserId && currentTgUser.id === item.tgUserId;
        const marketBadge = item.marketType === "B2B"
          ? `<span class="badge badge-b2b">🏭 B2B (ጅምላ)</span>`
          : `<span class="badge badge-b2c">🛍 B2C (ችርቻሮ)</span>`;

        const imgHtml = item.imageUrl
          ? `<div class="card-img-wrap">
               <img class="card-img" src="${escapeHTML(item.imageUrl)}" loading="lazy" onclick="zoomImage('${escapeHTML(item.imageUrl)}')" />
               ${item.sold ? `<div class="sold-stamp">🔴 ተሸጧል / ተከራይቷል</div>` : ""}
             </div>`
          : (item.sold ? `<div style="color:#dc2626; font-weight:900; margin:6px 0;">🔴 ተሸጧል / ተከራይቷል</div>` : "");

        const callBtn = !item.hidePhone
          ? `<a class="btn-call" href="tel:${escapeHTML(item.phone)}">📞 ይደውሉ</a>`
          : `<span class="btn-call" style="background:#64748b;">🔒 ስልክ ተደብቋል</span>`;

        const tgLink = item.tgUsername
          ? `https://t.me{escapeHTML(item.tgUsername)}`
          : `https://t.me`;

        return `
          <div class="card ${isBoosted ? "boosted" : ""}">
            <div class="badges">
              ${isBoosted ? `<span class="badge badge-boost">⭐ ተመራጭ (Boosted)</span>` : ""}
              ${marketBadge}
              <span class="badge badge-role">${escapeHTML(item.role)}</span>
            </div>

            <div class="card-title">${escapeHTML(item.title)}</div>
            <div class="card-price">${Number(item.price).toLocaleString()} ብር (${escapeHTML(item.unit)})</div>
            <div class="card-meta">📍 ${escapeHTML(item.zone)} — ${escapeHTML(item.woreda)}</div>

            ${imgHtml}
            ${item.desc ? `<p style="margin-bottom:10px; font-size:16px;">${escapeHTML(item.desc)}</p>` : ""}

            ${!item.sold ? `
              <button class="btn-boost" onclick="triggerFreeBoost('${item.id}')">
                🎬 ቪዲዮ ማስታወቂያ አይተው ከላይ ያሳዩ (Free Boost)
              </button>` : ""}

            <div class="contact-row">
              ${callBtn}
              <a class="btn-tg" href="${tgLink}" target="_blank">💬 ቴሌግራም</a>
            </div>

            <div class="utility-row">
              <button class="btn-util" onclick="toggleFavorite('${item.id}')">${isFav ? "❤️ ተወዷል" : "🤍 ውደድ"}</button>
              <button class="btn-util" onclick="shareListing('${escapeHTML(item.title)}', '${item.price}', '${escapeHTML(item.unit)}', '${escapeHTML(item.zone)}', '${escapeHTML(item.woreda)}')">📤 አጋራ</button>
              <button class="btn-util" onclick="reportListing('${item.id}')">🚩 ቅሬታ</button>
            </div>

            ${(isOwner || isAdminLoggedIn) ? `
              <div class="contact-row" style="margin-top:8px;">
                <button class="btn-util" style="background:#fef3c7;" onclick="markAsSold('${item.id}', ${item.sold})">
                  ${item.sold ? "✅ እንደገና ክፈት" : "🔴 ተሸጧል/ተከራይቷል በል"}
                </button>
                ${isAdminLoggedIn ? `<button class="btn-util" style="background:#fee2e2; color:#991b1b;" onclick="deleteListing('${item.id}')">🗑 አጥፋ</button>` : ""}
              </div>` : ""}
          </div>
        `;
      }).join("");
    }

    // 8. HIDDEN ADMIN TRIGGER & FIREBASE AUTH
    let tapCount = 0;
    let tapTimer = null;
    function handleSecretAdminTap() {
      tapCount++;
      clearTimeout(tapTimer);
      tapTimer = setTimeout(() => { tapCount = 0; }, 1500);
      if (tapCount >= 5) {
        tapCount = 0;
        openModal("adminModal");
      }
    }

    auth.onAuthStateChanged(user => {
      isAdminLoggedIn = !!user;
      document.getElementById("adminLoginBox").style.display = user ? "none" : "flex";
      document.getElementById("adminControlsBox").style.display = user ? "flex" : "none";
      renderListings();
    });

    async function adminLogin() {
      const email = document.getElementById("adminEmail").value.trim();
      const pass = document.getElementById("adminPass").value;
      try {
        await auth.signInWithEmailAndPassword(email, pass);
      } catch (e) {
        alert("❌ መግባት አልተቻለም፦ " + e.message);
      }
    }

    async function adminLogout() {
      await auth.signOut();
      closeModal("adminModal");
    }

    async function addNewZone() {
      const zName = document.getElementById("newZoneName").value.trim();
      if (!zName) return;
      if (!tigrayLocations[zName]) tigrayLocations[zName] = [];
      await db.collection("settings").doc("locations").set({ zones: tigrayLocations }, { merge: true });
      document.getElementById("newZoneName").value = "";
      populateAllZones();
      alert("✅ አዲስ ዞን ተጨምሯል!");
    }

    async function addNewWoreda() {
      const zName = document.getElementById("adminZoneSelect").value;
      const wName = document.getElementById("newWoredaName").value.trim();
      if (!zName || !wName) return;
      if (!tigrayLocations[zName].includes(wName)) tigrayLocations[zName].push(wName);
      await db.collection("settings").doc("locations").set({ zones: tigrayLocations }, { merge: true });
      document.getElementById("newWoredaName").value = "";
      populateAllZones();
      alert("✅ አዲስ ወረዳ ተጨምሯል!");
    }

    // 9. INITIALIZE APP
    updateDynamicRoles();
    loadCustomLocations();

    db.collection("listings").onSnapshot(snapshot => {
      allListings = snapshot.docs.map(doc => ({ id: doc.id, ...doc.data() }));
      renderListings();
    }, err => {
      document.getElementById("listingsContainer").innerHTML = `<div class="card">⚠️ ዳታቤዝ መጫን አልተቻለም፦ ${escapeHTML(err.message)}</div>`;
    });
  </script>
</body>
</html>

