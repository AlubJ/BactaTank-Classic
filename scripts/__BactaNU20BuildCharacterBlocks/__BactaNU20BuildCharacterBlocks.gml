// Feather disable all

/// @self BactaNU20
function __BactaNU20BuildCharacterBlocks()
{
    __export.blocks = {  };
    __export.order = [  ];
    
    __DefineBlock("NTBL", 4);
    
    if (__file.version >= 3)
    {
        __DefineBlock("TREF");
        __DefineBlock("TST0", 0, 0xAB);
    }
    
    __DefineBlock("MS00");
    __DefineBlock("INID");
    __DefineBlock("FDNS");
    __DefineBlock("BNDS");
    __DefineBlock("CDAT");
    
    if (__file.version < 3)
    {
        __DefineBlock("TREF");
        __DefineBlock("TST0", 0, 0xAB);
    }
    
    __DefineBlock("VBIB", 0, 0xAB);
    __DefineBlock("raw", 0, 0, true);
    __DefineBlock("SALI");
    __DefineBlock("DYNO", 8, 0xFE);
    __DefineBlock("GSNH", 0);
}