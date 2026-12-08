// Feather disable all

function BactaAlertsCollect()
{
    static _system = __BactaSystem();
    
    var _alerts = _system.__alerts;
    _system.__alerts = [  ];
    
    return _alerts;
}