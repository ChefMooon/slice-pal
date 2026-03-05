



------------------Dialogs Start------------------

local sp_dialog = Dialog("Slice Pal")
sp_dialog
    :button { id="refresh", text="Refresh", onclick=function() spRefresh() end }
    :button { id="close", text="Close", onclick=function() sp_dialog:close() end }

------------------Dialogs End------------------

function spRefresh()
    local sprite = app.activeSprite
    if not sprite then return end

    local slice_list = {}
    for i, slice in ipairs(sprite.slices) do
        table.insert(slice_list, slice.name)
    end

    -- For demonstration, we just print the slice names to the console.
    print("Slices in the active sprite:")
    for i, name in ipairs(slice_list) do
        print(i .. ": " .. name)
    end
end

local func = {}

function func.open(plugin)
    sp_dialog:show()
end

function func.refresh()
    spRefresh()
end

return func