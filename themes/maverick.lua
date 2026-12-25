-- Top Gun: Maverick (2022): gün batımında jet, uçak gemisi, ses duvarı, HUD çizgileri
local _ENV = F.env()
local org, sky, blk, hud = 'FF8A3A', '4E86B0', '131820', '7CF0A0'
local function jet(x, y, s, c, rot) at(x, y, rot or 0, s, s, function() poly({ 46, 0, 30, -4, 12, -5, -4, -22, -13, -22, -7, -5, -24, -6, -32, -15, -38, -15, -34, 0, -38, 15, -32, 15, -24, 6, -7, 5, -13, 22, -4, 22, 12, 5, 30, 4 }, c) oval(20, 0, 8, 2, 'FFD9A0') end) end
theme {
    font = 'Liberation Sans Narrow', data = 'Liberation Sans', upper = true, radius = 3,
    text = 'F4EDE4', dim = 'A3A4AC', label = 'FFB876', accent = 'FFD59A', warn = 'FFA43A', crit = 'FF5E48',
    bars = { org, '6EB8E0', 'F2CE7A', '8E949E', 'F0603A' }, net = { '6EB8E0', org },
    names = { system = 'Darkstar', net = 'Comms Check', io = 'Mission Profile', proc = 'Dagger Squadron', weather = 'North Island, CAVU' },
    core = function(i) return ({ 'Mav', 'Rooster', 'Phoenix', 'Hangman' })[i] or 'Eng ' .. i end, title_h = 26,
    title = function(y, name, note) jet(PAD + 10, y + 11, 0.27, org) text(name, PAD + 28, y + 16, 15.5, 'F4EDE4', 'l', true) if note then text(note, W - PAD, y + 15, 10, 'A3A4AC', 'r', false, 'Liberation Sans') end rect(PAD, y + 21, F.INNER, 1.4, org) rect(W - PAD - 60, y + 21, 60, 1.4, 'F4EDE4') end,
    bar = function(x, y, w, h, pct, c, ghost) rect(x, y + 5, w, 1, '4A5058') if ghost > pct then rect(x, y + 4.6, w * ghost / 100, 1.8, c, 0.4) end local l = w * pct / 100 grad(x, y + 3.4, l, 4.2, { { 0, c, 0.1 }, { 1, c } }, true) jet(x + math.max(6, l), y + 5.5, 0.24, 'F4EDE4') end,
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '2E4A6E' }, { 0.55, 'E8744A' }, { 1, 'FFD08A' } }) dot(296, 128, 34, 'FFF0C0') glow(296, 128, 120, 'FFE0A0', 0.7) for i = 0, 8 do oval(180 + i * 34, 96 + i * 17 % 38, 46, 3.4, 'FFB88A', 0.45) end rect(0, 158, W, 46, '3A3A4E') for i = 0, 12 do rect(200 + i * 53 % 200, 162 + i * 3, 40 - i * 2, 1.4, 'FFD08A', 0.6) end
        poly({ 178, 158, 414, 158, 420, 168, 400, 180, 196, 180 }, blk) rect(340, 132, 28, 27, blk) rect(346, 118, 13, 16, blk) line({ 352, 118, 352, 100 }, blk, 1.6) line({ 345, 108, 360, 108 }, blk, 1.4) for i = 0, 9 do rect(190 + i * 15, 161, 7, 1.4, 'F4DC8A') end
        local s = math.sin(second() / 3) * 3 for i, q in ipairs({ { 214, 74, 0.5 }, { 372, 40, 0.42 } }) do jet(q[1], q[2] + s * 0.6, q[3], blk, -0.45) end at(290, 72 + s, -0.32, 1, 1, function() poly({ -230, -3, -46, -6, -46, 6, -230, 5 }, 'FFFFFF', 0.4) F.blob({ -20, -40, 12, -22, 20, 0, 12, 22, -20, 40, -8, 0 }, 'FFFFFF', 0.45) glow(-42, 0, 22, 'FFD08A', 1) jet(0, 0, 1.3, blk) end)
        F.stamp(PAD - 2, 72, { size = 62, c = 'FFFFFF', c2 = 'FFD08A', c3 = 'FFF0E0', upper = true, sub = 'Liberation Sans' }) line({ PAD, 176, 86, 176, 92, 182, 98, 176, 156, 176 }, hud, 1.6) for i = -1, 1, 2 do line({ 40, 176 + i * 12, 70, 176 + i * 12 }, hud, 1.2, 0.8) line({ 114, 176 + i * 12, 144, 176 + i * 12 }, hud, 1.2, 0.8) end text('M 10.' .. second() % 10, 92, 170, 9.5, hud, 'c', false, 'Liberation Mono')
    end, paper = F.fade('2A2C36', '12141A'),
}
