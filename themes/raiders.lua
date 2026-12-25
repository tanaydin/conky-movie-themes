-- Raiders of the Lost Ark (1981): yuvarlanan kaya, altın put, harita üstünde kırmızı rota
local _ENV = F.env()
local gold, leather, red, map = hex('F0BE4A'), hex('4A2C18'), hex('D23A22'), hex('E9D3A2')
theme {
    font = 'URW Bookman', data = 'Lato',
    text = hex('3A2413'), dim = hex('7E5E3A'), label = hex('8A3A14'), accent = hex('B02A12'), warn = hex('A05A00'), crit = red,
    bars = { hex('C98A1E'), hex('5E7F5A'), hex('A8562A'), hex('6E7C8A'), red }, net = { hex('5E7F5A'), red },
    names = { system = 'The Well of Souls', net = 'Flight Path', io = 'Warehouse Crates', proc = 'Rival Archaeologists', weather = 'Cairo to Nepal' },
    core = function(i) return 'Crate ' .. i end, title_h = 26, title = rule_title(hex('8A3A14'), hex('7E5E3A'), hex('B08A52'), nil, 15),
    -- kırmızı rota ve uçak
    bar = function(x, y, w, h, pct, c, ghost)
        local cy, ex = y + h / 2, x + 7 + (w - 9) * pct / 100 for i = 0, w // 7 do rect(x + i * 7, cy - 0.6, 3.5, 1.2, hex('A88A5E')) end if ghost > pct then rect(x, cy - 1, w * ghost / 100, 2, c, 0.4) end
        line({ x + 1, cy, ex, cy }, c, 2.6) dot(x + 1.5, cy, 2.6, c) poly({ ex + 4, cy, ex - 4, cy - 1.6, ex - 7, cy - 4, ex - 7, cy + 4, ex - 4, cy + 1.6 }, hex('3A2413')) poly({ ex + 1, cy, ex - 2.6, cy - 5.6, ex - 4, cy - 5.6, ex - 2, cy, ex - 4, cy + 5.6, ex - 2.6, cy + 5.6 }, hex('3A2413'))
    end,
    clip = true, header_h = 196,
    header = function()
        grad(0, 0, W, 196, { { 0, hex('2A170C') }, { 1, hex('7A4A20') } }) glow(230, 130, 180, hex('F2A63A'), 0.55)
        for row = 0, 5 do for i = -1, 7 do F.frame(i * 64 + row % 2 * 32, row * 33, 62, 31, 3, hex('1C0F08'), 1.6, 0.5) end end
        poly({ 0, 172, 420, 186, 420, 196, 0, 196 }, hex('1C0F08'))
        local a = second() / 60 * 4 * math.pi at(330, 104, a, 1, 1, function() dot(0, 0, 76, hex('6E5A46')) glow(-20, -24, 66, hex('B89A78'), 0.7) local r = random(5) for i = 1, 13 do local q, d = r(0, 6.28), r(10, 62) oval(math.cos(q) * d, math.sin(q) * d, r(4, 12), r(3, 8), hex('4A3A2C'), 0.7, q) end F.flow({ -60, -30, -30, -10, -10, -34, 30, -20, 56, -44 }, hex('3A2C20'), 2) end) ring(330, 104, 76, hex('2A1E14'), 3)
        at(206, 178, 0, 1.35, 1.35, function() local c = hex('140A05') F.blob({ -4, -16, 2, -34, 12, -34, 8, -14 }, c) dot(3, -39, 4, c) oval(2, -41, 9.5, 2, c) rrect(-2.6, -47, 9, 6, 2, c) line({ 2, -16, -10, -10, -18, 0 }, c, 4) line({ 5, -16, 12, -8, 4, 1 }, c, 4) line({ 6, -30, -4, -22, -14, -26 }, c, 2.6) line({ 8, -30, 18, -22, 24, -30 }, c, 2.6) end)
        F.stamp(PAD - 2, 72, { size = 56, c = gold, c2 = hex('FFE3A0'), c3 = map, sub = 'URW Bookman' })
        at(30, 172, 0, 0.8, 0.8, function() F.blob({ -10, 6, -12, -10, -8, -26, 8, -26, 12, -10, 10, 6 }, gold) dot(-4, -17, 2.2, leather) dot(4, -17, 2.2, leather) rect(-4, -10, 8, 3, leather) end)
    end,
    paper = function(h) rect(0, 0, W, h, map) local r = random(12) for i = 1, 7 do local x, y = r(40, 380), r(230, h - 30) for k = 1, 4 do F.blob({ x - k * 26, y, x - k * 8, y - k * 15, x + k * 22, y - k * 9, x + k * 28, y + k * 7, x, y + k * 17 }, hex('C9A25E'), 0.05) end end for i = 1, 5 do rect(0, 196 + i * 130, W, 0.6, hex('A88A5E'), 0.4) rect(i * 78, 196, 0.6, h, hex('A88A5E'), 0.4) end end,
}
