// Feather disable all

function BactaLocator() constructor
{
    static _system = __BactaSystem();
    
    __BactaFieldsInit(self, _system.__nu20LocatorFields);
    
    name = "";
    path = "";
    
    static Clone = function()
    {
        var _clone = new BactaLocator();
        var _fields = __BactaFieldsSerialize(self, _system.__nu20LocatorFields);
        var _names = struct_get_names(_fields);
        
        var _i = 0;
        repeat (array_length(_names))
        {
            _clone[$ _names[_i]] = _fields[$ _names[_i]];
            _i++;
        }
        
        _clone.name = name;
        
        return _clone;
    }
    
    static Save = function(_path)
    {
        __BactaJsonSave(__Serialize(), _path);
    }
    
    static __Serialize = function()
    {
        var _model = BactaModelGet();
        var _bone = _model.GetBone(bone);
    
        return {
            magic: BACTA_LOCATOR_MAGIC,
            version: BACTA_LOCATOR_VERSION,
            name: name,
            boneName: (_bone != undefined) ? bone.name : "",
            fields: __BactaFieldsSerialize(self, _system.__nu20LocatorFields),
        };
    }
}