function AppMeshInspector() : AppInspector("Mesh") constructor
{
    __preview = new AppModelPreview();
    
    __affectedMesh = undefined;
    __affected = [  ];
    
    static __primitiveNames = { p6: "Triangle Strip" };
    
    static __Get = function (_model, _index)
    {
        return _model.GetMesh(_index);
    }
    
    static __Render = function (_model, _mesh)
    {
        var _users = _model.GetMeshUsers(__index);
        var _material = (array_length(_users) > 0) ? _users[0].material : -1;
        
        __preview.Render(__index, method({ index: __index, material: _material }, function (_renderer, _model)
        {
            _renderer.PushStaticMesh(_model, index, material);
            return _model.GetMeshesBounds([ index ]);
        }));
        
        ImGuiSpacing();
        
        if (ImGuiBeginChild("MeshDetails", 0, -1, ImGuiChildFlags.Border))
        {
            __RenderGeneral(_mesh);
            __RenderGeometry(_mesh);
            __RenderSkinning(_model, _mesh);
            __RenderShapes(_mesh);
            __RenderUsers(_model, _users);
        }
        
        ImGuiEndChild();
    }
    
    static __RenderGeneral = function (_mesh)
    {
        UIGroupBegin("General");
        UIFormBegin(110);
        
        var _name = UIRowText("Name", _mesh.name);
        
        if (UIChanged())
        {
            __edit.Apply("mesh.set", [ __index ], { name: _name }, __SetValues);
        }
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __SetValues = function (_model, _args, _values)
    {
        return _model.SetMeshValues(_args[0], _values);
    }
    
    static __RenderGeometry = function (_mesh)
    {
        UIGroupBegin("Geometry");
        UIFormBegin(110);
        
        UIRowValue("Vertices", _mesh.vertexCount);
        UIRowValue("Triangles", _mesh.GetTriangleCount());
        UIRowValue("Indices", array_length(_mesh.indices));
        UIRowValue("Primitive", __primitiveNames[$ $"p{_mesh.primitiveType}"] ?? "Triangle List");
        UIRowValue("Shapes", _mesh.GetShapeCount());
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __RenderSkinning = function (_model, _mesh)
    {
        var _boneItems = AppListItems("bone");
        var _boneCount = array_length(_boneItems);
        var _items = array_concat([ "None" ], _boneItems);
        
        UIGroupBegin("Skinning");
        UIFormBegin(110);
        
        var _i = 0;
        repeat (8)
        {
            var _bone = _mesh.bones[_i];
            var _current = 0;
            
            if (_bone != 0xFF)
            {
                _current = (_bone < _boneCount) ? (_bone + 1) : -1;
            }
            
            ImGuiPushID(_i);
            
            if (_current < 0)
            {
                ImGuiTextColored($"Bone {_i}: Missing bone {_bone}", 1, 0.4, 0.4, 1);
                _current = 0;
            }
            
            var _picked = UIRowCombo($"Bone {_i}", _current, _items, 0);
            
            if (_picked != _current)
            {
                var _bones = variable_clone(_mesh.bones);
                _bones[_i] = (_picked == 0) ? 0xFF : (_picked - 1);
                
                __edit.Apply("mesh.set", [ __index ], { bones: _bones }, __SetValues);
            }
            
            ImGuiPopID();
            _i++;
        }
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __RenderUsers = function (_model, _users)
    {
        var _gameModelItems = AppListItems("gameModel");
        
        UIGroupBegin("Used By");
        
        if (array_length(_users) == 0)
        {
            ImGuiTextDisabled("Not used by any game model.");
        }
        
        var _i = 0;
        repeat (array_length(_users))
        {
            var _user = _users[_i];
            
            ImGuiPushID(_i);
            
            if (ImGuiSelectable($"{_gameModelItems[_user.gameModel]}, entry {_user.entry}"))
            {
                AppSelectionSet($"model:gameModel:{_user.gameModel}");
            }
            
            ImGuiPopID();
            _i++;
        }
        
        UIGroupEnd();
    }
    
    static __RenderShapes = function (_mesh)
    {
        var _count = _mesh.GetShapeCount();
        
        if (_count == 0)
        {
            return;
        }
        
        UIGroupBegin("Blend Shapes");
        UIFormBegin(110);
        
        if (ImGuiBeginChild("ShapeKeys", 0, 150, ImGuiChildFlags.Border))
        {
            var _i = 0;
            repeat (_count)
            {
                ImGuiSelectable($"Shape {_i}");
                _i++;
            }
        }
        
        ImGuiEndChild();
        
        UIFormEnd();
        UIGroupEnd();
    }
    
    static __CountAffected = function (_mesh)
    {
        var _shapes = _mesh.dynamicBuffers;
        var _counts = array_create(array_length(_shapes), 0);
        
        var _s = 0;
        repeat (array_length(_shapes))
        {
            var _delta = _shapes[_s];
            var _count = 0;
            
            var _v = 0;
            repeat (array_length(_delta) div 3)
            {
                var _base = _v * 3;
                
                if (_delta[_base] != 0 || _delta[_base + 1] != 0 || _delta[_base + 2] != 0)
                {
                    _count++;
                }
                
                _v++;
            }
            
            _counts[_s] = _count;
            _s++;
        }
        
        return _counts;
    }
    
    static Destroy = function ()
    {
        __preview.Destroy();
    }
}