//
//  Module2.swift
//  SwiftReview
//
//  Created by Raul Rodriguez on 12/8/26.
//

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
    // 0..<n 
