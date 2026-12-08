// Feather disable all

function __AppDropImport(_command, _files, _index)
{
    if (array_length(_files) == 1)
    {
        CmdrCommandRun(_command, [ _files[0], _index ]);
    }
    else
    {
        CmdrCommandRun(_command, [ _files, -1 ]);
    }
}