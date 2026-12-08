// Feather disable all

/// @param {String} label
/// @param {String} path
/// @param {UI_FILE_MODE_*} [mode]
/// @param {Array} [filters] Passed to Stash (ignored for Folder)
/// @param {String} [default]
/// @param {String} [title] Dialog title, defaults to the label
function UIRowFile(_label, _path, _mode = UI_FILE_MODE_OPEN, _filters = [  ], _default = undefined, _title = undefined)
{
    __UIRowBegin(_label, _default != undefined, 29);
    
    var _new = ImGuiInputText("##v", string(_path));
    var _edited = ImGuiIsItemEdited();
    var _committed = ImGuiIsItemDeactivatedAfterEdit();
    
    ImGuiSameLine(0, 4);
    
    if (ImGuiButton("...##browse", 24))
    {
        var _dialogTitle = _title ?? _label;
        var _file = "";
        
        switch (_mode)
        {
            case UI_FILE_MODE_OPEN:
                _file = StashDialogOpen(_dialogTitle, _filters, filename_path(_path));
                break;
            
            case UI_FILE_MODE_SAVE:
                _file = StashDialogSave(_dialogTitle, _filters, filename_name(_path), filename_path(_path));
                break;
            
            case UI_FILE_MODE_FOLDER:
                _file = StashDialogSave(_dialogTitle, [  ], "Select this folder", _path);
                if (_file != "")
                {
                    _file = filename_path(_file);
                }
                break;
        }
        
        if (_file != "")
        {
            _new = _file;
            _edited = true;
            _committed = true;
        }
    }
    
    return __UIRowEnd(_new, _edited, _committed, _default);
}