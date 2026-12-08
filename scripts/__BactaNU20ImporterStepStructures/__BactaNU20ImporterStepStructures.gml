// Feather disable all

function __BactaNU20ImporterStepStructures()
{
    try
    {
        __ParseGSNH();
        
        __ParseNativeScene(__registry.root.nativeScene);
        __ParseDisplayScene(__registry.root.displayScene);
        
        __ParseCharacter();
        __ParseScene();
        
        return true;
    }
    catch (_e)
    {
        __error = __BactaFormatError(_e);
        return false;
    }
}