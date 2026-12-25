-- Finding Nemo (2003): resif, palyaço balığı, mavi balık, kaplumbağa akıntısı, denizanası, çapalar
local _ENV = F.env()
local org, blue, sea = 'FF7E2A', '2E6EF0', '0E6EA8'
local function clown(x, y, s, f, lucky) at(x, y, 0, s * (f and -1 or 1), s, function() local w_ = math.sin(second() * 3 + x) * 2 poly({ -14, 0, -25, -8 + w_, -25, 8 + w_ }, org) F.blob({ -16, 0, -6, -11, 8, -10, 17, 0, 8, 10, -6, 11 }, org) for _, q in ipairs({ { -9, 5.4, 3 }, { 3, 9.6, 4.4 } }) do rect(q[1], -q[2], q[3], q[2] * 2, 'FFFFFF') end F.blob({ -5, -10, 0, -16, 7, -10 }, org) oval(0, 4, 4, lucky and 2.4 or 5, 'E8641A') dot(10, -3, 2.6, 'FFFFFF') dot(10.6, -3, 1.4, '14202E') end) end
theme {
    font = 'Quicksand', data = 'Ubuntu', radius = 14,
    text = 'EFFAFF', dim = '8EC2DC', label = 'FFC08A', accent = 'FFD27A', warn = 'FFB24A', crit = 'FF8A7A',
    bars = { org, '5AC8F0', 'F8D84A', '8AA8E0', 'FF6A8A' }, net = { '5AC8F0', org },
    names = { system = 'The Reef', net = 'East Australian Current', io = 'P. Sherman, 42 Wallaby Way', proc = 'The Tank Gang', weather = 'Just Keep Swimming' }, title_h = 27,
    title = F.icon_title(function(x, y) clown(x + 3, y + 1, 0.5) end, 'EFFAFF', { size = 15.5, dx = 28, rule = '2E8EC0' }),
    bar = F.cells(9, function(x, y, h, c, a, i) local o = math.sin(i + second()) * 1.1 ring(x + 4, y + h / 2 + o, 3.4, c, a == 1 and 1.4 or 0.9, a) dot(x + 4, y + h / 2 + o, 3, c, a * 0.55) dot(x + 2.8, y + h / 2 + o - 1.2, 0.9, 'FFFFFF', a == 1 and 0.9 or 0.3) end, '3E86B0', 0.9),
    clip = true, header_h = 204,
    header = function()
        grad(0, 0, W, 204, { { 0, '3AB8E8' }, { 1, '0A4A86' } }) for i = 0, 5 do poly({ 170 + i * 48, 0, 190 + i * 48, 0, 150 + i * 58, 204, 110 + i * 58, 204 }, 'FFFFFF', 0.08) end F.blob({ -10, 214, -10, 186, 100, 180, 240, 190, 360, 180, 430, 188, 430, 214 }, 'E3CE9A') local r, t = random(621), second() for i, q in ipairs({ { 196, 'F0608A', 40 }, { 376, 'B070E0', 52 }, { 404, 'F8A83A', 36 } }) do for k = -2, 2 do F.flow({ q[1], 192, q[1] + k * 6, 192 - q[3] * 0.5, q[1] + k * 11, 192 - q[3] + math.abs(k) * 7 }, q[2], 6) end end
        for i = 0, 13 do local x = 272 + i * 5 F.flow({ x, 192, x + math.sin(t + i * 0.5) * 4, 178, x + math.sin(t + i * 0.5 + 1) * 8, 164 }, i % 2 == 0 and 'F8B0C8' or 'E888B0', 5) dot(x + math.sin(t + i * 0.5 + 1) * 8, 163, 3, 'FFE3EC') end clown(306, 150 + math.sin(t / 2) * 3, 1.35) clown(262, 132 + math.sin(t / 2 + 1) * 3, 0.78, false, true)
        at(368, 100 + math.sin(t / 2 + 2) * 4, 0, -1, 1, function() poly({ -16, 0, -30, -10, -30, 10 }, 'F8D84A') oval(0, 0, 20, 11.4, blue) F.flow({ -14, -4, 0, -7, 10, -3, 0, 4, -10, 5 }, '12183A', 4.4) dot(12, -3, 3, 'FFFFFF') dot(12.6, -3, 1.6, '14202E') end) at(262, 52, -0.12, 1, 1, function() oval(0, 0, 29, 14, '4E8A5A') for i = -1, 1 do oval(i * 14, -2, 6, 6, '7ABA6E') end F.blob({ 12, 5, 26, 24, 16, 22, 2, 10 }, '7ABA9A') F.blob({ -16, 5, -28, 16, -24, 18, -10, 10 }, '7ABA9A') oval(35, -3, 9, 6.4, '7ABA9A') dot(38, -5, 1.4, '14202E') end) for i, q in ipairs({ { 336, 42 }, { 392, 34 } }) do local y = q[2] + math.sin(t / 2 + i) * 4 F.wedge(q[1], y, 12, math.pi, 2 * math.pi, 'FFB0D8', 0.85) for k = -2, 2 do F.flow({ q[1] + k * 4, y, q[1] + k * 4 + 2, y + 10, q[1] + k * 4 - 1, y + 21 }, 'FFB0D8', 1.4, 0.8) end end
        for i = 1, 14 do ring(r(170, 410), (r(0, 190) - t * r(1, 3)) % 190, r(1.6, 4), 'FFFFFF', 1, 0.6) end F.stamp(PAD - 2, 72, { size = 58, c = 'FFFFFF', c2 = 'FFD84A', c3 = 'E6F8FF' }) for i = 0, 1 do local x = 46 + i * 52 rrect(x - 3, 0, 0.1, 0.1, 0, org) dot(x, 176, 15, 'F2F6F8') dot(x - 5, 171, 5, 'FFFFFF') text(tostring(i + 1), x, 183, 18, 'E03A3A', 'c', true) end
    end, paper = F.fade('0E5A8E', '08304E'),
}
