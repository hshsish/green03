//
//  CalendarViewModelProtocol.swift
//  green03
//
//  Created by Karina Kazbekova on 05.04.2026.
//


import Foundation

protocol CalendarViewModelProtocol {
    var months: [Date] { get }
    func getDays(for index: Int) -> [CalendarDay]?
    func monthTitle(for date: Date) -> String
}