-- Witness for the Prosecution (1957): mahkeme salonu, terazi, tek gözlük, mühürlü mektup
local _ENV = F.env()
local oak, cream, wine, gold = hex('5A3420'), hex('F3E7CC'), hex('8E1E2A'), hex('D9AE5A')
theme {
    font = 'C059', data = 'P052',
    text = hex('2C1A12'), dim = hex('7A6250'), label = wine, accent = wine, warn = hex('9A5A00'), crit = hex('B8202A'),
    bars = { wine, hex('8A6A3A'), hex('4E6A62'), hex('6A5A72'), hex('C0482E') }, net = { hex('4E6A62'), wine },
    names = { system = 'The Old Bailey', net = 'Letters from Christine', io = 'Exhibits', proc = 'The Dock', weather = 'London Fog' },
    core = function(i) return 'Juror ' .. i end, title_h = 27,
    title = function(y, name, note) text(name, PAD, y + 16, 16, wine, 'l', true) if note then text(note, W - PAD, y + 16, 11, hex('7A6250'), 'r', false, 'P052') end rect(PAD, y + 21.5, W - 2 * PAD, 2, wine) rect(PAD, y + 24.6, W - 2 * PAD, 0.6, wine) end,
    -- tartılan kanıt: ortasındaki nokta denge noktası
    bar = function(x, y, w, h, pct, c, ghost)
        local cy = y + h / 2 rect(x, cy - 0.5, w, 1, hex('B59A78')) if ghost > pct then rect(x, cy - 1.8, w * ghost / 100, 3.6, c, 0.35) end rect(x, cy - 1.8, w * pct / 100, 3.6, c) poly({ x + w / 2 - 3.5, y + h, x + w / 2 + 3.5, y + h, x + w / 2, cy + 1 }, hex('8A6A3A'))
        local ex = x + w * pct / 100 F.wedge(ex, cy - 0.6, 5, 0, math.pi, c) line({ ex - 5, cy - 0.6, ex, cy - 6, ex + 5, cy - 0.6 }, c, 0.9)
    end,
    clip = true, header_h = 198,
    header = function()
        rect(0, 0, W, 198, oak) for i = 0, 6 do rrect(i * 62 - 8, 8, 54, 96, 3, hex('6E4228')) F.frame(i * 62 - 2, 14, 42, 84, 2, hex('3E2214'), 1.6) end rect(0, 108, W, 6, hex('8A5A38')) rect(0, 150, W, 48, hex('3E2214')) rect(0, 146, W, 6, hex('8A5A38')) glow(290, 40, 160, hex('FFE2A8'), 0.35)
        local t = math.sin(second() * 0.6) * 0.10 rect(287, 44, 5, 104, gold) poly({ 268, 150, 311, 150, 300, 140, 279, 140 }, gold) dot(289.5, 40, 6, gold) at(289.5, 52, t, 1, 1, function() rrect(-68, -2.4, 136, 5, 2, gold) dot(0, 0, 5, gold) end)
        for s = -1, 1, 2 do local x, y = 289.5 + s * 66 * math.cos(t), 52 + s * 66 * math.sin(t) line({ x - 25, y + 50, x, y, x + 25, y + 50 }, gold, 1) F.wedge(x, y + 50, 27, 0, math.pi, gold) if s < 0 then rect(x - 14, y + 38, 28, 12, cream) line({ x - 14, y + 38, x, y + 45, x + 14, y + 38 }, hex('B59A78'), 1) dot(x, y + 45, 3, wine) else at(x, y + 48, -0.5, 1, 1, function() poly({ -2, -2, 20, -3.4, 24, 0, 20, 2, -2, 2 }, hex('DDE2E6')) rect(-15, -2.6, 13, 5.4, hex('3E2214')) end) end end
        ring(150, 160, 17, gold, 2.6) dot(150, 160, 15.6, hex('E9F4F4'), 0.35) line({ 141, 154, 148, 147 }, hex('FFFFFF'), 2, 0.8) F.flow({ 166, 166, 186, 184, 210, 176, 236, 188 }, gold, 1.3)
        rrect(8, 14, 178, 122, 3, cream) F.stamp(PAD - 1, 62, { size = 50, c = hex('2C1A12'), c2 = wine, sub = 'P052' })
    end,
    paper = function(h) rect(0, 0, W, h, cream) for y = 200, h, 22 do rect(0, y, W, 0.5, hex('C9B490'), 0.5) end rect(12, 198, 0.8, h, wine, 0.35) end,
}
