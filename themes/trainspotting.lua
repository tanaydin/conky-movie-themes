-- Trainspotting (1996): turuncu bant tipografi, siyah-beyaz kareler, koşan ikili, demiryolu, avize
local _ENV = F.env()
local org, blk, wht = 'FF6A1A', '111214', 'F4F4F0'
theme {
    font = 'Liberation Sans', data = 'Liberation Sans', radius = 0,
    text = '16181A', dim = '7A7C7E', label = 'D04A00', accent = 'D83A00', warn = 'A85200', crit = 'D01E10',
    bars = { org, '2A2C2E', '8E9294', '5E6A70', 'E03A2A' }, net = { '2A2C2E', org },
    names = { system = 'choose life', net = 'choose a fast line', io = 'choose good storage', proc = 'choose your friends', weather = 'choose Edinburgh' }, title_h = 27,
    title = function(y, name, note) rect(0, y + 2, W, 21, org) text(name, PAD, y + 18, 16.5, wht, 'l', true) if note then text(note, W - PAD, y + 16.5, 10.5, blk, 'r', true) end end,
    -- ray ve traversler
    bar = function(x, y, w, h, pct, c, ghost) for i = 0, w // 6 - 1 do local p = (i + 0.5) / (w // 6) * 100 rect(x + i * 6 + 1, y, 3, h, p <= pct and c or p <= ghost and c or 'CFD0CC', p > pct and p <= ghost and 0.4 or 1) end for k = 0, 1 do rect(x, y + 2 + k * 5.4, w, 1.4, 'A9ABA8') rect(x, y + 2 + k * 5.4, w * pct / 100, 1.4, blk) end end,
    clip = true, header_h = 202,
    header = function()
        rect(0, 0, W, 202, wht) for i = 0, 2 do local x = 186 + i * 78 rect(x, 0, 74, 160, ({ 'B9BCBC', 'DADCDA', 'A3A7A8' })[i + 1]) end rect(186, 160, 230, 42, org) text('EDINBURGH', 194, 179, 14, wht, 'l', true) text('platform 2', 194, 195, 11.5, blk, 'l', true) text(clock(), 408, 191, 23, wht, 'r', true)
        local t = second() for i, q in ipairs({ { 222, 1.75, 1 }, { 300, 1.95, -1 } }) do at(q[1], 158, 0, q[2], q[2], function() local s = (t % 2 == 0 and 1 or -1) * q[3] local c = i == 1 and blk or '2E3234' line({ -1, -20, -10 * s, -11, -18 * s, -8 }, c, 5) line({ 2, -20, 10 * s, -13, 7 * s, 0 }, c, 5) F.blob({ -7, -17, -8, -36, 0, -40, 8, -36, 7, -17 }, i == 1 and '5E6264' or blk) line({ 6, -34, 14, -26, 20, -32 }, c, 3.8) line({ -6, -34, -15, -28, -12, -19 }, c, 3.8) dot(1, -45, 5, 'E3E3DE') F.blob({ -5, -45, -4, -51, 4, -51, 6.4, -46, 1, -48 }, blk) dot(3, -44, 0.8, blk) line({ 1, -41.6, 4, -42 }, blk, 0.9) end) end
        at(379, 158, 0, 1, 1, function() rect(-28, -2, 56, 2, blk) F.blob({ -16, 0, -20, -28, -26, -46, 26, -46, 20, -28, 16, 0 }, 'FFFFFF') oval(0, -46, 27, 7, 'E3E5E3') oval(0, -46, 21, 4.6, 'A9C4CC') rrect(-24, -92, 48, 40, 5, 'FFFFFF') rect(-6, -86, 12, 4, 'B9BCBC') line({ -5, -48, -8, -66 }, 'C8A088', 7) line({ 6, -48, 9, -64 }, 'C8A088', 7) line({ 9, -64, 5, -72 }, 'C8A088', 4) end)
        rect(0, 0, 178, 202, org) text(clock(), PAD - 4, 68, 60, wht, 'l', true) text(date('%A'):lower(), PAD - 2, 92, 19, blk, 'l', true) text(date('%d %B %Y'):lower(), PAD - 2, 111, 13.5, wht, 'l', true) text(up(), PAD - 2, 127, 11.5, blk, 'l', true) for i = 0, 1 do line({ 0, 174 + i * 15, 178, 174 + i * 15 }, blk, 3) end for i = 0, 13 do rect(i * 14, 167, 5, 29, blk, 0.85) end
    end, paper = F.fade('F6F6F2', 'E6E7E2'),
}
