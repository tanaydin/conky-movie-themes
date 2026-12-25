-- Jai Bhim (2021): mavi bayrak, avukat cüppesi, terazi, kerpiç kulübe, tarladaki eğitim kitabı, gün doğumu
local _ENV = F.env()
local blue, sun, clay, blk, bone = '2E5EC8', 'F8A83A', 'A8623A', '14141A', 'F6EDDA'
theme {
    font = 'League Spartan', data = 'Lato', radius = 5,
    text = bone, dim = 'A3A3B8', label = '9CBCFF', accent = 'FFD480', warn = 'F8A83A', crit = 'FF6A50',
    bars = { '5E8EF0', sun, 'E3D3AE', '8A8CA0', 'E8693E' }, net = { '5E8EF0', sun },
    names = { system = 'Madras High Court', net = 'Habeas Corpus', io = 'Case Diary', proc = 'The Witnesses', weather = 'Villupuram, 1995' }, title_h = 27,
    title = F.icon_title(function(x, y) line({ x, y - 8, x, y + 8 }, '9CBCFF', 1.8) line({ x - 8, y - 5, x + 8, y - 5 }, '9CBCFF', 1.6) line({ x - 5, y + 8, x + 5, y + 8 }, '9CBCFF', 2) for s = -1, 1, 2 do F.wedge(x + s * 7.4, y + 1, 4, 0, math.pi, '9CBCFF') line({ x + s * 7.4, y - 5, x + s * 4, y + 1 }, '9CBCFF', 0.7) line({ x + s * 7.4, y - 5, x + s * 11, y + 1 }, '9CBCFF', 0.7) end end, bone, { size = 15.5, dx = 28, rule = '3E4E86' }),
    -- açık kitaplar
    bar = F.cells(12, function(x, y, h, c, a) F.blob({ x, y + 2, x + 2.4, y + 0.6, x + 5.2, y + 2.4, x + 5.2, y + h - 0.6, x + 2.4, y + h - 2.4, x, y + h - 1.4 }, c, a) F.blob({ x + 10.6, y + 2, x + 8.2, y + 0.6, x + 5.6, y + 2.4, x + 5.6, y + h - 0.6, x + 8.2, y + h - 2.4, x + 10.6, y + h - 1.4 }, c, a * (a == 1 and 0.8 or 1)) end, '363C58'),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '2E3A6E' }, { 0.6, 'E88A4A' }, { 1, 'FFD890' } }) dot(296, 122, 42, 'FFF0C0') glow(296, 122, 140, 'FFE3A0', 0.8) for i = 0, 15 do local a = math.pi + i * 0.21 line({ 296 + math.cos(a) * 52, 122 + math.sin(a) * 52, 296 + math.cos(a) * 108, 122 + math.sin(a) * 108 }, 'FFF0C0', 3, 0.28) end F.hills(1141, 134, 5, 204, '7A4A32', 1, 50) rect(0, 150, W, 54, '6E4A2E') for i = 0, 6 do F.flow({ 150, 160 + i * 8, 260, 156 + i * 8, 420, 162 + i * 8 }, '86603A', 1.6) end
        at(212, 154, 0, 1, 1, function() rect(-24, -28, 48, 30, clay) rect(-6, -20, 12, 22, blk) F.blob({ -36, -24, -20, -44, 0, -52, 20, -44, 36, -24, 0, -28 }, 'B08A4E') for i = -3, 3 do line({ i * 3, -50 + math.abs(i), i * 9.4, -26 }, '8A6634', 1) end end) F.tree(402, 152, 1.3, blk, '3E3A26')
        at(312, 200, 0, 1.75, 1.75, function() line({ -4, -18, -5, 0 }, blk, 6) line({ 4, -18, 5, 0 }, blk, 6) F.blob({ -14, -5, -10, -24, -11, -37, 0, -42, 11, -37, 10, -24, 14, -5 }, blk) poly({ -4, -40, 4, -40, 3, -24, -3, -24 }, 'FFFFFF') poly({ -2.6, -38, 0, -38, -1, -29, -3.6, -30 }, bone) poly({ 2.6, -38, 0, -38, 1, -29, 3.6, -30 }, bone) line({ -10, -35, -17, -22, -8, -17 }, blk, 5) rect(-13, -21, 11, 14, blue) rect(-11, -18, 7, 1.4, bone) dot(0, -47, 5.4, '9A6644') F.blob({ -6, -46, -6, -53, 0, -56, 6, -53, 6, -46, 0, -50 }, '100E10') F.flow({ -3, -45, 0, -44, 3, -45 }, '100E10', 1.4) line({ 10, -35, 17, -24, 16, -15 }, blk, 5) end)
        at(352, 198, 0, 1.3, 1.3, function() F.man(0, 0, 0.8, 'E0483A', { dress = true }) dot(0, -29, 4.2, '8E5A3A') F.blob({ -5, -28, -5, -33, 0, -36, 5, -33, 5, -28, 0, -31 }, '100E10') end) local w_ = math.sin(second()) * 3 rect(376, 46, 3, 156, blk) F.blob({ 379, 48, 395, 45 + w_, 414, 50 - w_, 414, 82 - w_, 395, 77 + w_, 379, 80 }, blue) ring(397, 64, 9, 'FFFFFF', 1.6) for i = 0, 7 do local a = i * 0.785 line({ 397, 64, 397 + math.cos(a) * 8.4, 64 + math.sin(a) * 8.4 }, 'FFFFFF', 0.9) end
        F.veil('4A3E66', 184, 150, 0.45) F.stamp(PAD - 2, 72, { size = 62, c = 'FFFFFF', c2 = 'FFD480', c3 = 'FFF2DC' }) at(56, 182, 0, 1, 1, function() F.blob({ -34, -12, -17, -19, 0, -11, 0, 12, -17, 5, -34, 11 }, 'FFFBEE') F.blob({ 34, -12, 17, -19, 0, -11, 0, 12, 17, 5, 34, 11 }, 'EDE3CA') for i = 0, 3 do line({ -28, -9 + i * 4.6, -6, -8 + i * 4.6 }, '8A8CA0', 1.1) line({ 6, -8 + i * 4.6, 28, -9 + i * 4.6 }, '8A8CA0', 1.1) end line({ 0, -11, 0, 12 }, blue, 2) end)
    end, paper = F.fade('232A48', '0F111E'),
}
