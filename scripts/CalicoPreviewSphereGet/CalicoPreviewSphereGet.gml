// Feather disable all

function CalicoPreviewSphereGet()
{
    static _system = __CalicoSystem();
    
    if (_system.__previewSphere == undefined)
    {
        _system.__previewSphere = __CalicoPreviewSphereCreate(48, 24);
    }
    
    return _system.__previewSphere;
}