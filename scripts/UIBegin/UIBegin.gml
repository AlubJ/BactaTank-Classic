// Feather disable all

///
/// Begin the UI
///
function UIBegin()
{
    instance_create_depth(0, 0, 0, __UIWorker);
    __UIEnsureBuiltInModals();
}