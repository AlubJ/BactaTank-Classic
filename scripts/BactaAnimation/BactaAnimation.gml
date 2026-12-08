// Feather disable all

function BactaAnimation() constructor
{
    name = "";
    version = "";
    frameCount = 0;
    playbackFrameCount = 0;
    nodes = [  ];
    
    static GetNodeCount = function()
    {
        return array_length(nodes);
    }
    
    static GetNodeFlags = function(_node)
    {
        return nodes[_node].flags;
    }
    
    static UsesIdentityRule = function()
    {
        return (version == "4INA");
    }
    
    static UsesQuaternionBlend = function()
    {
        return (version != "4INA");
    }
    
    static IsChannelAnimated = function(_node, _channel)
    {
        return is_array(nodes[_node].channels[_channel]);
    }
    
    static GetValue = function(_node, _channel, _frame)
    {
        var _value = nodes[_node].channels[_channel];
        
        if (is_array(_value))
        {
            return _value[clamp(_frame, 0, array_length(_value) - 1)];
        }
        
        return _value;
    }
}