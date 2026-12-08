function UIWindow(_uid, _title, _open = true) constructor
{
    __initialised = false;
    __name = $"{_title}###{_uid}";
    
    uid = _uid;
    title = _title;
    open = _open;
    defaultOpen = _open;
    visible = false;
    flags = ImGuiWindowFlags.None;
    size = undefined;
    __shortcutScope = undefined;
    
    static getName = function()
    {
        return __name;
    }
    
    static init = function()
    {
        
    }
    
    static deinit = function()
    {
        
    }
    
    static render = function(_width, _height)
    {
        
    }
}