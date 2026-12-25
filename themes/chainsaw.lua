-- Chainsaw Man – The Movie: Reze Arc (2025): testere kafalı, havai fişek patlaması, papatya, yaz denizi, telefon kulübesi
local _ENV = F.env()
local org, purple, teal, blk, red = 'FF7A2A', '6A3EA8', '2EC0C8', '140E1E', 'F0243E'
local function daisy(x, y, s) for i = 0, 9 do local a = i * 0.628 oval(x + math.cos(a) * 6 * s, y + math.sin(a) * 6 * s, 4.4 * s, 2 * s, 'FFFFFF', 1, a) end dot(x, y, 3.4 * s, 'F8C83A') end
theme {
    font = 'League Spartan', data = 'Noto Serif CJK JP', radius = 6,
    text = 'FFF4EA', dim = 'BCA4D0', label = 'FFB06A', accent = '6AF0F0', warn = 'FFB03A', crit = 'FF5A6A',
    bars = { org, teal, 'F078B0', '9A86B4', red }, net = { teal, org },
    names = { system = '公安  Public Safety', net = '電話ボックス  Phone Booth', io = '学校  Night Swimming', proc = 'デビル  Devils', weather = '台風  Summer Typhoon' }, title_h = 28,
    title = function(y, name, note) text(name, PAD, y + 15.5, 15, 'FFF4EA', 'l', true, 'Noto Serif CJK JP') if note then text(note, W - PAD, y + 15, 10, 'BCA4D0', 'r') end local o = second() % 2 * 3 rect(PAD, y + 22, F.INNER, 2, org) for i = 0, 53 do poly({ PAD + i * 7 + o, y + 22.4, PAD + i * 7 + 5 + o, y + 22.4, PAD + i * 7 + 1 + o, y + 19 }, org) end end, note_y = 15,
    -- testere zinciri
    bar = function(x, y, w, h, pct, c, ghost) local o = second() % 2 * 3 rrect(x, y + 3, w, h - 5, 3, '3A2A52') if ghost > pct then rrect(x, y + 3, w * ghost / 100, h - 5, 3, c, 0.35) end local l = math.max(7, w * pct / 100) rrect(x, y + 3, l, h - 5, 3, c) for i = 0, (l - 8) // 6 do poly({ x + i * 6 + o, y + 3.4, x + i * 6 + 5 + o, y + 3.4, x + i * 6 + 4 + o, y - 0.6 }, 'E9E4F0') poly({ x + i * 6 + 5, y + h - 2.4, x + i * 6, y + h - 2.4, x + i * 6 + 1, y + h + 1 }, 'E9E4F0') end dot(x + l - 3.6, y + 6, 1.4, blk) end,
    clip = true, header_h = 206,
    header = function()
        local t = second() grad(0, 0, W, 206, { { 0, '1E1246' }, { 0.6, 'B0367A' }, { 1, 'FF9A5A' } }) local r = random(t // 4 + 981) for i = 1, 3 do local x, y, k = r(190, 400), r(24, 74), (t % 4 + 1) / 4 local c = ({ teal, 'FFD84A', 'FF6AA0' })[i] for q = 0, 17 do local a = q * 0.349 line({ x + math.cos(a) * 16 * k, y + math.sin(a) * 16 * k, x + math.cos(a) * 44 * k, y + math.sin(a) * 44 * k }, c, 2, 1.1 - k * 0.6) end glow(x, y, 50, c, 0.5) end
        rect(0, 150, W, 56, '2A3A8A') for i = 0, 14 do rect((i * 37 + t) % 430 - 10, 155 + i * 11 % 46, 30, 1.8, i % 2 == 0 and 'FF9ABA' or teal, 0.6) end rect(178, 74, 38, 112, 'D8E8EC', 0.35) F.frame(178, 74, 38, 112, 2, teal, 2.4) rect(174, 68, 46, 9, teal) line({ 197, 78, 197, 186 }, teal, 1.4) rrect(184, 106, 10, 17, 2, '4AC86A') glow(197, 100, 34, teal, 0.5)
        at(318, 208, 0, 1.42, 1.42, function() F.blob({ -30, 4, -27, -18, -11, -29, 11, -29, 27, -18, 30, 4 }, blk) poly({ -9, -29, 9, -29, 0, -9 }, 'FFFFFF') poly({ -2, -25, 2, -25, 3, -8, 0, -2, -3, -8 }, blk) F.blob({ -16, -34, -19, -48, -12, -60, 4, -64, 17, -56, 18, -42, 11, -31, -4, -28 }, org) F.blob({ -15, -40, 14, -42, 12, -32, 0, -27, -11, -30 }, '3A1E2E') for i = 0, 5 do poly({ -13 + i * 4.6, -40.4, -8.6 + i * 4.6, -40.6, -10.8 + i * 4.6, -34 }, 'FFFFFF') poly({ -11 + i * 4.2, -29.6, -7.2 + i * 4.2, -29.6, -9 + i * 4.2, -35 }, 'FFFFFF') end dot(6, -50, 2.6, 'FFE08A') line({ -14, -60, 10, -67 }, blk, 3) at(-4, -58, -0.5, 1, 1, function() rrect(-3, -64, 12, 66, 5, 'C9CED8') rrect(0, -59, 6, 58, 3, '8E96A6') for i = 0, 9 do local o = (t % 2) * 3 poly({ 9, -58 + i * 6 + o, 9, -53 + i * 6 + o, 14, -57 + i * 6 + o }, 'E9ECF2') poly({ -3, -58 + i * 6 - o, -3, -53 + i * 6 - o, -8, -54 + i * 6 - o }, 'E9ECF2') end end) end)
        F.veil('3A1A58', 180, 206, 0.55) F.stamp(PAD - 2, 72, { size = 62, c = 'FFFFFF', c2 = 'FFB06A', c3 = 'FFE9F2', sub = 'League Spartan' }) for i, q in ipairs({ { 40, 170, 1.7 }, { 78, 184, 1.3 }, { 112, 168, 1.5 } }) do line({ q[1], q[2], q[1] + 6, 206 }, '4AA85A', 2) daisy(q[1], q[2], q[3]) end
    end, paper = F.fade('2E1C48', '130C20'),
}
