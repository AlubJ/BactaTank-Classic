function __UIDockNodeExists(_id)
{
    var _node = ImGuiDockBuilderGetNode(_id);
    
    if (is_ptr(_node))
    {
        return (_node != pointer_null);
    }
    
    return (_node != undefined && _node != 0);
}