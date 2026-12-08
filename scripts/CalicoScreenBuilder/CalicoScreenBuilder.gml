// Feather disable all

function CalicoScreenBuilder() constructor
{
    static _system = __CalicoSystem();
    
    __data = [  ];
    __count = 0;
    
    static AddLine = function(_a, _b, _color, _width = 2)
    {
        __Vertex(_a, _b, 0, -1, 1, _width, _color);
        __Vertex(_a, _b, 0, 1, 1, _width, _color);
        __Vertex(_b, _a, 0, 1, -1, _width, _color);
        
        __Vertex(_a, _b, 0, -1, 1, _width, _color);
        __Vertex(_b, _a, 0, 1, -1, _width, _color);
        __Vertex(_b, _a, 0, -1, -1, _width, _color);
    }
    
    static AddPoint = function(_position, _color, _size = 4)
    {
        __Vertex(_position, _position, 1, -1, -1, _size, _color);
        __Vertex(_position, _position, 1, 1, -1, _size, _color);
        __Vertex(_position, _position, 1, 1, 1, _size, _color);
        
        __Vertex(_position, _position, 1, -1, -1, _size, _color);
        __Vertex(_position, _position, 1, 1, 1, _size, _color);
        __Vertex(_position, _position, 1, -1, 1, _size, _color);
    }
    
    static GetVertexCount = function()
    {
        return __count;
    }
    
    static Build = function(_name = "CalicoScreen")
    {
        if (__count == 0)
        {
            return -1;
        }
        
        return GXVertexBufferCreateFromArray(__data, _system.__interfaces[$ CALICO_INTERFACE_SCREEN].GetFormat(), 0, true, _name);
    }
    
    static __Vertex = function(_position, _other, _mode, _x, _y, _size, _color)
    {
        array_push(__data,
            _position[0], _position[1], _position[2],
            _other[0], _other[1], _other[2], _mode,
            _x, _y, _size, 0,
            _color[0], _color[1], _color[2], _color[3]
        );
        
        __count++;
    }
}