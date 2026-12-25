-- Incendies (2010): çölde yanan otobüs, iki zarf, havuz mavisi, üç nokta
local _ENV = F.env()
local fire, sand, pool, dark, bone = hex('F0702A'), hex('E3C290'), hex('4EA0B4'), hex('241A16'), hex('F6EBDA')
theme {
    font = 'Lato Light', data = 'Lato', radius = 3,
    text = bone, dim = hex('B49C88'), label = hex('F0B07A'), accent = hex('FFB070'), warn = hex('F2B04A'), crit = hex('FF6C50'),
    bars = { fire, pool, sand, hex('A18C80'), hex('FF8A4A') }, net = { pool, fire },
    names = { system = 'The Notary', net = 'Two Letters', io = 'Prison Records', proc = 'One Plus One', weather = 'South of the Border' },
    title_h = 27, title = function(y, name, note) for i = 0, 2 do dot(PAD + 3 + i * 7.4, y + 11, 2.5, fire) end text(name, PAD + 28, y + 16.5, 18, bone, 'l') if note then text(note, W - PAD, y + 16, 10.5, hex('B49C88'), 'r', false, 'Lato') end rect(PAD, y + 22.5, W - 2 * PAD, 0.7, sand, 0.5) end,
    -- mühürlü zarflar
    bar = F.cells(15, function(x, y, h, c, a) rect(x, y + 0.6, 13, h - 1.2, c, a) line({ x, y + 1, x + 6.5, y + 6.6, x + 13, y + 1 }, dark, 1, 0.7) if a == 1 then dot(x + 6.5, y + 6.4, 1.5, bone) end end, hex('4A3A31'), 0.99),
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('7EA6B0') }, { 0.6, hex('EBCF9E') }, { 1, hex('D9AE72') } }) F.hills(101, 122, 12, 200, hex('C99E6C'), 1, 60) F.hills(102, 142, 5, 200, hex('D9B47E'), 1, 70, true) poly({ 180, 200, 268, 142, 280, 142, 330, 200 }, hex('B08A5E'))
        local r, t = random(103), second() for i = 0, 11 do local k = i / 11 dot(318 + k * 74 + math.sin(t / 4 + i) * 5, 96 - k * 88, 14 + k * 24, hex('2A211D'), 0.72 - k * 0.42) end
        at(306, 164, 0, 1, 1, function() rrect(-58, -44, 116, 42, 6, hex('E9E2D2')) rect(-58, -18, 116, 6, pool) for i = 0, 5 do rect(-52 + i * 18, -38, 14, 15, hex('FF8A2E')) end rect(50, -36, 8, 18, hex('3A2E28')) for _, x in ipairs({ -34, 34 }) do dot(x, 0, 10, dark) dot(x, 0, 4.6, hex('8E8478')) end local q = random(t + 7) for i = 0, 10 do local x, h_ = -52 + i * 10.4, q(18, 50) F.blob({ x - 7, -34, x - 5, -34 - h_ * 0.5, x + q(-4, 4), -34 - h_, x + 5, -34 - h_ * 0.5, x + 7, -34 }, i % 2 == 0 and fire or hex('FFA23A'), 0.93) F.blob({ x - 3, -30, x, -34 - h_ * 0.5, x + 3, -30 }, hex('FFE58A')) end glow(0, -50, 90, fire, 0.4) end)
        at(212, 176, 0, 1.15, 1.15, function() F.blob({ -9, 6, -9, -12, -3, -22, 5, -21, 10, -8, 14, 5 }, hex('3A2A34')) F.blob({ -7, -20, -6, -33, 4, -34, 7, -24, 3, -19 }, hex('3A2A34')) dot(2, -26, 4, hex('C99A78')) end)
        F.stamp(PAD - 2, 74, { size = 62, bold = false, c = dark, c2 = hex('A83A12'), c3 = dark, sub = 'Lato', tail = '' }) for i, x in ipairs({ PAD, PAD + 48 }) do at(x + 20, 166 + i * 4, i == 1 and -0.1 or 0.08, 1, 1, function() rect(-20, -12, 40, 25, bone) line({ -20, -12, 0, 3, 20, -12 }, hex('A8907A'), 1.1) dot(0, 2, 3, i == 1 and fire or pool) end) end
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('3A2A22') }, { 1, hex('1A120F') } }) end,
}
