-- Star Wars (1977): çift güneşin batışı, nem çiftliği, hedefleme bilgisayarı
local _ENV = F.env()
local sand, orange, navy = hex('F4D7A0'), hex('FF9A4A'), hex('1A1730')
theme {
    font = 'League Spartan', data = 'Lato',
    text = hex('FBEBD0'), dim = hex('B79BA0'), label = hex('FFD15C'), accent = hex('FFD15C'), warn = orange, crit = hex('FF6156'),
    bars = { hex('FFD15C'), hex('7FC8E8'), hex('E58A5A'), hex('B48FC9'), hex('FF7A52') }, net = { hex('7FC8E8'), orange },
    names = { system = 'MOISTURE FARM', net = 'REBEL TRANSMISSION', io = 'DROID MEMORY', proc = 'CANTINA PATRONS', weather = 'TWIN SUNS' },
    title_h = 24, title = rule_title(hex('FFD15C'), hex('B79BA0'), hex('7A5A6A')),
    -- hendekte yaklaşan hedef
    bar = function(x, y, w, h, pct, c, ghost)
        rect(x, y, w, 1, c, 0.4) rect(x, y + h - 1, w, 1, c, 0.4)
        if ghost > pct then rect(x, y + 3, w * ghost / 100, h - 6, c, 0.35) end
        rect(x, y + 3, w * pct / 100, h - 6, c) for i = 0, 10 do rect(x + (w - 1) * i / 10, y, 1, h, c, 0.35) end
        local ex = x + w * pct / 100 poly({ ex - 4, y - 1, ex + 4, y - 1, ex, y + 3.4 }, hex('FFFFFF')) poly({ ex - 4, y + h + 1, ex + 4, y + h + 1, ex, y + h - 3.4 }, hex('FFFFFF'))
    end,
    clip = true, header_h = 188,
    header = function()
        grad(0, 0, W, 188, { { 0, hex('2B2450') }, { 0.45, hex('B1507A') }, { 0.8, hex('FFAE5C') } })
        F.stars(3, 30, 0, 0, W, 60, hex('FFFFFF'))
        glow(300, 104, 110, hex('FFE0A0'), 0.8) dot(284, 106, 27, hex('FFF3D0')) glow(348, 74, 60, hex('FF8A5A'), 0.7) dot(348, 78, 17, hex('FFB08A'))
        F.hills(21, 140, 6, 188, hex('A2563F'), 1, 90, true) F.hills(8, 158, 5, 188, hex('5C2F38'), 1, 80, true)
        F.wedge(176, 160, 30, math.pi, 2 * math.pi, hex('D9A878')) F.wedge(176, 160, 30, 1.6 * math.pi, 2 * math.pi, hex('8E5C50'), 0.6) rrect(168, 144, 13, 17, 5, hex('3A1E28'))
        for i, x in ipairs({ 62, 116, 392 }) do rect(x, 122 + i * 3, 3, 42, hex('3A1E28')) rect(x - 4, 130 + i * 3, 11, 2.5, hex('3A1E28')) rect(x - 3, 137 + i * 3, 9, 2, hex('3A1E28')) end
        F.man(244, 168, 1, hex('24131F'), { coat = true }) line({ 239, 162, 236, 150 }, hex('24131F'), 2)
        text(clock(), PAD - 2, 66, 60, hex('FFF3D8'), 'l', true) text(date('%A %d %B'), PAD, 88, 16, hex('FFD9A0'), 'l', true) text(up() .. ', a long time ago', PAD, 106, 12, hex('FFE9CC'), 'l', false, 'Lato')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('33202E') }, { 1, hex('120E1C') } }) F.stars(12, 90, 0, 190, W, h, hex('FFE9CC'), 0.9) end,
}
