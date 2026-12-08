// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20CollectHSpecialGeometries(_offset, _out)
{
    var _hspecial = __GetObject(_offset);
    
    if (_hspecial == undefined)
    {
        return;
    }
    
    var _special = __GetObject(_hspecial.displaySpecial);
    
    if (_special == undefined)
    {
        return;
    }
    
    var _clipObject = __GetObject(_special.clipObject);
    
    if (_clipObject == undefined || _clipObject.items == 0)
    {
        return;
    }
    
    var _scene = __GetObject(__registry.root.displayScene);
    
    buffer_jump(__file.nu20Buffer, _clipObject.items);
    
    repeat (_clipObject.count)
    {
        var _index = buffer_read(__file.nu20Buffer, buffer_s32);
        var _item = __GetObject(_scene.items + _index * 0x10);
        
        if (_item != undefined && _item.itemType == 0x82)
        {
            var _geometry = __GetObject(_item.next);
            
            if (_geometry != undefined)
            {
                array_push(_out, _geometry);
            }
        }
    }
    
    buffer_jump(__file.nu20Buffer, 0);
}
