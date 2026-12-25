-- For a Few Dollars More (1965): taş daire düello, köstekli saat, kırmızı güneş, ödül ilanları
local _ENV = F.env()
local red, dust, blk = 'D8381E', 'F2C888', '1E100A'
local function gunman(x, y, s, c, f) at(x, y, 0, s * (f and -1 or 1), s, function() line({ -3, -22, -8, -10, -9, 0 }, c, 5) line({ 3, -22, 8, -10, 9, 0 }, c, 5) F.blob({ -13, -20, -10, -46, -4, -51, 5, -51, 11, -46, 14, -20, 0, -15 }, c) line({ 10, -44, 17, -32, 14, -22 }, c, 4) dot(0, -57, 5, c) oval(0, -60, 13, 2.4, c) F.blob({ -6, -60, -5, -69, 0, -67, 5, -69, 6, -60 }, c) end) end
theme {
    font = 'URW Bookman', data = 'Lato', radius = 2,
    text = 'FBE9C8', dim = 'C49E78', label = 'F6BE6A', accent = 'FFD88A', warn = 'F4A43C', crit = 'FF6A48',
    bars = { 'E8582E', 'F2C06A', '9AB09A', 'B08A6E', 'F08A3A' }, net = { '9AB09A', 'E8582E' },
    names = { system = 'El Paso Bank', net = 'Church Bells', io = 'The Strongbox', proc = 'Bounty Hunters', weather = 'Agua Caliente' }, title_h = 28,
    title = function(y, name, note) text(name:upper(), PAD, y + 16, 15, 'FBE9C8', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, 'C49E78', 'r', false, 'Lato') end rect(PAD, y + 21, F.INNER, 2.4, 'E8582E') rect(PAD, y + 25, F.INNER, 0.8, 'E8582E') end,
    bar = F.cells(10, function(x, y, h, c, a) oval(x + 4.4, y + h / 2, 4, 4.8, c, a) if a == 1 then ring(x + 4.4, y + h / 2, 2.6, blk, 0.7, 0.6) text('$', x + 4.4, y + 8.4, 7.6, blk, 'c', true) end end, '6A4028', 0.99),
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, 'C8321A' }, { 1, 'F8B45A' } }) dot(306, 92, 58, 'FBD98A') F.hills(501, 138, 12, 202, 'A8482A', 1, 60) rect(0, 150, W, 52, 'D89A5A') oval(306, 176, 104, 19, 'EBC08A') at(306, 176, 0, 1, 0.183, function() ring(0, 0, 104, '8E5A36', 5) end) for i = 0, 15 do local a = i * math.pi / 8 oval(306 + math.cos(a) * 104, 176 + math.sin(a) * 19, 6, 3.4, '8E5A36') end
        gunman(236, 186, 1.1, blk) gunman(376, 186, 1.1, blk, true) gunman(306, 166, 0.62, '6A2A18') local a = math.sin(second() * 0.9) * 0.22 at(306, 0, a, 1, 1, function() for i = 0, 8 do ring(0, 4 + i * 5, 2.6, 'F6DC9A', 1.3) end dot(0, 66, 18, 'E8B84A') dot(0, 66, 15, 'FFF6DC') for i = 0, 11 do local q = i * math.pi / 6 dot(math.cos(q) * 12, 66 + math.sin(q) * 12, 0.9, blk) end local q = second() / 60 * 6.283 - 1.571 line({ 0, 66, math.cos(q) * 11, 66 + math.sin(q) * 11 }, red, 1.2) line({ 0, 66, 0, 58 }, blk, 1.6) rect(-2.4, 45, 4.8, 4, 'E8B84A') end)
        F.stamp(PAD - 2, 72, { size = 58, c = blk, c2 = 'FFF2CC', c3 = blk }) for i = 0, 1 do at(44 + i * 52, 170, i == 0 and -0.08 or 0.07, 1, 1, function() rect(-20, -26, 40, 52, 'F6E3BA') text('WANTED', 0, -15, 7.6, blk, 'c', true) dot(0, 0, 7, blk) oval(0, -3, 12, 2, blk) rect(-5, -9, 10, 6, blk) text(i == 0 and '$10,000' or '$5,000', 0, 21, 8, red, 'c', true) end) end
    end, paper = F.fade('52281A', '27110A'),
}
