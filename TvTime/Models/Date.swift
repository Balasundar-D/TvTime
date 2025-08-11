//
//  Date.swift
//  TvTime
//
//  Created by Balasundar D on 28/07/25.
//

import Foundation


extension Date {
    var dayText: String {
        return formatted(.dateTime.month().day().year())
        }
}

