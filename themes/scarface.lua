-- Scarface (1983): siyah-beyaz ikiye bölünmüş dünya, Miami gün batımı, palmiyeler, küre
local _ENV = F.env()
local red, pink, blk = 'E0182A', 'FF7E8E', '0B0B0D'
local function palm(x, y, s, c, l) at(x, y, 0, s, s, function() F.flow({ 0, 0, l * 3, -30, l * 9, -62 }, c, 4) for i = 0, 7 do local a = math.pi + i * math.pi / 7 F.flow({ l * 9, -62, l * 9 + math.cos(a) * 16, -68 + math.sin(a) * 11, l * 9 + math.cos(a) * 30, -60 + math.sin(a) * 6 }, c, 3.4) end end) end
theme {
    font = 'League Spartan', data = 'Liberation Sans', upper = true, radius = 0,
    text = 'F6F4F2', dim = 'A09A9C', label = 'FF6A78', accent = 'FFFFFF', warn = 'F4B04A', crit = 'FF4A54',
    bars = { red, 'F2F0EE', pink, '8E888A', 'F4B04A' }, net = { 'F2F0EE', red },
    names = { system = 'The World Is Yours', net = 'Flamingo Phone', io = 'Counting Machines', proc = 'Little Friends', weather = 'Biscayne Bay' }, title_h = 25,
    title = F.tag_title('F6F4F2', blk, { size = 13.5, r = 0, note = 'A09A9C' }),
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 1, w, h - 2, '39363A') rect(x, y + 1, w * ghost / 100, h - 2, c, 0.35) local l = w * pct / 100 rect(x, y + 1, l, (h - 2) / 2, c) rect(x, y + h / 2, l, (h - 2) / 2, c, 0.62) if l > 4 then rect(x + l - 2, y - 0.5, 2.4, h + 1, 'FFFFFF') end end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, blk) clip(190, 0, 230, 202, function() grad(190, 0, 230, 202, { { 0, 'F2385A' }, { 0.6, 'FF9A6A' }, { 1, 'FFD9A0' } }) dot(316, 128, 46, 'FFF0C0') for i = 0, 6 do rect(190, 118 + i * 9, 230, 2 + i * 0.5, 'FFA874') end rect(190, 158, 230, 44, '3A1030') for i = 0, 7 do rect(290 - i * 4 + i % 2 * 9, 161 + i * 5, 50 + i * 4, 1.8, 'FFD9A0', 0.7) end palm(236, 190, 1.4, blk, 1) palm(396, 196, 1.7, blk, -1) palm(214, 194, 0.95, blk, -1) end)
        rect(188, 0, 3, 202, 'F6F4F2') at(316, 102, 0, 1, 1, function() ring(0, 0, 27, blk, 3.4) for _, q in ipairs({ 0.35, 0.75 }) do at(0, 0, 0, q, 1, function() ring(0, 0, 27, blk, 2) end) end line({ -27, 0, 27, 0 }, blk, 2) line({ -23, -13, 23, -13 }, blk, 1.6) line({ -23, 13, 23, 13 }, blk, 1.6) F.wedge(0, 0, 35, 0.25, 0.7, blk, 0) end)
        F.stamp(PAD - 2, 74, { size = 58, c = 'F6F4F2', c2 = red, c3 = 'F6F4F2', upper = true, sub = 'Liberation Sans' }) rect(PAD, 146, 120, 5, red) rect(PAD, 155, 70, 5, 'F6F4F2')
    end, paper = F.fade('201C20', '0C0B0D'),
}
