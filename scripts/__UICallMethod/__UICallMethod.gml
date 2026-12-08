// Feather disable all

function __UICallMethod(_scope, _function, _args)
{
    return method_call(method(_scope, _function), _args);
}