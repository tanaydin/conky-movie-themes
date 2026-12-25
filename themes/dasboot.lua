-- Das Boot (1981): derinlik göstergesi, periskop, sonar; kırmızı savaş ışığı
local _ENV = F.env()
local steel, amber, red, sea = hex('A9BEC0'), hex('F2C25E'), hex('F04A36'), hex('123238')
theme {
    font = 'Liberation Sans Narrow', data = 'Liberation Sans', upper = true, radius = 8,
    text = hex('DDE8E4'), dim = hex('8AA3A4'), label = amber, accent = amber, warn = hex('FFA040'), crit = hex('FF624A'),
    bars = { hex('6FC0B4'), amber, steel, hex('8E9A8A'), red }, net = { hex('6FC0B4'), amber },
    names = { system = 'U-96 Control Room', net = 'Hydrophone', io = 'Ballast Tanks', proc = 'Battle Stations', weather = 'North Atlantic' },
    core = function(i) return 'Tube ' .. i end, title_h = 27,
    title = function(y, name, note) rrect(PAD - 6, y + 1, W - 2 * PAD + 12, 21, 4, hex('2E4A4E')) F.frame(PAD - 6, y + 1, W - 2 * PAD + 12, 21, 4, hex('5E7E80'), 1) for _, x in ipairs({ PAD - 1, W - PAD + 1 }) do dot(x, y + 11.5, 2.2, hex('8AA3A4')) line({ x - 1.4, y + 10.6, x + 1.4, y + 12.4 }, hex('1C2E32'), 0.8) end text(name, PAD + 7, y + 17, 15, amber, 'l', true) if note then text(note, W - PAD - 6, y + 15.5, 9.5, hex('B5C8C6'), 'r', false, 'Liberation Sans') end end,
    -- dalan denizaltı
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y, w, h, 3, hex('0C2226')) for i = 1, 9 do rect(x + w * i / 10, y + h - 3, 0.8, 3, hex('5E7E80')) end if ghost > pct then rrect(x, y, w * ghost / 100, h, 3, c, 0.25) end local ex = x + math.max(17, w * pct / 100) if pct > 0 then rrect(x, y, ex - x, h, 3, c, 0.45) end
        F.blob({ ex - 17, y + 6.4, ex - 13, y + 4.6, ex - 3, y + 4.6, ex, y + 6.4, ex - 3, y + 8.4, ex - 13, y + 8.4 }, c) rect(ex - 11, y + 2.2, 5, 3, c) rect(ex - 8, y + 0.6, 0.9, 2, c)
    end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('24393C') }, { 1, hex('152628') } }) for i, q in ipairs({ { 14, 8 }, { 186, 11 }, { 28, 5 } }) do rect(0, q[1], W, q[2], hex('3E5A5C')) rect(0, q[1], W, 2, hex('6A8688')) end for i, x in ipairs({ 196, 404 }) do rect(x, 0, 9, 200, hex('3E5A5C')) rect(x, 0, 2, 200, hex('6A8688')) end glow(302, 20, 150, red, 0.35 + math.sin(second()) * 0.08) rrect(292, 2, 22, 13, 5, red) glow(303, 10, 26, hex('FF9A7A'), 0.8)
        dot(304, 112, 74, hex('B89A5A')) dot(304, 112, 68, hex('6A5630')) dot(304, 112, 65, hex('F2EBD4')) F.ring(304, 112, 52, red, 7, 0.85, 0.25 * math.pi - 0.75, 0.25 * math.pi) for i = 0, 26 do local a = math.pi * (0.75 + i * 1.5 / 26) local m = i % 2 == 0 line({ 304 + math.cos(a) * 60, 112 + math.sin(a) * 60, 304 + math.cos(a) * (m and 51 or 55), 112 + math.sin(a) * (m and 51 or 55) }, hex('1C2624'), m and 1.8 or 1) if i % 4 == 0 then text(i * 10, 304 + math.cos(a) * 41, 116 + math.sin(a) * 41, 11, hex('1C2624'), 'c', true) end end
        text('TIEFE', 304, 90, 10, hex('1C2624'), 'c', true) text('METER', 304, 156, 9, hex('1C2624'), 'c', true) local cpu = num('cpu cpu0') local a = math.pi * (0.75 + 1.5 * cpu / 100) line({ 304 - math.cos(a) * 14, 112 - math.sin(a) * 14, 304 + math.cos(a) * 52, 112 + math.sin(a) * 52 }, hex('B02A1A'), 2.8) dot(304, 112, 6, hex('1C2624')) F.wedge(304, 112, 65, -2.4, -1.2, hex('FFFFFF'), 0.13)      -- ibre işlemci yükü kadar derin
        for i = 0, 3 do dot(214 + i % 2 * 180, 44 + i // 2 * 136, 3.4, hex('8AA3A4')) end F.stamp(PAD - 2, 90, { size = 62, c = hex('E9F2EE'), c2 = amber, c3 = hex('C9D8D4'), upper = true, day = 20, tail = ' submerged' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('1C3236') }, { 1, hex('0A1618') } }) local r, t = random(48), second() for i = 1, 40 do local y = 200 + (r(0, h) - t * r(2, 9)) % (h - 200) ring(r(0, W), y, r(1, 4), hex('BFE6E4'), 0.8, 0.16) end end,
}
