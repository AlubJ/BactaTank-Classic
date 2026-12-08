// Feather disable all

function CalicoPoseGetWorlds(_model)
{
    static _system = __CalicoSystem();
    
    var _pose = _system.__pose;
    
    if (_pose == undefined)
    {
        return _model.GetBoneWorldMatrices();
    }
    
    var _count = _model.GetBoneCount();
    var _poseCount = array_length(_pose);
    var _worlds = array_create(_count, undefined);
    
    var _i = 0;
    repeat (_count)
    {
        var _bone = _model.GetBone(_i);
        var _local = (_i < _poseCount) ? _pose[_i] : undefined;
        
        if (_local == undefined)
        {
            _local = _bone.bindMatrix;
        }
        
        var _parent = _bone.parent;
        
        if (_parent >= 0 && _parent < _i)
        {
            _worlds[_i] = matrix_multiply(_local, _worlds[_parent]);
        }
        else
        {
            _worlds[_i] = _local;
        }
        
        _i++;
    }
    
    return _worlds;
}