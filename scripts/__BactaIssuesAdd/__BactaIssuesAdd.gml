// Feather disable all

function __BactaIssueAdd(_issues, _severity, _target, _message)
{
    array_push(_issues, { severity: _severity, target: _target, message: _message });
}