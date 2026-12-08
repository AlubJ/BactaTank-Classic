// Feather disable all

function BactaLocatorLoad(_path)
{
    return BactaLocatorDeserialize(__BactaJsonLoad(_path, "locator"));
}