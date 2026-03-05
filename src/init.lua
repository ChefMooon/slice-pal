local slice_pal = require("slice_pal")

function init(plugin)

    -- "plugin.preferences" as a table with fields for the plugin
    -- (these fields are saved between sessions)
    if plugin.preferences.count == nil then
        plugin.preferences.count = 0
    end

    plugin:newCommand{
        id="open_slice_pal",
        title="Open Slice Pal",
        group="sprite_properties",
        onclick=function()
            slice_pal.open(plugin)
        end
    }
end