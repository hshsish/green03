//
//  PeekableCalendarView.swift
//  green03
//
//  Created by Karina Kazbekova on 05.04.2026.
//

import SwiftUI

struct PeekableCalendarView: View {
    @ObservedObject var viewModel: CalendarViewModel
    
    private let peekOffset: CGFloat = 100
    private let cardScale: CGFloat = 0.92
    private let verticalSpacing: CGFloat = 0.71
    
    @State private var currentIndex: Int
    
    private var weekdaySymbols: [String] {
        let calendar = Calendar.current
        let symbols = calendar.shortWeekdaySymbols
        let first = calendar.firstWeekday
        guard first > 1 else { return symbols }
        return Array(symbols.dropFirst(first - 1) + symbols.prefix(first - 1))
    }
    
    init(viewModel: CalendarViewModel) {
        self.viewModel = viewModel
        
        let now = Date()
        let calendar = Calendar.current
        let initialIndex = viewModel.months.firstIndex {
            calendar.isDate($0, equalTo: now, toGranularity: .month)
        } ?? 0
        
        self._currentIndex = State(initialValue: initialIndex)
    }
    
    var body: some View {
        GeometryReader { geo in
            let size = geo.size
            let cardWidth = size.width * cardScale
            let cardHeight = (size.height - peekOffset * 2) * cardScale
            let step = (size.height - peekOffset * 2) * verticalSpacing
            
            ZStack {
                Color.appBackgroundGradient.ignoresSafeArea()
                
                let range = max(0, currentIndex - 3)...min(viewModel.months.count - 1, currentIndex + 3)
                
                ForEach(Array(range), id: \.self) { i in
                    let yOffset = CGFloat(i - currentIndex) * step
                    let isVisible = abs(i - currentIndex) <= 3
                    
                    if let days = viewModel.getDays(for: i) {
                        MonthCardView(
                            monthTitle: viewModel.monthTitle(for: viewModel.months[i]),
                            days: days,
                            weekdaySymbols: weekdaySymbols,
                            isCenter: i == currentIndex
                        )
                        .frame(width: cardWidth, height: cardHeight)
                        .offset(y: yOffset)
                        .zIndex(Double(i == currentIndex ? 100 : 50 - abs(i - currentIndex)))
                        .opacity(isVisible ? 1 : 0)
                        .scaleEffect(isVisible ? 1 : 0.95)
                        .animation(.interactiveSpring(response: 0.35, dampingFraction: 0.85), value: currentIndex)
                    }
                }
            }
            .frame(width: size.width, height: size.height)
            .contentShape(Rectangle())
            .gesture(
                DragGesture()
                    .onChanged { _ in }
                    .onEnded { value in
                        let threshold = size.height * 0.15
                        let velocity = value.predictedEndLocation.y - value.location.y
                        var newIndex = currentIndex
                        if value.translation.height < -threshold || velocity < -500 {
                            newIndex = min(currentIndex + 1, viewModel.months.count - 1)
                        } else if value.translation.height > threshold || velocity > 500 {
                            newIndex = max(currentIndex - 1, 0)
                        }
                        currentIndex = newIndex
                    }
            )
            .ignoresSafeArea()
        }
    }
}
