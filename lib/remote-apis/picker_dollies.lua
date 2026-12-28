--------------------------------------------------------------------------------
-- Even Pickier Dollies (https://mods.factorio.com/mod/even-pickier-dollies) support
--------------------------------------------------------------------------------

local const = require('lib.constants')

---@class (partial) LuaRemote.InterfaceMap
---@field PickerDollies epd.RemoteInterface

---@class epd.RemoteInterface
---@field dolly_moved_entity_id fun(): defines.events
---@field add_oblong_name       fun(name: string, distance: number?): boolean
---@field remove_oblong_name    fun(name: string): boolean
---@field get_oblong_names      fun(): table<string, number>
---@field add_blacklist_name    fun(name: string): boolean
---@field remove_blacklist_name fun(name: string): boolean
---@field get_blacklist_names   fun(): table<string, boolean>

local function picker_dollies_init()
    if remote.interfaces['PickerDollies'] and remote.interfaces['PickerDollies']['add_oblong_name'] then
        remote.call('PickerDollies', 'add_oblong_name', const.dico_name)
    end
end

return {
    on_init = picker_dollies_init,
    on_load = picker_dollies_init,
}
