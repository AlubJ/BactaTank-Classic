// Feather disable all

/// @ignore
function __AppPreviewShow(_model, _entry, _frame)
{
    if (_entry == undefined || _entry.animation == undefined)
    {
        CalicoPoseClear();
    }
    else
    {
        CalicoPoseSet(BactaAnimationSamplePose(_entry.animation, _model, _frame));
    }
    
    if (_entry == undefined || _entry.blend == undefined)
    {
        CalicoShapeWeightsSet(_model, [  ]);
    }
    else
    {
        var _blend = _entry.blend;
        CalicoShapeWeightsSet(_model, BactaShapeAnimationSampleWeights(_blend, _blend.GetDefaultGroup(), _frame));
    }
}