///
/// Initialise all assets
///
function AppInitAssets()
{
    // About text
    StashFileLoad("text.about", "about.txt");
    
    // Images
    StashFileLoad("image.logo", "assets/BactaTankLogo.png");
    StashFileLoad("image.logoText", "assets/BactaTankLogoText.png");
    
    // Shaders
    StashFileLoad("shader.nu20", "shaders/nu20.hlsl");
    StashFileLoad("shader.wireframe", "shaders/wireframe.hlsl");
    StashFileLoad("shader.solid", "shaders/solid.hlsl");
    StashFileLoad("shader.texture", "shaders/texture.hlsl");
    StashFileLoad("shader.screen", "shaders/screen.hlsl");
}