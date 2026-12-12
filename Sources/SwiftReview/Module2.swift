//
//  Module2.swift
//  SwiftReview
//
//  Created by Raul Rodriguez on 12/8/26.
//

func runModule2() {
    print(countdown(from: 5))
    var testBonus: Double = 65.33
    print("Method Call: \(addBonus(&testBonus, by: 24.00))\nTestBonus: \(testBonus)")
    // Control Flow and Functions
    // Function Labels
        // A parameter can have an outside label for the caller and a separate inside name for the body
        // In func scale(_ value: Int, by factor: Int), the caller writes scale(4, by: 3)
            // The _ removes the outside label, by is the label and factor is the name used inside
        // With no _ and a single name, that name is the label and leaving it out is a compile error
        // A parameter can also have a default value, liek times: Int = 1, which lets the caller omit it
    // Other Function Features
        // A fucntion can return several values as a tuple: (min: Int, max: Int)
        // A function has a type like (Int, Int) -> Int
        // Functions can be nested inside other functions
        // A parameter written Int.. arrives as an array
    // Parameters are constants and inout
        // Inside a funciton you cannot assign to a parameter
        // The inout keywork on the parameter makes the function work on the caller's own variable
            // and the caller writes & in front of a var to pass it
        // The same variable cannot be passed twice as inout in one call because the exclusivity rules reject that
        // For a class-typed paramter, node.next = x still compiles, since it changes the object but node = other needs inout.
    // Control Flow
        // A switch must cover every case, has no fallthrough, and can group values (case 1, 2:) match ranges (case 1...5:) and add where conditions
        // Loops are for-in, while and repeat-while. There is no C-Style for(;;). A label such as outer: lets break and continue target a specific loop
        // 0..<n excludes the upper end and 1...n includes it. A range whose lower bound is above its upper boudn crashes
        // To count down or by steps, use stride(from:to:by:), where to excludes the end and through includes it, or use reversed()
    // Rep 1"
    func scale(_ value: Int, by factor: Int) -> Int {
        return value * factor
    }
    print(scale(4, by: 3))
    // This method call doesnt crash since no name is mandated to the caller for value except the by which is used with factor within the method
    // Rep 2
    var total = 0
    for i in stride(from: 10, to: 0, by: -3) {
        total += i
    }
    print(total)
    // this method increments total each time i is decremented by 3, starting at 10. 10 -> 7 -> 4 -> 1, total = 22
    // Rep 3
    let n = 0
    var total2 = 0
    for i in n...1 { total2 += i }
    print(total2)
    // this would crash because 1...0 has a lower bound above its upper bound and Swift wont form that range.
    // Java's for (int i = 1; i <= n; i++) would just run zero times for n = 0
    // When the count might be 0 or negative in Swift, stride(from: 1, through: n: by: 1) is the same form since it simply produces nothing
    // Rep 4
    let score = 85
    switch score {
    case 90...100:
        print("A")
    case 80..<90:
        print("B")
    case 70..<80:
        print("C")
    default:
        print("F")
    }
    // Had to implement the defualt case to prevent the crash, switch cases must be exhaustive
    // Rep 5
    class Box {
        var count = 0
    }
    func bump(_ box: Box) { box.count += 1 }
    let b = Box(); bump(b); print(b.count)
    // if wanting to reasign it, Swift gives two options:
        // Copy the parameter into a local var at the top of the function and reassign that
        // Mark the parameter inout, which the function works on the caller's own variable rather than on a copy of what it holds
        // Two things change in the code
    func replace(_ box: inout Box) {
        box = Box()
    }
    var c = Box(); replace(&c)
    // The parameter is marked inout and the caller writes & in front of the variable it passes.
    // That variable must be a var, because a let cannot be handed over
    // Now box = Box() is allowed and it changes the caller's variable itself
    // After the call, b refers to the brand new Box and the old one is realsed if nothing else holds it
    // The local-copy option is different, inside the fucntion youd write var local = box and then assign local = Box()
    // That changes only local, which disappears when the function ends
    // The caller's b still refers to the original object
    // Rep 6
    outer: for i in 1...3 {
        for j in 1...3 {
            if j == 2 { continue outer }
            print(i, j)
        }
    }
    // continue outer abandons the entire inner loop and moves the outer loop to its next value, so think about whether j = 3 ever gets a turn in a given pass
    // Rep 7
    var count2 = 0
    for _ in 0..<0 { count2 += 1 }
    for _ in 0...0 { count2 += 1 }
    print(count2)
    // Rep 8
    var result2 = 0
    for i in (1...4).reversed() { result2 = result2 * 10 + i }
    print(result2)
    // Rep 9
    var o = 5
    switch o {
    case 1,2,3,5,7,9:
        print("odd digit")
    case 5:
        print("five")
    default:
        print("other")
    }
    // Rep 10
    let m = 1
    switch m {
    case 1:
        return
    case 2:
        print("two")
    default:
        print("other")
    }
}


func letterGrade(_ score: Int) {
    /*
     A letter-grade function that takes one score with no label on the argument.
     Scores outside 0 to 100 give "invalid".
     Otherwise 90 and up is "A", then "B" for 80 up to 90, "C" for 70 up to 80, "D" for 60 up to 70, and "F" below 60.
     */
    guard score >= 0 && score <= 100 else { print("Invalid"); return }
    switch score {
    case 90...:
        print("A")
    case 80..<90:
        print("B")
    case 70..<80:
        print("C")
    case 60..<70:
        print("D")
    default:
        print("F")
    }
}

func countdown(from start: Int, by step: Int = 1) -> (count: Int, total: Int) {
    /*
     A countdown function with a labelled from start and a by step that defaults to 1.
     It visits start, start minus step, and so on, down to 1,
     and returns two values together:
        how many numbers it visited and their sum. If the start or the step is below 1, it returns 0 for both.
     */
    guard start > 0 && step > 0 else { return (count: 0, total: 0)}
    var total: Int = 0
    var count: Int = 0
    // to: never includes the end value (O in this case) while through: inlcudes it if the sequence lands exactly on it
    // With through: the sequence aslo stops once the next value would go below 1 so it never visits 0 or negatives
    for i in stride(from: start, to: 0, by: -step) {
        total += i
        count += 1
    }
    return (count: count, total: total)
}

func addBonus(_ currentBonus: inout Double, by amt: Double) -> Double {
    /*
     A bonus function that adds points to a score you pass in, so the caller's own variable changes.
     The caller's score must never go above 100, and points that are 0 or negative change nothing.
     */
    guard currentBonus + amt <= 100 && amt > 0 else { return currentBonus }
    currentBonus += amt; return currentBonus
}
