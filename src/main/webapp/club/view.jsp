<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Squad & Tactics - ${club.name}</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <style>
        .pitch-bg {
            background-color: #2d8a4e;
            background-image:
                repeating-linear-gradient(0deg, transparent, transparent 48px, rgba(255,255,255,0.07) 48px, rgba(255,255,255,0.07) 50px),
                repeating-linear-gradient(90deg, transparent, transparent 48px, rgba(255,255,255,0.07) 48px, rgba(255,255,255,0.07) 50px);
            position: relative;
            border: 3px solid white;
            border-radius: 8px;
            overflow: hidden;
            aspect-ratio: 2/3;
        }
        .pitch-line { position: absolute; border: 2px solid rgba(255,255,255,0.5); }
        .center-circle { width:30%; height:20%; border-radius:50%; top:40%; left:35%; }
        .half-line { width:100%; height:0; top:50%; left:0; }
        .penalty-top { width:55%; height:18%; top:0; left:22.5%; border-top:none; }
        .penalty-bot { width:55%; height:18%; bottom:0; left:22.5%; border-bottom:none; }

        .slot-marker {
            position: absolute;
            transform: translate(-50%, -50%);
            z-index: 2;
            cursor: pointer;
            transition: all 0.2s;
        }
        .slot-ring {
            width: 58px; height: 58px;
            border-radius: 50%;
            border: 2px dashed rgba(255,255,255,0.4);
            display: flex; align-items: center; justify-content: center;
        }
        .slot-ring.has-player { border: 2px dashed transparent; }
        .slot-ring.drop-target {
            border: 2px dashed #facc15;
            background: rgba(250,204,21,0.15);
            animation: pulse-ring 1s infinite;
        }
        @keyframes pulse-ring { 0%,100%{box-shadow:0 0 0 0 rgba(250,204,21,0.4)} 50%{box-shadow:0 0 0 8px rgba(250,204,21,0)} }

        .player-pin {
            display: flex; flex-direction: column; align-items: center;
            cursor: pointer;
            user-select: none;
        }
        .player-pin.selected .avatar-wrap { box-shadow: 0 0 0 3px #6366f1, 0 0 0 6px rgba(99,102,241,0.35); border-radius: 50%; }
        .avatar-wrap { position: relative; }
        .avatar-wrap img { width:48px; height:48px; border-radius:50%; border:2px solid white; object-fit:cover; background:#fff; display:block; }
        .jersey-badge { position:absolute; bottom:-4px; right:-4px; background:#facc15; color:#000; font-size:9px; font-weight:700; padding:1px 4px; border-radius:999px; border:1px solid white; }
        .name-tag { background:rgba(0,0,0,0.65); color:white; font-size:10px; padding:1px 5px; border-radius:4px; margin-top:3px; white-space:nowrap; max-width:72px; overflow:hidden; text-overflow:ellipsis; text-align:center; }
        .pos-tag { font-size:9px; font-weight:700; padding:1px 4px; border-radius:3px; margin-top:2px; text-transform:uppercase; letter-spacing:0.05em; }

        /* Modal */
        .modal-overlay { display:none; position:fixed; inset:0; z-index:100; background:rgba(0,0,0,0.6); align-items:center; justify-content:center; }
        .modal-overlay.open { display:flex; }
        .modal-box { background:white; border-radius:16px; padding:24px; width:480px; max-width:95vw; box-shadow:0 25px 50px rgba(0,0,0,0.3); }

        /* Sub list */
        .sub-row { display:flex; align-items:center; justify-content:space-between; padding:10px 12px; cursor:pointer; border-bottom:1px solid #f0f0f0; transition:background 0.15s; }
        .sub-row:hover { background:#f5f3ff; }
        .sub-row.selected-sub { background:#ede9fe; border-left:3px solid #6366f1; }
    </style>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">

                    <!-- Header -->
                    <div class="flex flex-col md:flex-row items-center justify-between mb-6">
                        <div>
                            <h1 class="text-3xl font-bold text-gray-900">${club.name} — Squad & Tactics</h1>
                            <p class="text-gray-500">${club.stadium}, ${club.city}</p>
                        </div>
                        <div class="mt-4 md:mt-0 flex items-center space-x-4">
                            <div class="text-center bg-indigo-100 px-4 py-2 rounded-lg">
                                <span class="block text-2xl font-bold text-indigo-800">${avgRating}</span>
                                <span class="text-xs text-indigo-600 uppercase font-semibold tracking-wider">Team Rating</span>
                            </div>
                            <form action="club" method="get" class="flex items-center space-x-2">
                                <input type="hidden" name="action" value="updateFormation">
                                <input type="hidden" name="id" value="${club.id}">
                                <select name="formation" onchange="this.form.submit()" class="bg-white border border-gray-300 text-gray-900 text-sm rounded-lg p-2.5">
                                    <option value="4-3-3" <c:if test="${club.formation == '4-3-3'}">selected</c:if>>4-3-3</option>
                                    <option value="4-4-2" <c:if test="${club.formation == '4-4-2'}">selected</c:if>>4-4-2</option>
                                    <option value="3-5-2" <c:if test="${club.formation == '3-5-2'}">selected</c:if>>3-5-2</option>
                                    <option value="5-3-2" <c:if test="${club.formation == '5-3-2'}">selected</c:if>>5-3-2</option>
                                </select>
                            </form>
                        </div>
                    </div>

                    <!-- Instruction banner -->
                    <div id="instructionBanner" class="mb-4 bg-indigo-50 border border-indigo-200 rounded-lg px-4 py-2 text-sm text-indigo-700 flex items-center justify-between">
                        <span>🟣 <b>Click any player</b> on the pitch or bench to select them, then <b>click another player</b> to swap positions and compare.</span>
                        <span id="selectionStatus" class="font-semibold text-indigo-800"></span>
                    </div>

                    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6">

                        <!-- ===== PITCH ===== -->
                        <div class="lg:col-span-5 bg-white p-4 shadow rounded-lg">
                            <h3 class="text-lg font-semibold mb-3 text-center">Starting XI (${starters.size()}/11)</h3>
                            <div class="pitch-bg mx-auto" id="pitch" style="max-width:320px;">
                                <div class="pitch-line center-circle"></div>
                                <div class="pitch-line half-line"></div>
                                <div class="pitch-line penalty-top"></div>
                                <div class="pitch-line penalty-bot"></div>

                                <!-- Player slots rendered by JS -->
                            </div>
                            <p class="text-center text-xs text-gray-400 mt-2">Click a player → then click another to swap</p>
                        </div>

                        <!-- ===== SQUAD LISTS ===== -->
                        <div class="lg:col-span-7 space-y-5">

                            <!-- Starting XI list -->
                            <div class="bg-white shadow rounded-lg overflow-hidden border-t-4 border-indigo-500">
                                <div class="px-4 py-3 bg-gray-50 border-b flex justify-between items-center">
                                    <h3 class="font-bold text-gray-700 uppercase tracking-wider text-sm">Starting 11</h3>
                                    <span class="text-xs font-medium text-indigo-600">${starters.size()} Players</span>
                                </div>
                                <ul class="divide-y divide-gray-100">
                                    <c:forEach var="p" items="${starters}">
                                        <li class="p-3 flex items-center justify-between hover:bg-gray-50">
                                            <div class="flex items-center space-x-3">
                                                <span class="w-6 text-sm font-bold text-gray-400">${p.jerseyNumber}</span>
                                                <div>
                                                    <p class="text-sm font-semibold text-gray-900">${p.name}</p>
                                                    <p class="text-xs text-gray-500">${p.position} · OVR ${p.rating}</p>
                                                </div>
                                            </div>
                                            <a href="club?action=toggleStarter&playerId=${p.id}&isStarter=false" class="text-xs text-red-500 hover:underline">Bench</a>
                                        </li>
                                    </c:forEach>
                                    <c:if test="${empty starters}">
                                        <li class="p-4 text-center text-gray-400 text-sm italic">No starters selected.</li>
                                    </c:if>
                                </ul>
                            </div>

                            <!-- Substitutes -->
                            <div class="bg-white shadow rounded-lg overflow-hidden border-t-4 border-gray-400">
                                <div class="px-4 py-3 bg-gray-50 border-b flex justify-between items-center">
                                    <h3 class="font-bold text-gray-700 uppercase tracking-wider text-sm">Substitutes & Reserves</h3>
                                    <span class="text-xs font-medium text-gray-500">${subs.size()} Players</span>
                                </div>
                                <ul id="subsList" class="divide-y divide-gray-100 max-h-80 overflow-y-auto">
                                    <c:forEach var="p" items="${subs}">
                                        <li class="sub-row" id="sub-${p.id}" onclick="handleSubClick(${p.id}, '${p.name}')">
                                            <div class="flex items-center space-x-3 pointer-events-none">
                                                <img src="<c:url value='/${p.photoUrl}'/>" class="w-9 h-9 rounded-full border border-gray-300 object-cover bg-white" onerror="this.src='https://ui-avatars.com/api/?name=${p.name}&size=36'">
                                                <div>
                                                    <p class="text-sm font-semibold text-gray-900">${p.name}</p>
                                                    <p class="text-xs text-gray-500">${p.position} · OVR ${p.rating} · PAC ${p.pac} SHO ${p.sho}</p>
                                                </div>
                                            </div>
                                            <c:if test="${starters.size() < 11}">
                                                <a href="club?action=toggleStarter&playerId=${p.id}&isStarter=true" class="text-xs text-indigo-600 hover:underline pointer-events-auto" onclick="event.stopPropagation()">Promote</a>
                                            </c:if>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </div>
                        </div>
                    </div><!-- /grid -->
                </div>
            </main>
        </div>
    </div>

    <!-- ===== COMPARE MODAL ===== -->
    <div class="modal-overlay" id="compareModal">
        <div class="modal-box">
            <div class="flex items-center justify-between mb-4">
                <h2 class="text-xl font-bold text-gray-900">Player Comparison</h2>
                <button onclick="closeModal()" class="text-gray-400 hover:text-gray-600 text-2xl leading-none">&times;</button>
            </div>
            <div class="flex justify-center gap-6 mb-3 text-sm font-semibold">
                <span id="p1Label" class="flex items-center gap-1"><span class="w-3 h-3 rounded-full bg-rose-500 inline-block"></span><span></span></span>
                <span id="p2Label" class="flex items-center gap-1"><span class="w-3 h-3 rounded-full bg-blue-500 inline-block"></span><span></span></span>
            </div>
            <div style="height:240px; position:relative;">
                <canvas id="radarChart"></canvas>
            </div>
            <div id="suggestionBox" class="mt-4 bg-indigo-50 border border-indigo-200 rounded-lg p-3 text-sm text-indigo-800"></div>
            <div class="mt-5 flex justify-end gap-3">
                <button onclick="closeModal()" class="px-4 py-2 rounded-lg border border-gray-300 text-gray-700 text-sm hover:bg-gray-50">Cancel</button>
                <button id="confirmBtn" onclick="confirmSwap()" class="px-4 py-2 rounded-lg bg-indigo-600 text-white text-sm font-semibold hover:bg-indigo-700">⇄ Confirm Swap</button>
            </div>
        </div>
    </div>

    <script>
    // =================== DATA FROM SERVER ===================
    const formation = '${club.formation}';

    // Starters array from JSP — index = slot index, value = player data
    const startersData = [
        <c:forEach var="p" items="${starters}" varStatus="loop">
        { id: ${p.id}, name: '${p.name}', jersey: ${p.jerseyNumber}, photo: '${p.photoUrl}', position: '${p.position}',
          pac: ${p.pac}, sho: ${p.sho}, pas: ${p.pas}, dri: ${p.dri}, def: ${p.def}, phy: ${p.phy}, rating: ${p.rating} }${!loop.last ? ',' : ''}
        </c:forEach>
    ];

    const subsData = [
        <c:forEach var="p" items="${subs}" varStatus="loop">
        { id: ${p.id}, name: '${p.name}', jersey: ${p.jerseyNumber}, photo: '${p.photoUrl}', position: '${p.position}',
          pac: ${p.pac}, sho: ${p.sho}, pas: ${p.pas}, dri: ${p.dri}, def: ${p.def}, phy: ${p.phy}, rating: ${p.rating} }${!loop.last ? ',' : ''}
        </c:forEach>
    ];

    // =================== FORMATION DATA ===================
    const formationCoords = {
        '4-3-3': [{x:50,y:90},{x:20,y:72},{x:38,y:76},{x:62,y:76},{x:80,y:72},{x:28,y:48},{x:50,y:55},{x:72,y:48},{x:18,y:20},{x:50,y:14},{x:82,y:20}],
        '4-4-2': [{x:50,y:90},{x:20,y:72},{x:38,y:76},{x:62,y:76},{x:80,y:72},{x:14,y:48},{x:38,y:48},{x:62,y:48},{x:86,y:48},{x:38,y:18},{x:62,y:18}],
        '3-5-2': [{x:50,y:90},{x:28,y:76},{x:50,y:80},{x:72,y:76},{x:14,y:50},{x:34,y:50},{x:50,y:56},{x:66,y:50},{x:86,y:50},{x:38,y:18},{x:62,y:18}],
        '5-3-2': [{x:50,y:90},{x:12,y:72},{x:30,y:76},{x:50,y:80},{x:70,y:76},{x:88,y:72},{x:30,y:46},{x:50,y:52},{x:70,y:46},{x:38,y:18},{x:62,y:18}]
    };
    const formationLabels = {
        '4-3-3': ['GK','LB','CB','CB','RB','CM','CDM','CM','LW','ST','RW'],
        '4-4-2': ['GK','LB','CB','CB','RB','LM','CM','CM','RM','ST','ST'],
        '3-5-2': ['GK','LCB','CB','RCB','LM','CDM','CM','CDM','RM','ST','ST'],
        '5-3-2': ['GK','LWB','LCB','CB','RCB','RWB','CM','CDM','CM','ST','ST']
    };
    const posColors = { 'GK':'#f59e0b','LB':'#3b82f6','CB':'#3b82f6','RB':'#3b82f6','LCB':'#3b82f6','RCB':'#3b82f6','LWB':'#3b82f6','RWB':'#3b82f6','LM':'#10b981','CM':'#10b981','CDM':'#10b981','CAM':'#10b981','RM':'#10b981','LW':'#f43f5e','RW':'#f43f5e','ST':'#f43f5e','CF':'#f43f5e' };

    const coords = formationCoords[formation] || formationCoords['4-3-3'];
    const labels = formationLabels[formation] || formationLabels['4-3-3'];

    // =================== RENDER PITCH ===================
    const pitch = document.getElementById('pitch');

    function renderPitch() {
        // Remove old slot markers
        document.querySelectorAll('.slot-marker').forEach(e => e.remove());

        startersData.forEach((player, idx) => {
            if (idx >= coords.length) return;
            const c = coords[idx];
            const label = labels[idx] || '?';
            const color = posColors[label] || '#6366f1';

            const slot = document.createElement('div');
            slot.className = 'slot-marker';
            slot.id = 'slot-' + idx;
            slot.dataset.slotIndex = idx;
            slot.dataset.playerId = player.id;
            slot.style.left = c.x + '%';
            slot.style.top = c.y + '%';

            slot.innerHTML = `
                <div class="slot-ring has-player" id="ring-` + idx + `">
                    <div class="player-pin" id="pin-` + player.id + `" onclick="handlePitchClick(` + idx + `, ` + player.id + `)">
                        <div class="avatar-wrap">
                            <img src="${pageContext.request.contextPath}/` + player.photo + `" onerror="this.src='https://ui-avatars.com/api/?name=` + encodeURIComponent(player.name) + `&size=48&background=e0e7ff&color=4338ca'" alt="` + player.name + `">
                            <span class="jersey-badge">` + player.jersey + `</span>
                        </div>
                        <span class="name-tag">` + player.name.split(' ').pop() + `</span>
                        <span class="pos-tag" style="background:` + color + `;color:white;">` + label + `</span>
                    </div>
                </div>`;
            pitch.appendChild(slot);
        });
    }

    renderPitch();

    // =================== SELECTION STATE ===================
    let sel = null; // { type: 'starter'|'sub', id, slotIndex (for starter), name }

    function setStatus(msg) {
        document.getElementById('selectionStatus').textContent = msg;
    }

    function clearSelection() {
        if (sel) {
            if (sel.type === 'starter') {
                const pin = document.getElementById('pin-' + sel.id);
                if (pin) pin.classList.remove('selected');
                const ring = document.getElementById('ring-' + sel.slotIndex);
                if (ring) ring.classList.remove('drop-target');
            } else {
                const row = document.getElementById('sub-' + sel.id);
                if (row) row.classList.remove('selected-sub');
            }
            // Remove all pitch drop highlights
            document.querySelectorAll('.slot-ring').forEach(r => r.classList.remove('drop-target'));
        }
        sel = null;
        setStatus('');
    }

    function highlightAllSlots() {
        // When a sub is selected, highlight all pitch slots as possible drop targets
        document.querySelectorAll('.slot-ring').forEach(r => r.classList.add('drop-target'));
    }

    // =================== PITCH CLICK ===================
    function handlePitchClick(slotIdx, playerId) {
        const player = startersData.find(p => p.id === playerId);
        if (!player) return;

        if (!sel) {
            // First selection — select this starter
            sel = { type: 'starter', id: playerId, slotIndex: slotIdx, name: player.name };
            const pin = document.getElementById('pin-' + playerId);
            if (pin) pin.classList.add('selected');
            setStatus('✅ ' + player.name + ' selected — now click another player');
            return;
        }

        // Second selection
        if (sel.type === 'starter' && sel.id === playerId) {
            // Clicked same player — deselect
            clearSelection(); return;
        }

        if (sel.type === 'starter') {
            // Starter → Starter swap
            const p1 = startersData.find(p => p.id === sel.id);
            const p2 = player;
            const role = labels[slotIdx] || 'Unknown';
            const swapUrl = 'club?action=swapStarters&p1=' + sel.id + '&p2=' + playerId;
            clearSelection();
            openCompare(p1, p2, role, swapUrl);
        } else {
            // Sub → Starter swap (sub was selected first)
            const sub = subsData.find(p => p.id === sel.id);
            const starter = player;
            const role = labels[slotIdx] || 'Unknown';
            const swapUrl = 'club?action=swapWithBench&starterId=' + playerId + '&subId=' + sel.id;
            clearSelection();
            openCompare(starter, sub, role, swapUrl);
        }
    }

    // =================== SUB CLICK ===================
    function handleSubClick(subId, name) {
        const sub = subsData.find(p => p.id === subId);
        if (!sub) return;

        if (!sel) {
            // First selection — select sub, highlight all pitch slots
            sel = { type: 'sub', id: subId, name: name };
            const row = document.getElementById('sub-' + subId);
            if (row) row.classList.add('selected-sub');
            highlightAllSlots();
            setStatus('✅ ' + name + ' selected — now click a starter to replace');
            return;
        }

        if (sel.type === 'sub' && sel.id === subId) {
            clearSelection(); return;
        }

        if (sel.type === 'sub') {
            // Two subs selected — just reselect
            clearSelection();
            handleSubClick(subId, name);
            return;
        }

        // Starter was selected first, now clicked sub — reselect as sub
        clearSelection();
        handleSubClick(subId, name);
    }

    // =================== COMPARE MODAL ===================
    let radarChart = null;
    let pendingSwapUrl = '';

    function openCompare(p1, p2, role, swapUrl) {
        pendingSwapUrl = swapUrl;

        // Determine relevant attrs
        const isAtk = /ST|LW|RW|CF|Forward/.test(role);
        const isMid = /CM|CDM|CAM|LM|RM|Midfielder/.test(role);
        // Default = defender attrs

        let suggestion;
        if (isAtk) {
            suggestion = (p2.pac + p2.sho) > (p1.pac + p1.sho)
                ? '⚡ ' + p2.name + ' is a better fit for ' + role + ' — superior Pace (' + p2.pac + ' vs ' + p1.pac + ') & Shooting (' + p2.sho + ' vs ' + p1.sho + ').'
                : '✅ ' + p1.name + ' remains the better choice for ' + role + ' — better Pace & Shooting.';
        } else if (isMid) {
            suggestion = (p2.pas + p2.dri) > (p1.pas + p1.dri)
                ? '⚡ ' + p2.name + ' is a better fit for ' + role + ' — superior Passing (' + p2.pas + ' vs ' + p1.pas + ') & Dribbling (' + p2.dri + ' vs ' + p1.dri + ').'
                : '✅ ' + p1.name + ' remains the better choice for ' + role + ' — better Passing & Dribbling.';
        } else {
            suggestion = (p2.def + p2.phy) > (p1.def + p1.phy)
                ? '⚡ ' + p2.name + ' is a better fit for ' + role + ' — superior Defending (' + p2.def + ' vs ' + p1.def + ') & Physicality (' + p2.phy + ' vs ' + p1.phy + ').'
                : '✅ ' + p1.name + ' remains the better choice for ' + role + ' — better Defending & Physicality.';
        }

        document.getElementById('p1Label').querySelector('span:last-child').textContent = p1.name;
        document.getElementById('p2Label').querySelector('span:last-child').textContent = p2.name;
        document.getElementById('suggestionBox').textContent = suggestion;
        document.getElementById('compareModal').classList.add('open');

        const ctx = document.getElementById('radarChart').getContext('2d');
        if (radarChart) radarChart.destroy();
        radarChart = new Chart(ctx, {
            type: 'radar',
            data: {
                labels: ['PAC', 'SHO', 'PAS', 'DRI', 'DEF', 'PHY'],
                datasets: [
                    { label: p1.name, data: [p1.pac, p1.sho, p1.pas, p1.dri, p1.def, p1.phy],
                      fill: true, backgroundColor: 'rgba(239,68,68,0.2)', borderColor: '#ef4444', pointBackgroundColor: '#ef4444', borderWidth: 2 },
                    { label: p2.name, data: [p2.pac, p2.sho, p2.pas, p2.dri, p2.def, p2.phy],
                      fill: true, backgroundColor: 'rgba(59,130,246,0.2)', borderColor: '#3b82f6', pointBackgroundColor: '#3b82f6', borderWidth: 2 }
                ]
            },
            options: {
                responsive: true, maintainAspectRatio: false,
                scales: { r: { min: 0, max: 100, ticks: { stepSize: 20, font: { size: 9 } }, pointLabels: { font: { size: 11, weight: 'bold' } } } },
                plugins: { legend: { position: 'bottom', labels: { font: { size: 11 }, padding: 10 } } }
            }
        });
    }

    function closeModal() {
        document.getElementById('compareModal').classList.remove('open');
        clearSelection();
        pendingSwapUrl = '';
    }

    function confirmSwap() {
        if (pendingSwapUrl) window.location.href = pendingSwapUrl;
    }

    // Close modal on overlay click
    document.getElementById('compareModal').addEventListener('click', function(e) {
        if (e.target === this) closeModal();
    });
    </script>
</body>
</html>
