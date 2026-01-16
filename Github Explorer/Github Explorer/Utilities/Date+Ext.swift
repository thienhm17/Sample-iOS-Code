//
//  Date+Ext.swift
//  Github Explorer
//
//  Created by Thien Huynh on 13/10/25.
//

import Foundation

extension Date {
    static func date(from isoString: String?) -> Date? {
        guard let isoString else { return nil }
        let isoFormatter = ISO8601DateFormatter()
        return isoFormatter.date(from: isoString)
    }
    
    func formatTimeAgo() -> String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .full
        return formatter.localizedString(for: self, relativeTo: Date())
    }
}
