function UIDockSplit(_node, _dir, _ratio)
{
    var _existed = array_create(512, false);
    
    var _i = 1;
    repeat (512)
    {
        _existed[_i] = __UIDockNodeExists(_i);
        _i++;
    }
    
    var _atDir = ImGuiDockBuilderSplitNode(_node, _dir, _ratio)[0];
    
    var _i = 1;
    repeat (512)
    {
        if (!_existed[_i] && _i != _atDir && __UIDockNodeExists(_i))
        {
            return [_atDir, _i];
        }
        _i++;
    }
    
    __UIWarn("Could not find the opposite node after a dock split.");
    return [_atDir, _atDir];
}