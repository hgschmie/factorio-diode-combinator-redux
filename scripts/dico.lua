------------------------------------------------------------------------
-- Diode Combinator code
------------------------------------------------------------------------

---@class dico.DiCo
local DiCo = {}

------------------------------------------------------------------------
-- create / delete
------------------------------------------------------------------------

--- Creates a new entity from the main entity, registers with the mod
--- and configures it.
---@param main LuaEntity
function DiCo:create(main)
    if not (main and main.valid) then return nil end

    self:reconfigure(main)
end

---@enum dico.Mode
local MODE = {
    unknown = 0,
    normal = 1,
    invert = 2,
}

---@param parameters ArithmeticCombinatorParameters?
---@return dico.Mode
function DiCo:getMode(parameters)
    if not parameters then return MODE.unknown end
    if parameters.operation == '+' and parameters.second_constant == 0 then return MODE.normal end
    if parameters.operation == '*' and parameters.second_constant == -1 then return MODE.invert end
    return MODE.unknown
end

---@param parameters ArithmeticCombinatorParameters
---@param mode dico.Mode
function DiCo:setMode(parameters, mode)
    if mode == MODE.invert then
        parameters.operation = '*'
        parameters.second_constant = -1
    else
        parameters.operation = '+'
        parameters.second_constant = 0
    end
end

---@param main LuaEntity
function DiCo:reconfigure(main)
    local control_behavior = assert(main.get_or_create_control_behavior()) --[[@as LuaArithmeticCombinatorControlBehavior]]

    local parameters = assert(control_behavior.parameters)
    local mode = self:getMode(parameters)
    if mode ~= MODE.unknown and not parameters.second_signal
        and parameters.first_signal and parameters.first_signal.name == 'signal-each'
        and parameters.output_signal and parameters.output_signal.name == 'signal-each' then
        return
    end

    ---@type ArithmeticCombinatorParameters
    local normalized = {
        first_signal = { type = 'virtual', name = 'signal-each' },
        first_signal_networks = parameters.first_signal_networks,
        output_signal = { type = 'virtual', name = 'signal-each' },
    }
    self:setMode(normalized, mode == MODE.invert and MODE.invert or MODE.normal)
    control_behavior.parameters = normalized
end

return DiCo
