//
//  Module1.swift
//  SwiftReview
//
//  Created by Raul Rodriguez on 12/5/26.
//


func runModule1() {
    // Rep 1 of 5, Predicting Crash or No Crash
    let names: [String] = ["Ana", "Ben"]
    let first = names.first
    print(first!.count)
    
    // Rep 2 of 5
    var stack: [Int] = []
    let top = stack.popLast()
    //print(top! + 1)
}


// What an optional is
    // Int? is a different type from Int
    // It is a box that holds either an Int or nothing and nothing is written as nil
    // Under the hood it is a two-case enum.
    // Because types differ, the compuler refuses to use an Int? where a plain Int is needed.
// Why Swift does this
    // In Java, any reference can be null and nothing in its type warns you until it throws an NPE
    // In Swift, only an optional type can hold nil
    // A plain String is never nil so the places that can be missing are marked in the type itself
// Creating one
    /*
     var age: Int? = nil
     age = 30
     */
// Assigning a plain value wraps it automatically, an optional var with no value assigned starts as nil which is why a list node's next needs no setup
// print(age) shows Optional(30), the box with its contents
// Six Ways To Deal With The Box
    // if let tries to open the box and runs its block only when there is a value
    /*
     if let years = age {
        print(years + 1)
     } else {
     print("no age")
     }
     */
        // Inside the first block, years is a plain Int and it exists only inside the braces and it is a new constant so age itself is unchanged
    // guard let is the same test the else block must exit the function
        // After the guard, the unwrapped name stays available for the rest of the function
    // ?? gives the value or a fallback when the box is empty: age ?? 0, the right side is only evaluated if it's needed
    // Optional Chaining:
        // a?.b?.c stops at the first nil
        // The whole expression becomes an Optional even when the last property isnt one. That is why head.next?.value was an Int?
    // Force Unwrap
        // age! opens the box with no check
            // If its empty the program stops with "Unexpectedly found nil while unwrapping an Optional value"
        // Use it only when nil is logically impossible
    // Implicitly unwrapped typed like Int! unwrap on their own. Recognize them but avoid them
// Where They Show Up
    // Dictionary lookups, array.first, popLast(), Int("42") (which gives nil for text that is not a number), a list node's next and a tree node's children
// The traps are force-unwrapping a nil, forgetting that hcaining returns an Optional and expecting an if let binding to change the original.


