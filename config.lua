-- This file was protected using Luraph Obfuscator V67 67 67 67 LOL [https://lura.ph/]

-- protected by rbx.lol
local _z42_ffa081a = "RBXE\001\000\001\002\0004l\244\179\162(\228\156U\239\143P\228Hg\1804j\233\211\252\002\000\000\131\211\204\232J\002\018\2512\180\253\197s\201\173\211\238b\195?\191\150\179O\216\129\017\156\164'\179W\146\012\011\215-LZa\237V\015N\2458\0091\127\210\010\168c^}o\203\201iA\0018\187\131\152w\\\172\127\193m\130z\134-\027Rw,\127-YG~\130a\131\226\028A\197\185\161\011\172]\023\160\165\167\014\175\2559\146\029\024Fp\004WW_\179\133r\253\021b\129K\207\1653\20166k,\232\030\015R\009g\219\010\249\157\019+\161&\180\017\013q'\169'c\183\2482\031\151\173[E\028\000\246\133\199\236\229\145\216\173@\156gS\1580:\016\177\141\240bRd\014\133\146Z\252\254\225\1405\132'\214v\166\138\230(\202m\249\211\147\247w\171\178L4)\221\165(]\220Z\182}f \197,\023\134D\021\175\181l\008>\017v\177\222\154R\203\234&\153\156\134\234L\018\252\217\182\027w\159\245\229\152\235\152\024#*g\181&\229\195\220r\241\025\134\159\142\234\238\199\194\010f\199&S>t\029j\020\189UD\171xO\003\235w\191\132\004\131\194)\174\255P\133=\\}\254\172E8\133\214ogQ\228;\2274\248\226V\130\009W\210c[v\214\242\138Y\210\004z\031\216\180:N\146\213\168\199TW\239Z\196\134a=\135jY\252\207\180\201V\1958\177\152\243!>7w\023\219\210\248\161\030X\150JR\139\147\016%\167r\001\028\165\178\166\017m\131\208<\159p\004\230\192\235k\140\139'l\209j\204\155\165\246\013\021,\247\186=\011>\031/\234\151\008\225h\024\245H\132\128\251r\162%,\161\148j\171\160\024DY\131\202\210\145\008\157\193\236+\180f4i@\024}\158\193\167\152\177o\232\206\225\188\"\143\160/$\195\225aN8\179\245\139\185\136\230\009\029\180Y\128I\253[\254\192\020\178\220\143\183\014\253\171%i\144!V\228G-\148\214Xac\235\249\226e:\002\127\016\191\238\017}\166\149\017p\1464(\020\\\143\206^6\165\219\143\200S\008P\140\031~b\219\134\234\010D\239\228K\194$0)m,\1747\161F\240\139\146\148\0089yfD9\196\192H\250\167T\028\228\015\129V\238\022\207\214j\240\142)*\241\151[%\026\153E\240\197Ux[\015\139\161\253<I\158m&\194\018\002\127\216\228#\026\190+KI4\206X(\197\220\178\224FE=\204\228t\208\215\172\228W\189\198\255s\173l\247k\229gS\249\183\238s\220\188\002T\151\228\019\170\198\138>t\169~\198\220\219 \216\"H;\023\138\223\222,\012\174\170\218=Y{\213Ej\201'\131\020GB\250\190r\177\145\197o\196\225\241P(\156#\221\018\145\1780:\129\212\228\217=6g\225\003\015e\133|\229[\023\202\154\142ZG\140@\189\015%\142\162\204\176\188&\135\0284\2375\177\211W\004n\013"
local _z7_05d68ba = {147,152,205,218,133,215,30,248,90,34,64,90,49,249,28,175,82,208,80,247,158,95,104,119,46,128,37,28,73,185,234,210}
local _z52_6092d01, _z48_6bca65c, _z20_e5a2087, _z16_ae286b6, _z31_9c7ba2b, _z11_e9d38bb, _z35_049ff25, _z22_ef11d8f, _z15_4639293, _z4_8e31611, _z40_493d09f, _z12_dfcfa5d, _z30_409fc2a, _z34_4720f2c, _z13_8f53a26, MAX_PROTOS, MAX_UPVALS, MAX_CONSTS, MAX_CODE, MAX_BYTES, MAX_POOL, _z32_8331600, _z6_1c8ee56, _z0_63c0ca4, _z28_f08113a, _z54_769c7f3, _z57_8d14376, _z9_28d435e, _z2_3b3b3db, _z27_f4473f3, __SC, _z36_d5985bb, _z1_4dc04f7
local _z44_4daa78b = 29
while true do
if _z44_4daa78b == 30 then
_z11_e9d38bb = bit32.bxor(bit32.bxor(_z11_e9d38bb, bit32.lshift(_z11_e9d38bb, 5)), math.floor(Vector3.new(1,4,8).Magnitude + 0.5))
_z44_4daa78b = 17
elseif _z44_4daa78b == 5 then
_z16_ae286b6 = 2909450869
_z44_4daa78b = 28
elseif _z44_4daa78b == 13 then
_z40_493d09f = function(S, off, len, start)
local st = start
local out = table.create and table.create(len) or {}
for i = 1, len do
st = (st * _z35_049ff25(3548921430, _z35_049ff25(_z31_9c7ba2b, _z11_e9d38bb)) + _z35_049ff25(1139755324, _z35_049ff25(_z31_9c7ba2b, _z11_e9d38bb))) % 4294967296
local k = math.floor(st / 16777216) % 256
out[i] = _z22_ef11d8f(_z35_049ff25(_z15_4639293(S, off + i - 1), k))
end
return table.concat(out)
end
_z44_4daa78b = 34
elseif _z44_4daa78b == 6 then
_z20_e5a2087 = _G
_z44_4daa78b = 37
elseif _z44_4daa78b == 22 then
_z6_1c8ee56 = _z13_8f53a26()
_z44_4daa78b = 40 + ((_z15_4639293(_z6_1c8ee56,3)~=88) and 640 or 0)
elseif _z44_4daa78b == 15 then
_z22_ef11d8f = string.char
_z44_4daa78b = 35
elseif _z44_4daa78b == 32 then
_z11_e9d38bb = bit32.bxor(bit32.bxor(_z11_e9d38bb, bit32.lshift(_z11_e9d38bb, 5)), math.floor(Vector3.new(1,2,2):Cross(Vector3.new(2,-2,1)):Dot(Vector3.new(1,1,1)) + 0.5))
_z44_4daa78b = 9
elseif _z44_4daa78b == 35 then
_z15_4639293 = string.byte
_z44_4daa78b = 4
elseif _z44_4daa78b == 9 then
_z11_e9d38bb = bit32.bxor(bit32.bxor(_z11_e9d38bb, bit32.lshift(_z11_e9d38bb, 5)), math.floor(Vector3.new(2,3,6).Magnitude + 0.5))
_z44_4daa78b = 27
elseif _z44_4daa78b == 40 then
_z0_63c0ca4 = function(S)
local u8, take, u16, uleb, sleb, count, eof, at = _z32_8331600(S, 1)
if u8() ~= 82 or u8() ~= 66 or u8() ~= 88 or u8() ~= 79 then error() end
if u16() ~= 2 then error() end
local fo = { u8(), u8(), u8(), u8() }
local seen = {}
for i = 1, 4 do local f = fo[i] if f > 3 or seen[f] then error() end seen[f] = true end
local disp = u8() if disp > 1 then error() end
local npool = count(MAX_POOL)
local pool = {}
for i = 1, npool do local ps = uleb() local plen = count(MAX_BYTES) local poff = take(plen) pool[i] = { start = ps, off = poff, len = plen } end
local nprotos = count(MAX_PROTOS)
local off = {}
local sc = {}
local acc = 1035869
for gi = 0, nprotos - 1 do
off[gi] = at()
sc[gi] = acc
uleb() u8()
local nup = count(MAX_UPVALS)
for i = 1, nup do local kind = u8() if kind > 1 then error() end uleb() end
local nk = count(MAX_CONSTS)
for i = 1, nk do
local tag = u8()
if tag == 0 then
elseif tag == 1 then u8()
elseif tag == 2 then
local len = count(MAX_BYTES) local off2 = take(len)
for j = 0, len - 1 do if _z15_4639293(S, off2 + j) >= 128 then error() end end
elseif tag == 3 then local ss = uleb() local rs = _z35_049ff25(ss, acc) acc = (acc + rs) % 4294967296 local len = count(MAX_BYTES) take(len)
elseif tag == 4 then uleb() local len = count(MAX_BYTES) take(len)
elseif tag == 5 then local idx = uleb() if idx >= npool then error() end
else error() end
end
local ncode = count(MAX_CODE)
for i = 1, ncode do local _z25_3a68383 = uleb() sleb() sleb() sleb() _z31_9c7ba2b = _z35_049ff25(_z35_049ff25(_z31_9c7ba2b, bit32.lshift(_z31_9c7ba2b, 5)), _z25_3a68383) end
end
eof()
return { S = S, fo = fo, disp = disp, n = nprotos, off = off, pool = pool, sc = sc }
end
_z44_4daa78b = 33 + ((_z15_4639293(_z6_1c8ee56,2)~=66) and 3028 or 0)
elseif _z44_4daa78b == 2 then
_z32_8331600 = function(S, start)
local n = #S
local pos = start
local function u8()
if pos > n then error() end
local v = _z15_4639293(S, pos) pos = pos + 1 return v
end
local function take(k)
if pos + k - 1 > n then error() end
local off = pos pos = pos + k return off
end
local function u16() local lo = u8() local hi = u8() return lo + hi * 256 end
local function uleb()
local result, shift, cnt = 0, 1, 0
while true do
local b = u8() cnt = cnt + 1
if cnt > 5 then error() end
result = result + (b % 128) * shift
if b < 128 then
if result > 4294967295 then error() end
return result
end
shift = shift * 128
end
end
local function sleb()
local result, shift, cnt = 0, 1, 0
while true do
local b = u8() cnt = cnt + 1
if cnt > 5 then error() end
result = result + (b % 128) * shift
shift = shift * 128
if b < 128 then
if b % 128 >= 64 then result = result - shift end
if result < -2147483648 or result > 2147483647 then error() end
return result
end
end
end
local function count(max)
local c = uleb()
if c > max then error() end
if c > n - pos + 1 then error() end
return c
end
local function eof() if pos ~= n + 1 then error() end end
local function at() return pos end
return u8, take, u16, uleb, sleb, count, eof, at
end
_z44_4daa78b = 22
elseif _z44_4daa78b == 34 then
_z12_dfcfa5d = function(t)
t = string.gsub(t, '_', '')
local p = string.lower(string.sub(t, 1, 2))
if p == '0b' then return tonumber(string.sub(t, 3), 2) end
return tonumber(t)
end
_z44_4daa78b = 38
elseif _z44_4daa78b == 7 then
MAX_POOL = 1048576
_z44_4daa78b = 2
elseif _z44_4daa78b == 14 then
_z36_d5985bb = function(gi)
local m = _z2_3b3b3db[gi]
if m then return m end
local u8, take, u16, uleb, sleb, count, eof, at = _z32_8331600(_z54_769c7f3, _z57_8d14376[gi])
local np = uleb()
local va = u8() ~= 0
local nup = count(MAX_UPVALS)
local UP = {}
for i = 1, nup do local kind = u8() UP[i] = { kind, uleb() } end
local nk = count(MAX_CONSTS)
local K = {}
local acc = __SC[gi]
for i = 0, nk - 1 do
local tag = u8()
if tag == 1 then K[i] = u8() ~= 0
elseif tag == 2 then local len = count(MAX_BYTES) local off = take(len) K[i] = _z12_dfcfa5d(_z4_8e31611(_z54_769c7f3, off, off + len - 1))
elseif tag == 3 then local ss = uleb() local rs = _z35_049ff25(ss, acc) acc = (acc + rs) % 4294967296 local len = count(MAX_BYTES) local off = take(len) K[i] = _z40_493d09f(_z54_769c7f3, off, len, rs)
elseif tag == 4 then local start = uleb() local len = count(MAX_BYTES) local off = take(len) K[i] = _z12_dfcfa5d(_z40_493d09f(_z54_769c7f3, off, len, start))
elseif tag == 5 then local idx = uleb() local pe = _z27_f4473f3[idx + 1] K[i] = _z40_493d09f(_z54_769c7f3, pe.off, pe.len, pe.start) end
end
local ncode = count(MAX_CODE)
local C = {}
local fo = _z9_28d435e
for i = 0, ncode - 1 do
local op = uleb() local a = sleb() local b = sleb() local c = sleb()
local vals = { op, a, b, c }
C[i] = { vals[fo[1] + 1], vals[fo[2] + 1], vals[fo[3] + 1], vals[fo[4] + 1] }
end
m = { np = np, va = va, K = K, C = C, UP = UP }
_z2_3b3b3db[gi] = m
return m
end
_z44_4daa78b = 31 + ((_z11_e9d38bb~=2182694052) and 3726 or 0)
elseif _z44_4daa78b == 19 then
MAX_BYTES = 67108864
_z44_4daa78b = 7
elseif _z44_4daa78b == 27 then
_z11_e9d38bb = bit32.bxor(bit32.bxor(_z11_e9d38bb, bit32.lshift(_z11_e9d38bb, 5)), math.floor(Vector2.new(5,12).Magnitude + 0.5))
_z44_4daa78b = 30
elseif _z44_4daa78b == 17 then
_z11_e9d38bb = bit32.bxor(bit32.bxor(_z11_e9d38bb, bit32.lshift(_z11_e9d38bb, 5)), math.floor((CFrame.new(3,5,7) * CFrame.new(2,4,6)).X + 0.5))
_z44_4daa78b = 21
elseif _z44_4daa78b == 25 then
_z13_8f53a26 = function()
local E = _z42_ffa081a
local n = #E
if n < 49 then error() end
if _z15_4639293(E,1) ~= 82 or _z15_4639293(E,2) ~= 66 or _z15_4639293(E,3) ~= 88 or _z15_4639293(E,4) ~= 69 then error() end
if _z15_4639293(E,5) ~= 1 or _z15_4639293(E,6) ~= 0 then error() end
if _z15_4639293(E,7) ~= 1 then error() end
local ct_len = _z15_4639293(E,30) + _z15_4639293(E,31)*256 + _z15_4639293(E,32)*65536 + _z15_4639293(E,33)*16777216
if 49 + ct_len ~= n then error() end
local aad = {}
for i = 1, 17 do aad[i] = _z15_4639293(E, i) end
aad[18] = _z15_4639293(E,30) aad[19] = _z15_4639293(E,31) aad[20] = _z15_4639293(E,32) aad[21] = _z15_4639293(E,33)
local nonce = {}
for i = 1, 12 do nonce[i] = _z15_4639293(E, 17 + i) end
local ct = {}
for i = 1, ct_len do ct[i] = _z15_4639293(E, 33 + i) end
local tag = {}
for i = 1, 16 do tag[i] = _z15_4639293(E, 33 + ct_len + i) end
local pt = _z30_409fc2a(_z7_05d68ba, nonce, aad, 21, ct, ct_len, tag)
if pt == nil then error() end
return _z34_4720f2c(pt, ct_len)
end
_z44_4daa78b = 23
elseif _z44_4daa78b == 38 then
do

local bxor, lrot, band, bor = bit32.bxor, bit32.lrotate, bit32.band, bit32.bor
local floor = math.floor
local function u32(x) return x % 4294967296 end
local function qr(s, a, b, c, d)
s[a] = u32(s[a] + s[b]); s[d] = lrot(bxor(s[d], s[a]), 16)
s[c] = u32(s[c] + s[d]); s[b] = lrot(bxor(s[b], s[c]), 12)
s[a] = u32(s[a] + s[b]); s[d] = lrot(bxor(s[d], s[a]), 8)
s[c] = u32(s[c] + s[d]); s[b] = lrot(bxor(s[b], s[c]), 7)
end
local function _z41_844a245(b, off)
return b[off] + b[off + 1] * 256 + b[off + 2] * 65536 + b[off + 3] * 16777216
end
local function _z43_4394392(key, counter, nonce)
local s = {
bit32.bxor(0x8f4ace64, 0xee3ab601), bit32.bxor(0x947cabec, 0xa75ccf82), bit32.bxor(0x9b9376d2, 0xe2f15be0), bit32.bxor(0xf2033555, 0x99235021),
_z41_844a245(key, 1), _z41_844a245(key, 5), _z41_844a245(key, 9), _z41_844a245(key, 13),
_z41_844a245(key, 17), _z41_844a245(key, 21), _z41_844a245(key, 25), _z41_844a245(key, 29),
counter, _z41_844a245(nonce, 1), _z41_844a245(nonce, 5), _z41_844a245(nonce, 9),
}
local w = {}
for i = 1, 16 do w[i] = s[i] end
for _ = 1, 10 do
qr(w,1,5,9,13); qr(w,2,6,10,14); qr(w,3,7,11,15); qr(w,4,8,12,16)
qr(w,1,6,11,16); qr(w,2,7,12,13); qr(w,3,8,9,14); qr(w,4,5,10,15)
end
local out = {}
for i = 1, 16 do
local v = u32(w[i] + s[i])
local b = (i - 1) * 4
out[b+1] = v % 256; out[b+2] = floor(v/256) % 256
out[b+3] = floor(v/65536) % 256; out[b+4] = floor(v/16777216) % 256
end
return out
end
local function _z45_58d3daf(key, counter0, nonce, data, dlen)
local out, block = {}, nil
for i = 0, dlen - 1 do
local bi = i % 64
if bi == 0 then block = _z43_4394392(key, counter0 + floor(i/64), nonce) end
out[i+1] = bxor(data[i+1], block[bi+1])
end
return out
end
local function _z55_0ea5749(bytes, off, nbytes, append)
local L = {0,0,0,0,0,0,0,0,0,0}
local acc, accbits, li = 0, 0, 1
for i = 0, nbytes - 1 do
acc = acc + bytes[off+i] * (2 ^ accbits); accbits = accbits + 8
while accbits >= 13 do L[li] = acc % 8192; acc = floor(acc/8192); accbits = accbits - 13; li = li + 1 end
end
if append then
acc = acc + (2 ^ accbits); accbits = accbits + 1
while accbits >= 13 and li <= 10 do L[li] = acc % 8192; acc = floor(acc/8192); accbits = accbits - 13; li = li + 1 end
end
if li <= 10 then L[li] = L[li] + acc end
return L
end
local function _z39_a577ead(a)
local out = {}
local acc, accbits, k = 0, 0, 1
for i = 1, 10 do
acc = acc + a[i] * (2 ^ accbits); accbits = accbits + 13
while accbits >= 8 and k <= 16 do out[k] = acc % 256; acc = floor(acc/256); accbits = accbits - 8; k = k + 1 end
end
while k <= 16 do out[k] = acc % 256; acc = floor(acc/256); k = k + 1 end
return out
end
local function _z56_fbb15a8(a, n)
local r, c = {}, 0
for k = 1, 10 do local v = a[k] + n[k] + c; r[k] = v % 8192; c = floor(v/8192) end
while c > 0 do
local v = r[1] + 5 * c; r[1] = v % 8192; c = floor(v/8192)
local k = 2
while c > 0 and k <= 10 do v = r[k] + c; r[k] = v % 8192; c = floor(v/8192); k = k + 1 end
end
return r
end
local function _z17_c2148dc(a, b)
local d = {}
for k = 1, 19 do d[k] = 0 end
for i = 1, 10 do
local ai = a[i]
if ai ~= 0 then for j = 1, 10 do d[i+j-1] = d[i+j-1] + ai * b[j] end end
end
for k = 19, 11, -1 do d[k-10] = d[k-10] + 5 * d[k]; d[k] = 0 end
local c = 0
for k = 1, 10 do local v = d[k] + c; d[k] = v % 8192; c = floor(v/8192) end
while c > 0 do
local v = d[1] + 5 * c; d[1] = v % 8192; c = floor(v/8192)
local k = 2
while c > 0 and k <= 10 do v = d[k] + c; d[k] = v % 8192; c = floor(v/8192); k = k + 1 end
end
local r = {}
for k = 1, 10 do r[k] = d[k] end
return r
end
local _z24_ac316cb = {8187,8191,8191,8191,8191,8191,8191,8191,8191,8191}
local function _z19_903bc9f(a)
local diff, borrow = {}, 0
for k = 1, 10 do
local v = a[k] - _z24_ac316cb[k] - borrow
if v < 0 then v = v + 8192; borrow = 1 else borrow = 0 end
diff[k] = v
end
if borrow == 0 then return diff else return a end
end
local function _z47_55a8cd9(rkey, data, dlen)
local r = {}
for i = 1, 16 do r[i] = rkey[i] end
r[4] = band(r[4],15); r[8] = band(r[8],15); r[12] = band(r[12],15); r[16] = band(r[16],15)
r[5] = band(r[5],252); r[9] = band(r[9],252); r[13] = band(r[13],252)
local rl = _z55_0ea5749(r, 1, 16, false)
local s = {}
for i = 1, 16 do s[i] = rkey[16+i] end
local a = {0,0,0,0,0,0,0,0,0,0}
local i = 0
while i < dlen do
local blen = math.min(16, dlen - i)
a = _z56_fbb15a8(a, _z55_0ea5749(data, i+1, blen, true))
a = _z17_c2148dc(rl, a)
i = i + blen
end
a = _z19_903bc9f(a)
local ab = _z39_a577ead(a)
local tag, c = {}, 0
for k = 1, 16 do local v = ab[k] + s[k] + c; tag[k] = v % 256; c = floor(v/256) end
return tag
end
local function _z10_4759082(key, nonce)
local block = _z43_4394392(key, 0, nonce)
local _z33_6ff9211 = {}
for i = 1, 32 do _z33_6ff9211[i] = block[i] end
return _z33_6ff9211
end
local function _z53_e4319a8(aad, alen, ct, clen)
local mac, mi = {}, 0
for i = 1, alen do mi = mi + 1; mac[mi] = aad[i] end
local pa = alen % 16
if pa ~= 0 then for _ = 1, 16 - pa do mi = mi + 1; mac[mi] = 0 end end
for i = 1, clen do mi = mi + 1; mac[mi] = ct[i] end
local pc = clen % 16
if pc ~= 0 then for _ = 1, 16 - pc do mi = mi + 1; mac[mi] = 0 end end
local function le64(len)
local x = len
for _ = 1, 4 do mi = mi + 1; mac[mi] = x % 256; x = floor(x/256) end
for _ = 1, 4 do mi = mi + 1; mac[mi] = 0 end
end
le64(alen); le64(clen)
return mac, mi
end

function _z30_409fc2a(key, nonce, aad, alen, ct, clen, tag)
local _z33_6ff9211 = _z10_4759082(key, nonce)
local mac, maclen = _z53_e4319a8(aad, alen, ct, clen)
local expected = _z47_55a8cd9(_z33_6ff9211, mac, maclen)
local diff = 0
for i = 1, 16 do diff = bor(diff, bxor(expected[i], tag[i])) end
if diff ~= 0 then return nil end
return _z45_58d3daf(key, 1, nonce, ct, clen)
end
end
_z44_4daa78b = 39
elseif _z44_4daa78b == 23 then
MAX_PROTOS = 1048576
_z44_4daa78b = 3
elseif _z44_4daa78b == 4 then
_z4_8e31611 = string.sub
_z44_4daa78b = 13
elseif _z44_4daa78b == 12 then
MAX_CONSTS = 1048576
_z44_4daa78b = 8
elseif _z44_4daa78b == 26 then
_z48_6bca65c = table.pack or function(...) return { n = select('#', ...), ... } end
_z44_4daa78b = 6
elseif _z44_4daa78b == 3 then
MAX_UPVALS = 65536
_z44_4daa78b = 12
elseif _z44_4daa78b == 10 then
_z11_e9d38bb = 3711083869
_z44_4daa78b = 32
elseif _z44_4daa78b == 33 then
_z28_f08113a = _z0_63c0ca4(_z6_1c8ee56)
_z44_4daa78b = 18 + ((_z11_e9d38bb~=2182694052) and 784 or 0)
elseif _z44_4daa78b == 18 then
_z54_769c7f3, _z57_8d14376, _z9_28d435e, _z2_3b3b3db = _z28_f08113a.S, _z28_f08113a.off, _z28_f08113a.fo, {}
_z44_4daa78b = 11 + ((_z11_e9d38bb~=2182694052) and 1976 or 0)
elseif _z44_4daa78b == 20 then
_z31_9c7ba2b = _z16_ae286b6
_z44_4daa78b = 10
elseif _z44_4daa78b == 1 then
__SC = _z28_f08113a.sc
_z44_4daa78b = 14 + ((_z31_9c7ba2b~=1369355439) and 4077 or 0)
elseif _z44_4daa78b == 37 then
do local ok, env = pcall(function() return getfenv(0) end) if ok and type(env) == 'table' then _z20_e5a2087 = env end end
_z44_4daa78b = 5
elseif _z44_4daa78b == 21 then
_z11_e9d38bb = bit32.bxor(bit32.bxor(_z11_e9d38bb, bit32.lshift(_z11_e9d38bb, 5)), math.floor(Vector2.new(20,21).Magnitude + 0.5))
_z44_4daa78b = 16
elseif _z44_4daa78b == 16 then
_z11_e9d38bb = bit32.bxor(bit32.bxor(_z11_e9d38bb, bit32.lshift(_z11_e9d38bb, 5)), math.floor(Vector3.new(4,13,16):Dot(Vector3.new(1,1,1)) + 0.5))
_z44_4daa78b = 36
elseif _z44_4daa78b == 11 then
_z27_f4473f3 = _z28_f08113a.pool
_z44_4daa78b = 1 + ((_z15_4639293(_z6_1c8ee56,4)~=79) and 3507 or 0)
elseif _z44_4daa78b == 29 then
_z52_6092d01 = table.unpack or unpack
_z44_4daa78b = 26
elseif _z44_4daa78b == 31 then
_z1_4dc04f7 = function(pi, U, ...)
local pr = _z36_d5985bb(pi)
local K, C = pr.K, pr.C
local B0 = {}
local top = 0
local np = pr.np
for i = 0, np - 1 do B0[i] = select(i + 1, ...) end
local VA, VAn = {}, 0
if pr.va then
VAn = select('#', ...) - np
if VAn < 0 then VAn = 0 end
for i = 1, VAn do VA[i] = select(np + i, ...) end
end
local pc = 0
while true do
local ins = C[pc]
local op, a, b, c = ins[1], ins[2], ins[4], ins[3]
if op < 14 then
if op < 7 then
if op < 3 then
if op < 1 then
if op == 0 then
B0[a] = _z20_e5a2087[K[b]]
end
else
if op < 2 then
if op == 1 then
B0[a] = K[b]
end
else
if op == 2 then
local pa = a + (0)
if b < 0 then
for i = 1, VAn do B0[pa + i - 1] = VA[i] end
top = a + VAn
else
for i = 0, b - 1 do B0[pa + i] = VA[i + 1] end
end
end
end
end
else
if op < 5 then
if op < 4 then
if op == 3 then
local pa = a + (0)
local f = B0[pa]
local nargs = b
if nargs < 0 then nargs = top - a - 1 end
local args = {}
for i = 1, nargs do args[i] = B0[pa + i] end
local res = _z48_6bca65c(f(_z52_6092d01(args, 1, nargs)))
if c < 0 then
for i = 1, res.n do B0[pa + i - 1] = res[i] end
top = a + res.n
else
for i = 0, c - 1 do B0[pa + i] = res[i + 1] end
end
end
else
if op == 4 then
B0[a] = B0[b][B0[c]]
end
end
else
if op < 6 then
if op == 5 then
B0[a] = B0[b]
end
else
if op == 6 then
B0[a] = B0[b] * B0[c]
end
end
end
end
else
if op < 10 then
if op < 8 then
if op == 7 then
local __h1 = _z20_e5a2087[K[b]] B0[a] = __h1
end
else
if op < 9 then
if op == 8 then
local __h1 = K[b] B0[a] = __h1
end
else
if op == 9 then
local __h1 = B0[b][B0[c]] B0[a] = __h1
end
end
end
else
if op < 12 then
if op < 11 then
if op == 10 then
B0[a] = B0[b] + B0[c]
end
else
if op == 11 then
B0[a] = (B0[b] ~= B0[c])
end
end
else
if op < 13 then
if op == 12 then
if not B0[a] then pc = b continue end
end
else
if op == 13 then
local j1 = K[a]
B0[b] = B0[c] * j1
end
end
end
end
end
else
if op < 21 then
if op < 17 then
if op < 15 then
if op == 14 then
pc = a
continue
end
else
if op < 16 then
if op == 15 then
local __h2 = _z20_e5a2087[K[b]] B0[a] = __h2
end
else
if op == 16 then
local __h2 = K[b] B0[a] = __h2
end
end
end
else
if op < 19 then
if op < 18 then
if op == 17 then
local __h2 = B0[b][B0[c]] B0[a] = __h2
end
else
if op == 18 then
local h0 = K[a]
local d1 = B0[c] * h0
B0[b] = d1
end
end
else
if op < 20 then
if op == 19 then
B0[b] = B0[a]
B0[c] = B0[a] * B0[b]
end
else
if op == 20 then
B0[a] = B0[b] % B0[c]
end
end
end
end
else
if op < 25 then
if op < 23 then
if op < 22 then
if op == 21 then
B0[a] = (B0[b] == B0[c])
end
else
if op == 22 then
local hold = B0[c]
local s = hold * K[a]
B0[b] = s
end
end
else
if op < 24 then
if op == 23 then
local __h1 = B0[b] B0[a] = __h1
end
else
if op == 24 then
local __h2 = B0[b] B0[a] = __h2
end
end
end
else
if op < 27 then
if op < 26 then
if op == 25 then
local v = K[a]
local vv = B0[c]
B0[b] = vv % v
end
else
if op == 26 then
local s = B0[c]
B0[b] = (s == K[a])
end
end
else
if op < 28 then
if op == 27 then
local l0 = K[b]
local n = l0
B0[a] = n
B0[c] = true
end
else
if op == 28 then
local pa = a + (0)
local n = b
if n < 0 then n = top - a end
local rets = {}
for i = 0, n - 1 do rets[i + 1] = B0[pa + i] end
return _z52_6092d01(rets, 1, n)
end
end
end
end
end
end
pc = pc + 1
end
end
_z44_4daa78b = 24 + ((_z31_9c7ba2b~=1369355439) and 2346 or 0)
elseif _z44_4daa78b == 28 then
for __i = 1, 11 do
_z16_ae286b6 = bit32.bxor(_z16_ae286b6, bit32.lshift(_z16_ae286b6, 13))
_z16_ae286b6 = bit32.bxor(_z16_ae286b6, bit32.rshift(_z16_ae286b6, 17))
_z16_ae286b6 = bit32.bxor(_z16_ae286b6, bit32.lshift(_z16_ae286b6, 5))
end
_z44_4daa78b = 20
elseif _z44_4daa78b == 36 then
_z35_049ff25 = bit32.bxor
_z44_4daa78b = 15
elseif _z44_4daa78b == 39 then
_z34_4720f2c = function(t, n)
local parts, pi, i = {}, 0, 1
while i <= n do
local j = i + 999 if j > n then j = n end
pi = pi + 1 parts[pi] = _z22_ef11d8f(_z52_6092d01(t, i, j)) i = j + 1
end
return table.concat(parts)
end
_z44_4daa78b = 25
elseif _z44_4daa78b == 8 then
MAX_CODE = 4194304
_z44_4daa78b = 19
elseif _z44_4daa78b == 24 then
return _z1_4dc04f7(0, {}, ...)
end
end
