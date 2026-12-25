-- Eternal Sunshine of the Spotless Mind (2004): karlı kumsalda yatak, silinen anılar, değişen saç renkleri
local _ENV = F.env()
local tang, blueH, ice, navy, greenH = hex('FF7A2E'), hex('3E8EDC'), hex('E3EEF4'), hex('24344E'), hex('5EB07A')
theme {
    font = 'Quicksand', data = 'Lato', radius = 12,
    text = navy, dim = hex('6E8298'), label = hex('2A6CB0'), accent = hex('D2510E'), warn = hex('B06200'), crit = hex('CC3420'),
    bars = { tang, blueH, greenH, hex('A07AB8'), hex('E8503A') }, net = { blueH, tang },
    names = { system = 'Lacuna Inc.', net = 'Meet Me in Montauk', io = 'Memory Map', proc = 'Fading Memories', weather = 'Ice on the Charles' },
    title_h = 27, title = function(y, name, note, i) local c = ({ tang, blueH, greenH, hex('C84A8A'), tang, blueH })[i] text(name, PAD, y + 16, 16.5, c, 'l', true) if note then text(note, W - PAD, y + 16, 10.5, hex('6E8298'), 'r', false, 'Lato') end local r = random(i * 9) for k = 0, 44 do local f = k / 44 if r() > f * 0.75 then rrect(PAD + k * 8.5, y + 21, 6, 2, 1, c, 1 - f * 0.75) end end end,
    -- silinen anı: ucu parça parça kaybolur
    bar = function(x, y, w, h, pct, c, ghost)
        rrect(x, y + 1, w, h - 2, 4.5, hex('CBDAE4')) if ghost > pct then rrect(x, y + 1, w * ghost / 100, h - 2, 4.5, c, 0.3) end local l = w * pct / 100 if l < 2 then return end local b = l * 0.7 rrect(x, y + 1, math.max(2, b), h - 2, math.min(4.5, b / 2), c) if b > 8 then rect(x + b - 5, y + 1, 5, h - 2, c) end
        local r = random(math.floor(x + y * 7)) for i = 0, 9 do local k = i / 10 rrect(x + b + (l - b) * k, y + 1 + r() * (h - 6), (l - b) / 10 + 1.4 * (1 - k), 4 * (1 - k * 0.5), 1, c, 1 - k * 0.65) end
    end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, hex('A9C6D8') }, { 1, hex('F2F4F2') } }) rect(0, 104, W, 28, hex('6E9CB4')) for i = 0, 5 do F.flow({ -10, 110 + i * 4.4, 90, 108 + i * 4.4, 200, 112 + i * 4.4, 320, 108 + i * 4.4, 430, 111 + i * 4.4 }, hex('FFFFFF'), 1, 0.6) end grad(0, 0, 200, 134, { { 0, hex('C3D8E3'), 0.9 }, { 0.7, hex('C3D8E3'), 0.75 }, { 1, hex('C3D8E3'), 0 } }, true) F.blob({ -30, 230, -30, 134, 80, 126, 210, 134, 330, 126, 450, 134, 450, 230 }, hex('F6F8F8')) for i = 0, 3 do rect(204 + i * 9, 104, 2, 12 - i, hex('4A6478')) end
        at(372, 92, 0, 1, 1, function() rect(-28, -22, 56, 36, hex('D9DEDC')) poly({ -33, -21, 0, -44, 33, -21 }, hex('6A7A8A')) rect(-20, -12, 12, 12, hex('5A7488')) rect(-2, -12, 12, 26, hex('8E6A50')) local r = random(second() // 2 + 5) for i = 1, 26 do rect(r(4, 34), r(-44, 14), r(3, 9), r(2, 6), hex('C2D6E0'), 0.95) end end)      -- dağılan ev
        at(286, 176, -0.05, 1, 1, function() poly({ -54, -36, 50, -36, 68, 10, -66, 10 }, hex('FFFFFF')) poly({ -60, -8, 60, -8, 68, 10, -66, 10 }, hex('4A7AB0')) for i = 0, 5 do poly({ -58 + i * 21, -8, -48 + i * 21, -8, -50 + i * 22.6, 10, -61 + i * 22.6, 10 }, hex('F2C84A'), 0.75) end rect(-66, 10, 134, 6, hex('8E6A50')) for _, x in ipairs({ -62, 60 }) do rect(x, 14, 5, 12, hex('6A4A36')) end for _, x in ipairs({ -52, -2 }) do F.line({ x, -36, x, -54 }, hex('8E6A50'), 0.01, 0) end rrect(-56, -60, 108, 10, 4, hex('8E6A50')) for _, x in ipairs({ -54, 47 }) do rect(x, -56, 4, 24, hex('8E6A50')) end
            rrect(-42, -36, 38, 17, 7, hex('E6EEF2')) rrect(0, -36, 38, 17, 7, hex('E6EEF2')) dot(-20, -26, 7, hex('E8BC98')) F.blob({ -29, -25, -28, -35, -16, -37, -12, -29, -20, -32 }, hex('3A2A20')) dot(16, -26, 7, hex('F2CDB0')) F.blob({ 8, -18, 6, -32, 16, -38, 27, -31, 27, -16, 22, -24, 20, -32, 12, -30 }, tang) end)
        F.stamp(PAD - 2, 70, { size = 58, c = hex('FFFFFF'), c2 = hex('C8480E'), c3 = navy, gap = 0.9 }) for i, c in ipairs({ greenH, hex('E0405A'), tang, blueH }) do local x = 32 + (i - 1) * 34 F.blob({ x - 9, 190, x - 10, 172, x, 163, x + 10, 172, x + 9, 190, x + 5, 186, x + 5, 175, x - 5, 175, x - 5, 186 }, c, 1 - (i - 1) * 0.12) dot(x, 177, 5.6, hex('F2CDB0')) end
    end,
    paper = function(h) grad(0, 0, W, h, { { 0, hex('F2F6F8') }, { 1, hex('DDE8EE') } }) end,
    overlay = function(h) local t, r = second(), random(131) for i = 1, 50 do local x, y = (r(0, W) + math.sin(t / 4 + i) * 6) % W, (r(0, 200) + t * r(2, 7)) % 200 dot(x, y, r(0.7, 1.9), hex('FFFFFF'), 0.9) end end,
}
