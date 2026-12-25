-- The Lives of Others (2006): makaralı teyp, kulaklık, gri-yeşil çatı katı, kırmızı şerit
local _ENV = F.env()
local green, amber, bg, red = hex('9DB28A'), hex('E2B25A'), hex('23292A'), hex('C8402E')
theme {
    font = 'Nimbus Mono PS', data = 'Liberation Sans', radius = 2,
    text = hex('DEE2D4'), dim = hex('929C92'), label = green, accent = amber, warn = hex('E89A3E'), crit = hex('F0664E'),
    bars = { green, amber, hex('8AA3AC'), hex('A69684'), red }, net = { green, red },
    names = { system = 'Operation Lazlo', net = 'Wiretap', io = 'Reel Archive', proc = 'Under Observation', weather = 'East Berlin' },
    core = function(i) return 'Mic ' .. i end, title_h = 26,
    title = function(y, name, note) rect(PAD - 6, y + 1, W - 2 * PAD + 12, 20, hex('D8D2BA')) text(name, PAD, y + 16, 15.5, hex('23292A'), 'l', true) if note then text(note, W - PAD, y + 15.5, 10, hex('4A5250'), 'r', false, 'Liberation Sans') end rect(PAD - 6, y + 1, 3, 20, red) end, note = hex('4A5250'),
    -- VU ibresi
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y - 0.5, w, h + 1, 2, hex('E6DFC4')) rect(x + w * 0.8, y + 1, w * 0.2 - 2, 3, red, 0.75) for i = 0, 20 do rect(x + 2 + (w - 5) * i / 20, y + 1, 0.8, i % 5 == 0 and 5 or 3, hex('23292A')) end
        if ghost > pct then rect(x + 1, y + h - 3, (w - 2) * ghost / 100, 2.4, c, 0.4) end rect(x + 1, y + h - 3, (w - 2) * pct / 100, 2.4, hex('5E7350')) local ex = x + 2 + (w - 5) * pct / 100 rect(ex - 0.7, y - 0.5, 1.8, h + 1, hex('B02A1A'))
    end,
    clip = true, header_h = 198,
    header = function()
        grad(0, 0, W, 198, { { 0, hex('4A5450') }, { 1, hex('2A3130') } }) poly({ 200, 0, 420, 0, 420, 60 }, hex('1C2221'), 0.6) glow(300, 30, 130, hex('E9DFA8'), 0.25)
        rrect(188, 40, 218, 144, 5, hex('1A1F20')) rrect(192, 44, 210, 136, 4, hex('8E978C')) rrect(198, 50, 198, 92, 3, hex('5E6862'))
        local a = second() / 60 * 10 * math.pi for i, x in ipairs({ 246, 348 }) do local R = i == 1 and 32 or 23 dot(x, 94, 40, hex('C9CFC4')) dot(x, 94, R + 3, hex('4A2A1C')) dot(x, 94, 13, hex('C9CFC4')) for k = 0, 2 do local q = a + k * 2.094 at(x + math.cos(q) * 27, 94 + math.sin(q) * 27, q, 1, 1, function() oval(0, 0, 8, 7, hex('5E6862'), 0.85) end) end dot(x, 94, 4, hex('1A1F20')) end
        line({ 214, 120, 262, 148, 332, 148, 376, 122 }, hex('4A2A1C'), 1.6) rrect(280, 138, 34, 16, 2, hex('1A1F20')) for i = 0, 4 do rrect(204 + i * 17, 160, 14, 14, 2, i == 0 and red or hex('23292A')) end rrect(330, 156, 64, 20, 2, hex('F2E9C4')) line({ 362, 176, 362 + math.sin(second() * 1.7) * 18, 160 }, red, 1.4) for i = -4, 4 do rect(362 + i * 6, 158, 1, 3, hex('23292A')) end if second() % 2 == 0 then glow(300, 167, 10, red, 0.9) end dot(300, 167, 3.4, red)
        curve(36, 178, 34, 138, 92, 138, 90, 178, hex('12181A'), 5) rrect(26, 168, 17, 25, 6, hex('12181A')) rrect(83, 168, 17, 25, 6, hex('12181A')) F.flow({ 92, 190, 120, 196, 150, 176, 190, 178 }, hex('12181A'), 2)
        F.stamp(PAD - 3, 62, { size = 52, c = hex('F0EEDC'), c2 = amber, c3 = hex('D3D8C8'), day = 18, tail = ', HGW XX/7' })
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, bg }, { 1, hex('161B1C') } }) end,
}
