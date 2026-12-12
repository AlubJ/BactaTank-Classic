// Feather disable all

function AppInitTasks()
{
    CmdrTaskSetStartHandler(function ()
    {
        if (!UIModalIsOpen("ui.task"))
        {
            UIModalOpen("ui.task");
        }
    });
    
    CmdrTaskSetEndHandler(function (_success)
    {
        
    });
}