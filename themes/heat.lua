-- Heat (1995): gece mavisi Los Angeles, tepe manzarası, pist ışıkları, cam ev
local _ENV = F.env()
local blue, ice, amber = '2E6E9E', 'BFE4F6', 'F4B45A'
theme {
    font = 'Liberation Sans Narrow', data = 'Lato', upper = true, radius = 2,
    text = 'E3F0F6', dim = '7E9CAE', label = '8CCBE8', accent = 'BFE9FF', warn = amber, crit = 'FF6E58',
    bars = { '5AB0DC', amber, 'A9C6D4', '6E8EA2', 'F07A48' }, net = { '5AB0DC', amber },
    names = { system = 'Major Crimes Unit', net = 'Police Band', io = 'Bearer Bonds', proc = 'The Crew', weather = 'Pacific, 3 AM' }, title_h = 25,
    title = function(y, name, note) text(name, PAD, y + 15, 15, ice, 'l', true) if note then text(note, W - PAD, y + 14.5, 10, '7E9CAE', 'r', false, 'Lato') end for i = 0, 31 do dot(PAD + 2 + i * 12.1, y + 20.6, 1.2, i % 4 == 0 and amber or '5AB0DC', i % 4 == 0 and 1 or 0.7) end end,
    -- iniş pisti
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 0.6, w, h - 1.2, '14293A') for i = 0, w // 7 do local p = i * 7 / w * 100 local on = p < pct dot(x + 2 + i * 7, y + 1.8, 1.2, on and c or '3E5A6C') dot(x + 2 + i * 7, y + h - 1.8, 1.2, on and c or '3E5A6C') if i % 2 == 0 then rect(x + i * 7, y + h / 2 - 0.6, 7, 1.2, (on or p < ghost) and c or '2A4456', on and 0.9 or 0.45) end end end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '06121E' }, { 0.45, '1E4E74' }, { 1, '0A1A28' } }) local r = random(301) for i = 1, 520 do local k = r() ^ 1.6 local y = 88 + k * 92 dot(r(0, W), y, 0.5 + k * 1.2, r() > 0.35 and amber or ice, 0.35 + r() * 0.6) end for i = -5, 6 do line({ 260 + i * 8, 90, 260 + i * 74, 184 }, amber, 0.8, 0.35) end
        for i = 0, 3 do local x, y = 210 + i * 60 - second() * 0.5, 30 + i * 9 dot(x, y, 1.6, 'FFFFFF') glow(x, y, 9, ice, 0.8) end
        rect(238, 40, 3, 150, '030A10') rect(330, 40, 3, 150, '030A10') rect(416, 40, 4, 150, '030A10') rect(236, 36, 190, 5, '030A10') rect(232, 180, 190, 22, '030A10') rect(236, 158, 184, 1.6, '030A10') at(286, 182, 0, 1.9, 1.9, function() F.blob({ -9, 0, -11, -22, -5, -30, 5, -30, 11, -22, 9, 0 }, '030A10') dot(0, -36, 5.4, '030A10') line({ 9, -24, 20, -14, 16, -11 }, '030A10', 4) end)
        F.stamp(PAD - 2, 72, { size = 64, c = 'E9F6FC', c2 = '5AB0DC', c3 = 'C2D8E4', upper = true })
    end, paper = F.fade('0F2434', '060E16'),
}
