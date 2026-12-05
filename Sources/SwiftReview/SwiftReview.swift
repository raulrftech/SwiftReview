// The Swift Programming Language
// https://docs.swift.org/swift-book


/*
 Notes For Reading a Crash
    Swift stops a program on purpose whne it hits something unsafe to continue with
        Such as an array index that does not exist, unwrapping a nil, or arithmetic overflow
            This stop is called a trap
        Unlike Java's exceptions, a trap cannot be caught so the program just ends
            A trap gives you a one-line message saying what went wrong and XCode usually highlights the line of your code that caused it
                The message tells you what happened and the highlighted line tells you where
 */
@main
struct SwiftReview {
    static func main() {
        print("Hello, world!")
        
        // Honestly forgot the syntax for the for loops
            // ... is an inclusive range so btoh ends count. low...high covers every whole number from low up to and including high
            // ..< which stops just before the upper end.
            // 1..3 gives 1,2,3 whereas 1..<3 gives 1,2
            // A Swift for loop reas for number in range and number takes each value of the range in turn
        //let low = 5; let high = 1;
        //for number in 5...1 { print(number) }
        
        var stack: [Int] = []
        stack.removeLast()
    }
}
