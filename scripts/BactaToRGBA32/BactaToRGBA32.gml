// Feather disable all

function BactaToRGBA32(_rgba)
{
    var _r = round(clamp(_rgba[0], 0, 1) * 255);
    var _g = round(clamp(_rgba[1], 0, 1) * 255);
    var _b = round(clamp(_rgba[2], 0, 1) * 255);
    var _a = round(clamp(_rgba[3], 0, 1) * 255);
    
    return (_a << 24) | (_b << 16) | (_g << 8) | _r;
}