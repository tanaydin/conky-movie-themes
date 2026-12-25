-- 3 Idiots (2009): "All Is Well", üç tabure, scooter, uçan quadcopter, Ladakh gölü
local _ENV = F.env()
local orange, teal, yellow, ink, cream = hex('F2762A'), hex('1F9AA0'), hex('FFD23F'), hex('2A2F45'), hex('FFF8E8')
theme {
    font = 'Quicksand', data = 'Ubuntu', radius = 12,
    text = ink, dim = hex('77728A'), label = teal, accent = hex('CF4A10'), warn = hex('AA6200'), crit = hex('CC2A2A'),
    bars = { orange, teal, hex('E3A60C'), hex('8A6AC0'), hex('E0483A') }, net = { teal, orange },
    names = { system = 'Aal Izz Well', net = 'Virus Alert', io = 'Joy Lobo’s Drone', proc = 'Imperial College', weather = 'Pangong Lake' },
    core = function(i) return ({ 'Rancho', 'Farhan', 'Raju', 'Pia' })[i] or 'Core ' .. i end, title_h = 27,
    title = function(y, name, note, i) for k = 0, 2 do dot(PAD + 5 + k * 9, y + 11, 6, ({ orange, teal, yellow })[k + 1], 0.95) end text(name, PAD + 38, y + 16, 15.5, ink, 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, hex('77728A'), 'r', false, 'Ubuntu') end end,
    -- kalp atışı; dolan kısım canlı
    bar = function(x, y, w, h, pct, c, ghost)
        local function beat(l, col, lw, a) local p, i = { x, y + 6 }, 0 while i * 18 < l do for _, q in ipairs({ { 6, 0 }, { 8.5, -3 }, { 11, 5 }, { 13.5, -6 }, { 15.5, 0 }, { 18, 0 } }) do local X = i * 18 + q[1] if X <= l then p[#p + 1], p[#p + 2] = x + X, y + 6 + q[2] end end i = i + 1 end p[#p + 1], p[#p + 2] = x + l, y + 6 line(p, col, lw, a) end
        rect(x, y + 5.6, w, 0.9, hex('D3CBBC')) if ghost > pct then beat(w * ghost / 100, c, 1.4, 0.35) end if pct > 0 then beat(w * pct / 100, c, 2) end dot(x + w * pct / 100, y + 6, 2.8, c)
    end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('5CB8EC') }, { 1, hex('D9F0F8') } }) F.hills(41, 112, 22, 200, hex('B8906A'), 1, 48) F.hills(42, 124, 12, 200, hex('D2AE84'), 1, 40) grad(0, 134, W, 40, { { 0, hex('1F6FC0') }, { 1, hex('3FC0D0') } }) for i = 0, 15 do rect(170 + (i * 53) % 240, 139 + i % 5 * 6, 22, 1.2, hex('FFFFFF'), 0.6) end rect(0, 172, W, 28, hex('E9D3A4'))
        at(348, 186, 0, 1, 1, function() local c = yellow F.blob({ -34, -14, -30, -30, -10, -32, 0, -18, 14, -14, 20, -4, -28, -4 }, c) rrect(-32, -38, 30, 7, 3, ink) F.blob({ 14, -4, 20, -34, 27, -36, 30, -10, 26, -2 }, c) line({ 24, -34, 20, -50 }, ink, 2.6) line({ 14, -52, 28, -48 }, ink, 3) dot(27, -40, 4, hex('FFF6C8')) for _, x in ipairs({ -20, 26 }) do dot(x, -1, 9, ink) dot(x, -1, 4, hex('D5DAE0')) end end)
        for i, q in ipairs({ { 206, orange }, { 240, teal }, { 274, hex('E0483A') } }) do local x = q[1] F.wedge(x, 174, 12, math.pi, 2 * math.pi, q[2]) rrect(x - 12, 172, 24, 5, 2, q[2]) line({ x - 8, 176, x - 10, 194 }, ink, 2) line({ x + 8, 176, x + 10, 194 }, ink, 2) F.man(x, 172, 0.0001, ink) at(x, 166, 0, 1, 1, function() F.blob({ -8, 2, -9, -18, 0, -23, 9, -18, 8, 2 }, ({ hex('F6F2E8'), hex('6A86C0'), hex('A8C06A') })[i]) dot(0, -29, 6.4, hex('9A6A48')) F.blob({ -7, -28, -6, -37, 6, -37, 7, -29, 0, -33 }, hex('17130F')) line({ -7, -15, -13, -26, -9, -34 }, ({ hex('F6F2E8'), hex('6A86C0'), hex('A8C06A') })[i], 4) end) end      -- üç tabure
        local b = math.sin(second() * 0.7) * 5 at(330, 52 + b, 0.05, 1, 1, function() line({ -26, -6, 26, 6 }, ink, 2.4) line({ -26, 6, 26, -6 }, ink, 2.4) rrect(-9, -6, 18, 13, 3, orange) dot(0, 9, 3.4, ink) for _, q in ipairs({ { -26, -8 }, { 26, 4 }, { -26, 4 }, { 26, -8 } }) do oval(q[1], q[2], 13, 2.4, ink, 0.45) dot(q[1], q[2], 1.8, ink) end end)
        F.stamp(PAD - 2, 62, { size = 54, c = hex('FFFFFF'), c2 = ink, c3 = ink, gap = 0.86 })
    end,
    paper = function(h) rect(0, 0, W, h, cream) for i = 0, 5 do dot(W - 10 + i % 2 * 14, 260 + i * 130, 46, ({ orange, teal, yellow })[i % 3 + 1], 0.07) end end,
}
