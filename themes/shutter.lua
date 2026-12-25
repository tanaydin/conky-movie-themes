-- Shutter Island (2010): kara ada ve deniz feneri, fırtına, feribot, kibrit, girdaplı deniz
local _ENV = F.env()
local beam, sea = 'FFE9A0', '2E4A54'
theme {
    font = 'Bitstream Charter', data = 'Liberation Sans', radius = 3,
    text = 'E4EAE8', dim = '8FA2A4', label = 'C4D4CC', accent = beam, warn = 'E8A650', crit = 'EE6C54',
    bars = { 'A9C4BE', beam, '7AA0AC', '8A8F8C', 'E0744A' }, net = { '7AA0AC', beam },
    names = { system = 'Ashecliffe', net = 'Severed Lines', io = 'Ward C', proc = 'Patient 67', weather = 'Hurricane Warning' }, title_h = 27,
    title = function(y, name, note, i) grad(PAD, y + 1, 250, 20, { { 0, beam, 0.22 }, { 1, beam, 0 } }, true) text(name, PAD + 6, y + 16, 16.5, 'E4EAE8', 'l', true) if note then text(note, W - PAD, y + 15.5, 10.5, '8FA2A4', 'r', false, 'Liberation Sans') end rect(PAD, y + 1, 2.4, 20, beam) end,
    -- fener huzmesi
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + h - 1, w, 1, '45585C') rect(x, y + 1, 3.6, h - 1, 'D5DAD6') rect(x, y + 4, 3.6, 2.2, 'C8402E') local l = (w - 5) * pct / 100 if ghost > pct then poly({ x + 5, y + 5, x + 5 + (w - 5) * ghost / 100, y + 0.6, x + 5 + (w - 5) * ghost / 100, y + h - 1.4 }, c, 0.25) end poly({ x + 5, y + 4, x + 5 + l, y + 0.6, x + 5 + l, y + h - 1.4, x + 5, y + 6 }, c) end,
    clip = true, header_h = 202,
    header = function()
        grad(0, 0, W, 202, { { 0, '1E2C32' }, { 1, '7E9490' } }) for i = 0, 6 do F.cloud(170 + i * 44, 14 + i % 3 * 13, 1.7, '2A3A40', 0.75) end if second() % 10 < 1 then line({ 236, 24, 226, 52, 240, 56, 222, 96 }, 'FFFFFF', 2.4) end
        local a = math.sin(second() * 0.25) * 0.16 at(338, 52, a, 1, 1, function() poly({ 0, -3, -360, -62, -360, 22, 0, 3 }, beam, 0.32) poly({ 0, -2, 160, -22, 160, 22, 0, 2 }, beam, 0.32) end)
        F.blob({ 196, 210, 214, 160, 250, 146, 280, 118, 306, 116, 330, 98, 360, 102, 384, 130, 412, 142, 440, 164, 440, 210 }, '10181A') poly({ 327, 104, 331, 60, 345, 60, 349, 104 }, 'C9CFC8') for i = 0, 1 do rect(329 - i, 70 + i * 16, 18 + i * 2, 7, '8E3A30') end rect(326, 56, 24, 4, '10181A') rect(332, 46, 12, 11, beam) glow(338, 52, 34, beam, 0.95) poly({ 329, 46, 347, 46, 338, 37 }, '10181A') rect(262, 114, 34, 18, '10181A') for i = 0, 3 do rect(265 + i * 8, 120, 4, 5, beam, i == second() // 3 % 4 and 0.9 or 0.4) end
        rect(0, 162, W, 40, sea) for i = 0, 3 do local o = second() * (i % 2 == 0 and 1 or -1) for k = -1, 13 do local x = k * 36 + o % 36 F.flow({ x, 170 + i * 10, x + 10, 163 + i * 10, x + 20, 166 + i * 10, x + 15, 171 + i * 10 }, 'C4D8D4', 1.4, 0.6) end end at(222, 178, 0.04, 1, 1, function() poly({ -28, 0, 30, 0, 22, 11, -22, 11 }, '10181A') rect(-14, -11, 28, 11, 'C9CFC8') rect(4, -22, 6, 12, '8E3A30') end)
        F.stamp(PAD - 2, 72, { size = 58, c = 'F0F2EC', c2 = beam, c3 = 'E4EAE8' }) line({ 26, 190, 60, 172 }, 'C9A878', 2.6) F.flame(62, 175, 0.75)
    end, paper = F.fade('24333A', '0F171A'), overlay = function(h) F.rain(60, 'D5E4E4', 0.3, 0, 202, 0.5) end,
}
