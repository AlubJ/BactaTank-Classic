function AppLocatorInspector() : AppInspector("Locator") constructor
{
    __shown = undefined;
    __matrix = undefined;
    __transform = undefined;
    
    static __identity = [ 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1 ];
    
    static __Get = function (_model, _index)
    {
        return _model.GetLocator(_index);
    }
    
    static __Render = function (_model, _locator)
    {
        if (_locator != __shown || !array_equals(_locator.matrix, __matrix))
        {
            __shown = _locator;
            __matrix = variable_clone(_locator.matrix);
            __transform = BactaMatrixDecompose(_locator.matrix);
        }
        
        if (ImGuiBeginChild("LocatorEditor", 0, -1, ImGuiChildFlags.Border))
        {
            __RenderGeneral(_locator);
            __RenderTransform();
        }
        
        ImGuiEndChild();
    }
    
    static __RenderGeneral = function (_locator)
    {
        UIGroupBegin("General");
        UIFormBegin(110);
        
        var _name = UIRowText("Name", _locator.name);
        
        if (UIChanged())
        {
            __Apply({ name: _name });
        }
        
        var _bone = UIRowCombo("Parent Bone", _locator.bone, AppListItems("bone"));
        
        if (UIChanged())
        {
            __Apply({ bone: _bone });
        }
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __RenderTransform = function ()
    {
        var _transform = __transform;
        
        UIGroupBegin("Transform");
        UIFormBegin(110);
        
        var _translation = UIRowVec("Position", _transform.translation, 0.01);
        
        if (UIChanged())
        {
            __Transform(_translation, _transform.rotation, _transform.scale);
        }
        
        var _rotation = UIRowVec("Rotation", _transform.rotation, 0.5, 0, 0, "%.1f");
        
        if (UIChanged())
        {
            __Transform(_transform.translation, _rotation, _transform.scale);
        }
        
        var _scale = UIRowVec("Scale", _transform.scale, 0.01);
        
        if (UIChanged())
        {
            __Transform(_transform.translation, _transform.rotation, _scale);
        }
        
        UIFormEnd();
        
        UIAlignCenter(100);
        
        if (ImGuiButton("Reset", 100))
        {
            CmdrCommandRun("locator.set", [ __index, { matrix: variable_clone(__identity) } ]);
        }
        
        UIGroupEnd();
    }
    
    static __Transform = function (_translation, _rotation, _scale)
    {
        __transform = { translation: _translation, rotation: _rotation, scale: _scale };
        __matrix = BactaMatrixCompose(_translation, _rotation, _scale);
        __Apply({ matrix: __matrix });
    }
    
    static __Apply = function (_values)
    {
        __edit.Apply("locator.set", [ __index ], _values, __SetValues);
    }
    
    static __SetValues = function (_model, _args, _values)
    {
        return _model.SetLocatorValues(_args[0], _values);
    }
}