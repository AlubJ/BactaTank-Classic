function AppIssuesGet()
{
    static _cache = { model: undefined, revision: -1, issues: [  ] };
    
    var _model = BactaModelGet();
    var _revision = BactaModelGetRevision();
    
    if (_cache.model != _model || _cache.revision != _revision)
    {
        _cache.model = _model;
        _cache.revision = _revision;
        _cache.issues = (_model != undefined) ? BactaModelValidate(_model) : [  ];
    }
    
    return _cache.issues;
}