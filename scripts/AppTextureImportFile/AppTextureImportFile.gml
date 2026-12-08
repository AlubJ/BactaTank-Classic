// Feather disable all

function AppTextureImportFile(_path, _onLoaded, _match = undefined)
{
    if (string_lower(StashFilenameExt(_path)) == ".png")
    {
        UIModalOpen("modal.textureImport", [ _path, _onLoaded, _match ]);
    }
    else
    {
        AppTextureLoad(_path, _onLoaded);
    }
}