-- Dune: Part Two (2024): kum tepeleri, çift ay, kum solucanı ve sürücüsü; baharat ışıltısı
local _ENV = F.env()
local spice, sand, dark = hex('F28A2E'), hex('F2D2A0'), hex('2A160C')
theme {
    font = 'Lato Light', data = 'Lato',
    text = hex('FCEBD2'), dim = hex('C79C76'), label = hex('FFB868'), accent = hex('FFC98A'), warn = hex('FFA030'), crit = hex('FF6E4A'),
    bars = { spice, hex('5FA8E8'), hex('E0B070'), hex('B08A70'), hex('FF6E3A') }, net = { hex('5FA8E8'), spice },
    names = { system = 'A R R A K I S', net = 'T H U M P E R', io = 'S P I C E   H A R V E S T', proc = 'S I E T C H   T A B R', weather = 'C O R I O L I S   S T O R M' },
    title_h = 25, title = function(y, name, note) text(name, PAD, y + 15, 13, hex('FFC98A'), 'l', false, 'Lato Medium') if note then text(note, W - PAD, y + 15, 10.5, hex('C79C76'), 'r', false, 'Lato') end grad(PAD, y + 20.5, W - 2 * PAD, 1.4, { { 0, spice }, { 1, spice, 0 } }, true) end,
    graph = area_graph,
    -- halkalı solucan gövdesi
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y + h - 1, w, 0.8, sand, 0.3) if ghost > pct then rrect(x, y + 2, w * ghost / 100, h - 4, 3, c, 0.3) end local l = w * pct / 100 if l < 4 then return end
        local n = math.max(1, math.floor(l / 5)) for i = 0, n - 1 do rrect(x + i * l / n, y + 1 + (i == 0 and 2 or i == 1 and 1 or 0), l / n - 0.9, h - 2 - (i == 0 and 4 or i == 1 and 2 or 0), 1.2, c, 0.75 + i % 2 * 0.25) end oval(x + l - 0.5, y + h / 2, 1.8, 3.6, dark)
    end,
    clip = true, header_h = 200,
    header = function()
        grad(0, 0, W, 200, { { 0, hex('B5531E') }, { 0.6, hex('F2A65A') }, { 1, hex('FBD9A0') } }) dot(352, 38, 15, hex('FFF0D0'), 0.9) dot(384, 58, 8, hex('FFF0D0'), 0.75) glow(230, 110, 150, hex('FFF0D0'), 0.5)
        F.blob({ -40, 150, 60, 138, 170, 124, 290, 140, 460, 118, 460, 240, -40, 240 }, hex('D98A44'))
        -- solucan
        F.blob({ 196, 184, 218, 130, 262, 92, 312, 86, 336, 98, 340, 122, 322, 138, 288, 146, 268, 172, 262, 196 }, hex('7A4424')) for i = 0, 9 do local k = i / 9 local x, y = 214 + k * 100, 172 - math.sin(k * 1.5) * 72 curve(x, y - 10 - k * 2, x + 14, y - 2, x + 18, y + 22, x + 12 + k * 6, y + 34 + k * 6, hex('4E2814'), 1.8, 0.8) end
        oval(332, 110, 13, 23, hex('2A120A'), 1, 0.12) for i = 0, 15 do local a = i * math.pi / 8 line({ 332 + math.cos(a) * 12, 110 + math.sin(a) * 21, 332 + math.cos(a) * 6, 110 + math.sin(a) * 11 }, hex('F2D2A0'), 1) end
        F.man(276, 92, 0.62, dark, { coat = true }) line({ 279, 76, 300, 88 }, dark, 1) line({ 273, 76, 296, 92 }, dark, 1)
        F.blob({ -40, 182, 80, 166, 200, 178, 300, 166, 460, 184, 460, 260, -40, 260 }, hex('A85A28')) F.blob({ -40, 182, 80, 166, 200, 178, 130, 184, 60, 200, -40, 230 }, hex('7A3C1A')) for i = 0, 5 do glow(214 + i * 18, 178 - i % 2 * 6, 22, sand, 0.6) end
        F.stamp(PAD - 2, 76, { size = 64, c = hex('FFF4E0'), bold = false, c2 = dark, c3 = dark, sub = 'Lato' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('5E2E16') }, { 1, hex('24120A') } }) for i = 0, 9 do local y = 230 + i * 80 F.flow({ -10, y, 110, y - 16, 240, y + 10, 430, y - 12 }, spice, 1, 0.12) end local r = random(4) for i = 1, 90 do dot(r(0, W), r(200, h), r(0.4, 1.2), hex('FFB050'), r(0.15, 0.6)) end end,
}
