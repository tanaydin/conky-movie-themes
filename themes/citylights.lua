-- City Lights (1931): gece sokağı, lamba, çiçekçi kız; tek renk çiçek
local _ENV = F.env()
local silver, night, rose = hex('E6E8EC'), hex('14161C'), hex('E8607A')
theme {
    font = 'P052', data = 'P052',
    text = silver, dim = hex('9298A4'), label = hex('C9CEDA'), accent = rose, warn = hex('E8B070'), crit = hex('F2706A'),
    bars = { silver, hex('B4BAC6'), hex('8E95A4'), hex('70778A'), rose }, net = { silver, rose },
    names = { system = 'The Big City', net = 'Trolley Lines', io = 'The Millionaire’s Safe', proc = 'Passers-by', weather = 'Evening on the Corner' },
    title_h = 26, title = function(y, name, note) text(name, PAD, y + 16, 16.5, silver, 'l', true, nil, true) if note then text(note, W - PAD, y + 16, 11, hex('9298A4'), 'r') end F.flow({ PAD, y + 22, PAD + 120, y + 20.5, PAD + 260, y + 23, W - PAD, y + 21.5 }, hex('70778A'), 1.2) end,
    graph = area_graph,
    -- şehir ışıkları: yanan ampuller
    bar = F.cells(9, function(x, y, h, c, a) if a == 1 then glow(x + 4, y + 5.5, 8, c, 0.4) end dot(x + 4, y + 5.5, 2.8, c, a) end, hex('3A3F4C'), 0.98),
    clip = true, header_h = 194,
    header = function()
        grad(0, 0, W, 194, { { 0, hex('0C0E14') }, { 1, hex('3C4252') } }) F.city(44, 164, 50, 130, hex('1E222C'), hex('E9EBF0'), 24, 44) grad(0, 0, 230, 164, { { 0, night, 0.95 }, { 0.7, night, 0.8 }, { 1, night, 0 } }, true)
        rect(0, 164, W, 30, hex('2A2E39')) rect(0, 163, W, 2, hex('6A7080'))
        rect(250, 62, 4, 104, hex('05060A')) rrect(244, 158, 16, 8, 2, hex('05060A')) poly({ 243, 62, 261, 62, 258, 42, 246, 42 }, hex('FFF7E0')) poly({ 240, 42, 264, 42, 252, 32 }, hex('05060A')) glow(252, 52, 110, hex('FFF7E0'), 0.55) oval(252, 170, 80, 8, hex('FFF7E0'), 0.25)
        F.man(300, 180, 1.9, hex('05060A'), { coat = true, hat = true, arm = { 14, -22 } }) line({ 284, 138, 276, 178 }, hex('05060A'), 2)      -- melon şapka, baston
        at(362, 180, 0, 1, 1, function() F.blob({ -20, 0, -14, -26, -8, -48, 6, -50, 14, -26, 22, 0 }, hex('9AA2B4')) dot(-2, -58, 8, hex('DDE1EA')) F.blob({ -11, -56, -8, -68, 6, -68, 9, -54, 3, -62 }, hex('4A5060')) line({ -6, -42, -26, -34 }, hex('DDE1EA'), 3) end) line({ 336, 146, 331, 134 }, hex('6A9A6A'), 1.4) dot(330, 131, 4.6, rose) dot(330, 131, 2, hex('B0304C'))
        for i = 0, 5 do dot(388 + i % 3 * 8, 168 - i // 3 * 6, 4.4, hex('C8CDD8')) end poly({ 380, 170, 412, 170, 406, 186, 386, 186 }, hex('6A5A4A'))
        F.stamp(PAD - 2, 70, { size = 60, c = silver, c2 = rose, c3 = hex('C9CEDA'), sub = 'P052' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('20232D') }, { 1, hex('101218') } }) end,
    overlay = function(h) local r = random(second() + 11) for i = 1, 10 do dot(r(0, W), r(0, h), r(0.4, 1.2), silver, 0.25) end rect(r(0, W), 0, 0.6, h, silver, 0.10) end,
}
