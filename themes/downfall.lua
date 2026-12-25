-- Downfall (2004): beton sığınak, titreyen ampul, kırmızı-mavi oklu harita, yıkık şehir, daktilo
local _ENV = F.env()
local concrete, red = '8A8C86', 'C8402E'
theme {
    font = 'Courier 10 Pitch', data = 'Liberation Sans', radius = 1,
    text = 'E9E7DE', dim = 'A09F96', label = 'CFCAB4', accent = 'FFE9B0', warn = 'DFA24E', crit = 'E8654C',
    bars = { 'C9C4AE', '8AA2B0', 'D0A468', '84847C', red }, net = { '8AA2B0', red },
    names = { system = 'Der Untergang', net = 'Cut-off Switchboard', io = 'Burning Papers', proc = 'The Secretary’s Notes', weather = 'Berlin, April 1945' }, title_h = 26,
    title = function(y, name, note) text(name, PAD, y + 15.5, 15.5, 'E9E7DE', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, 'A09F96', 'r', false, 'Liberation Sans') end rect(PAD, y + 20, F.INNER, 3, '56574F') for i = 0, 9 do dot(PAD + 5 + i * 41, y + 21.5, 1, 'CFCAB4') end end,
    -- kalın beton, çatlaklı dolgu
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 0.6, w, h - 1.2, '45463F') if ghost > pct then rect(x, y + 0.6, w * ghost / 100, h - 1.2, c, 0.3) end local l = w * pct / 100 rect(x, y + 0.6, l, h - 1.2, c) local r = random(math.floor(y + x)) for i = 1, l // 19 do local X = x + i * 19 + r(-5, 5) if X < x + l - 4 then line({ X, y + 0.6, X + r(-3, 3), y + h * 0.45, X + r(-4, 4), y + h - 0.6 }, '22221E', 0.9, 0.7) end end end,
    clip = true, header_h = 200,
    header = function()
        local on = second() % 9 == 4 and 0.35 or 1 rect(0, 0, W, 200, '56574F') for i = 0, 3 do for j = 0, 3 do F.frame(-10 + i * 118, -6 + j * 54, 118, 54, 0, '474840', 1.4) for _, q in ipairs({ { 8, 8 }, { 110, 8 }, { 8, 46 }, { 110, 46 } }) do dot(-10 + i * 118 + q[1], -6 + j * 54 + q[2], 1.6, '3A3B34') end end end
        rect(204, 30, 190, 96, 'D9CFAE') F.frame(204, 30, 190, 96, 0, '3A3226', 3) clip(206, 32, 186, 92, function() F.flow({ 206, 82, 240, 70, 280, 88, 330, 74, 394, 92 }, '7EA0AE', 3) for i = 0, 5 do line({ 206 + i * 36, 32, 226 + i * 30, 126 }, 'A8976E', 0.8) end dot(300, 78, 15, 'B9AC84') ring(300, 78, 15, '3A3226', 1.2) for i, q in ipairs({ { 222, 46 }, { 374, 48 }, { 380, 108 }, { 228, 112 } }) do local dx, dy = 300 - q[1], 78 - q[2] local d = math.sqrt(dx * dx + dy * dy) dx, dy = dx / d, dy / d local ex, ey = 300 - dx * 21, 78 - dy * 21 line({ q[1], q[2], ex - dx * 7, ey - dy * 7 }, red, 4) poly({ ex, ey, ex - dx * 11 - dy * 7, ey - dy * 11 + dx * 7, ex - dx * 11 + dy * 7, ey - dy * 11 - dx * 7 }, red) end end)
        poly({ 300, 20, 210, 200, 396, 200 }, 'FFF2C4', 0.16 * on) line({ 300, 0, 300, 14 }, '22221E', 1.6) dot(300, 21, 7, on == 1 and 'FFF6D8' or 'B9AE86') glow(300, 21, 80, 'FFF2C4', 0.6 * on) poly({ 178, 200, 196, 168, 410, 168, 428, 200 }, '3A3226') rect(196, 166, 214, 4, '55493A')
        at(298, 168, 0, 1, 1, function() rrect(-32, -19, 64, 19, 4, '1C1C1A') rect(-37, -28, 74, 9, '2A2A27') rect(-22, -48, 44, 24, 'F0EBDA') for i = 0, 3 do rect(-17, -44 + i * 4.6, 34 - i * 7, 1.3, '5A5850') end for j = 0, 1 do for i = 0, 7 do dot(-24 + i * 6.8 + j * 3, -12 + j * 6, 2, 'CFCAB4') end end end) rect(218, 158, 40, 8, 'E3DCC4') rect(222, 154, 40, 4, 'D0C8AC') at(368, 167, 0, 1, 1, function() rrect(-15, -14, 30, 14, 4, '1C1C1A') rrect(-20, -22, 40, 7, 3, '1C1C1A') dot(0, -7, 4.6, 'CFCAB4') end)
        F.veil('4E4F48', 196, 200, 0.75) F.stamp(PAD - 2, 72, { size = 56, c = 'F0EDE2', c2 = 'FFE9B0', c3 = 'DCD9CC' }) for i = 0, 2 do local x, y = 24 + i * 40, 184 F.flow({ x, y, x + 8, y - 5, x + 16, y - 1 }, '2A2A27', 2) end
    end, paper = F.fade('35362F', '181916'), overlay = function() local r, t = random(431), second() for i = 1, 24 do dot(r(200, 400), (r(0, 160) + t * r(0.5, 2)) % 160 + 20, 0.8, 'FFF6D8', 0.5) end end,
}
