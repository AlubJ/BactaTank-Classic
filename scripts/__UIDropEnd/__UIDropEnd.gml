// Feather disable all

function __UIDropEnd()
{
    static _state = __UIDropState();
    
    with (_state)
    {
        delivery = undefined;
        target = hovering ? candidate : undefined;
        
        if (!dropped || array_length(files) == 0)
        {
            return;
        }
        
        if (candidate != undefined)
        {
            delivery = { id: candidate, files: variable_clone(files), data: candidateData };
        }
        else if (is_callable(fallback))
        {
            fallback(variable_clone(files));
        }
    }
}