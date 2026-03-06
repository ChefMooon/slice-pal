



------------------Dialogs Start------------------

local sp_dialog
local sp_dialog_visible = false

------------------Dialogs End------------------

local util = require("util")

function centerCanvasOnSlice(slice)
    if not slice or not slice.bounds then return end
    
    -- Calculate the center point of the slice
    local centerX = slice.bounds.x + (slice.bounds.width / 2)
    local centerY = slice.bounds.y + (slice.bounds.height / 2)
    
    -- Pan the editor view to the center of the slice
    app.editor.scroll = {x=centerX, y=centerY}
end

function populateSliceContent(dialog)
    local sprite = app.activeSprite
    
    -- Add slice information and center buttons
    if sprite and #sprite.slices > 0 then
        for i, slice in ipairs(sprite.slices) do
            -- Parse slice data using helper method
            local parsedData = util.parse_slice_data(slice.data)
            local folder = ""
            local export = true  -- Default to true
            
            -- Extract folder and export status from parsed data
            if type(parsedData) == "table" then
                folder = parsedData.folder or ""
                export = parsedData.export
                if export == nil then export = true end
            elseif type(parsedData) == "string" then
                folder = parsedData
            end
            
            local displayName = slice.name
            if folder ~= "" then
                displayName = folder .. "/" .. slice.name
            end
            
            -- Add export status indicator (only show if not exporting)
            local exportStatus = (not export) and "[NO EXPORT] " or ""
            
            -- Format name on first line with export status
            local nameInfo = string.format("%d. %s %s", i, displayName, exportStatus)
            
            -- Format bounds on second line
            local boundsInfo = string.format("(x:%d, y:%d, %dx%d)", 
                slice.bounds.x, slice.bounds.y, 
                slice.bounds.width, slice.bounds.height)
            
            dialog:label { text=nameInfo }
            dialog:newrow {}
            dialog:label { text=boundsInfo }
            dialog:button { text="View", onclick=function() centerCanvasOnSlice(slice) end }
            dialog:newrow {}
        end
    else
        dialog:label { text="No slices in active sprite" }
        dialog:newrow {}
    end
end

function spRefresh()
    -- Close the existing dialog if it's open
    if sp_dialog then
        sp_dialog:close()
    end
    
    -- Create a fresh dialog
    sp_dialog = Dialog{
        title="Slice Pal"
    }
    
    -- Add refresh and close buttons at top
    sp_dialog:button { id="refresh", text="Refresh", onclick=function() spRefresh() end }
    sp_dialog:button { id="close", text="Close", onclick=function() 
        sp_dialog:close()
        sp_dialog_visible = false
    end }
    sp_dialog:separator {}
    
    -- Add slice count summary
    local sprite = app.activeSprite
    local sliceCount = (sprite and #sprite.slices) or 0
    sp_dialog:label { id="sliceCount", text="Slices found: " .. sliceCount }
    sp_dialog:separator {}
    
    populateSliceContent(sp_dialog)
    
    -- Calculate dynamic position based on window size
    local dialogWidth = 270
    local dialogHeight = app.window.height * 0.75
    local margin = 20
    local xPos = app.window.width - dialogWidth - margin
    local yPos = 0
    
    sp_dialog:show{ 
        wait=false,
        autoscrollbars=true,
        bounds=Rectangle(xPos, yPos, dialogWidth, dialogHeight)
    }
    sp_dialog_visible = true
end

function initialize_slices()
    -- Populate the dialog when it opens
    spRefresh()
end

local func = {}

function func.open(plugin)
    initialize_slices()
end

function func.refresh()
    spRefresh()
end

return func