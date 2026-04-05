//
//  CalendarRepositoryProtocol.swift
//  green03
//
//  Created by Karina Kazbekova on 05.04.2026.
//


import Foundation

protocol CalendarRepositoryProtocol {
    func getDays(for monthDate: Date) throws -> [CalendarDay]
}