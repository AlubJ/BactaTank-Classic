function AppDebugWindow() : UIWindow("window.debug", "Debug", false) constructor
{
    size = [ 420, 380 ];
    
    static render = function(_width, _height)
    {
        static _system = __AppSystem();
        
        if (!ImGuiBeginTabBar("##debugSources"))
        {
            return;
        }
        
        var _i = 0;
        repeat (array_length(_system.__debugSources))
        {
            var _source = _system.__debugSources[_i];
            
            if (ImGuiBeginTabItem(_source.name))
            {
                _source.render();
                ImGuiEndTabItem();
            }
            
            _i++;
        }
        
        ImGuiEndTabBar();
    }
}