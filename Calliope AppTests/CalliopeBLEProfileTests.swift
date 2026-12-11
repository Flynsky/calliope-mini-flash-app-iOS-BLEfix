//
//  CalliopeBLEProfileTests.swift
//  Calliope AppTests
//
//  Copyright © 2026 calliope. All rights reserved.
//

import CoreBluetooth
import XCTest
@testable import Calliope_App

final class CalliopeBLEProfileTests: XCTestCase {

    func testJacdacServiceIsResolvedFromItsUuid() {
        let uuid = CBUUID(string: "f8530001-a97f-49f5-a554-3e373fbea2d5")

        XCTAssertEqual(CalliopeBLEProfile.uuidServiceMap[uuid], .jacdac)
    }

    func testJacdacCharacteristicsBelongToJacdacService() {
        for characteristic in [CalliopeCharacteristic.jacdacTx, .jacdacRx, .jacdacDiagnostics] {
            XCTAssertEqual(CalliopeBLEProfile.characteristicServiceMap[characteristic], .jacdac)
        }
    }

    func testJacdacServiceIsDiscoveredAndOptional() {
        XCTAssertTrue(DiscoveredDevice.discoverableServices.contains(.jacdac))
        XCTAssertTrue(CalliopeAPI.services.contains(.jacdac))
    }
}
