-- The Best of Youth (2003): Roma'dan Norveç'e yol, Vespa/otostop, aile fotoğrafları, Akdeniz ışığı
local _ENV = F.env()
local sea, sun, terra, olive = '2E86B0', 'F8BE4A', 'D8704A', '7E9A5A'
theme {
    font = 'Quicksand', data = 'Lato', radius = 10,
    text = '30404A', dim = '7A8E94', label = '1E7296', accent = 'C84E20', warn = 'A86400', crit = 'C6301E',
    bars = { terra, sea, 'E0A42A', olive, 'B06A8A' }, net = { sea, terra },
    names = { system = 'La Meglio Gioventù', net = 'Letters from Norway', io = 'Family Album', proc = 'The Caratis', weather = 'Stromboli, Summer' },
    core = function(i) return ({ '1966', '1974', '1983', '2003' })[i] or 'Core ' .. i end, title_h = 27,
    title = function(y, name, note, i) at(PAD + 9, y + 11, i % 2 == 0 and 0.1 or -0.1, 1, 1, function() rect(-9, -9, 18, 20, 'FFFFFF') F.frame(-9, -9, 18, 20, 0, 'C9D5D6', 0.8) rect(-7, -7, 14, 12, ({ sea, terra, olive, sun, 'B06A8A' })[i] or sea) dot(3, -3, 2, 'FFF6D8') end) text(name, PAD + 27, y + 17, 16, '30404A', 'l', true) if note then text(note, W - PAD, y + 16, 10.5, '7A8E94', 'r', false, 'Lato') end end,
    -- yıllar boyunca uzanan yol, kilometre taşları
    bar = function(x, y, w, h, pct, c, ghost) rrect(x, y + 3, w, 5.4, 2.7, 'D5DEDC') if ghost > pct then rrect(x, y + 3, w * ghost / 100, 5.4, 2.7, c, 0.35) end local l = math.max(5, w * pct / 100) rrect(x, y + 3, l, 5.4, 2.7, c) for i = 0, l // 11 do if i * 11 + 9 < l then rect(x + 4 + i * 11, y + 5.2, 5, 1.1, 'FFFFFF') end end F.blob({ x + l, y + 9.6, x + l - 4, y + 2, x + l, y - 2, x + l + 4, y + 2 }, '30404A') dot(x + l, y + 2, 1.5, 'FFFFFF') end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '7CCBE6' }, { 1, 'FDE9B8' } }) dot(366, 48, 23, 'FFF2C0') glow(366, 48, 70, 'FFE48A', 0.7) rect(0, 112, W, 40, sea) for i = 0, 8 do rect((i * 57 + second()) % 440 - 20, 118 + i * 9 % 28, 26, 1.4, 'FFFFFF', 0.6) end poly({ 214, 114, 258, 62, 270, 62, 316, 114 }, '5E7E8A') for i = 0, 2 do dot(264 + i * 7, 54 - i * 9, 6 + i * 3, 'FFFFFF', 0.7) end at(340, 128, 0, 0.8, 0.8, function() poly({ -20, 0, 20, 0, 14, 8, -14, 8 }, 'FFFFFF') poly({ 0, -30, 0, -3, 17, -3 }, terra) end)
        F.blob({ 150, 214, 180, 160, 270, 146, 360, 142, 440, 150, 440, 214 }, 'C8B06A') F.blob({ 190, 214, 250, 172, 330, 156, 440, 148, 440, 162, 350, 172, 300, 214 }, '8E8A80') for i = 0, 5 do local k = i / 5 oval(258 + k * 130, 200 - k * 44 + k * k * 4, 7 - k * 4, 2.4 - k * 1.4, 'FFFFFF', 0.95, -0.35) end for i, x in ipairs({ 200, 222, 402 }) do F.blob({ x - 5, 172 - i * 3, x - 6, 146 - i * 3, x, 120 - i * 3, x + 6, 146 - i * 3, x + 5, 172 - i * 3 }, '3E6A4A') end
        at(302, 182, 0, 1.15, 1.15, function() dot(-19, -7, 7, '22303A') dot(20, -7, 7, '22303A') F.blob({ -28, -8, -26, -20, -8, -23, -3, -12, 12, -11, 14, -31, 20, -31, 24, -10, 18, -6, -8, -5 }, 'E8E2D0') line({ 15, -32, 8, -37 }, '22303A', 2) dot(21, -28, 2.6, sun) F.blob({ -21, -22, -19, -42, -11, -44, -7, -24 }, terra) line({ -11, -40, 8, -36 }, 'E8B88E', 3) line({ -10, -24, 1, -20, 0, -10 }, sea, 4) dot(-14, -50, 5, 'E8B88E') F.blob({ -20, -48, -19, -56, -10, -56, -9, -51, -15, -52 }, '3A2418') F.blob({ -31, -22, -30, -38, -23, -39, -20, -23 }, olive) line({ -24, -36, -13, -32 }, 'E8B88E', 2.6) dot(-26, -45, 5, 'E8B88E') F.blob({ -32, -42, -32, -51, -25, -53, -21, -48, -27, -47 }, '8E5230') end)
        F.veil('C6E6DE', 180, 152, 0.88) F.stamp(PAD - 2, 72, { size = 58, c = '1E6A8E', c2 = 'C84E20', c3 = '24404E' }) for i, q in ipairs({ { 40, -0.15, terra }, { 78, 0.08, olive }, { 116, -0.05, sea } }) do at(q[1], 170, q[2], 1, 1, function() rect(-17, -20, 34, 40, 'FFFFFF') rect(-14, -17, 28, 27, q[3]) for k = 0, 1 do dot(-5 + k * 10, -7, 4, 'F6D4B0') F.wedge(-5 + k * 10, 10, 7.4, math.pi, 2 * math.pi, 'FFF6E4') end end) end
    end, paper = F.fade('FDFAF0', 'EAF0EA'),
}
