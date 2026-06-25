<%@ Page Title="" Language="C#" MasterPageFile="~/user.master" AutoEventWireup="true" CodeFile="RoomVisualizer.aspx.cs" Inherits="RoomVisualizer" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Sora:wght@400;600;700&display=swap" rel="stylesheet" />
<style>
    body { font-family: 'Sora', sans-serif; }
    .card { border-radius: 16px; }
    #roomCanvas {
        border: 2px solid #334155;
        border-radius: 10px;
        cursor: crosshair;
        max-width: 100%;
        display: block;
        margin: 0 auto;
    }
    .step-badge {
        background: linear-gradient(90deg, #6366f1, #8b5cf6);
        color: #fff; border-radius: 20px;
        padding: 4px 14px; font-size: 0.8rem;
        font-weight: 700; margin-bottom: 8px;
        display: inline-block;
    }
    .step-card {
        background: #f8fafc;
        border: 1px solid #e2e8f0;
        border-radius: 12px;
        padding: 16px; margin-bottom: 16px;
    }
    .btn-visualize {
        background: linear-gradient(90deg, #6366f1, #8b5cf6);
        color: #fff; border: none; border-radius: 8px;
        font-weight: 600; padding: 10px 28px;
        font-size: 1rem; cursor: pointer;
        transition: opacity 0.2s;
    }
    .btn-visualize:hover { opacity: 0.85; }
    .btn-visualize:disabled { opacity: 0.5; cursor: not-allowed; }
    #resultSection {
        display: none;
        background: linear-gradient(135deg, #f0fdf4, #ecfeff);
        border: 1.5px solid #6ee7b7;
        border-radius: 14px; padding: 20px; margin-top: 16px;
    }
    #resultSection h5 { color: #059669; font-weight: 700; }
    #resultImg {
        max-width: 100%; border-radius: 10px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.15);
    }
    #loader {
        display: none; text-align: center;
        padding: 28px; color: #6366f1; font-weight: 600;
    }
    .spinner-dot {
        display: inline-block; width: 11px; height: 11px;
        border-radius: 50%; background: #6366f1; margin: 0 3px;
        animation: bounce 1.2s infinite ease-in-out;
    }
    .spinner-dot:nth-child(2) { animation-delay: 0.2s; }
    .spinner-dot:nth-child(3) { animation-delay: 0.4s; }
    @keyframes bounce {
        0%, 80%, 100% { transform: scale(0.6); opacity: 0.5; }
        40%            { transform: scale(1.1); opacity: 1; }
    }
    .mask-info {
        background: #eff6ff; border: 1px solid #bfdbfe;
        border-radius: 8px; padding: 10px 14px;
        font-size: 0.85rem; color: #1e40af; margin-top: 8px;
    }
</style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="container mt-4 mb-5">
<div class="card p-4 shadow" style="width:100%;">

    <div class="text-center mb-4">
        <h4 class="fw-bold" style="color:#4f46e5;">&#127968; AI Room Tile Visualizer</h4>
        <p class="text-muted mb-0" style="font-size:0.9rem;">
            Upload your room photo, mark the floor area, upload a tile — AI will show how it looks!
        </p>
    </div>

    <!-- Step 1 -->
    <div class="step-card">
        <div class="step-badge">Step 1</div>
        <h6 class="fw-bold mb-2">Upload Your Room Photo</h6>
        <input type="file" id="roomFile" accept="image/*"
               class="form-control" style="max-width:320px;"
               onchange="loadRoomImage(this)" />
        <div id="roomPreviewBox" style="display:none;margin-top:10px;">
            <img id="roomPreview" src="" alt="Room Preview"
                 style="height:60px;border-radius:8px;border:2px solid #6366f1;" />
            <span style="font-size:0.8rem;color:#6366f1;margin-left:8px;font-weight:600;">
                ✓ Room photo loaded
            </span>
        </div>
    </div>

    <!-- Step 2 -->
    <div class="step-card">
        <div class="step-badge">Step 2</div>
        <h6 class="fw-bold mb-2">Paint Over the Floor / Wall Area</h6>
        <p style="font-size:0.85rem;color:#64748b;margin-bottom:8px;">
            Paint over the area where you want tiles applied (shown in blue)
        </p>
        <div class="d-flex gap-2 mb-2 flex-wrap align-items-center">
            <button type="button" class="btn btn-sm btn-primary"
                    onclick="setMaskTool('paint')" id="btnPaint">&#9679; Paint</button>
            <button type="button" class="btn btn-sm btn-outline-secondary"
                    onclick="setMaskTool('erase')" id="btnErase">&#9675; Erase</button>
            <button type="button" class="btn btn-sm btn-outline-danger"
                    onclick="clearMask()">Clear</button>
            <input type="range" id="maskSize" min="10" max="80" value="30"
                   style="width:80px;" oninput="updateMaskSize(this.value)" />
            <span id="maskSizeLabel" style="font-size:0.85rem;">30px</span>
        </div>
        <canvas id="roomCanvas" width="600" height="400"></canvas>
        <div class="mask-info mt-2">
            &#9432; Blue painted area = where tiles will be placed by AI
        </div>
    </div>

    <!-- Step 3 -->
    <div class="step-card">
        <div class="step-badge">Step 3</div>
        <h6 class="fw-bold mb-2">Upload Your Tile Design</h6>
        <p style="font-size:0.85rem;color:#64748b;margin-bottom:8px;">
            Upload any tile image from your device
        </p>
        <div class="d-flex flex-wrap gap-3 align-items-center">
            <input type="file" id="tileFile" accept="image/*"
                   class="form-control" style="max-width:320px;"
                   onchange="loadTilePreview(this)" />
            <div id="tilePreviewBox" style="display:none;">
                <img id="tilePreview" src="" alt="Tile Preview"
                     style="width:80px;height:80px;border-radius:8px;
                            border:3px solid #6366f1;object-fit:cover;" />
                <div style="font-size:0.75rem;color:#6366f1;font-weight:600;
                            text-align:center;margin-top:4px;">✓ Tile Selected</div>
            </div>
        </div>
    </div>

    <!-- Step 4 -->
    <div class="text-center mt-2 mb-3">
        <button type="button" class="btn-visualize"
                id="btnVisualize" onclick="visualize()">
            &#127775; Visualize with AI
        </button>
    </div>

    <!-- Loader -->
    <div id="loader">
        <span class="spinner-dot"></span>
        <span class="spinner-dot"></span>
        <span class="spinner-dot"></span>
        <div class="mt-2" style="font-size:0.9rem;">
            AI is placing tiles in your room... this may take 30-60 seconds
        </div>
    </div>

    <!-- Result -->
    <div id="resultSection">
        <h5>&#127775; Your Room with New Tiles!</h5>
        <div class="text-center">
            <img id="resultImg" src="" alt="Room with tiles" />
            <div class="mt-3">
                <a id="downloadResult" href="#" download="room_with_tiles.png"
                   class="btn btn-sm btn-outline-success">&#8681; Download Image</a>
            </div>
        </div>
    </div>

</div>
</div>

<script type="text/javascript">
var roomCanvas      = document.getElementById('roomCanvas');
var ctx             = roomCanvas.getContext('2d');
var maskCanvas      = document.createElement('canvas');
var mctx            = maskCanvas.getContext('2d');
var painting        = false;
var maskTool        = 'paint';
var maskBrush       = 30;
var roomImage       = null;
var tileImageBase64 = '';

maskCanvas.width  = roomCanvas.width;
maskCanvas.height = roomCanvas.height;

// ── Load Room Image ─────────────────────────────────────────
function loadRoomImage(input) {
    if (!input.files || !input.files[0]) return;
    var reader = new FileReader();
    reader.onload = function(e) {
        var img = new Image();
        img.onload = function() {
            roomImage = img;
            ctx.clearRect(0, 0, roomCanvas.width, roomCanvas.height);
            ctx.drawImage(img, 0, 0, roomCanvas.width, roomCanvas.height);
            mctx.clearRect(0, 0, maskCanvas.width, maskCanvas.height);
            document.getElementById('roomPreview').src          = e.target.result;
            document.getElementById('roomPreviewBox').style.display = 'block';
        };
        img.src = e.target.result;
    };
    reader.readAsDataURL(input.files[0]);
}

// ── Load Tile Preview ───────────────────────────────────────
function loadTilePreview(input) {
    if (!input.files || !input.files[0]) return;
    var reader = new FileReader();
    reader.onload = function(e) {
        tileImageBase64 = e.target.result.split(',')[1];
        document.getElementById('tilePreview').src          = e.target.result;
        document.getElementById('tilePreviewBox').style.display = 'block';
    };
    reader.readAsDataURL(input.files[0]);
}

// ── Mask Tools ──────────────────────────────────────────────
function setMaskTool(tool) {
    maskTool = tool;
    document.getElementById('btnPaint').className =
        tool === 'paint' ? 'btn btn-sm btn-primary' : 'btn btn-sm btn-outline-primary';
    document.getElementById('btnErase').className =
        tool === 'erase' ? 'btn btn-sm btn-secondary' : 'btn btn-sm btn-outline-secondary';
}

function updateMaskSize(val) {
    maskBrush = parseInt(val);
    document.getElementById('maskSizeLabel').textContent = val + 'px';
}

function clearMask() {
    mctx.clearRect(0, 0, maskCanvas.width, maskCanvas.height);
    redraw();
}

function redraw() {
    ctx.clearRect(0, 0, roomCanvas.width, roomCanvas.height);
    if (roomImage)
        ctx.drawImage(roomImage, 0, 0, roomCanvas.width, roomCanvas.height);
    ctx.save();
    ctx.globalAlpha = 0.45;
    ctx.drawImage(maskCanvas, 0, 0);
    ctx.restore();
}

// ── Mouse Events ────────────────────────────────────────────
roomCanvas.onmousedown  = function(e) { painting = true;  applyMaskAt(e); };
roomCanvas.onmouseup    = function()  { painting = false; };
roomCanvas.onmouseleave = function()  { painting = false; };
roomCanvas.onmousemove  = function(e) { if (painting) applyMaskAt(e); };

// ── Touch Events ────────────────────────────────────────────
roomCanvas.addEventListener('touchstart', function(e) {
    e.preventDefault(); painting = true; applyMaskTouch(e);
}, {passive:false});
roomCanvas.addEventListener('touchmove', function(e) {
    e.preventDefault(); if (painting) applyMaskTouch(e);
}, {passive:false});
roomCanvas.addEventListener('touchend', function() { painting = false; });

function applyMaskAt(e) {
    var rect = roomCanvas.getBoundingClientRect();
    var x = (e.clientX - rect.left) * (roomCanvas.width  / rect.width);
    var y = (e.clientY - rect.top)  * (roomCanvas.height / rect.height);
    drawMask(x, y);
}
function applyMaskTouch(e) {
    var rect = roomCanvas.getBoundingClientRect();
    var x = (e.touches[0].clientX - rect.left) * (roomCanvas.width  / rect.width);
    var y = (e.touches[0].clientY - rect.top)  * (roomCanvas.height / rect.height);
    drawMask(x, y);
}
function drawMask(x, y) {
    if (maskTool === 'erase') {
        mctx.globalCompositeOperation = 'destination-out';
        mctx.beginPath();
        mctx.arc(x, y, maskBrush, 0, Math.PI * 2);
        mctx.fillStyle = 'rgba(0,0,0,1)';
        mctx.fill();
        mctx.globalCompositeOperation = 'source-over';
    } else {
        mctx.beginPath();
        mctx.arc(x, y, maskBrush, 0, Math.PI * 2);
        mctx.fillStyle = 'rgba(99,102,241,0.85)';
        mctx.fill();
    }
    redraw();
}

// ── Visualize ───────────────────────────────────────────────
function visualize() {
    if (!roomImage) {
        alert('Please upload a room photo first!'); return;
    }
    if (!tileImageBase64) {
        alert('Please upload a tile image first!'); return;
    }
    var maskData = mctx.getImageData(0, 0, maskCanvas.width, maskCanvas.height);
    var hasMask  = false;
    for (var i = 3; i < maskData.data.length; i += 4) {
        if (maskData.data[i] > 0) { hasMask = true; break; }
    }
    if (!hasMask) {
        alert('Please paint over the floor area first!'); return;
    }

    document.getElementById('loader').style.display        = 'block';
    document.getElementById('resultSection').style.display = 'none';
    document.getElementById('btnVisualize').disabled       = true;

    // Room base64
    var tc    = document.createElement('canvas');
    tc.width  = roomCanvas.width;
    tc.height = roomCanvas.height;
    tc.getContext('2d').drawImage(roomImage, 0, 0, tc.width, tc.height);
    var roomBase64 = tc.toDataURL('image/png').split(',')[1];

    // Mask base64 - black bg, white where painted
    var mc    = document.createElement('canvas');
    mc.width  = maskCanvas.width;
    mc.height = maskCanvas.height;
    var mcc   = mc.getContext('2d');
    mcc.fillStyle = '#000000';
    mcc.fillRect(0, 0, mc.width, mc.height);
    var md = mctx.getImageData(0, 0, maskCanvas.width, maskCanvas.height);
    for (var i = 3; i < md.data.length; i += 4) {
        if (md.data[i] > 10) {
            var px   = (i - 3) / 4;
            var px_x = px % maskCanvas.width;
            var px_y = Math.floor(px / maskCanvas.width);
            mcc.fillStyle = '#ffffff';
            mcc.fillRect(px_x, px_y, 1, 1);
        }
    }
    var maskBase64 = mc.toDataURL('image/png').split(',')[1];

    fetch('RoomVisualize.ashx', {
        method:  'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
            roomImage: roomBase64,
            maskImage: maskBase64,
            tileImage: tileImageBase64,
            username:  '<%= Session["Username"] %>'
        })
    })
    .then(function(r) { return r.json(); })
    .then(function(data) {
        document.getElementById('loader').style.display  = 'none';
        document.getElementById('btnVisualize').disabled = false;
        if (data.error) { alert('Error: ' + data.error); return; }
        var imgSrc = 'data:image/png;base64,' + data.imageBase64;
        document.getElementById('resultImg').src       = imgSrc;
        document.getElementById('downloadResult').href = imgSrc;
        document.getElementById('resultSection').style.display = 'block';
        document.getElementById('resultSection').scrollIntoView({behavior:'smooth'});
    })
    .catch(function(err) {
        document.getElementById('loader').style.display  = 'none';
        document.getElementById('btnVisualize').disabled = false;
        alert('Error: ' + err.message);
    });
}
</script>
</asp:Content>