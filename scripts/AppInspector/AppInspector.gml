// Feather disable all

function AppInspector(_label) constructor
{
    __label = _label;
    __index = -1;
    __edit = new AppEditSession();
    
    static Render = function (_index)
    {
        var _model = BactaModelGet();
        var _item = __Get(_model, _index);
        
        if (_item == undefined)
        {
            ImGuiText($"This {string_lower(__label)} doesn't exist.");
            return;
        }
        
        if (_index != __index)
        {
            __edit.Reset();
            __index = _index;
        }
        
        ImGuiText($"{__label} {_index}");
        
        var _readOnly = _model.IsReadOnly();
        
        if (_readOnly)
        {
            ImGuiSameLine();
            ImGuiTextDisabled("(read only)");
        }
        
        ImGuiSpacing();
        
        if (_readOnly)
        {
            UIReadOnlyBegin();
        }
        
        __Render(_model, _item);
        
        if (_readOnly)
        {
            UIReadOnlyEnd();
        }
    }
    
    static Destroy = function ()
    {
        
    }
    
    static __Get = function (_model, _index)
    {
        return undefined;
    }
    
    static __Render = function (_model, _item)
    {
        
    }
}