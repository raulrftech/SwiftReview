//
//  Module4.swift
//  SwiftReview
//
//  Created by raulrodriguez on 12/15/26.
//


func runModule4(_ message: String) {
    print(message)
    
    // Module 4 Notes: String and Characters
    // What a String Is
        // A String is a collection of Character values
            // A Character is one thing a person sees as a single character, even when it is built from several Unicode pieces
            // Characters therefore have diffferent sizes in memory
        // Because of that, you cannot subscript a string with an Int
            // Finding the i-th character means walking the string from the start
        // Swift refuses the shortcut so that the cost stays visible
    
    // Walking with String.Index
    let word = "swift"
    word.count                 // 5, walks the whole string, so O(n)
    word.isEmpty               // false, the cheap test
    word.first                 // Optional("s")
    word[word.startIndex]      // "s"
    let third = word.index(word.startIndex, offsetBy: 2)
    word[third]                // "i"
    word.index(after: third)   // the position of "f"
    // startIndex is the first character's position
    // endIndex is one past the last sp word[word.endIndex] crashes
        // endIndex is the spot just after the final character, where the next character would go if you appended one
        // It exists so that startIndex..<endIndex covers exactly the characters, the same way 0..< covers the four elements in an array
        // An array has the same rule: its indices run 0...3 and array[4] crashes
        // For a string, the position
    // index(_:offsetBy:) walks that many steps so it costs O(offset), an offset past the end crashes
        // index(_:offsetBy:limitedBy:) returns an optional instead
    // index(before:) steps backward and word.indices gives every valid position
    
    // Slicing retruns Substring, not String
    let part = word.prefix(3)    // "swi", type Substring
    let text = String(part)      // a separate String
    word.suffix(2)               // "ft"
    word.dropFirst()             // "wift"
    String(word.reversed())      // "tfiws"
    // A Substring shares storage witht he string it came from so it is cheap to make
    // If you keep one, it keeps the whole original string alive
    // Convert it with String(...) before storing it
    // "a,b,c".split(separator: ",") also returns [Substring] and map { String($0) } makes it [String]
    // The Two Standard Ways Around the Missing Susbscript
        // Convert to an array once: let chars = Array(word) gives [Character] and chars[2] is a "i"
            // The copy costs O(n) once and every access after that is O(1)
            // Use it whene you jump around a lot and convert back with String(chars)
        // Walk with indices: no copy and stepping one position with index(after:) or index(before:) is O(1)
            // A palindrom check can run two indices toward each other
            // Calling index(_:offsetBy: i) inside a loop costs O(i) every time which is teh trap
    
    // Characters and Building Strings
        // Tests: c.isLetter, c.isNumber, c.isWhitespace, c.isUppercase, and c.isLowercase
            // c.wholeNumberValue gives an optional so for "7" it is Optional(7)
            // c.uppercased() returns a String
        // A literal like "a" is a String unless the type says otherwise as in let c: Character = "a"
        // Building:
            // out.append(x) and out += "bc" work and ["a", "b"].joined(separator: "-") gives "a-b"
            // String(repeating: "ab", count: 2) gives "abab"
            // out + c with a Character is a compile error. Use out.append(c) or out + String(c)
            // Interpolation is "\(x)" and a type can print readbly by adoping CustomStringConvertible and providing description
    
    // Equality and Counting
        // == treats canonically equivalent string as equal
            // For example, "é" and "e\u{301}" (an e followed by a combining accent) are equal and both have count 1.
                // A flag such as "🇺🇸" is one Character, so count is 1.
                    // Its unicodeScalars.count is 2 and its utf8.count is 8. Java's length() would say 4 for it.
    
    // Question
    let s = "swift"
    let i = s.index(s.startIndex, offsetBy: 2)
    // print(s[i], s.count)
    // print(String(s.prefix(2)), s.suffix(3))
    // What does each of the print lines show?
    // Question
    let w = "code"
    //print(w[w.index(before: w.endIndex)])
    // print(w.index(w.startIndex, offsetBy: 9, limitedBy: w.endIndex) == nil)
    // print(w[w.endIndex])
    // What does each of the print lines show?
        // 1. e, accesses the letter right before endIndex which im assuming is the size of the word
        // 2. since code is not 9 chars long, its limited by the endIndex which is one past the last so im assuming this would print true
        // 3. this crashes as well, im using it uses w.count which crashes
    
    // First Task For Module 4
    // Only letters count and case is ignored
    // Space, punctuation and digits are skipped
    // Convert the cleaned text to an array once
    // Then use two integer positions that move toward each other, comparing the characters at each
    func isPalindrome(_ text: String) -> Bool {
        /// Returns whether `text` reads the same forwards and backwards, counting only letters and ignoring case.
        /// Converts the text to an array of lowercased letters once, then compares from both ends with two integer positions.
        /// Known gap: `""` returns `false` although the spec expects `true`, while a string with no letters, such as `"!!! 123 ???"`, returns `true`.
        
        // 
        
        guard text.isEmpty == false else { return false }
        if (text.count == 2 && text[text.startIndex] == text[text.index(before: text.endIndex)]) || text.count == 1 { return true }
        
        let cleaned = Array(text).filter { $0.isLetter }.map { $0.lowercased() }
        var start = 0; var end = cleaned.count - 1
        
        var sentinel: Bool = true
        while sentinel {
            if start == end || start > end { break }
            sentinel = cleaned[start] == cleaned[end]
            start += 1; end -= 1;
        }
        return sentinel
    }
    let a = "Racecar"
    let b = "A man, a plan, a canal: Panama"
    let c = "swift"
    let d = ""
    let long1 = "Was it a car or a cat I saw?"
    let long2 = "No lemon, no melon 2024!"
    let long3 = "Madam, in Eden, I'm Adam. 12321"
    let notPal = "Hello, World! 2026"
    let symbols = "!!! 123 ???"
    print(isPalindrome(a), isPalindrome(b), isPalindrome(c), isPalindrome(d), isPalindrome(long1), isPalindrome(long2), isPalindrome(long3), isPalindrome(notPal), isPalindrome(symbols))
}
