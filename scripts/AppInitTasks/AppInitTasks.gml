// Feather disable all

function AppInitTasks()
{
    CmdrTaskSetStartHandler(function ()
    {
        UIModalOpen("ui.task");
    });
    
    CmdrTaskSetEndHandler(function (_success)
    {
        
    });
}