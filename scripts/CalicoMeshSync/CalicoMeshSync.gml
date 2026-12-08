// Feather disable all

function CalicoMeshSync(_mesh)
{
    if (!_mesh.__gpuDirty)
    {
        return false;
    }
    
    CalicoMeshUpload(_mesh);
    return true;
}