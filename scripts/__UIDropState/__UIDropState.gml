// Feather disable all

function __UIDropState()
{
    static _state = {
        source: undefined,
        fallback: undefined,
        hovering: false,
        dropped: false,
        files: [  ],
        x: 0,
        y: 0,
        candidate: undefined,
        candidatePriority: -infinity,
        candidateData: undefined,
        target: undefined,
        delivery: undefined,
    };
    
    return _state;
}