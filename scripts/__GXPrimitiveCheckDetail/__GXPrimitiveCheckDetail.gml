// Feather disable all

function __GXPrimitiveCheckDetail(_caller, _slices, _stacks, _minStacks)
{
    if (_slices < 3)
    {
        __GXError(_caller + ": slices must be at least 3");
    }

    if (_stacks < _minStacks)
    {
        __GXError(_caller + ": stacks must be at least " + string(_minStacks));
    }
}