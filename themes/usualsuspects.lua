-- The Usual Suspects (1995): boy çizgili duvar önünde beş siluet, kırık kahve fincanı
local _ENV = F.env()
local wall, ink, amber = hex('D9D2BE'), hex('1C1D22'), hex('E2A33C')
theme {
    font = 'Courier 10 Pitch', data = 'Liberation Sans',
    text = hex('EDE8DA'), dim = hex('9FA0A2'), label = hex('D9D2BE'), accent = amber, warn = hex('F0A03A'), crit = hex('F2664E'),
    bars = { hex('D9D2BE'), amber, hex('8FA9B8'), hex('A8937A'), hex('D9764A') }, net = { hex('8FA9B8'), amber },
    names = { system = 'The Line-Up', net = 'Redfoot Calling', io = 'Pier 12 Evidence', proc = 'Suspects', weather = 'San Pedro Harbor' },
    core = function(i) return 'No. ' .. i end, title_h = 25, title = rule_title(amber, hex('9FA0A2'), hex('55565C'), nil, 15),
    mark = function(i, x, y, c) rrect(x, y - 9.5, 15, 12, 1.5, c == amber and amber or hex('55565C')) text(i, x + 7.5, y, 10, c == amber and ink or hex('EDE8DA'), 'c', true, 'Liberation Sans') return 22 end,
    -- cetvel
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h - 1, w, 1, hex('6A6A6E')) if ghost > pct then rect(x, y + 5, w * ghost / 100, h - 6, c, 0.35) end rect(x, y + 5, w * pct / 100, h - 6, c)
        for i = 0, w // 6 do rect(x + i * 6, y + (i % 5 == 0 and 0 or 2.5), 0.9, i % 5 == 0 and 5 or 2.5, hex('B9B7AE')) end
    end,
    clip = true, header_h = 194,
    header = function()
        rect(0, 0, W, 194, wall) glow(290, 60, 190, hex('FFFBEA'), 0.7)
        for i = 0, 6 do rect(0, 26 + i * 22, W, i % 2 == 0 and 2.4 or 1, hex('5C6A78'), i % 2 == 0 and 0.8 or 0.45) if i % 2 == 0 then text(({ "6'6", "6'0", "5'6", "5'0" })[i // 2 + 1], 414, 23 + i * 22, 12, hex('5C6A78'), 'r', true) end end
        rect(0, 182, W, 12, hex('6A655A'))
        for i, q in ipairs({ { 190, 2.6, 1 }, { 234, 2.95 }, { 278, 2.75, nil, 1 }, { 322, 3.05 }, { 368, 2.5, 1 } }) do F.man(q[1] + 5, 188, q[2], hex('5C6A78')) end
        for i, q in ipairs({ { 190, 2.6, 1 }, { 234, 2.95 }, { 278, 2.75, nil, 1 }, { 322, 3.05 }, { 368, 2.5, 1 } }) do F.man(q[1], 188, q[2], i % 2 == 0 and hex('26272E') or ink, { coat = q[3], hat = q[4] }) end
        F.stamp(PAD - 4, 78, { size = 50, c = ink, c2 = hex('9A4A1E'), c3 = ink, tail = '' })
        rrect(PAD - 2, 150, 124, 24, 2, ink) text('SUSPECT ' .. second() % 5 + 1, PAD + 60, 167, 15, wall, 'c', true)
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2A2B31') }, { 1, hex('17181C') } }) for i, p in ipairs({ { 330, 0.52 }, { 80, 0.83 } }) do ring(p[1], h * p[2], 26, hex('8A5A2A'), 3, 0.16) ring(p[1], h * p[2], 24, hex('8A5A2A'), 1, 0.12) end end,
}
