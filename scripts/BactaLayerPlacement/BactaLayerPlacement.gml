// Feather disable all

function BactaLayerPlacement(_model = -1, _skinned = true, _bone = -1, _flags = 4) constructor
{
    model = _model;
    skinned = _skinned;
    bone = _bone;       // Static only
    flags = _flags;     // Visibility flags of the hspecial
    
    static GetGameModel = function(_bactaModel)
    {
        return _bactaModel.GetGameModel(model);
    }
    
    static GetAttachBone = function()
    {
        return skinned ? -1 : bone;
    }
    
    static IsBlended = function(_bactaModel)
    {
        return _bactaModel.IsGameModelBlended(model);
    }
    
    static GetSlot = function(_bactaModel)
    {
        return (skinned ? BACTA_GAME_MODEL_SKINNED : BACTA_GAME_MODEL_STATIC) + (IsBlended(_bactaModel) ? 2 : 0);
    }
}