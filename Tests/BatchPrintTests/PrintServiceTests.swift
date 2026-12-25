import Testing
@testable import BatchPrint

struct PrintServiceTests {
    @Test func canonOverridesDuplexDefault() {
        let options = "CNDuplex/Print Style: None *DuplexFront"
        #expect(PrintService.ppdDuplexOption(in: options, duplex: .simplex) == "CNDuplex=None")
        #expect(PrintService.ppdDuplexOption(in: options, duplex: .duplex) == "CNDuplex=DuplexFront")
    }

    @Test func canonTakesPriorityOverGenericDuplex() {
        let options = """
        Duplex/双面打印: *None DuplexNoTumble DuplexTumble
        CNDuplex/打印样式: *None DuplexFront
        """
        #expect(PrintService.ppdDuplexOption(in: options, duplex: .simplex) == "CNDuplex=None")
        #expect(PrintService.ppdDuplexOption(in: options, duplex: .duplex) == "CNDuplex=DuplexFront")
    }

    @Test func standardDuplexUsesLongEdge() {
        let options = "Duplex/2-Sided Printing: None *DuplexNoTumble DuplexTumble"
        #expect(PrintService.ppdDuplexOption(in: options, duplex: .simplex) == "Duplex=None")
        #expect(PrintService.ppdDuplexOption(in: options, duplex: .duplex) == "Duplex=DuplexNoTumble")
    }

    @Test func unsupportedChoicesLeaveOnlyIPPSides() {
        #expect(PrintService.ppdDuplexOption(in: "CNDuplex: *DuplexFront", duplex: .simplex) == nil)
        #expect(PrintService.ppdDuplexOption(in: "Duplex: *None DuplexTumble", duplex: .duplex) == nil)
        #expect(PrintService.ppdDuplexOption(in: "", duplex: .simplex) == nil)
    }
}
