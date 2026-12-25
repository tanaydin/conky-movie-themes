-- Inception (2010): kendi üstüne katlanan şehir, hiç durmayan topaç, iç içe rüyalar
local _ENV = F.env()
local pale, steel, amber = hex('E8EDF0'), hex('7D96A6'), hex('E8A84A')
local blocks = {}
do local r, x = random(33), 0 while x < W do local w = r(14, 30) blocks[#blocks + 1] = { x, w, r(14, 54) } x = x + w + 2 end end
local function city(c, lit)
    for i, b in ipairs(blocks) do
        rect(b[1], -b[3], b[2], b[3], c)
        for wy = 5, b[3] - 5, 6 do for wx = 3, b[2] - 4, 5 do if (i * 7 + wy * 3 + wx) % 4 < 2 then rect(b[1] + wx, -b[3] + wy, 2, 2.6, lit, 0.7) end end end
    end
end
theme {
    font = 'Lato Light', data = 'Lato', radius = 3,
    text = pale, dim = hex('91A5B2'), label = hex('B9CBD6'), accent = amber, warn = hex('FFB23E'), crit = hex('FF7362'),
    bars = { amber, hex('8FB4C8'), hex('6F93A8'), hex('8D87A8'), hex('E07A48') }, net = { hex('8FB4C8'), amber },
    names = { system = 'DREAM ARCHITECTURE', net = 'SHARED DREAMING', io = 'THE VAULT', proc = 'THE TEAM', weather = 'LIMBO' },
    core = function(i) return 'Level ' .. i end,
    title_h = 24,
    title = function(y, name, note, i)
        for k = 0, 2 do frame(PAD + k * 2.6, y + 3 + k * 2.6, 15 - k * 5.2, 15 - k * 5.2, 0, amber, 1, 1 - k * 0.2) end
        text(name, PAD + 24, y + 15.5, 13.5, pale, 'l', false, 'Lato Medium')
        if note then text(note, W - PAD, y + 15.5, 10.5, hex('91A5B2'), 'r', false, 'Lato') end
    end,
    graph = area_graph,
    -- iç içe geçen katmanlar
    bar = function(x, y, w, h, pct, c, ghost)
        for k = 0, 2 do frame(x + k * 3 + 0.5, y + k * 1.8 + 0.5, w - k * 6 - 1, h - k * 3.6 - 1, 0, steel, 0.8, 0.55 - k * 0.12) end
        if ghost > pct then rect(x, y, w * ghost / 100, h, c, 0.25) end
        for k = 0, 2 do local l = w * pct / 100 - k * 6 if l > 0 then rect(x + k * 3, y + k * 1.8, l, h - k * 3.6, c, 0.4 + k * 0.1) end end
    end,
    header_h = 186,
    header = function()
        grad(0, 0, W, 186, { { 0, hex('2A3C48') }, { 0.5, hex('A9BFCB') }, { 1, hex('2A3C48') } })
        at(0, 0, 0, 1, -1, function() city(hex('16232C'), hex('F0C27A')) end)      -- yukarıdan sarkan yarı
        at(0, 186, 0, 1, 1, function() city(hex('111B22'), hex('F0C27A')) end)
        text(clock(), 196, 114, 62, hex('0E1820'), 'c', false, 'Lato Hairline') text(clock(), 196, 114, 62, hex('0E1820'), 'c')
        -- topaç
        local t = second()
        at(352, 116, math.sin(t * 1.7) * 0.09, 1, 1, function()
            oval(0, 19, 18, 3, hex('0E1820'), 0.4)
            rect(-1.2, -26, 2.4, 14, hex('5A6A74'))
            poly({ -4, -14, 4, -14, 7, -6, 21, -2, 14, 6, 3, 14, 0, 20, -3, 14, -14, 6, -21, -2, -7, -6 }, hex('6E7F8A'))
            poly({ -4, -14, 0, -14, 2, 14, 0, 20, -3, 14, -14, 6, -21, -2, -7, -6 }, hex('C9D5DC'), 0.75)
            line({ -20 + t % 4 * 11, -1, -14 + t % 4 * 9, 5 }, hex('FFFFFF'), 1.4, 0.9)
        end)
    end,
    footer = function(y) text(date() .. ',  ' .. up(), W / 2, y + 14, 12.5, pale, 'c', false, 'Lato') end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('2A3C48') }, { 0.22, hex('15212A') }, { 1, hex('0D151B') } }) end,
}
