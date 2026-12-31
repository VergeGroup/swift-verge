//
//  Log.swift
//  VergeCore
//
//  Created by muukii on 2020/02/24.
//  Copyright © 2020 muukii. All rights reserved.
//

import Foundation

import os.log

enum Log {
    
  static let store = Logger(OSLog.makeOSLogInDebug { OSLog.init(subsystem: "Verge", category: "store") })
  
}

extension OSLog {
  
  @inline(__always)
  fileprivate static func makeOSLogInDebug(_ factory: () -> OSLog) -> OSLog {
#if DEBUG
    return factory()
#else
    return .disabled
#endif
  }
  
}
