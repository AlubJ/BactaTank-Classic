// Feather disable all

function UIFormBegin(_labelWidth = UI_FORM_LABEL_WIDTH)
{
    static _system = __UISystem();
    
    array_push(_system.__formStack, _system.__formLabelWidth);
    _system.__formLabelWidth = _labelWidth;
}