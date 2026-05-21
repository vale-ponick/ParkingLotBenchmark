//
//  main.swift
//  ParkingLotBenchmark
//
//  Created by Валерия Пономарева on 21.05.2026.
//

import Foundation

print("🅿️ TASK: Find parking spot #7. Array vs Set — who is faster?")
print("1️⃣ 🚕💨 Fill array 1...10000 and random Set of 5000 occupied spots")
print("2️⃣ ⏱️ Measure .contains(7) on both → compare time ")

// MARK - Data

var allSpots: [Int] = [] // создан пустой массив мест на парковке
var occupedSpots = Set<Int>()  // множество ЗАНЯТЫХ мест

for spot in 1...10000 {
    allSpots.append(spot)
}

for _ in 1...500 {
    occupedSpots.insert(Int.random(in: 1...10000))
}

func measureTime(_ bloc: () -> Void) -> Double {
    let start = CFAbsoluteTimeGetCurrent()
    bloc()
    let end = CFAbsoluteTimeGetCurrent()
    return Double(end - start)
}

// Ищем число, которого точно нет, чтобы массив пробежал до самого конца
let targetSpot = 99999

let arrayTime = measureTime {
    // Повторяем 10 000 раз для точности замера
    for _ in 1...10000 {
        _ = allSpots.contains(targetSpot)
    }
}

let setTime = measureTime {
    for _ in 1...10000 {
        _ = occupedSpots.contains(targetSpot)
    }
}

print("🐢 Array: \(arrayTime) sec.")
print("🚕 Set: \(setTime) sec.")
print("🚀 Set is \(String(format: "%.2f", Double(arrayTime) / Double(setTime))) times faster than Array")

/* 🅿️ TASK: Find parking spot #7. Array vs Set — who is faster?
1️⃣ 🚕💨 Fill array 1...10000 and random Set of 5000 occupied spots
2️⃣ ⏱️ Measure .contains(7) on both → compare time
🐢 Array: 11.620308995246887 sec.
🚕 Set: 0.003885984420776367 sec.
🚀 Set is 2990.31 times faster than Array */


