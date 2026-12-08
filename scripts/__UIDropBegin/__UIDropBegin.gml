// Feather disable all

function __UIDropBegin()
{
    static _state = __UIDropState();
    
    with (_state)
    {
        hovering = false;
        dropped = false;
        
        if (is_callable(source))
        {
            var _input = source();
            
            hovering = _input.hovering;
            dropped = _input.dropped;
            x = _input.x;
            y = _input.y;
            
            if (array_length(_input.files) > 0)
            {
                files = variable_clone(_input.files);
            }
            else if (hovering)
            {
                files = [  ];
            }
        }
        
        candidate = undefined;
        candidatePriority = -infinity;
        candidateData = undefined;
    }
}