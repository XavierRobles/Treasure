local action_message = {}
local bytes = require('bytes')

local read_u16_le = bytes.u16le
local read_u32_le = bytes.u32le

function action_message.parse(data)
    if type(data) ~= 'string' or #data < 0x1A then return nil end
    return {
        actor_id = read_u32_le(data, 0x04),
        target_id = read_u32_le(data, 0x08),
        param = read_u32_le(data, 0x0C),
        param2 = read_u32_le(data, 0x10),
        actor_index = read_u16_le(data, 0x14),
        target_index = read_u16_le(data, 0x16),
        message_id = (read_u16_le(data, 0x18) or 0) % 0x8000,
    }
end

return action_message
