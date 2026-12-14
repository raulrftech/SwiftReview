//
//  Module3.swift
//  SwiftReview
//
//  Created by Raul Rodriguez on 12/11/26.
//

func runModule3(_ message: String) {
    print(message)
    let words1 = ["pear", "apple", "pear", "fig", "apple", "kiwi"]
    let words2: [String] = []
    let words3 = ["a", "a", "a"]
    let words4 = ["b", "a", "c"]
    let words5 = ["Go", "go", "Go"]
    //print(uniqueOrder(words1))
    //print(wordCounts(words1))
    let big = [5, 5, Int.min]
    let same = Array(repeating: 6, count: 20)
    let descending = Array((1...20).reversed())
    //print(secondLargest(big))
    //print(secondLargest(same))
    //print(secondLargest(descending))
    let mixed = ["12", "x", "7", "", "30"]
    let letters = ["a", "b"]
    let none: [String] = []
    //print(sumOfNumbers(mixed)); print(sumOfNumbers(letters)); print(sumOfNumbers(none));
    let aA = [3, 1, 4, 1, 5, 3]
    let bB = [1, 2, 3]
    let c: [Int] = []
    let dD = [7, 7]
    //print(firstRepeat(aA)); print(firstRepeat(bB)); print(firstRepeat(c)); print(firstRepeat(dD))
    let shopA = ["apple": 3, "pear": 2, "plum": 5]
    let shopB = ["pear": 4, "kiwi": 1, "plum": 0]
    let empty: [String: Int] = [:]
    //print(combineStock(shopA, shopB)); print(combineStock(shopA, empty)); print(combineStock(empty, empty))
    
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
    b.append(4); //print(a.count, b.count);
    // This should print the same count at 4, since real copying is delayed until one of them changes
    // Actually does not change both and my bad on interpreting the way this was said
        // It makes sense, since b has a copy of a and changing b should not change aEstán solo como la mitad de mi salón
    // Rep 2
    var counts = [String: Int]()
    let words = ["a", "b", "a", "c", "a"]
    for w in words {
        counts[w, default: 0] += 1
    }
    //print(counts["a"]!, counts["z"] ?? -1)
    // itll print 3, -1. it uses force unwrap so that doesnt output an Optional & the nil coalescing provides the fallback value of -1
    // Rep 3
    var stock = ["pen": 3]
    stock["pen"] = nil
    stock["cap"] = 0
    //print(stock.count, stock["pen"] ?? -1)
    // Rep 4
    func addTwo(_ list: [Int]) {
        //list.append(2)
    }
    var data = [1]; addTwo(data); //print(data.count)
    /*
     first off, the first reason why it does not append to the list is because any parameter passed in is a constant
     I was about to say final but thats for java, anyways, trying to append doesnt work because of this parameter being a let constant &
     also it wouldnt change it, if it were to be reassigned in the method & return that method, the original array would sitll not be altered,
     this would have to be an inout
     */
    // Rep 5 Container Choice
    // You are reading 100k words one at a time need to know quickly whether youve already seen the current word.
    // You do not care how meany times it appeared. Which of Array, Set or Dictionary would you use and why?
    // Easy answer, Dictionary, frequency map per se. return the dict but unfortunately this is the wrong answer
    // A Set, a mempership check with contains on Set is fast, O(1) avg and the words only need to be Hashable which String is
        // An Array would scan from the front on every check which is O(n) per word and gets slow across the 100k.
    // Although the frequency map instinct is the right tool when you need to do the counts
    // Rep 6, Container Choice
    // You have a few thousand students and given a student's ID number you need to look up their name quickly. Which container and why?
    // The goal here is to retrieve a name, which a set cannot do, its direct lookup on whatever youre looking for, yeah it can be the instance keyed with instance.instanceID
    // but that doesnt suffice the goal since the props are accessable for each instance, so the correct answer is a dict, [instance.ID, instance.name]
    // Rep 7, Container Choice
    // You are reading words one at a time and you want a list of the unique words in the order each one first appeared
    // Which container or containers would you use and why
    // Set and array, if able to be added to the set, append to the array as well. Array keeps insertion order. Might as well just be Set I dont know why i was thinking of a
    // tree set ordering based on alphabetical occurrence
    // Swift's Set has no reliable order, like Java's hashSet, and the standard library has no TreeSet or LinkedHashSet equivalent
    // An OrderedSet does exist in the swift-collections package but the plain Set cannot do this job alone
    
    // Key By Identity Item
    // What does a type need before it can be a Dictionary key or a Set element and why does a node class need extra work to be one
    // Uhhh I remember I even printed a tiny piece of paper for this back whenever this had come up
    // It would need to conform to Hashable and or Comparable I believe so that it is able to be keyed and the language uses the hash of it to find the instance
        // Hashable is what a dictionary key or Set element needs because the container uses the hash to find them
        // Comparable isn't needed for that, it only matters when you want to sort
        // Hashable also builds on Equatable so the type needs == and two values that compare equal must produce the same hash
    // Second Half
        // Why does a node class need extra work to become a key and what would you key on if you wanted to tell nodes apart my identity
        // Think about what == compares and what == compares
            // First off, == compares values while === asks whether two class references are the same object
            // A Node instance has props of data and next, ID as well if it conforms to Identifiable with the UUID
                // In order to be a key it needs to be able to be distinguished from other node instances since they are all from the Node class
                // Because of this, it needs something that it only has that identifies itself such as its respective hash or ID
                // Since various nodes can have the same value for the data, the way I would distinguish them is either by the Hash or UUID
        // Two Refinements
            // The hash isnt something a node already has, a hash is computed from something so you have to choose what feeds it
            // For identity that has to be something unique to the object
            // For class instance, the standard answer is ObjectIdentifier(node) which is built from the object's identity and needs no extra field
            // A UUID field also works but Identifiable only gives the type an id property, you would still need Hashable with == and hash(into:) based on the id
    
    // Module 3 MP Word Tools
    func uniqueOrder(_ arr: [String]) -> [String] {
        // takes an array of words with no label on the argument
        // Returns the unique wowrds in the order each first appeared
        
        // init set and arr; set is to see if it has been seen more than once, arr is for occurence order
        var uniques = Set<String>(); var appearanceOrder: [String] = []
        // iterate over the input array provided
        for s in arr {
            // add to uniques and arr if havent been seen, inputting into arr happens at the same time as inputting into
                // set to maintain occurence order
            if uniques.contains(s) { continue; } else { uniques.insert(s); appearanceOrder.append(s); }
        }
        return appearanceOrder
    }
    func wordCounts(_ arr: [String]) -> [String: Int] {
        // takes an array of words with no label on the argument
        // returns how many times each word appears
        
        // basic occurence map
        var dict: [String: Int] = [:]
        for s in arr { dict[s, default: 0] += 1 } // if the word hasnt been in the dictionary yet it sets it with a default value of 0 and adds 1 to it
        return dict
    }
    func topWords(_ dict: [String: Int], limit: Int) {
        // takes the counts dictionary with no label and a second arg labelled limit
        // Returns up to that many words, most frequent first with ties broken alphabetically
        // Limit below 1 returns an empty array
        
        // base case would be if limit is less than 1 it returns an empty array
        // im not too sure if i remember correctly but I think there is a method on a dictionary where you can get the first amount of keys are per se, like a subArray per s
        // that would be used after its sorted based on the value of the values
    }
    
    
    
    // Tour Part 1: Array Basics
        // Creating
            // Besides a literal like [1,2,3] and [Int](), there's Array(repeating: 0, count: 5) for five zeroes, Arrays(1...5) for 1 through 5 and Array("abc") for an array of Character values
        // Reading
            // count and isEmpty give the size. Prefer isEmpty over count == 0
            // first, last, min() and max() all return optionals because an empty array has none. min() and max() need elements that are Comparable
            // a[i] is an element, and an index outside 0..<count creashes. a.indices is the range 0..<count
        // Adding
            // appending(_:) adds one element and append(contentsOf:) adds a whole array.
            // The + and += operators concatenate arrays
            // insert(_:at:) accepts any index from 0 up to and including count. Anything past count crashes
        // Removing
            // remove(at:) returns the removed element and crashes on a bad index
            // removeFirst() and removeLast() return the element and crash on an empty array
            // popLast() returns an optional instead so it's the safe version
            // remove() empties the array and removeAll(where:) removes every element for which the closure returns true
            // dropFirst() and dropLast() return slives without changing the original
        // Changing in Place
            // swapAt(i, j)swpas two elements and reverse() flips the array in place, its sibling reversed() returns a backwards view without touching the original
        // Costs
            // append is cheap on avg, inserting/removing anywhere but the end, including removeFirst(), is O(n) because the elements after it shift
    
    // Exc 1
    // Function named moveToFront, takes an array of Int with no label and a second arg labelled at
    // returns a new array in which the element at that index has been moved to the front and the original array stays unchanged
    // An index outside the array returns the array as it was
    // Test Data to Expect
    // [1, 2, 3, 4] at 2 gives [3, 1, 2, 4]
    // [1, 2, 3, 4] at 0 gives [1, 2, 3, 4]
    func moveToFront(_ arr: [Int], at: Int) -> [Int] {
        guard at < arr.count && at >= 0 else { print("Index out of Bound Error"); return arr }
        // since I cannot use swapAt and assign to a variable ill use the remove and insertAt
        // since Im having trouble using remove(at:) and [Int]().append(contentsOf: arr) ill use a for loop
        var returnArr: [Int] = arr; returnArr.insert(returnArr.remove(at: at), at: 0); return returnArr
    }
    
    // Tour Part 2: Array Searching, Sorting and Slicing
    // Searching
        // contains(_:) checks for an element and needs Equatable elements. contains(where:) takes a closure instead
        // firstIndex(of:) and lastIndex(of:) returns the position as an Optional Int since the element may not be there
            // firstIndex(where:) takes a closure
        // first(where:) returns the first element that matches, as an optional
        // allSatisfy returns true only if every element passes the closure's test
    // Sorting
        // Range subscripts like a[1...2], a[1..<2] and a[2...] give a slice
            // A range outside of the array crashes
        // prefix(_:) and suffix(_:) take the first or last few elements
        // dropFirst(_:) and dropLast(_:) return what's left. They dont crash when you ask for too many
        // Every one of these returns an ArraySlice that keeps the original arry's indices so its first element may not be at index 0
            // Wrap it in Array(...) whenever you want a fresh array that starts at 0
    // Also Useful
        // joined(separator:) glues an array of strings into one and enumerated() pairs each element with its position
    // What does the following print?
    let d = [5, 3, 8, 3, 1]; //print(d.firstIndex(of: 3)!, d.sorted().prefix(2))
    // Exercise 2
    // Function named secondLargest takes an array of Int with no label
    // returns the second largest distinct value or nil if the array has fewer than two distinct values
    func secondLargest(_ arr: [Int]) -> Int? {
        // base case(2)
            // arr.count < 2 || each element in it is the same
        guard arr.count >= 2 else { print("The provided array is less than the required minimum of 2 elements"); return nil; }
        if (arr.count == 2) {
            if (arr[0] == arr[1]) { return nil;} else {
                return arr[0] > arr[1] ? Optional(arr[1]) : Optional(arr[0])
            }
        }
        
        var greatest: Int = Int.min; var secondGreatest: Int? = nil
        for n in arr {
            var m = greatest
            greatest = max(greatest, n) // this is unconditional, this is the greatest of the whole array
            // m keeps the old value of greatest before it updates that is if it does
            if n > m { secondGreatest = m }
            if (n < greatest && n > secondGreatest!) { secondGreatest = n }
        }
        print("First Greatest: \(greatest)\nSecond Greatest: \(secondGreatest ?? Int.min)")
        return secondGreatest != Int.min ? Optional(secondGreatest!) : nil
        // keepin gthis parked for later
    }
    
    // Tour Part 3: Transforming Methods
        // These work on arrays, and most also work on Set and Dictionary
        // Each take a closure which is written in braces and $0 and $1 stand for its first and second args
        //
        // map
            // transforms every elements and returns a new array of the results
            // the result type can differ from the input [1,2,3].ap{ $0 * 2} gives [2,4,6] and ["a", "bb"].map{$0.count} gives [1,2]
        // filter
            // keeps only the elements for which the closure returns true
            // [1,2,3,4].filter { $0 %2 == } gives [2,4]
        // reduce
            // folds the whole array into one value
            // You give it a starting value and a closure that combines the running result with the next element
            // [1,2,3].reduce(0) { $0 + $1 } gives 6 and since + itself is a function, reduce(0, +) means the same thing
        // compactMap
            // is a map that drops the nil results
            // ["1", "x", "3"].compactMap { Int($0 } gives [1, 3]
        // flatMap
            // flattens the nested arrays one level
            // [[1,2],[3]].flatMap { $0 } gives [1,2,3]    Do not confuse with compactMap
        // forEach
            // runs the closure for each element
            // A return inside it only skips tot he next element and there's no break
                // use normal for loop when you need to leave early
        // enumerated()
            // gives pairs of a position and an element: for (i,x) in a.enumerated()
            // the position counts form 0 and is not the orginal index of a slice
        // zip(a, b)
            // pairs the elements of two arrays, stopping at the shorter one
        // joined(separator:)
            // gives an array of strings into one string
        // You can chain them left to right, as in the filter then map snippet from the entry check
    // Question:
    //let words = ["swift", "is", "fun", "!"]
    let result = words.filter { $0.count > 1 }.map { $0.count }.reduce(0, +)
    //print(result)
    
    // Exercise for Tour Part 3
    // Write this function without a for loop, using the methods from the notes
    func sumOfNumbers(_ items: [String]) -> Int {
        return items.compactMap { Int($0) }.reduce(0) { $0 + $1 }
    }
    

    // Tour Part 4: Set Methods
        // A Set holds unique elements with no order. Elements must be Hashable
        //
    // Create
        // Set<Int>() makes an empty set or let s: Set = [1, 2, 3] from a literal
        // Set(someArray) drops the duplicates and the order is not preserved
    // Add, Remove, Check
        // insert(_:)
            // returns a tuple (inserted: Bool, memberAfterInsert: Element)
            // if the element was already there, inserted is false and the set is unchanged.
            // Checking .inserted is the way to ask "is this the first time Ive seen it"
        // remove(_:)
            // returns the removed element as an optional and nil if it wasnt there
            // removeFirst() removes an arbitrary element and crashes on an empty set
                // popFirst() does the same but returns an optional so it is safe on an empty set
        // removeAll() - empties the set
        // contains(_:) is a fast lookup
        // count and isEmpty work as they do on arrays
        // insert and remove on a let set are compile errors. The set must be mutable
    // Set Algebra
        // Each of these returns a new set and leaves the originals alone:
            // a.union(b)               - has everything in either set
            // a.intersection(b)        - has what is in both
            // a.subtracting(b)         - has what is in a but not in b
            // a.symmetricDifference(b) - has what is in exactly one of the two
        // Each has a mutating twin that changes a in place: formUnion, formIntersection, subtract and formSymmetricDifference
    // Relations (they return a Bool)
        // a.isSubset(of: b)
        // a.isSuperset(of: b)
        // a.isDisjoing(with: b) - is true when the two set share nothing
    // Order and Transforming
        // Iterating a set gives an arbitrary order. Swift seeds hasing per run so the order can differ between two runs of the same program
        // sorted() returns an array which is how you get a stable order
        // filter on a set returns a Set but map returns an Array
        // first, min(), and max() exist
            // first is arbitrary and min() and max() need Comparable elements
    // Question
    var seen: Set<Int> = [1,2,3]
    let other: Set = [3, 4]
    let first = seen.insert(3).inserted
    let second = seen.insert(9).inserted
    //print(first, second, seen.count); print(seen.intersection(other).count)
        // first -> false(already has 3), second -> true
        // 1stPrint -> false, true, 4
        // 2ndPrint -> intersection is what exists in both which is 3
    
    // Exercise for Tour Part 4
        // Scan the array left to right and return the value whose second appearance comes earliest
        // Return nil if no value appears twice
        // Use Set along the way
    func firstRepeat(_ arr: [Int]) -> Int? {
        var set: Set<Int> = Set<Int>()
        for n in arr {
            if set.insert(n).inserted == false { return Optional(n) }
        }
        return nil
    }
    
    
    // Tour Part 5: Dictionary methods
        // A Dictionary maps unique Hashable keys to values. It is unorders and a value type
        // Create
            // [String: Int]() or [:] with a type annotation or a literal like ["a" : 1]
            // Dictionary(grouping: words, by: { $0.count}) builds [Int: [String]], grouping the elements by what the closure returns
            // Dictionary(uniqueKeysWithValues: zip(keys, values)) builds from pairs
                // It creashes if two pairs share a key
            // Dictionary(pairs, uniquingKeysWith: { $0 + $1}) builds form pairs too and the closure resolves duplicate keys
        // Read
            // d[k] - returns an optional. d[k, default: 0] returns a plain value
            // d.count and d.isEmpty work as they do on arrays
            // d.keys and d.values are collections, not arrays
                // Wrap them with Array(d.keys) when needing an array. d.values.reduce(0, +) sums the values
        // Write
            // d[k] = v                   - adds or replaces. d[k] = nil removes
            // updateValue(_: forKey:)    - sets a value and returns the old value as an optional, which is nil if the key was new
            // removeValue(forKey:)       - removes the key and returns the removed value as an optional which is nil if the key wast there
            // merge(_:uniquingKeysWith:) - changes the dictionary in place. merging(_:uniquingKeysWith:) - returns a new one
                                                // In btoh, the closure gets (old, new) for a clashing key and returns the value to keep
            // removeAll(0                - empties it
        // Iterate and Order
            // for (key, value) in d - visits in arbitrary order and the order can differ between runs
            // Each element is a tupe (key:, value:) - so $0.key and $0.value work inside closures
            // d.sorted { $0.key < $1.key } returns an array of those tuples, not a dictionary
                // The closure can compare .value instead, or both
        // Transform
            // mapValues{} - returns a Dictionary with the same keys and new values
                // compactMapValues also drops the nils
            // filter{}    - returns a Dictionary. The closure receives the (key, value) pair
            // map{}       - returns an Array
            // contains(where:) - returns a Bool and max { $0.value $1.value } returns the largest pair as an optional
    // Question
    var stock1 = ["apple": 3, "pear": 0, "plum": 5]
    let old = stock1.updateValue(10, forKey: "pear")
    let gone = stock1.removeValue(forKey: "kiwi")
    let big1 = stock1.filter { $0.value > 4 }
    //print(old, gone, big1.count)
    
    
    // Batch 1: Building a Dictionary and Reading its Keys and Values
        // Dictionary(grouping:by:)
            // builds a dictionary from a sequence
            // The by: closure runs on each element and returns that element's key
            // Elements that produce the same key land in one array and in their original order
            let nums = [1, 2, 3, 4, 5]
            let split = Dictionary(grouping: nums, by: { $0 % 2 == 0 }) // [flase: [1, 3, 5], true: [2, 4]], type [Bool: [Int]]
                // An empty sequence gives [:]
        // Dictionary(uniqueKeysWithValues:)
            // builds a dictionary from a sequence of (key, value) pairs
            // zip(a, b) produces exactly those apirs, taking the elements at the same position and stopping at the shoerter array
            let letterss = ["x", "y"]
            let scores = [10, 20]
            let table = Dictionary(uniqueKeysWithValues: zip(letters, scores)) // ["x": 10, "y": 20]
                // if two pairs share a key, it crashes with a "Duplicate values for key" error
                // The variant Dictionary(pairs, uniquingKeysWith: { $0 + $1}) takes a closure that decides what what to keep when a key repeats. Here it would add the two values
        // keys and values are not arrays
            // They are their own collection types with no guaranteed order and no Int subscript, so d.key[0] wont compile
            // They do support sorted, reduce, map, filter, max, min and count
            let dK = ["b": 2, "a": 1, "c": 3]
            dK.keys.sorted(by: >) // ["c", "b", "a"], an array
            dK.values.max() // Optional(3)
            Array(dK.keys) // an array, in arbitrary order
        // Functions for Batch 1
            // A. Each key is a word length and each value lists the words of that length in their original order
    let wordss = ["swift", "is", "fun", "go", "code"]
    let noWords: [String] = []
    func groupByLength(_ words: [String]) -> [Int: [String]] {
        // wordss gives 5 -> [swift], 2 -> [is, go] and noWords gives an empty dictionary
        return Dictionary(grouping: words, by : { $0.count })
    }
    //print(groupByLength(wordss))
    // B. Match each name to the age at the same position. Extra elements in the longer array are ignored and you can assume the names are unique
    let names = ["ana", "luis", "mia"]
    let ages = [30, 25, 41]
    let fewAges = [30]
    func pairUp(_ names: [String], _ ages: [Int]) -> [String: Int] {
        // pairUp(names, ages) gives ana 30, luis 25 and mia 41. pairUp(names, fewAges) gives just ana 30.
        return Dictionary(uniqueKeysWithValues: zip(names, ages))
    }
    //print(pairUp(names, ages))
    // C. items is the keys in alphabetical order and total is the sum of the values
    let stocks = ["pear": 2, "apple": 3, "plum": 5]
    let noStock: [String: Int] = [:]
    func summary(_ stock: [String: Int]) -> (items: [String], total: Int) {
        // stock gives (items: ["apple", "pear", "plum"], total: 10). noStock gives (items: [], total: 0)
        var itemsArr: [String] = Array(stock.keys.sorted(by: <))
        var totalVar: Int = Array(stock.values).reduce(0) { $0 + $1 }
        return (items: itemsArr, total: totalVar)
    }
    print(summary(stocks))
    
    
    
    // Exercise for Tour Part 5
        // Combine the two dictionaries into one
        // If an item is in both, add the two counts
        // Then keep only the items whose combined count is at least 3
        // Use the dictionary methods from notes with no for loop
    func combineStock(_ a: [String: Int], _ b: [String: Int]) -> [String: Int] {
        
        
        
        return [String: Int]()
    }
}
