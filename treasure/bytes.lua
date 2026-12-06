-- Packet offsets are zero-based.

local bytes = {}

function bytes.u16le(data, offset)
    if type(data) ~= 'string' then return nil end
    local i = (tonumber(offset) or 0) + 1
    local b1, b2 = data:byte(i, i + 1)
    if b1 == nil or b2 == nil then return nil end
    return b1 + (b2 * 0x100)
end

function bytes.u32le(data, offset)
    if type(data) ~= 'string' then return nil end
    local i = (tonumber(offset) or 0) + 1
    local b1, b2, b3, b4 = data:byte(i, i + 3)
    if b1 == nil or b2 == nil or b3 == nil or b4 == nil then return nil end
    return b1 + (b2 * 0x100) + (b3 * 0x10000) + (b4 * 0x1000000)
end

return bytes
