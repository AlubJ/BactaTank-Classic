// Feather disable all

function CalicoStepUploadMeshes(_getModel)
{
    var _state = {
        getModel: _getModel,
        cursor: 0,
        error: "",
    };
    
    return { label: "Uploading meshes", run: method(_state, __CalicoStepUploadMeshes) };
}