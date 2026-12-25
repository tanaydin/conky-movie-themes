-- City of God (2002): tepeye tırmanan renkli evler, uçurtma, Rio güneşi
local _ENV = F.env()
local sun, brick, cream = hex('FFB52E'), hex('C2532B'), hex('FFF0D2')
local PAL = { hex('D9693A'), hex('E8A33D'), hex('3F9C93'), hex('C94F3D'), hex('7FA650'), hex('E3C27A'), hex('4D7FA8') }
theme {
    font = 'League Spartan', data = 'Lato',
    text = cream, dim = hex('C9A27C'), label = sun, accent = hex('FFD25E'), warn = hex('FFA02E'), crit = hex('FF6F4F'),
    bars = { hex('E8703A'), hex('3FB0A2'), sun, hex('8FB95A'), hex('F0594A') }, net = { hex('3FB0A2'), sun },
    names = { system = 'Cidade de Deus', net = 'Walkie-Talkies', io = 'Film Rolls', proc = 'The Runts', weather = 'Rio Sky' },
    title_h = 25, title = F.tag_title(function(i) return PAL[i] end, hex('2A130A'), { size = 14 }),
    -- yan yana evler; dolu olanın ışığı yanar
    bar = F.cells(14, function(x, y, h, c, a, i)
        local t = i % 3 * 2
        rect(x, y + t, 12.5, h - t, c, a) rect(x - 0.5, y + t, 13.5, 1.5, hex('2A130A'), 0.5)
        rect(x + 4.5, y + 5, 4, 3.5, a == 1 and hex('FFF3B0') or hex('1E0D07'), a)
    end, hex('4A2A1C'), 0.99),
    clip = true, header_h = 186,
    header = function()
        grad(0, 0, W, 186, { { 0, hex('F6C667') }, { 0.6, hex('EE8A3C') }, { 1, hex('B8472A') } })
        dot(330, 52, 30, hex('FFF2C4')) glow(330, 52, 90, hex('FFF2C4'), 0.7)
        F.hills(5, 96, 16, 186, hex('A24A35'), 0.8, 70, true)
        local r = random(9)
        for row = 0, 4 do for i = -1, 14 do
            local x, w_, h = i * 32 + r(-5, 5) + row * 7, r(28, 38), r(24, 34)
            local y = 186 + math.max(0, 190 - x) * 0.028 * (4 - row) - (4 - row) * 17 - math.max(0, (x - 150) * 0.07) * (4 - row) / 2
            rect(x, y - h, w_, h + 20, PAL[1 + math.floor(r(0, 6.99))]) rect(x - 1, y - h, w_ + 2, 3, hex('4B2013'))
            rect(x + 6, y - h + 9, 6, 7, hex('2A130A')) rect(x + 19, y - h + 9, 6, 7, r() > 0.6 and hex('FFE58A') or hex('2A130A'))
        end end
        local k = math.sin(second() * 0.6) * 6      -- uçurtma
        F.flow({ 236, 130, 246, 84, 262 + k, 40 }, cream, 0.8, 0.9)
        at(262 + k, 32, 0.5, 1, 1, function() poly({ 0, -15, 11, 0, 0, 17, -11, 0 }, hex('D8332A')) poly({ 0, -15, 11, 0, 0, 0 }, hex('FFD25E')) poly({ 0, 17, -11, 0, 0, 0 }, hex('2C7F78')) end)
        text(clock(), PAD - 2, 62, 62, hex('3A160B'), 'l', true)
        text(date('%A %d %B'), PAD, 83, 16, hex('3A160B'), 'l', true) text(up(), PAD, 99, 12, hex('3A160B'), 'l', false, 'Lato')
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('34180F') }, { 1, hex('1C0C08') } }) end,
}
