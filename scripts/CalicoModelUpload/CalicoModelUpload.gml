// Feather disable all

function CalicoModelUpload(_model)
{
    var _i = 0;
    repeat (_model.GetMeshCount())
    {
        CalicoMeshUpload(_model.GetMesh(_i));
        _i++;
    }
}