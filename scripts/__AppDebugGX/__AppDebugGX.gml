/// @ignore
function __AppDebugGX()
{
    static _frameKeys = [
        "cpuMs", "gpuMs", "drawCalls", "indexedDrawCalls", "batches", "vertices", "indices", "primitives",
        "stateSets", "stateSkips", "uniformUploads", "uniformBytes", "bufferUpdates", "bufferBytes",
        "textureUpdates", "textureBytes", "drawErrors",
    ];
    
    var _timing = ImGuiCheckbox("GPU Timing", GXDebugIsTiming());
    
    if (ImGuiIsItemEdited())
    {
        GXDebugSetTiming(_timing);
    }
    
    ImGuiSameLine();
    
    if (ImGuiSmallButton("Reset Totals"))
    {
        GXDebugReset();
    }
    
    if (ImGuiCollapsingHeader("Frame", undefined, ImGuiTreeNodeFlags.DefaultOpen))
    {
        __AppDebugValues("##gxFrame", GXDebugGetFrame(), _frameKeys);
    }
    
    if (ImGuiCollapsingHeader("Totals"))
    {
        __AppDebugValues("##gxTotals", GXDebugGetTotals(), _frameKeys);
    }
    
    if (ImGuiCollapsingHeader("Resources", undefined, ImGuiTreeNodeFlags.DefaultOpen))
    {
        __AppDebugValues("##gxResources", GXDebugGetResources());
    }
    
    if (ImGuiCollapsingHeader("Video Memory"))
    {
        __AppDebugValues("##gxVideoMemory", GXDebugGetVideoMemory());
    }
}