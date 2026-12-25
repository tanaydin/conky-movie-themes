-- A Clockwork Orange (1971): dişli portakal, melon şapka, kirpik, süt barı, op-art
local _ENV = F.env()
local org, blk, pink, cream = 'F58A1E', '141214', 'E85A9A', 'FBF4E6'
local function gear(x, y, r, c, rot) at(x, y, rot, 1, 1, function() for i = 0, 11 do at(0, 0, i * math.pi / 6, 1, 1, function() rect(-r * 0.15, -r * 1.18, r * 0.3, r * 0.4, c) end) end dot(0, 0, r, c) end) end
theme {
    font = 'League Spartan', data = 'Lato', radius = 6,
    text = '1E1814', dim = '8A6A4A', label = 'C24A00', accent = 'C8206A', warn = 'A85200', crit = 'C81E1E',
    bars = { 'F0701A', pink, '4A3EA0', '7A6A5E', 'D8342A' }, net = { '4A3EA0', 'F0701A' },
    names = { system = 'Korova Milk Bar', net = 'Ninth Symphony', io = 'The Technique', proc = 'My Droogs', weather = 'Thamesmead' }, title_h = 27,
    title = F.icon_title(function(x, y, i) local a = second() * math.pi / 30 * (i % 2 == 0 and 1 or -1) gear(x, y, 6.4, 'F0701A', a) dot(x, y, 2.4, 'FFE9CC') end, '1E1814', { size = 16.5, rule = '1E1814', lw = 1.6 }),
    bar = F.cells(11, function(x, y, h, c, a, i) dot(x + 5, y + h / 2, 4.8, c, a) if a == 1 then dot(x + 5, y + h / 2, 3.2, 'FFE9CC') dot(x + 5, y + h / 2, 1.7, c) end end, 'EBCFA2', 0.99),
    clip = true, header_h = 204,
    header = function()
        rect(0, 0, W, 204, org) for i = 12, 0, -1 do dot(304, 104, 24 + i * 15, i % 2 == 0 and org or 'FBA440') end
        local a = second() * math.pi / 60 gear(304, 116, 58, 'D85E0A', a) dot(304, 116, 50, 'FFE2B0') for i = 0, 9 do F.wedge(304, 116, 46, i * 0.6283 + 0.05 + a, i * 0.6283 + 0.578 + a, 'F9A02E') end dot(304, 116, 6, 'FFE2B0')
        oval(304, 66, 62, 10, blk) F.blob({ 264, 66, 262, 34, 282, 16, 326, 16, 346, 34, 344, 66 }, blk) rect(263, 54, 82, 7, '3A3436')
        dot(284, 108, 13, cream) dot(284, 108, 6.4, '3E7EB0') dot(284, 108, 3, blk) for i = -3, 3 do local q = math.pi / 2 + i * 0.3 for s = -1, 1, 2 do line({ 284 + math.cos(q) * 13, 108 + s * math.sin(q) * 13, 284 + math.cos(q) * 22, 108 + s * math.sin(q) * 22 }, blk, 2.4) end end dot(326, 108, 13, cream) dot(326, 108, 6.4, '3E7EB0') dot(326, 108, 3, blk) F.flow({ 286, 146, 306, 153, 326, 144 }, blk, 3)
        poly({ 378, 122, 404, 122, 400, 196, 382, 196 }, 'FFFFFF', 0.45) poly({ 379, 136, 403, 136, 400, 194, 382, 194 }, 'FFFFFF') line({ 164, 200, 196, 118 }, blk, 5) dot(197, 115, 5, 'D5D9DC') F.stamp(PAD - 2, 72, { size = 58, c = blk, c2 = cream, c3 = blk })
    end, paper = F.fade('FFF2DC', 'FBDFB2'),
}
