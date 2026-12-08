// Feather disable all

function __UIIconButtonCore(_id, _icon, _frame)
{
    var _sprite = UIIconGet(_icon);
    
    ImGuiPushID(_id);
    var _clicked = __imgui_image_button("##b", _sprite, _frame, c_white, 1, c_white, 0, sprite_get_width(_sprite), sprite_get_height(_sprite), sprite_get_uvs(_sprite, _frame));
    ImGuiPopID();
    
    var _right = ImGuiIsItemClicked(ImGuiMouseButton.Right);
    
    __UISetWidgetState(_clicked, _clicked, false, _right);
    
    return _clicked;
}