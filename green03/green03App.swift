//
//  green03App.swift
//  green03
//
//  Created by Karina Kazbekova on 03.04.2026.
//

import SwiftUI

@main
struct green03App: App {
    @StateObject private var viewModel: CalendarViewModel
    
    init() {
        let repository = CalendarRepository()
        let useCase = GetDaysForMonthUseCase(repository: repository)
        let viewModelInstance = CalendarViewModel(
            useCase: useCase,
            calendar: .current,
            locale: .current
        )
        _viewModel = StateObject(wrappedValue: viewModelInstance)
    }
    
    var body: some Scene {
        WindowGroup {
            PeekableCalendarView(viewModel: viewModel)
        }
    }
}

