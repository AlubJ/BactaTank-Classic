// Feather disable all

function CalicoStepUploadTextures(_getModel)
{
    var _state = {
        getModel: _getModel,
        cursor: 0,
    };
    
    return { label: "Uploading textures", run: method(_state, __CalicoStepUploadTextures) };
}