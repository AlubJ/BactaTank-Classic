// Feather disable all

function AppEditSession() constructor
{
    __key = undefined;
    __old = undefined;
    
    static Apply = function (_command, _args, _values, _setter)
    {
        var _key = $"{_command}:{_args}";
        
        var _model = BactaModelGet();
        
        if (_model == undefined || _model.IsReadOnly())
        {
            return;
        }
        
        if (__key != undefined && __key != _key)
        {
            Reset();
        }
        
        if (UIWidgetEdited())
        {
            var _old = _setter(BactaModelGet(), _args, _values);
            
            if (__key == undefined)
            {
                __key = _key;
                __old = _old;
            }
        }
        
        if (UIWidgetCommitted() && __key != undefined)
        {
            CmdrCommandRun(_command, array_concat(_args, [ _values, __old ]));
            Reset();
        }
    }
    
    static Reset = function ()
    {
        __key = undefined;
        __old = undefined;
    }
}