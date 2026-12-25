-- Back to the Future (1985): zaman devreleri paneli, akı kapasitörü, alevli lastik izleri
local _ENV = F.env()
local red, green, amber, metal = hex('FF4334'), hex('4BF06A'), hex('FFB62E'), hex('3B4048')
theme {
    font = 'Lato Black', data = 'Liberation Sans', radius = 6,
    text = hex('EFF2F5'), dim = hex('A3ACB8'), label = amber, accent = amber, warn = amber, crit = red,
    bars = { green, amber, hex('55B8FF'), hex('C58CFF'), red }, net = { green, amber },
    names = { system = '1.21 GIGAWATTS', net = 'LIGHTNING WIRE', io = 'PLUTONIUM', proc = 'HILL VALLEY', weather = 'STORM AT 10:04' },
    title_h = 25,
    title = function(y, name, note) rrect(PAD - 4, y + 1, 218, 18, 2, hex('8E1712')) text(name, PAD + 4, y + 14.5, 11, hex('FFFFFF')) if note then text(note, W - PAD, y + 15, 10.5, hex('A3ACB8'), 'r', false, 'Liberation Sans') end end,
    -- hız göstergesi LED'leri
    bar = F.cells(6, function(x, y, h, c, a) rect(x, y + 0.5, 4, h - 1, c, a) end, hex('15181C')),
    header_h = 214,
    header = function()
        rrect(12, 12, 292, 190, 5, hex('23272D')) frame(12, 12, 292, 190, 5, hex('6A727E'), 1.4)
        for i, x in ipairs({ 18, 298 }) do for _, y in ipairs({ 18, 196 }) do dot(x, y, 2, hex('8C95A3')) end end
        local up_h = 0 local rows = { { 'DESTINATION TIME', red, date('%b'):upper(), date('%d'), '2015', '04:29' }, { 'PRESENT TIME', green, date('%b'):upper(), date('%d'), date('%Y'), clock() }, { 'LAST TIME DEPARTED', amber, 'NOV', '05', '1955', '06:15' } }
        for i, q in ipairs(rows) do
            local y, x = 20 + (i - 1) * 60, 24
            for k, w_ in ipairs({ 62, 42, 74, 78 }) do rrect(x, y + 4, w_, 32, 2, hex('0B0D0F')) text(q[k + 2], x + w_ / 2, y + 29, 23, q[2], 'c', true, 'JetBrainsMono Nerd Font') x = x + w_ + 4 end
            rrect(94, y + 40, 128, 13, 1, hex('0B0D0F')) text(q[1], 158, y + 49.6, 7.4, hex('FFFFFF'), 'c')
        end
        rrect(314, 12, 94, 118, 5, hex('5A6270')) rrect(321, 19, 80, 104, 9, hex('121519'))      -- akı kapasitörü
        local t = second()
        for i, p in ipairs({ { 335, 37 }, { 387, 37 }, { 361, 110 } }) do line({ 361, 74, p[1], p[2] }, hex('CFE8FF'), 3, 0.4)
            for k = 0, 3 do local f = 1 - ((t + k) % 4) / 4 local x, y = 361 + (p[1] - 361) * f, 74 + (p[2] - 74) * f glow(x, y, 9, hex('BFE4FF'), 0.8) dot(x, y, 2.6, hex('FFFFFF')) end end
        glow(361, 74, 34, hex('FFF6D8'), 0.8)
        text('88', 361, 168, 30, red, 'c', true, 'JetBrainsMono Nerd Font') text('MPH', 361, 180, 8.5, hex('EFF2F5'), 'c') text(up(), 361, 199, 11, hex('A3ACB8'), 'c', false, 'Liberation Sans')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, metal }, { 1, hex('24282E') } }) for y = 0, h, 4 do rect(0, y, W, 1, hex('FFFFFF'), 0.025) end
        for _, x in ipairs({ 6, W - 14 }) do grad(x, h * 0.35, 8, h * 0.65, { { 0, hex('FF8A1E'), 0 }, { 1, hex('FF8A1E'), 0.55 } }) end end,
}
