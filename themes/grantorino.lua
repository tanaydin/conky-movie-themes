-- Gran Torino (2008): koyu yeşil otomobil, veranda ve bayrak, mahalle, çim çizgisi, alet duvarı
local _ENV = F.env()
local green, cream, red, blk = '2E5E4A', 'F0E9D6', 'B8382E', '14180F'
theme {
    font = 'League Spartan', data = 'Lato', radius = 4,
    text = 'EEF0E2', dim = '9DAA98', label = 'B4D4A8', accent = 'F6DE9A', warn = 'E8A44A', crit = 'EE6A52',
    bars = { '7EB88A', 'E3C878', 'B0BCC0', '8A9284', 'D86A44' }, net = { 'B0BCC0', '7EB88A' },
    names = { system = 'Highland Park, Detroit', net = 'Over the Fence', io = 'The Garage', proc = 'Get Off My Lawn', weather = 'Front Porch' }, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 15.5, 15.5, 'EEF0E2', 'l', true) if note then text(note, W - PAD, y + 15, 10.5, '9DAA98', 'r', false, 'Lato') end poly({ PAD, y + 20, W - PAD, y + 20, W - PAD - 7, y + 24, PAD, y + 24 }, '7EB88A') rect(PAD, y + 21.6, F.INNER - 6, 0.9, cream) end,
    -- lazer şeritli kaporta: hız çizgisi ve far
    bar = F.tube({ h = 7, r = 2, track = '34453A', over = function(x, y, w, h) if w > 10 then poly({ x + 4, y + 4.6, x + w - 5, y + 1.6, x + w - 5, y + 3, x + 4, y + 5.8 }, cream, 0.9) end end, tip = function(x, y) dot(x - 1, y, 3, 'FFF6D0') ring(x - 1, y, 3.4, 'B0BCC0', 1) end }),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '7A9AA0' }, { 1, 'F2DEB0' } }) F.tree(196, 148, 1.9, '5A4632', '7E8A4A') at(300, 148, 0, 1, 1, function() rect(-62, -66, 118, 66, 'D9D2BE') for i = 0, 8 do line({ -62, -60 + i * 7.4, 56, -60 + i * 7.4 }, 'BDB49C', 0.8) end poly({ -74, -64, -3, -108, 68, -64 }, '5E5A50') rect(-16, -92, 26, 20, 'F6E3A8') F.frame(-16, -92, 26, 20, 0, cream, 2) rect(-74, -46, 142, 5, '6E695C') for i = 0, 3 do rect(-68 + i * 43, -42, 5, 42, cream) end rect(-40, -34, 20, 34, red) rect(6, -34, 32, 20, 'F6E3A8') F.frame(6, -34, 32, 20, 0, cream, 2) rect(-74, -3, 142, 6, '6E695C') end)
        at(232, 100, -0.5, 1, 1, function() rect(-1, -34, 2, 38, 'E3E0D2') local w_ = math.sin(second() * 1.2) * 2 for i = 0, 5 do F.flow({ 1, -32 + i * 3.6, 15, -31 + w_ + i * 3.6, 30, -33 + i * 3.6 }, i % 2 == 0 and red or 'FFFFFF', 3.8) end rect(1, -34, 12, 10, '2E4A7A') end) rect(0, 148, W, 56, '7E9A5A') for i = 0, 6 do rect(170 + i * 40, 148, 20, 26, '8CA866') end rect(0, 172, W, 32, '8A8A82') rect(0, 170, W, 3, 'C9C6B8')
        at(300, 194, 0, 1.18, 1.18, function() F.blob({ -84, -8, -86, -20, -62, -25, -34, -26, -8, -38, 16, -37, 34, -25, 76, -21, 84, -14, 82, -7 }, green) poly({ -26, -26, -6, -35, 2, -35, 2, -26 }, 'C9DAD6') poly({ 5, -26, 5, -35, 15, -34.4, 27, -26 }, 'C9DAD6') F.flow({ -82, -13, -20, -14, 30, -18, 80, -16 }, cream, 2.4) rect(-86, -9, 170, 2.6, 'D5D9DC') dot(80, -15, 3, 'FFF6D0') rect(-86, -18, 3, 6, red) for _, x in ipairs({ -52, 54 }) do dot(x, -5, 11, blk) dot(x, -5, 6, 'B9BEC0') F.star(x, -5, 5, blk, 1, 5, 0.4) end end)
        F.veil('9CB2AC', 184, 148, 0.7) F.stamp(PAD - 2, 72, { size = 60, c = 'FFFFFF', c2 = '1E4A36', c3 = blk }) F.man(56, 178, 0.88, '3E4A40', { arm = { 8, -30 } }) line({ 48, 146, 74, 152 }, '5A4632', 0) at(92, 176, 0, 0.9, 0.9, function() F.blob({ -16, 0, -16, -11, -4, -14, 10, -13, 12, 0 }, 'E3C48A') dot(13, -15, 6, 'E3C48A') F.blob({ 8, -19, 6, -8, 11, -11 }, 'B08A52') dot(18, -14, 1.6, blk) end)
    end, paper = F.fade('24322A', '101712'),
}
