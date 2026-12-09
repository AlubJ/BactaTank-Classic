// Feather disable all

function AppInitToolCommands()
{
    CmdrCommandAdd("tools.swizzle", function ()
    {
        UIModalOpen("modal.swizzle");
    }, { allowDuringTask: false });
}