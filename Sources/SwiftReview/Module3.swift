//
//  Module3.swift
//  SwiftReview
//
//  Created by Raul Rodriguez on 12/11/26.
//

func runModule3(_ message: String) {
    print(message)
    
    // Module 3: Collections (Array, Set, Dictionary)
    
    // Arrays
        // The type [Int] is Swift's growable array, like Java's ArrayList
        // Declare it with var if you'll change it because a let array is immutable
        // Common operations are append, intert(_: at:), remove(at:), removeLast() and count
            // popLast() returns an optional and so do first and last
        // An out of range nums[i] crashes
        // append is cheap on average, while inserting or removing at the front, including removeFirst() is O(n)
        // nums[1...2] gives a slice that keeps the original indices so it doesnt start at 0
    // Value Semantics
        // Array, Set, Dictionary and String are value types
        // var b = a gives you an independent logical copy and the real copying is delayed until one of them changes
        // In Java, assigning an ArrayList shares it
        // A function that receives an array gets a copy and it can change the caller's array only through inout
        // Set
            // A Set<Int> holds unique elements with no reliable order and its elements must be Hashable. You use insert, contains, and remove
        // Dictionary: A [String: Int] maps keys to values and its keys must be Hashable
            // A lookup like d["Ana"] returns an optional
            // d["Ana"] = 5 adds or updates and d["Ana"] = nil removes
            // d["Zed", default: 0] += 1 is the usual way to count frequencies
            // Iteration order is not reliable
        // Sorting
            // sorted() returns a new sorted array, while sort() sorts in place and needs a var
            // sorted(by:) takes a closure for the ordering
                // Both are O(n log n) and documented as stable so equal elements keep their order
            // Plain sorting needs Comparable elements
        // What is not built in
            // Swift's standard library has no linked list, stack or queue
            // An array works as a stack with append and popLast()
            // Dequeue and Heap come from Apple's swift-collections pacakge
            // A class instance isn't Hashable for free:
                // to key by identity, use ObjectIdentifier(Node)
            // Also, == compares values while === asks whether two class references are the same object
    
    
    // Rep 1
    var a = [1, 2, 3]
    var b = a
    b.append(4); print(a.count, b.count);
    // This should print the same count at 4, since real copying is delayed until one of them changes
    // Actually does not change both and my bad on interpreting the way this was said
        // It makes sense, since b has a copy of a and changing b should not change aEstán solo como la mitad de mi salón
    // Rep 2
    var counts = [String: Int]()
    let words = ["a", "b", "a", "c", "a"]
    for w in words {
        counts[w, default: 0] += 1
    }
    print(counts["a"]!, counts["z"] ?? -1)
    // itll print 3, -1. it uses force unwrap so that doesnt output an Optional & the nil coalescing provides the fallback value of -1
    // Rep 3
    var stock = ["pen": 3]
    stock["pen"] = nil
    stock["cap"] = 0
    print(stock.count, stock["pen"] ?? -1)
}
