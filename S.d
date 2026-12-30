<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Smart Agriculture | Dashboard</title>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>
*{margin:0;padding:0;box-sizing:border-box}
body{
 font-family:Arial,sans-serif;
 background:#f3f7f3;
 color:#26352b;
}
.layout{display:flex;min-height:100vh}
.sidebar{
 width:245px;
 background:#123d29;
 color:white;
 padding:25px 15px;
 position:fixed;
 height:100vh;
}
.logo{font-size:21px;font-weight:bold;margin:5px 10px 35px}
.logo span{color:#8be0a6}
.menu button{
 display:block;width:100%;text-align:left;
 padding:14px;margin:7px 0;
 border:0;border-radius:9px;
 background:transparent;color:#d9eadf;
 font-size:15px;cursor:pointer;
}
.menu button:hover,.menu button.active{
 background:#267348;color:white;
}
.main{margin-left:245px;width:calc(100% - 245px)}
.topbar{
 background:white;padding:20px 30px;
 display:flex;justify-content:space-between;
 align-items:center;gap:15px;flex-wrap:wrap;
 box-shadow:0 2px 10px #00000008;
}
.topbar h2{font-size:22px}
.online{color:#198754;font-weight:bold;font-size:14px}
.content{padding:28px}
.welcome{
 background:linear-gradient(120deg,#155b37,#31965a);
 padding:28px;border-radius:16px;color:white;
 margin-bottom:25px;
}
.welcome h1{font-size:27px;margin-bottom:9px}
.welcome p{color:#e0f4e6}
.cards{
 display:grid;
 grid-template-columns:repeat(4,minmax(150px,1fr));
 gap:17px;margin-bottom:23px;
}
.card{
 background:white;padding:21px;
 border-radius:14px;
 box-shadow:0 4px 15px #183e2610;
 border:1px solid #e9f0e9;
}
.card .icon{font-size:25px}
.card h3{font-size:14px;color:#718078;margin:12px 0}
.value{font-size:27px;font-weight:bold;color:#174b30}
.small{font-size:12px;color:#8b9990;margin-top:8px}
.grid{
 display:grid;grid-template-columns:2fr 1fr;
 gap:18px;
}
.panel{
 background:white;padding:22px;
 border-radius:14px;
 box-shadow:0 4px 15px #183e2610;
 margin-bottom:20px;
}
.panel h3{margin-bottom:18px;color:#194b30}
.status{
 padding:13px;border-radius:9px;
 background:#e9f8ed;margin:10px 0;
 color:#176b38;
}
.btn{
 background:#176b38;color:white;
 border:0;padding:11px 17px;
 border-radius:8px;cursor:pointer;
 margin:5px 4px 5px 0;
}
.btn:hover{background:#104c2b}
.btn.red{background:#c0392b}
input,select{
 width:100%;padding:12px;margin:8px 0 14px;
 border:1px solid #d5e0d7;border-radius:8px;
}
.section{display:none}
.section.active{display:block}
table{width:100%;border-collapse:collapse}
td,th{padding:12px;text-align:left;border-bottom:1px solid #edf1ed}
th{color:#63806d}
footer{text-align:center;color:#87948b;padding:20px}
@media(max-width:950px){
 .cards{grid-template-columns:repeat(2,1fr)}
 .grid{grid-template-columns:1fr}
}
@media(max-width:650px){
 .sidebar{width:68px;padding:15px 7px}
 .logo{font-size:0;text-align:center}
 .logo span{font-size:23px}
 .menu button{font-size:0;text-align:center;padding:14px 2px}
 .main{margin-left:68px;width:calc(100% - 68px)}
 .topbar{padding:15px}
 .content{padding:13px}
 .cards{grid-template-columns:1fr 1fr;gap:9px}
 .card{padding:13px}
 .value{font-size:21px}
 .welcome{padding:19px}
 .welcome h1{font-size:21px}
}
</style>
</head>

<body>
<div class="layout">

<aside class="sidebar">
 <div class="logo">🌱 SMART <span>FARM</span></div>
 <div class="menu">
  <button class="active" onclick="openPage('home',this)">🏠 Dashboard</button>
  <button onclick="openPage('sensors',this)">📡 Live Sensors</button>
  <button onclick="openPage('crop',this)">🌾 Crop Advice</button>
  <button onclick="openPage('disease',this)">🍃 Plant Image</button>
  <button onclick="openPage('irrigation',this)">💧 Irrigation</button>
  <button onclick="openPage('reports',this)">📊 Reports</button>
 </div>
</aside>

<main class="main">
 <div class="topbar">
  <h2>Farm Monitoring Dashboard</h2>
  <div class="online">● SYSTEM DASHBOARD</div>
 </div>

 <div class="content">

 <section id="home" class="section active">
  <div class="welcome">
   <h1>Welcome to Smart Agriculture 🌱</h1>
   <p>Monitor your farm, sensors and irrigation system in one place.</p>
  </div>

  <div class="cards">
   <div class="card">
    <div class="icon">🌡️</div>
    <h3>Temperature</h3>
    <div class="value" id="temp">-- °C</div>
    <div class="small">DHT11 Sensor</div>
   </div>
   <div class="card">
    <div class="icon">💧</div>
    <h3>Air Humidity</h3>
    <div class="value" id="humidity">-- %</div>
    <div class="small">DHT11 Sensor</div>
   </div>
   <div class="card">
    <div class="icon">🌱</div>
    <h3>Soil Moisture</h3>
    <div class="value" id="soil">--</div>
    <div class="small">Soil Sensor Reading</div>
   </div>
   <div class="card">
    <div class="icon">🚰</div>
    <h3>Pump Status</h3>
    <div class="value" id="pump">OFF</div>
    <div class="small">Demo Status</div>
   </div>
  </div>

  <div class="grid">
   <div class="panel">
    <h3>📈 Sensor Analytics</h3>
    <canvas id="chart"></canvas>
   </div>
   <div class="panel">
    <h3>🔔 Farm Alerts</h3>
    <div class="status" id="alert">Waiting for sensor data...</div>
    <div class="status">Dashboard is ready</div>
    <div class="status">Check sensor connections</div>
   </div>
  </div>
 </section>

 <section id="sensors" class="section">
  <div class="panel">
   <h2>📡 Live Sensor Monitoring</h2>
   <br>
   <table>
    <tr><th>Sensor</th><th>Reading</th></tr>
    <tr><td>Temperature</td><td id="temp2">--</td></tr>
    <tr><td>Humidity</td><td id="humidity2">--</td></tr>
    <tr><td>Soil Moisture</td><td id="soil2">--</td></tr>
   </table>
   <br>
   <button class="btn" onclick="getData()">Refresh Sensors</button>
   <p id="lastUpdate">Last update: --</p>
  </div>
 </section>

 <section id="crop" class="section">
  <div class="panel">
   <h2>🌾 Crop Recommendation</h2>
   <label>Soil Type</label>
   <select id="soilType">
    <option>Black Soil</option>
    <option>Red Soil</option>
    <option>Alluvial Soil</option>
    <option>Clay Soil</option>
   </select>
   <label>Season</label>
   <select id="season">
    <option>Kharif</option>
    <option>Rabi</option>
    <option>Summer</option>
   </select>
   <button class="btn" onclick="cropAdvice()">Get Recommendation</button>
   <div class="status" id="cropResult">Recommendation will appear here.</div>
   <p class="small">This is sample rule-based advice, not a trained AI model.</p>
  </div>
 </section>

 <section id="disease" class="section">
  <div class="panel">
   <h2>🍃 Plant Image Preview</h2>
   <p>Upload a plant image to preview it.</p>
   <input type="file" id="plantFile" accept="image/*" onchange="previewPlant()">
   <img id="plantPreview" style="max-width:100%;width:300px;display:none;border-radius:10px">
   <div class="status" id="diseaseResult">A trained AI model is needed for disease detection.</div>
  </div>
 </section>

 <section id="irrigation" class="section">
  <div class="panel">
   <h2>💧 Irrigation Monitoring</h2>
   <div class="status">Pump Status: <b id="pump2Status">OFF</b></div>
   <button class="btn" onclick="demoPump(true)">Demo Pump ON</button>
   <button class="btn red" onclick="demoPump(false)">Demo Pump OFF</button>
   <p class="small">Demo controls only. They do not operate a real water pump.</p>
  </div>
 </section>

 <section id="reports" class="section">
  <div class="panel">
   <h2>📊 Farm Reports</h2>
   <p>Download sensor readings collected in this browser session.</p>
   <br>
   <button class="btn" onclick="downloadReport()">Download CSV Report</button>
   <p id="reportCount" class="small">0 readings collected</p>
  </div>
 </section>

 </div>
 <footer>Smart Agriculture Monitoring System | ESP32 Project</footer>
</main>
</div>

<script>
let historyData=[];

function openPage(id,button){
 document.querySelectorAll('.section').forEach(s=>s.classList.remove('active'));
 document.getElementById(id).classList.add('active');
 document.querySelectorAll('.menu button').forEach(b=>b.classList.remove('active'));
 button.classList.add('active');
}

const ctx=document.getElementById('chart');
const chart=new Chart(ctx,{
 type:'line',
 data:{
  labels:[],
  datasets:[
   {label:'Temperature °C',data:[],borderWidth:2,tension:.3},
   {label:'Humidity %',data:[],borderWidth:2,tension:.3}
  ]
 },
 options:{responsive:true,maintainAspectRatio:true}
});

async function getData(){
 try{
  const response=await fetch('/sensor');
  if(!response.ok) throw new Error('Backend not connected');
  const d=await response.json();
  updateValues(d.temperature,d.humidity,d.soil_moisture);
 }catch(e){
  document.getElementById('alert').innerText='Python Backend not connected.';
 }
}

function updateValues(t,h,s){
 document.getElementById('temp').innerText=t+' °C';
 document.getElementById('humidity').innerText=h+' %';
 document.getElementById('soil').innerText=s;
 document.getElementById('temp2').innerText=t+' °C';
 document.getElementById('humidity2').innerText=h+' %';
 document.getElementById('soil2').innerText=s;
 document.getElementById('lastUpdate').innerText='Last update: '+new Date().toLocaleTimeString();

 document.getElementById('alert').innerText=
 Number(s)<30?'Soil reading is low. Check irrigation.':'Sensor data received.';

 chart.data.labels.push(new Date().toLocaleTimeString());
 chart.data.datasets[0].data.push(t);
 chart.data.datasets[1].data.push(h);

 if(chart.data.labels.length>12){
  chart.data.labels.shift();
  chart.data.datasets.forEach(x=>x.data.shift());
 }
 chart.update();

 historyData.push([new Date().toLocaleString(),t,h,s]);
 document.getElementById('reportCount').innerText=historyData.length+' readings collected';
}

function cropAdvice(){
 let season=document.getElementById('season').value;
 let soil=document.getElementById('soilType').value;
 let advice=season==='Kharif'?'Rice, maize or soybean may be considered.':
 season==='Rabi'?'Wheat, gram or mustard may be considered.':
 'Suitable summer vegetables may be considered.';
 document.getElementById('cropResult').innerText=
 advice+' Selected soil: '+soil+'. Consult local agricultural guidance.';
}

function previewPlant(){
 let file=document.getElementById('plantFile').files[0];
 if(!file)return;
 let img=document.getElementById('plantPreview');
 img.src=URL.createObjectURL(file);
 img.style.display='block';
 document.getElementById('diseaseResult').innerText=
 'Image preview loaded. AI diagnosis is not connected.';
}

function demoPump(on){
 let value=on?'ON':'OFF';
 document.getElementById('pump').innerText=value;
 document.getElementById('pump2Status').innerText=value;
}

function downloadReport(){
 if(!historyData.length){
  alert('No sensor data available. Connect the backend first.');
  return;
 }
 let csv='Time,Temperature,Humidity,Soil Moisture\n';
 historyData.forEach(r=>csv+=r.join(',')+'\n');
 let blob=new Blob([csv],{type:'text/csv'});
 let url=URL.createObjectURL(blob);
 let a=document.createElement('a');
 a.href=url;a.download='Farm_Report.csv';a.click();
 URL.revokeObjectURL(url);
}

getData();
setInterval(getData,5000);
</script>
</body>
</html>
