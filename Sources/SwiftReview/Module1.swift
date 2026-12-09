//
//  Module1.swift
//  SwiftReview
//
//  Created by Raul Rodriguez on 12/5/26.
//


func runModule1() {
    print(task4(opt: Optional(Int.max)))
    
    
    // Rep 1 of 5, Predicting Crash or No Crash
    let names: [String] = ["Ana", "Ben"]
    let first = names.first
    print(first!.count)
    
    // Rep 2 of 5
    var stack: [Int] = []
    let top = stack.popLast()
    //print(top! + 1)
    
    // Other 3 reps didnt need to be displayed on here but they were rather easy, nil handling in its own way along with type handling
    
    // Chain Readings
    // Rep 1 of 5
    /*
     let a = Node(value: 1); let b = Node(value: 2); a.next = b; let result = a.next?.value
     // The type of result is Optional
     */
    
    // Rep 2 of 5
    // let a = Node(value: 1); let result = a.next?.next?.value
    // It doesn't crash. This is the mix-up to untangle: ? and ! do opposite things when they meet nil.
    // A ? in a chain means "if this is nil, stop here and make the whole chain nil", so nothing can crash from it.
    // Only ! means "I promise this isn't nil", and that's the one that crashes.
    // Here a.next is nil, so the chain stops at the first ?, and result is an Int? holding nil. print(result) shows nil.
    
    // Rep 3 of 5
    /*
     let a = Node(value: 1)
     let b = Node(value: 2)
     a.next = b
     let result = a.next?.next?.value ?? -1
     // nil coalescing provides a fallback value if the value were to be nil without it so its -1, from Int? to Int with the -1
     */
    
    // Rep 4 of 5
    /*
     let count: Int? = 5
     if let n = count { print(n + 1) }
     print(count)
     The value of count would be Optional(5) since the local variable of n only exists within the branch and does not alter the original var it "points" to
     */
    
    // Rep 5 of 5
    /*
     let text = "12a"
     let number =  Int(text)
     print(number ?? 0)
     print(number)
     First line prints 0 since there was a letter in the string thus unable to correctly convert to an Int therefore the 2nd print prints nil
     The reason is that Int(text) is an initializer that can fail, so it returns an Int? and gives nil when the text isn't a whole number.
     That's why this conversion returns a box while your earlier Double(price) returned a plain Double. Turning an Int into a Double can't fail, but turning text into an Int can.
     */
    
    
    // Try Section
    // Task 1: write a function that takes an Int?, if the box holds the value, return that value plus one
    // If the box is empty, it returns 0
    // Add a call line that tests it with a value and with nil, paste what you wrote and explain each line in your own words
    func task1(opt: Int?) -> Int {
        if let pres = opt {
            return pres + 1
        }
        return 0
        // this was the approach that came into mind, i was about to write an else branch then
        // I was like oh whats the need it wont even process the if body if its nil so thats how I handled this optional
    }
    // Task 2: Write the same function again, named task2, using guard let in place of if let. Explain each line in own words
    func task2(opt: Int?) -> Int {
        guard let pres = opt else { return 0 }
        return pres + 1
        // since guard let gives the variable to the whole scope of its current scope which is top of the method work can be done with it once it is guaranteed to not be nil
        // does not alter the var opt
    }
    // Task 3: Write the same function with a body that is a single return line using ?? with no if and no guard, explain in own words
    func task3(opt: Int?) -> Int {
        // return opt + 1 ?? 0
        return (opt ?? -1) + 1
        // An expression with ?? produces a plain Int in both cases, with the box already opened and you can do arithmetic on a plain Int
        // So the ?? can come first and the + 1 after it
        // What fallback value must the ?? supply so that the empty box case ends at 0 once the 1 has been added
    }
    // Task 4: same as task3 but returns the value times 2 or 10 if the box is empty
    // THe body is again a single return line using ??
    // Explain in own words
    func task4(opt: Int?) -> Int {
        return (opt ?? 5) * 2
        // if the opt var is nill it falls back to a value of 5 then gets multiplied by 2 to return the intended value for a nil input
        // otherwise it returns opt * 2
    }
    
    // Last Part of Module 1 -- Explain
    // In your own words, with no code: why is a node's next an optional, and what does each of !, ?, ??, if let and guard let do when the value is nil?
        // The next property of a Node instance is optional because a Node instane is not obligated to have to point to another node,
            // due to this, this field can be nil or have a value which would be shown as Optional(value)
        // ! force unwraps, needs to be used in a safe manner such as whenever something is guaranteed ot exist
            // Crashes whenever its own value is nil, whatever code follows it
        // ? is used to access a field of an optional field such as value?.data in the node class
            // The whole chain becomes nil and the program keeps running which is why the result is an optional
        // ?? nil coalescing, provides a fallback value if the value is nil
        // if let declares a var that is local to its scope only, does not alter the orginal var that it has a copy of the value of, if nil, it skips the body
        // guarantees the program does not continue after the guard if it doesnt suffice the condition although the var is able to be used throughout its scope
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

// Int8 is a small integer type that holds whole numbers between from -128 to 127
// Three operators wrap on purpose: &+, &- and &*
    // They are the ampersand versions of addition, subtraction and multiplication
// In Int9, 100 &+ 100 gives -56 instead of stopping the program
// Singed Sizes:
    // Int8, Int16, Int32 and Int64 hold negative and positive numbers. Int8 ranges from -128 to 127
// Unsigned Sizes:
    // UInt8, UInt16, UInt32 and UInt64 hold zero and up only. UInt ranges from 0 to 255
// Int
    // this is the size of the machine's native word, 64 bits on your Mac. Its also what a bare integer literal becomes, so use plain Int unless something specifically needs another size
// Converting between sizes
    // like Int to Double, it's explicit, as in Int8(someInt)
    // If the value does not fit, the conversion crashes. Nothing is cut off or wrapped
// Check Question
/*
    let counts: [UInt8] = [5]
    let result = counts[0] - 6
 print(result
 */
// It crashes since UInt cannot go below 0 so 5 minus 6 stops the pgroam with an arithmetic overflow
// There isnt any type error, the 6 isnt an Int yet because a bare integer literal has no type of its own until the code around it decides
// The default to Int applies whenever nothing else contrains it
