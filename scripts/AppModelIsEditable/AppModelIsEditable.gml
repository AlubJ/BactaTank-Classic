// Feather disable all

function AppModelIsEditable()
{
    var _model = BactaModelGet();
    
    return (_model != undefined) && !_model.IsReadOnly();
}