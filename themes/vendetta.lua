-- V for Vendetta (2005): kırmızı V dairesi, saat kulesi havai fişekleri, domino, güller, pelerinliler
local _ENV = F.env()
local red, blk = 'E01E26', '0A0709'
local function rose(x, y, s) dot(x, y, 9 * s, 'C8141E') ring(x, y, 6 * s, '7A0A12', 1.4 * s, 1, 0.5, 4.6) ring(x, y, 2.8 * s, '7A0A12', 1.4 * s, 1, 2.4, 6.4) end
theme {
    font = 'C059', data = 'Lato', upper = true, radius = 1,
    text = 'F6ECE8', dim = 'A88E8C', label = 'FF7A72', accent = 'FFFFFF', warn = 'F2A648', crit = 'FF4A44',
    bars = { red, 'EDE2DE', 'F28A6A', '8E7A7A', 'F0B04A' }, net = { 'EDE2DE', red },
    names = { system = 'The Shadow Gallery', net = 'Emergency Broadcast', io = 'Larkhill Files', proc = 'Vox Populi', weather = 'The Fifth of November' }, title_h = 27,
    title = function(y, name, note) line({ PAD + 1, y + 4, PAD + 7, y + 18, PAD + 15, y + 2 }, red, 2.8) text(name, PAD + 24, y + 16, 14.5, 'F6ECE8', 'l', true) if note then text(note, W - PAD, y + 15, 10, 'A88E8C', 'r', false, 'Lato') end line({ PAD + 24, y + 22, W - PAD, y + 21 }, red, 1.4) end,
    -- devrilen domino taşları
    bar = F.cells(9, function(x, y, h, c, a, i) at(x + (a == 1 and 5 or 3), y + h, a == 1 and 0.42 or 0, 1, 1, function() rrect(-2.2, -h, 4.4, h, 1, c, a) if a == 1 then dot(0, -h + 2.6, 0.9, blk) dot(0, -2.6, 0.9, blk) line({ -2, -h / 2, 2, -h / 2 }, blk, 0.7) end end) end, '4A2E30', 0.99),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, blk }, { 1, '4A0E14' } }) local t = second() local r = random(t // 3 + 731) for i = 1, 4 do local x, y, k = r(210, 400), r(24, 84), (t % 3 + 1) / 3 local c = ({ 'FFB03A', red, 'FFFFFF', 'FF7A4A' })[i] for q = 0, 15 do local a = q * math.pi / 8 line({ x + math.cos(a) * 14 * k, y + math.sin(a) * 14 * k, x + math.cos(a) * 34 * k, y + math.sin(a) * 34 * k }, c, 1.7, 1.1 - k * 0.6) end glow(x, y, 40, c, 0.5) end
        rect(170, 146, 250, 58, blk) for i = 0, 9 do rect(172 + i * 25, 132, 5, 16, blk) poly({ 170 + i * 25, 133, 174.5 + i * 25, 122, 179 + i * 25, 133 }, blk) end rect(364, 70, 28, 80, blk) rect(361, 84, 34, 32, blk) poly({ 362, 70, 378, 34, 394, 70 }, blk) line({ 378, 36, 378, 24 }, blk, 2) dot(378, 100, 12, 'FFE3A0') local q = t / 60 * 6.283 - 1.571 line({ 378, 100, 378 + math.cos(q) * 10, 100 + math.sin(q) * 10 }, blk, 1.2) line({ 378, 100, 378, 92 }, blk, 1.6) for j = 0, 2 do for i = 0, 13 do if (i * 5 + j * 3) % 4 ~= 0 then rect(180 + i * 13, 156 + j * 13, 4.4, 7, 'FFC86A', 0.75) end end end
        at(272, 96, 0, 1, 1, function() ring(0, 0, 54, red, 9) line({ -33, -34, 0, 38, 37, -46 }, red, 13) end)
        for i = 0, 5 do at(188 + i * 44, 206, 0, 1.15, 1.15, function() F.blob({ -16, 4, -12, -22, -5, -34, 5, -34, 12, -22, 16, 4 }, '000000') oval(0, -38, 15, 2.8, '000000') F.blob({ -7, -38, -5.4, -50, 5.4, -50, 7, -38 }, '000000') oval(0, -33, 4.6, 5.6, 'F6ECE8') line({ -3, -34.6, -1, -34.2 }, blk, 1) line({ 1, -34.2, 3, -34.6 }, blk, 1) F.flow({ -2.6, -30.6, 0, -31.6, 2.6, -30.6 }, blk, 0.9) end) end
        F.veil(blk, 200, 204, 0.75) F.stamp(PAD - 2, 72, { size = 60, c = 'FFF6F2', c2 = red, c3 = 'EADCDA', upper = true, sub = 'Lato' }) for i = 0, 2 do line({ 40 + i * 30, 172, 52 + i * 18, 202 }, '3A5A34', 2.4) rose(40 + i * 30, 168 - i % 2 * 5, 1.2) end
    end, paper = F.fade('2A1114', '0F0608'),
}
