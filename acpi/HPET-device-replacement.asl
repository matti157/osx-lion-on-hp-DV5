DefinitionBlock ("", "SSDT", 2, "DV5", "HPETFIX", 0x1000)
{
    Device (HPET)
    {
        Name (_HID, EisaId ("PNP0103"))
        Name (_CID, EisaId ("PNP0C01"))
        Name (_STA, 0x0F)
        Name (_CRS, ResourceTemplate ()
        {
            IRQNoFlags () {0,8,11}
            Interrupt (ResourceConsumer, Edge, ActiveHigh, Exclusive, ,, ) {0x17}
            Memory32Fixed (ReadWrite, 0xFED00000, 0x00000400, )
        })
    }
}
