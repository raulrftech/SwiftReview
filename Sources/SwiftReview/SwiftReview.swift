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
        //runModule1()
        //runModule2()
        //runModule3("Module 3 Practices")
        runModule4("Module 4 Practices")
        
        // Honestly forgot the syntax for the for loops
            // ... is an inclusive range so btoh ends count. low...high covers every whole number from low up to and including high
            // ..< which stops just before the upper end.
            // 1..3 gives 1,2,3 whereas 1..<3 gives 1,2
            // A Swift for loop reas for number in range and number takes each value of the range in turn
        //let low = 5; let high = 1;
        //for number in 5...1 { print(number) }
        
        //var stack: [Int] = []
        //stack.removeLast()
        
        
        /*
         Swift does it differently. Swift has no (double) price syntax for numbers.
         Instead you build a new value by writing the target type's name like a function call, with the value you're converting inside the parentheses.
         The original price stays an Int, and the result is a separate Double made from it.
         The same pattern works the other way: converting a Double to an Int this way drops the fraction rather than rounding, so 5.9 becomes 5.
         */
        
        /*
         A dictionary lookup in Swift returns an optional, because the key might not be there. In Java, map.get("Ana") returns an Integer that may secretly be null, and nothing forces you to deal with that until it crashes. Swift writes the "might be missing" part into the type itself: the lookup gives an Int?, a box that holds either an Int or nothing. print accepts any value, so it shows the box with its contents: Optional(30). For a key that isn't in the dictionary, like ages["Zed"], the box is empty and it prints nil. The crash you read earlier, "Unexpectedly found nil while unwrapping an Optional value", comes from forcing an empty box open.
         */
        
        /*
         struct is a value type. Assigning it or passing it to a function makes a separate copy, which is what you just traced.
         class is a reference type. It behaves like a Java object. var b = a makes both variables point at the same single object, so b.x = 5 would also show up through a.
         let means different things for each. A let struct is frozen completely, including its properties. A let class variable only fixes which object it points to, so the object's own var properties can still change.
         Only classes can inherit. Structs can't, but they get a free initializer like the Point(x: 1) call above.
         */
        
        /*
         It doesn't print "h". It's another compile error, because Swift refuses to subscript a String with an integer. The reason is that a Swift String is built from Unicode characters, and a single visible character can
         take a varying number of bytes. Because of that, "the character at position 0" isn't a cheap lookup like it is with Java's charAt. Swift forces you to go through a String.Index or to convert first. The usual ways to
         get a character by number are to turn the string into an array of its characters, which can be indexed by integers, or to ask for word.first, which gives back an optional Character since the string could be empty.
         */
        
        /*
         6 is the Java-shaped prediction, and it isn't what happens. This is a compile error: a function's parameters are constants, as if declared with let, so n += 1 is refused. Even if it were allowed, n holds a copy of the 5 that was passed in, the same copy behavior as the struct question. x would still be 5.
         To let a function change the caller's variable, Swift uses an inout parameter. The parameter is marked inout, and the caller writes & in front of the variable, like addOne(&x). That makes the function work on the caller's variable itself rather than on a copy. I'll cover it with the functions module.
         */
        
        /*
         oldValue is a name Swift supplies inside didSet, holding the value from before the change, so you were right that nothing has to define it.
         One correction to your wording: didSet fires when the property is set, not when it's accessed. Reading c.count alone prints nothing. It runs just after the new value is stored. Its sibling willSet runs just before, and gets newValue.
         */
    }
}
