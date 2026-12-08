// Feather disable all

function BactaShapeAnimation() constructor
{
    name = "";
    frameCount = 0;
    channelsPerGroup = 0;
    groups = [  ];
    flags = [  ];
    
    static GetGroupCount = function()
    {
        return array_length(groups);
    }
    
    static GetValue = function(_group, _channel, _frame)
    {
        var _value = groups[_group][_channel];
        
        if (is_array(_value))
        {
            return _value[clamp(_frame, 0, array_length(_value) - 1)];
        }
        
        return _value;
    }
    
    static IsGroupActive = function(_group)
    {
        var _channels = groups[_group];
        
        var _c = 0;
        repeat (array_length(_channels))
        {
            if (is_array(_channels[_c]) || _channels[_c] != 0)
            {
                return true;
            }
            
            _c++;
        }
        
        return false;
    }
    
    static GetDefaultGroup = function()
    {
        var _g = 0;
        repeat (array_length(groups))
        {
            if (IsGroupActive(_g))
            {
                return _g;
            }
            
            _g++;
        }
        
        return 0;
    }
}