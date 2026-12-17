//
//  AriasToolsTests.swift
//  AriasToolsTests
//
//  Created by Aria Zare on 29/10/2026.
//

import Testing
@testable import AriasTools

struct AriasToolsTests {
    
    @Test func one() async throws {
        let fixedCapacityStack = FixedCapacityStack(size: 5, defaultValue: 0)
        print(fixedCapacityStack.isEmpty())
        fixedCapacityStack.push(0)
        fixedCapacityStack.push(1)
        fixedCapacityStack.push(2)
        fixedCapacityStack.push(3)
        print(fixedCapacityStack.size)
        print(fixedCapacityStack.isEmpty())
        print(fixedCapacityStack.isFull())
        fixedCapacityStack.push(4)
        print(fixedCapacityStack.isFull())
        fixedCapacityStack.push(5)
        print(fixedCapacityStack.isFull())
    }
    
    @Test func one_three_four() {
        #expect(parantheses(input: ""))
        #expect(parantheses(input: "()"))
        #expect(parantheses(input: "[]"))
        #expect(parantheses(input: "{}"))
        #expect(parantheses(input: "()[]"))
        #expect(parantheses(input: "(){}"))
        #expect(parantheses(input: "[]{}"))
        #expect(parantheses(input: "()[]{}"))
        #expect(parantheses(input: "{}[]()"))
        #expect(parantheses(input: "{[()]}"))
        #expect(parantheses(input: "([]{})"))
        #expect(parantheses(input: "({[]})"))
        #expect(parantheses(input: "{()[]}"))
        #expect(parantheses(input: "[({})]"))
        #expect(parantheses(input: "(()())"))
        #expect(parantheses(input: "{[()()]}"))
        #expect(parantheses(input: "{[()()()]}"))
        #expect(parantheses(input: "[[[{{{((()))}}}]]]"))
        #expect(parantheses(input: "()()()()"))
        #expect(parantheses(input: "({[]})()"))
        #expect(parantheses(input: "()[]{}()[]{}"))
        #expect(parantheses(input: "([])({})[[]]"))
        #expect(parantheses(input: "((())){}[()]"))
        #expect(parantheses(input: "{[()]}{[()]}{[()]}"))
        #expect(parantheses(input: "((((()))))"))
        #expect(parantheses(input: "({[()]})({[()]})"))
        
        #expect(!parantheses(input: "("))
        #expect(!parantheses(input: ")"))
        #expect(!parantheses(input: "([)]"))
        #expect(!parantheses(input: "{[}]"))
        #expect(!parantheses(input: ")("))
        #expect(!parantheses(input: "())"))
        #expect(!parantheses(input: "(()"))
        #expect(!parantheses(input: ")("))
        #expect(!parantheses(input: "]"))
        #expect(!parantheses(input: ")("))
        #expect(!parantheses(input: "(()]("))
        #expect(!parantheses(input: "((((((((("))
        #expect(!parantheses(input: "()(){"))
        #expect(!parantheses(input: "{[()]}("))
        #expect(!parantheses(input: "{[()]}["))
        #expect(!parantheses(input: "([)]{}"))
        #expect(!parantheses(input: "[][])("))
        #expect(!parantheses(input: "([)"))
        #expect(!parantheses(input: "()[}"))
    }

    @Test func one_three_nine() {
        #expect(infixParantheses(input: "1+2)") == "(1+2)")
        #expect(infixParantheses(input: "1+2)*3-4)*5-6)))") == "((1+2)*((3-4)*(5-6)))")
        #expect(infixParantheses(input: "7-2}") == "{7-2}")
        #expect(infixParantheses(input: "1+2)*3]") == "[(1+2)*3]")
    }
    
    
    @Test func one_three_ten() {
        #expect(infixToPostfix(input: "1") == "1")
        #expect(infixToPostfix(input: "1+2") == "12+")
        #expect(infixToPostfix(input: "1+2*3") == "123*+")
        #expect(infixToPostfix(input: "1*2+3") == "12*3+")
        #expect(infixToPostfix(input: "1+2+3+4") == "1234+++")
        #expect(infixToPostfix(input: "8/4-1") == "84/1-")
    }
    
    @Test func evaluate_postfix() {
        #expect(evaluatePostfix(input: "1") == 1)
        #expect(evaluatePostfix(input: "12+") == 3)
        #expect(evaluatePostfix(input: "123*+") == 7)
        #expect(evaluatePostfix(input: "12*3+") == 5)
        #expect(evaluatePostfix(input: "12+3*") == 9)
        #expect(evaluatePostfix(input: "923*-") == 3)
        #expect(evaluatePostfix(input: "12+3+4+") == 10)
        #expect(evaluatePostfix(input: "234+*5*") == 70)
        #expect(evaluatePostfix(input: "12+34-56-**") == 3)
        #expect(evaluatePostfix(input: "84/1-") == 1)
        #expect(evaluatePostfix(input: "731--") == 5)
        #expect(evaluatePostfix(input: "82-31+/") == 1)   // integer division: 6/4 == 1
        #expect(evaluatePostfix(input: "23-") == -1)        // negative result
        #expect(evaluatePostfix(input: "52/") == 2)         // integer division truncates
        #expect(evaluatePostfix(input: "99*") == 81)
    }
    
    // evaluate the print to see it works
    @Test func copy_on_iterable() {
        let stack = FixedCapacityStack(size: 10, defaultValue: "")
        stack.push("1")
        stack.push("2")
        stack.push("3")
        stack.push("4")
        stack.push("5")
        stack.push("6")
        stack.push("7")
        
        for item in stack {
            print(item)
        }
        
        let stack2 = IterableStackClient.copy(stack: stack)
        stack.pop()
        stack.pop()
        stack.pop()
        stack.pop()
        for item in stack2 {
            print(item)
        }
        
        for item in stack {
            print(item)
        }

    }
}

struct ResizingArrayQueueOfStringsTests {

    @Test func starts_empty() {
        let q = ResizingArrayQueue<Int>()
        #expect(q.count == 0)
    }

    @Test func single_item() {
        let q = ResizingArrayQueue<Int>()
        q.enqueue(7)
        #expect(q.count == 1)
        #expect(q.dequeue() == 7)
        #expect(q.count == 0)
    }

    @Test func fifo_order() {
        let q = ResizingArrayQueue<Int>()
        for v in 1...10 { q.enqueue(v) }
        #expect(q.count == 10)
        for v in 1...10 {
            #expect(q.dequeue() == v, "FIFO violated at \(v)")
        }
        #expect(q.count == 0)
    }

    @Test func grows_well_beyond_initial_capacity() {
        let q = ResizingArrayQueue<Int>()
        let values = Array(1...100)
        for v in values { q.enqueue(v) }
        #expect(q.count == 100)
        for v in values {
            #expect(q.dequeue() == v, "FIFO violated at \(v)")
        }
        #expect(q.count == 0)
    }

    @Test func enqueue_after_full_drain() {
        let q = ResizingArrayQueue<Int>()
        q.enqueue(1); q.enqueue(2); q.enqueue(3)
        #expect(q.dequeue() == 1)
        #expect(q.dequeue() == 2)
        #expect(q.dequeue() == 3)
        q.enqueue(4); q.enqueue(5)
        #expect(q.dequeue() == 4)
        #expect(q.dequeue() == 5)
        #expect(q.count == 0)
    }

    @Test func interleaved_enqueue_dequeue_keeps_order() {
        let q = ResizingArrayQueue<String>()
        var expected: [String] = []
        var next = 0
        for _ in 0..<50 {
            for _ in 0..<3 {
                let s = "item\(next)"; next += 1
                q.enqueue(s); expected.append(s)
            }
            for _ in 0..<2 {
                #expect(q.dequeue() == expected.removeFirst())
            }
            #expect(q.count == expected.count)
        }
        while !expected.isEmpty {
            #expect(q.dequeue() == expected.removeFirst())
        }
        #expect(q.count == 0)
    }

    @Test func stress_mixed_operations_against_array_model() {
        let q = ResizingArrayQueue<Int>()
        var model = [Int]()
        var next = 0
        for i in 0..<1000 {
            if model.isEmpty || i % 3 != 0 {
                q.enqueue(next); model.append(next); next += 1
            } else {
                #expect(q.dequeue() == model.removeFirst())
            }
            #expect(q.count == model.count, "count drifted at step \(i)")
        }
    }
    
    @Test func dequeue_on_empty_returns_nil() {
        let q = ResizingArrayQueue<Int>()
        #expect(q.dequeue() == nil)
        q.enqueue(1)
        #expect(q.dequeue() == 1)
        #expect(q.dequeue() == nil)
        #expect(q.count == 0)
    }

    @Test func shrink_after_draining_most_items() {
        let q = ResizingArrayQueue<Int>()
        for v in 1...32 { q.enqueue(v) }        // forces several grows
        #expect(q.count == 32)
        for v in 1...30 {                        // drain to 2 items → shrink branch
            #expect(q.dequeue() == v, "FIFO violated at \(v)")
        }
        #expect(q.count == 2)
        #expect(q.dequeue() == 31)
        #expect(q.dequeue() == 32)
        #expect(q.count == 0)
        #expect(q.dequeue() == nil)
    }

    @Test func order_preserved_after_shrink_then_refill() {
        let q = ResizingArrayQueue<String>()
        for s in ["a","b","c","d","e","f","g","h"] { q.enqueue(s) }
        #expect(q.dequeue() == "a")
        #expect(q.dequeue() == "b")
        #expect(q.dequeue() == "c")
        #expect(q.dequeue() == "d")
        #expect(q.dequeue() == "e")
        #expect(q.dequeue() == "f")             // count now 2 → shrink territory
        q.enqueue("x"); q.enqueue("y"); q.enqueue("z")
        #expect(q.dequeue() == "g")
        #expect(q.dequeue() == "h")
        #expect(q.dequeue() == "x")
        #expect(q.dequeue() == "y")
        #expect(q.dequeue() == "z")
        #expect(q.dequeue() == nil)
    }

    @Test func repeated_grow_and_shrink_cycles() {
        let q = ResizingArrayQueue<Int>()
        var model = [Int]()
        var next = 0
        for _ in 0..<20 {
            for _ in 0..<10 {
                q.enqueue(next); model.append(next); next += 1
            }
            for _ in 0..<9 {
                #expect(q.dequeue() == model.removeFirst())
            }
            #expect(q.count == model.count)
        }
        while !model.isEmpty {
            #expect(q.dequeue() == model.removeFirst())
        }
        #expect(q.count == 0)
    }

    @Test func stress_grow_shrink_against_model() {
        let q = ResizingArrayQueue<Int>()
        var model = [Int]()
        var next = 0
        for i in 0..<2000 {
            if model.count < 8 || i % 5 != 0 {
                q.enqueue(next); model.append(next); next += 1
            } else if !model.isEmpty {
                #expect(q.dequeue() == model.removeFirst())
            }
            #expect(q.count == model.count, "count drifted at step \(i)")
        }
        while !model.isEmpty {
            #expect(q.dequeue() == model.removeFirst())
        }
        #expect(q.count == 0)
    }
}


struct KthLastStringTests {

    @Test func empty_input_returns_nil() {
        let kth = KthLastString()
        #expect(kth.getKth(1) == nil)
    }

    @Test func single_input() {
        let kth = KthLastString()
        kth.standardInput(with: "hello")
        #expect(kth.getKth(1) == "hello")
    }
    
    @Test func kth_from_last_with_ten_inputs() {
        let kth = KthLastString()
        let inputs = ["a","b","c","d","e","f","g","h","i","j"]
        for s in inputs { kth.standardInput(with: s) }

        #expect(kth.getKth(1) == "j")
        #expect(kth.getKth(2) == "i")
        #expect(kth.getKth(5) == "f")
        #expect(kth.getKth(10) == "a")

        // stack was NOT consumed: same answers on repeat, and new input still works
        #expect(kth.getKth(10) == "a")
        #expect(kth.getKth(1) == "j")
        kth.standardInput(with: "k")
        #expect(kth.getKth(11) == "a")
        #expect(kth.getKth(1) == "k")
    }

    @Test func k_out_of_range_returns_nil_but_keeps_stack() {
        let kth = KthLastString()
        kth.standardInput(with: "x")
        kth.standardInput(with: "y")
        #expect(kth.getKth(3) == nil)
        #expect(kth.getKth(0) == nil)
        // failed lookups must not have removed anything
        #expect(kth.getKth(1) == "y")
        #expect(kth.getKth(2) == "x")
    }

    @Test func getKth_does_not_consume_input() {
        let kth = KthLastString()
        kth.standardInput(with: "a")
        kth.standardInput(with: "b")
        kth.standardInput(with: "c")
        #expect(kth.getKth(2) == "b")
        #expect(kth.getKth(2) == "b")    // same answer on repeat call
        #expect(kth.getKth(1) == "c")
        #expect(kth.getKth(3) == "a")    // all three still present
    }

    @Test func interleaved_calls() {
        let kth = KthLastString()
        kth.standardInput(with: "one")
        #expect(kth.getKth(1) == "one")
        kth.standardInput(with: "two")
        #expect(kth.getKth(1) == "two")
        #expect(kth.getKth(2) == "one")   // "one" still there after previous getKth
        kth.standardInput(with: "three")
        #expect(kth.getKth(3) == "one")
        #expect(kth.getKth(2) == "two")
        #expect(kth.getKth(1) == "three")
    }
}

struct ReadAllTests {

    @Test func empty_returns_empty_array() {
        let reader = ReadAll<Int>()
        #expect(reader.readAllDates().isEmpty)
    }

    @Test func single_input() {
        let reader = ReadAll<String>()
        reader.standardInput(with: "hello")
        #expect(reader.readAllDates() == ["hello"])
    }

    @Test func multiple_inputs_come_out_in_fifo_order() {
        let reader = ReadAll<Int>()
        let inputs = [5, 3, 8, 1, 9, 2]
        for i in inputs { reader.standardInput(with: i) }
        #expect(reader.readAllDates() == inputs)
    }

    @Test func larger_input_set() {
        let reader = ReadAll<Int>()
        let inputs = Array(1...50)
        for i in inputs { reader.standardInput(with: i) }
        #expect(reader.readAllDates() == inputs)
    }

    @Test func readAll_consumes_the_queue() {
        let reader = ReadAll<String>()
        reader.standardInput(with: "a")
        reader.standardInput(with: "b")
        #expect(reader.readAllDates() == ["a", "b"])
        #expect(reader.readAllDates().isEmpty)   // second read gets nothing
    }

    @Test func interleaved_input_and_read() {
        let reader = ReadAll<Int>()
        reader.standardInput(with: 1)
        reader.standardInput(with: 2)
        #expect(reader.readAllDates() == [1, 2])
        reader.standardInput(with: 3)
        reader.standardInput(with: 4)
        #expect(reader.readAllDates() == [3, 4])
        #expect(reader.readAllDates().isEmpty)
    }
}


//Linked list

import XCTest

final class RemoveLastNodeTests: XCTestCase {

    private func makeList<T>(_ values: [T]) -> Node<T>? {
        var head: Node<T>?
        for v in values.reversed() {
            let node = Node(value: v)
            node.next = head
            head = node
        }
        return head
    }

    private func toArray<T>(_ first: Node<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    func testRemovesLastNodeFromMultiNodeList() {
        let head = makeList([1, 2, 3, 4])!
        removeLastNode(first: head)
        XCTAssertEqual(toArray(head), [1, 2, 3])
    }

    func testRemovesLastNodeFromTwoNodeList() {
        let head = makeList(["a", "b"])!
        removeLastNode(first: head)
        XCTAssertEqual(toArray(head), ["a"])
        XCTAssertNil(head.next)
    }

    func testSingleNodeListIsUnchanged() {
        let head = makeList([42])!
        removeLastNode(first: head)
        XCTAssertEqual(toArray(head), [42])
        XCTAssertNil(head.next)
    }

    func testHeadIdentityIsPreserved() {
        let head = makeList([1, 2, 3])!
        removeLastNode(first: head)
        XCTAssertEqual(head.value, 1)
        XCTAssertEqual(head.next?.value, 2)
    }

    func testRemovedNodeIsUnreachableFromHead() {
        let head = makeList([1, 2, 3])!
        let last = head.next!.next!
        removeLastNode(first: head)
        XCTAssertFalse(toArray(head).contains(last.value))
        XCTAssertNil(head.next?.next)
    }

    func testRepeatedRemovalShrinksListToOneNode() {
        let head = makeList([1, 2, 3, 4, 5])!
        var expected = [1, 2, 3, 4, 5]
        while expected.count > 1 {
            removeLastNode(first: head)
            expected.removeLast()
            XCTAssertEqual(toArray(head), expected)
        }
        removeLastNode(first: head) // no-op on single node
        XCTAssertEqual(toArray(head), [1])
    }

    func testLongList() {
        let values = Array(0..<10_000)
        let head = makeList(values)!
        removeLastNode(first: head)
        XCTAssertEqual(toArray(head), Array(values.dropLast()))
    }
    
    
    func testrecursiveMaxTest() {
        let head = makeList([1, 2, 3, 4, 5])!
        let expected = 5
        XCTAssertEqual(recursiveMax(first: head), expected)
    }
    
    func testrecursiveMaxTest2() {
        let head = makeList([1, 2, 3, 4, 5, 4, 3])!
        let expected = 5
        XCTAssertEqual(recursiveMax(first: head), expected)
    }
    
    func testrecursiveMaxTest3() {
        let head = makeList([12, 2, 3, 4, 5, 4, 3])!
        let expected = 12
        XCTAssertEqual(recursiveMax(first: head), expected)
    }
}



import Testing
@testable import AriasTools

struct LinkedListQueueTests {

    @Test func starts_empty() {
        let q = LinkedListQueue<Int>()
        #expect(q.count == 0)
        #expect(q.dequeue() == nil)
    }

    @Test func single_item() {
        let q = LinkedListQueue<Int>()
        q.enqueue(item: 7)
        #expect(q.count == 1)
        #expect(q.dequeue() == 7)
        #expect(q.count == 0)
        #expect(q.dequeue() == nil)
    }

    @Test func two_items_fifo() {
        let q = LinkedListQueue<String>()
        q.enqueue(item: "a")
        q.enqueue(item: "b")
        #expect(q.count == 2)
        #expect(q.dequeue() == "a")
        #expect(q.count == 1)
        #expect(q.dequeue() == "b")
        #expect(q.count == 0)
    }

    @Test func fifo_order() {
        let q = LinkedListQueue<Int>()
        for v in 1...10 { q.enqueue(item: v) }
        #expect(q.count == 10)
        for v in 1...10 {
            #expect(q.dequeue() == v, "FIFO violated at \(v)")
        }
        #expect(q.count == 0)
    }

    @Test func dequeue_on_empty_returns_nil_and_count_stays_zero() {
        let q = LinkedListQueue<Int>()
        #expect(q.dequeue() == nil)
        #expect(q.dequeue() == nil)
        #expect(q.count == 0)
    }

    @Test func enqueue_after_full_drain() {
        let q = LinkedListQueue<Int>()
        q.enqueue(item: 1); q.enqueue(item: 2); q.enqueue(item: 3)
        #expect(q.dequeue() == 1)
        #expect(q.dequeue() == 2)
        #expect(q.dequeue() == 3)
        #expect(q.dequeue() == nil)
        q.enqueue(item: 4); q.enqueue(item: 5)
        #expect(q.count == 2)
        #expect(q.dequeue() == 4)
        #expect(q.dequeue() == 5)
        #expect(q.count == 0)
    }

    @Test func repeated_empty_and_refill_cycles() {
        let q = LinkedListQueue<Int>()
        for round in 0..<20 {
            q.enqueue(item: round)
            #expect(q.count == 1)
            #expect(q.dequeue() == round)
            #expect(q.count == 0)
            #expect(q.dequeue() == nil)
        }
    }

    @Test func interleaved_enqueue_dequeue_keeps_order() {
        let q = LinkedListQueue<String>()
        var expected: [String] = []
        var next = 0
        for _ in 0..<50 {
            for _ in 0..<3 {
                let s = "item\(next)"; next += 1
                q.enqueue(item: s); expected.append(s)
            }
            for _ in 0..<2 {
                #expect(q.dequeue() == expected.removeFirst())
            }
            #expect(q.count == expected.count)
        }
        while !expected.isEmpty {
            #expect(q.dequeue() == expected.removeFirst())
        }
        #expect(q.count == 0)
        #expect(q.dequeue() == nil)
    }

    @Test func stress_against_array_model() {
        let q = LinkedListQueue<Int>()
        var model = [Int]()
        var next = 0
        for i in 0..<2000 {
            if model.isEmpty || i % 3 != 0 {
                q.enqueue(item: next); model.append(next); next += 1
            } else {
                #expect(q.dequeue() == model.removeFirst())
            }
            #expect(q.count == model.count, "count drifted at step \(i)")
        }
        while !model.isEmpty {
            #expect(q.dequeue() == model.removeFirst())
        }
        #expect(q.dequeue() == nil)
    }

    @Test func supports_optional_items() {
        // Item? is Optional<Int>?, so a dequeued nil item must differ from an empty queue.
        let q = LinkedListQueue<Int?>()
        q.enqueue(item: nil)
        #expect(q.count == 1)
        let result = q.dequeue()
        #expect(result != nil)      // outer optional is non-nil: an item was dequeued
        #expect(q.dequeue() == nil) // now truly empty
    }

    final class Tracker {}

    @Test func nodes_are_released_after_dequeue() {
        weak var weakItem: Tracker?
        do {
            let q = LinkedListQueue<Tracker>()
            let t = Tracker()
            weakItem = t
            q.enqueue(item: t)
            _ = q.dequeue()
        }
        #expect(weakItem == nil)
    }
}



import Testing
@testable import AriasTools

struct ReverseLinkedListTests {

    private func makeList<T>(_ values: [T]) -> Node<T>? {
        var head: Node<T>?
        for v in values.reversed() {
            let node = Node(value: v)
            node.next = head
            head = node
        }
        return head
    }

    private func toArray<T>(_ first: Node<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    @Test func single_node() {
        let head = makeList([1])!
        let reversed = reverse(first: head)
        #expect(toArray(reversed) == [1])
        #expect(reversed === head)
        #expect(reversed?.next == nil)
    }

    @Test func two_nodes() {
        let reversed = reverse(first: makeList(["a", "b"])!)
        #expect(toArray(reversed) == ["b", "a"])
    }

    @Test func multiple_nodes() {
        let reversed = reverse(first: makeList([1, 2, 3, 4, 5])!)
        #expect(toArray(reversed) == [5, 4, 3, 2, 1])
    }

    @Test func new_head_is_old_tail_and_old_head_is_new_tail() {
        let head = makeList([1, 2, 3])!
        let tail = head.next!.next!
        let reversed = reverse(first: head)
        #expect(reversed === tail)
        #expect(head.next == nil)
    }

    @Test func nodes_are_reused_not_copied() {
        let a = Node(value: 1), b = Node(value: 2), c = Node(value: 3)
        a.next = b; b.next = c
        let reversed = reverse(first: a)
        #expect(reversed === c)
        #expect(c.next === b)
        #expect(b.next === a)
        #expect(a.next == nil)
    }

    @Test func duplicates_keep_their_order() {
        let reversed = reverse(first: makeList([1, 1, 2, 2, 3])!)
        #expect(toArray(reversed) == [3, 2, 2, 1, 1])
    }

    @Test func reversing_twice_restores_original() {
        let values = [4, 8, 15, 16, 23, 42]
        let once = reverse(first: makeList(values)!)!
        let twice = reverse(first: once)
        #expect(toArray(twice) == values)
    }

    @Test func long_list() {
        let values = Array(0..<10_000)
        let reversed = reverse(first: makeList(values)!)
        #expect(toArray(reversed) == values.reversed())
    }
}


import Testing
@testable import AriasTools

struct ReverseRecursiveTests {

    private func makeList<T>(_ values: [T]) -> Node<T>? {
        var head: Node<T>?
        for v in values.reversed() {
            let node = Node(value: v)
            node.next = head
            head = node
        }
        return head
    }

    private func toArray<T>(_ first: Node<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    @Test func empty_list_returns_nil() {
        #expect(reverseRecursive(first: Node<Int>?.none) == nil)
    }

    @Test func single_node() {
        let head = makeList([1])
        let reversed = reverseRecursive(first: head)
        #expect(toArray(reversed) == [1])
        #expect(reversed === head)
        #expect(reversed?.next == nil)
    }

    @Test func two_nodes() {
        let reversed = reverseRecursive(first: makeList(["a", "b"]))
        #expect(toArray(reversed) == ["b", "a"])
    }

    @Test func multiple_nodes() {
        let reversed = reverseRecursive(first: makeList([1, 2, 3, 4, 5]))
        #expect(toArray(reversed) == [5, 4, 3, 2, 1])
    }

    @Test func new_head_is_old_tail_and_old_head_is_new_tail() {
        let head = makeList([1, 2, 3])!
        let tail = head.next!.next!
        let reversed = reverseRecursive(first: head)
        #expect(reversed === tail)
        #expect(head.next == nil)
    }

    @Test func nodes_are_reused_not_copied() {
        let a = Node(value: 1), b = Node(value: 2), c = Node(value: 3)
        a.next = b; b.next = c
        let reversed = reverseRecursive(first: a)
        #expect(reversed === c)
        #expect(c.next === b)
        #expect(b.next === a)
        #expect(a.next == nil)
    }

    @Test func duplicates_keep_their_order() {
        let reversed = reverseRecursive(first: makeList([1, 1, 2, 2, 3]))
        #expect(toArray(reversed) == [3, 2, 2, 1, 1])
    }

    @Test func reversing_twice_restores_original() {
        let values = [4, 8, 15, 16, 23, 42]
        let twice = reverseRecursive(first: reverseRecursive(first: makeList(values)))
        #expect(toArray(twice) == values)
    }

    @Test func medium_list() {
        let values = Array(0..<1_000)
        let reversed = reverseRecursive(first: makeList(values))
        #expect(toArray(reversed) == values.reversed())
    }

//    @Test func long_list() {
//        let values = Array(0..<10_000)
//        let reversed = reverseRecursive(first: makeList(values))
//        #expect(toArray(reversed) == values.reversed())
//    }
}


import Testing
@testable import AriasTools

struct DoublyLinkedListInsertAtBeginningTests {

    private func makeList<T>(_ values: [T]) -> DoubleNode<T>? {
        var head: DoubleNode<T>?
        var tail: DoubleNode<T>?
        for v in values {
            let node = DoubleNode(value: v)
            if let t = tail {
                t.next = node
                node.previous = t
            } else {
                head = node
            }
            tail = node
        }
        return head
    }

    private func forward<T>(_ first: DoubleNode<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    private func backward<T>(_ first: DoubleNode<T>?) -> [T] {
        var tail = first
        while let next = tail?.next { tail = next }
        var result: [T] = []
        var current = tail
        while let node = current {
            result.append(node.value)
            current = node.previous
        }
        return result
    }

    @Test func insert_into_empty_list() {
        let head = DoublyLinkList<Int>.insertAtTheBeginning(node: nil, value: 1)
        #expect(head?.value == 1)
        #expect(head?.next == nil)
        #expect(head?.previous == nil)
    }

    @Test func insert_into_single_node_list() {
        let old = makeList([2])
        let head = DoublyLinkList<Int>.insertAtTheBeginning(node: old, value: 1)
        #expect(forward(head) == [1, 2])
        #expect(backward(head) == [2, 1])
        #expect(head?.next === old)
        #expect(old?.previous === head)
    }

    @Test func insert_into_multi_node_list() {
        let head = DoublyLinkList<Int>.insertAtTheBeginning(node: makeList([2, 3, 4]), value: 1)
        #expect(forward(head) == [1, 2, 3, 4])
        #expect(backward(head) == [4, 3, 2, 1])
    }

    @Test func new_head_has_no_previous() {
        let head = DoublyLinkList<Int>.insertAtTheBeginning(node: makeList([2, 3]), value: 1)
        #expect(head?.previous == nil)
    }

    @Test func old_head_points_back_to_new_head() {
        let old = makeList([2, 3])
        let head = DoublyLinkList<Int>.insertAtTheBeginning(node: old, value: 1)
        #expect(head?.next === old)
        #expect(old?.previous === head)
    }

    @Test func existing_nodes_are_not_copied_or_relinked() {
        let a = DoubleNode(value: 2), b = DoubleNode(value: 3)
        a.next = b; b.previous = a
        let head = DoublyLinkList<Int>.insertAtTheBeginning(node: a, value: 1)
        #expect(head?.next === a)
        #expect(a.next === b)
        #expect(b.previous === a)
        #expect(b.next == nil)
    }

    @Test func repeated_inserts_come_out_in_reverse_order() {
        var head: DoubleNode<Int>? = nil
        for v in 1...5 {
            head = DoublyLinkList<Int>.insertAtTheBeginning(node: head, value: v)
        }
        #expect(forward(head) == [5, 4, 3, 2, 1])
        #expect(backward(head) == [1, 2, 3, 4, 5])
    }

    @Test func duplicate_values_are_allowed() {
        let head = DoublyLinkList<Int>.insertAtTheBeginning(node: makeList([1, 1]), value: 1)
        #expect(forward(head) == [1, 1, 1])
        #expect(backward(head) == [1, 1, 1])
    }

    @Test func works_with_strings() {
        let head = DoublyLinkList<String>.insertAtTheBeginning(node: makeList(["b", "c"]), value: "a")
        #expect(forward(head) == ["a", "b", "c"])
    }

    @Test func long_list() {
        let values = Array(1..<10_000)
        let head = DoublyLinkList<Int>.insertAtTheBeginning(node: makeList(values), value: 0)
        #expect(forward(head) == Array(0..<10_000))
        #expect(backward(head) == Array((0..<10_000).reversed()))
    }
}


import Testing
@testable import AriasTools

struct DoublyLinkedListInsertAtTheEndTests {

    private func makeList<T>(_ values: [T]) -> DoubleNode<T>? {
        var head: DoubleNode<T>?
        var tail: DoubleNode<T>?
        for v in values {
            let node = DoubleNode(value: v)
            if let t = tail {
                t.next = node
                node.previous = t
            } else {
                head = node
            }
            tail = node
        }
        return head
    }

    private func forward<T>(_ first: DoubleNode<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    private func backward<T>(_ first: DoubleNode<T>?) -> [T] {
        var tail = first
        while let next = tail?.next { tail = next }
        var result: [T] = []
        var current = tail
        while let node = current {
            result.append(node.value)
            current = node.previous
        }
        return result
    }

    @Test func insert_into_empty_list() {
        let head = DoublyLinkList<Int>.insertAtTheEnd(node: nil, value: 1)
        #expect(head?.value == 1)
        #expect(head?.next == nil)
        #expect(head?.previous == nil)
    }

    @Test func insert_into_single_node_list() {
        let old = makeList([1])
        let head = DoublyLinkList<Int>.insertAtTheEnd(node: old, value: 2)
        #expect(head === old)
        #expect(forward(head) == [1, 2])
        #expect(backward(head) == [2, 1])
    }

    @Test func insert_into_multi_node_list() {
        let head = DoublyLinkList<Int>.insertAtTheEnd(node: makeList([1, 2, 3]), value: 4)
        #expect(forward(head) == [1, 2, 3, 4])
        #expect(backward(head) == [4, 3, 2, 1])
    }

    @Test func head_is_unchanged_and_has_no_previous() {
        let old = makeList([1, 2, 3])
        let head = DoublyLinkList<Int>.insertAtTheEnd(node: old, value: 4)
        #expect(head === old)
        #expect(head?.previous == nil)
    }

    @Test func new_tail_has_no_next_and_points_back_to_old_tail() {
        let a = DoubleNode(value: 1), b = DoubleNode(value: 2)
        a.next = b; b.previous = a
        _ = DoublyLinkList<Int>.insertAtTheEnd(node: a, value: 3)
        let newTail = b.next
        #expect(newTail?.value == 3)
        #expect(newTail?.next == nil)
        #expect(newTail?.previous === b)
    }

    @Test func existing_nodes_are_not_copied_or_relinked() {
        let a = DoubleNode(value: 1), b = DoubleNode(value: 2)
        a.next = b; b.previous = a
        let head = DoublyLinkList<Int>.insertAtTheEnd(node: a, value: 3)
        #expect(head === a)
        #expect(a.next === b)
        #expect(b.previous === a)
        #expect(a.previous == nil)
    }

    @Test func repeated_inserts_keep_insertion_order() {
        var head: DoubleNode<Int>? = nil
        for v in 1...5 {
            head = DoublyLinkList<Int>.insertAtTheEnd(node: head, value: v)
        }
        #expect(forward(head) == [1, 2, 3, 4, 5])
        #expect(backward(head) == [5, 4, 3, 2, 1])
    }

    @Test func duplicate_values_are_allowed() {
        let head = DoublyLinkList<Int>.insertAtTheEnd(node: makeList([1, 1]), value: 1)
        #expect(forward(head) == [1, 1, 1])
        #expect(backward(head) == [1, 1, 1])
    }

    @Test func works_with_strings() {
        let head = DoublyLinkList<String>.insertAtTheEnd(node: makeList(["a", "b"]), value: "c")
        #expect(forward(head) == ["a", "b", "c"])
    }

//    @Test func long_list() {
//        let values = Array(0..<9_999)
//        let head = DoublyLinkList<Int>.insertAtTheEnd(node: makeList(values), value: 9_999)
//        #expect(forward(head) == Array(0..<10_000))
//        #expect(backward(head) == Array((0..<10_000).reversed()))
//    }
}


import Testing
@testable import AriasTools

struct DoublyLinkedListRemoveAtTheBeginningTests {

    private func makeList<T>(_ values: [T]) -> DoubleNode<T>? {
        var head: DoubleNode<T>?
        var tail: DoubleNode<T>?
        for v in values {
            let node = DoubleNode(value: v)
            if let t = tail {
                t.next = node
                node.previous = t
            } else {
                head = node
            }
            tail = node
        }
        return head
    }

    private func forward<T>(_ first: DoubleNode<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    private func backward<T>(_ first: DoubleNode<T>?) -> [T] {
        var tail = first
        while let next = tail?.next { tail = next }
        var result: [T] = []
        var current = tail
        while let node = current {
            result.append(node.value)
            current = node.previous
        }
        return result
    }

    @Test func remove_from_empty_list_returns_nil() {
        #expect(DoublyLinkList<Int>.removeAtTheBeginning(node: nil) == nil)
    }

    @Test func remove_from_single_node_list_returns_nil() {
        let head = DoublyLinkList<Int>.removeAtTheBeginning(node: makeList([1]))
        #expect(head == nil)
    }

    @Test func remove_from_two_node_list() {
        let head = DoublyLinkList<Int>.removeAtTheBeginning(node: makeList([1, 2]))
        #expect(forward(head) == [2])
        #expect(head?.previous == nil)
        #expect(head?.next == nil)
    }

    @Test func remove_from_multi_node_list() {
        let head = DoublyLinkList<Int>.removeAtTheBeginning(node: makeList([1, 2, 3, 4]))
        #expect(forward(head) == [2, 3, 4])
        #expect(backward(head) == [4, 3, 2])
    }

    @Test func new_head_is_old_second_node() {
        let a = DoubleNode(value: 1), b = DoubleNode(value: 2)
        a.next = b; b.previous = a
        let head = DoublyLinkList<Int>.removeAtTheBeginning(node: a)
        #expect(head === b)
    }

    @Test func new_head_has_no_previous() {
        let head = DoublyLinkList<Int>.removeAtTheBeginning(node: makeList([1, 2, 3]))
        #expect(head?.previous == nil)
    }

    @Test func removed_node_is_fully_unlinked() {
        let a = DoubleNode(value: 1), b = DoubleNode(value: 2)
        a.next = b; b.previous = a
        _ = DoublyLinkList<Int>.removeAtTheBeginning(node: a)
        #expect(a.next == nil)
        #expect(b.previous == nil)
    }

    @Test func remaining_nodes_are_not_copied_or_relinked() {
        let a = DoubleNode(value: 1), b = DoubleNode(value: 2), c = DoubleNode(value: 3)
        a.next = b; b.previous = a
        b.next = c; c.previous = b
        let head = DoublyLinkList<Int>.removeAtTheBeginning(node: a)
        #expect(head === b)
        #expect(b.next === c)
        #expect(c.previous === b)
        #expect(c.next == nil)
    }

    @Test func repeated_removals_drain_the_list() {
        var head = makeList([1, 2, 3, 4, 5])
        var expected = [1, 2, 3, 4, 5]
        while !expected.isEmpty {
            #expect(forward(head) == expected)
            #expect(backward(head) == expected.reversed())
            head = DoublyLinkList<Int>.removeAtTheBeginning(node: head)
            expected.removeFirst()
        }
        #expect(head == nil)
    }

    @Test func duplicate_values_remove_only_the_first_node() {
        let head = DoublyLinkList<Int>.removeAtTheBeginning(node: makeList([1, 1, 1]))
        #expect(forward(head) == [1, 1])
        #expect(backward(head) == [1, 1])
    }

    @Test func works_with_strings() {
        let head = DoublyLinkList<String>.removeAtTheBeginning(node: makeList(["a", "b", "c"]))
        #expect(forward(head) == ["b", "c"])
    }

//    @Test func long_list() {
//        let values = Array(0..<10_000)
//        let head = DoublyLinkList<Int>.removeAtTheBeginning(node: makeList(values))
//        #expect(forward(head) == Array(1..<10_000))
//        #expect(backward(head) == Array((1..<10_000).reversed()))
//    }
}

import Testing
@testable import AriasTools

struct DoublyLinkedListRemoveAtTheEndTests {

    private func makeList<T>(_ values: [T]) -> DoubleNode<T>? {
        var head: DoubleNode<T>?
        var tail: DoubleNode<T>?
        for v in values {
            let node = DoubleNode(value: v)
            if let t = tail {
                t.next = node
                node.previous = t
            } else {
                head = node
            }
            tail = node
        }
        return head
    }

    private func forward<T>(_ first: DoubleNode<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    private func backward<T>(_ first: DoubleNode<T>?) -> [T] {
        var tail = first
        while let next = tail?.next { tail = next }
        var result: [T] = []
        var current = tail
        while let node = current {
            result.append(node.value)
            current = node.previous
        }
        return result
    }

    @Test func remove_from_empty_list_returns_nil() {
        #expect(DoublyLinkList<Int>.removeAtTheEnd(node: nil) == nil)
    }

    @Test func remove_from_single_node_list_returns_nil() {
        let head = DoublyLinkList<Int>.removeAtTheEnd(node: makeList([1]))
        #expect(head == nil)
    }

    @Test func remove_from_two_node_list() {
        let old = makeList([1, 2])
        let head = DoublyLinkList<Int>.removeAtTheEnd(node: old)
        #expect(head === old)
        #expect(forward(head) == [1])
        #expect(head?.next == nil)
        #expect(head?.previous == nil)
    }

    @Test func remove_from_multi_node_list() {
        let head = DoublyLinkList<Int>.removeAtTheEnd(node: makeList([1, 2, 3, 4]))
        #expect(forward(head) == [1, 2, 3])
        #expect(backward(head) == [3, 2, 1])
    }

    @Test func head_is_unchanged_and_has_no_previous() {
        let old = makeList([1, 2, 3])
        let head = DoublyLinkList<Int>.removeAtTheEnd(node: old)
        #expect(head === old)
        #expect(head?.previous == nil)
    }

    @Test func new_tail_has_no_next() {
        let a = DoubleNode(value: 1), b = DoubleNode(value: 2), c = DoubleNode(value: 3)
        a.next = b; b.previous = a
        b.next = c; c.previous = b
        _ = DoublyLinkList<Int>.removeAtTheEnd(node: a)
        #expect(b.next == nil)
    }

    @Test func removed_node_is_fully_unlinked() {
        let a = DoubleNode(value: 1), b = DoubleNode(value: 2)
        a.next = b; b.previous = a
        _ = DoublyLinkList<Int>.removeAtTheEnd(node: a)
        #expect(a.next == nil)
        #expect(b.previous == nil)
    }

    @Test func remaining_nodes_are_not_copied_or_relinked() {
        let a = DoubleNode(value: 1), b = DoubleNode(value: 2), c = DoubleNode(value: 3)
        a.next = b; b.previous = a
        b.next = c; c.previous = b
        let head = DoublyLinkList<Int>.removeAtTheEnd(node: a)
        #expect(head === a)
        #expect(a.next === b)
        #expect(b.previous === a)
    }

    @Test func repeated_removals_drain_the_list() {
        var head = makeList([1, 2, 3, 4, 5])
        var expected = [1, 2, 3, 4, 5]
        while !expected.isEmpty {
            #expect(forward(head) == expected)
            #expect(backward(head) == expected.reversed())
            head = DoublyLinkList<Int>.removeAtTheEnd(node: head)
            expected.removeLast()
        }
        #expect(head == nil)
    }

    @Test func duplicate_values_remove_only_the_last_node() {
        let head = DoublyLinkList<Int>.removeAtTheEnd(node: makeList([1, 1, 1]))
        #expect(forward(head) == [1, 1])
        #expect(backward(head) == [1, 1])
    }

    @Test func works_with_strings() {
        let head = DoublyLinkList<String>.removeAtTheEnd(node: makeList(["a", "b", "c"]))
        #expect(forward(head) == ["a", "b"])
    }

//    @Test func long_list() {
//        let values = Array(0..<10_000)
//        let head = DoublyLinkList<Int>.removeAtTheEnd(node: makeList(values))
//        #expect(forward(head) == Array(0..<9_999))
//        #expect(backward(head) == Array((0..<9_999).reversed()))
//    }
}

import Testing
@testable import AriasTools

struct DoublyLinkedListInsertBeforeGivenNodeTests {

    private func makeList<T>(_ values: [T]) -> [DoubleNode<T>] {
        var nodes: [DoubleNode<T>] = []
        for v in values {
            let node = DoubleNode(value: v)
            if let last = nodes.last {
                last.next = node
                node.previous = last
            }
            nodes.append(node)
        }
        return nodes
    }

    private func head<T>(from node: DoubleNode<T>?) -> DoubleNode<T>? {
        var current = node
        while let prev = current?.previous { current = prev }
        return current
    }

    private func forward<T>(_ first: DoubleNode<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    private func backward<T>(_ first: DoubleNode<T>?) -> [T] {
        var tail = first
        while let next = tail?.next { tail = next }
        var result: [T] = []
        var current = tail
        while let node = current {
            result.append(node.value)
            current = node.previous
        }
        return result
    }

    @Test func nil_node_is_a_no_op() {
        DoublyLinkList<Int>.insertBeforeGivenNode(node: nil, value: 1)
    }

    @Test func insert_before_head_of_single_node_list() {
        let nodes = makeList([2])
        DoublyLinkList<Int>.insertBeforeGivenNode(node: nodes[0], value: 1)
        let newHead = head(from: nodes[0])
        #expect(forward(newHead) == [1, 2])
        #expect(backward(newHead) == [2, 1])
        #expect(newHead?.previous == nil)
    }

    @Test func insert_before_head_of_multi_node_list() {
        let nodes = makeList([2, 3, 4])
        DoublyLinkList<Int>.insertBeforeGivenNode(node: nodes[0], value: 1)
        let newHead = head(from: nodes[0])
        #expect(forward(newHead) == [1, 2, 3, 4])
        #expect(backward(newHead) == [4, 3, 2, 1])
    }

    @Test func insert_before_middle_node() {
        let nodes = makeList([1, 3, 4])
        DoublyLinkList<Int>.insertBeforeGivenNode(node: nodes[1], value: 2)
        let h = head(from: nodes[0])
        #expect(h === nodes[0])
        #expect(forward(h) == [1, 2, 3, 4])
        #expect(backward(h) == [4, 3, 2, 1])
    }

    @Test func insert_before_tail_node() {
        let nodes = makeList([1, 2, 4])
        DoublyLinkList<Int>.insertBeforeGivenNode(node: nodes[2], value: 3)
        let h = head(from: nodes[0])
        #expect(forward(h) == [1, 2, 3, 4])
        #expect(backward(h) == [4, 3, 2, 1])
        #expect(nodes[2].next == nil)
    }

    @Test func new_node_is_linked_on_both_sides() {
        let nodes = makeList([1, 3])
        DoublyLinkList<Int>.insertBeforeGivenNode(node: nodes[1], value: 2)
        let inserted = nodes[1].previous
        #expect(inserted?.value == 2)
        #expect(inserted?.next === nodes[1])
        #expect(inserted?.previous === nodes[0])
        #expect(nodes[0].next === inserted)
    }

    @Test func given_node_is_not_copied_or_moved() {
        let nodes = makeList([1, 2, 3])
        DoublyLinkList<Int>.insertBeforeGivenNode(node: nodes[1], value: 9)
        #expect(nodes[1].value == 2)
        #expect(nodes[1].next === nodes[2])
        #expect(nodes[2].previous === nodes[1])
    }

    @Test func repeated_inserts_before_same_node() {
        let nodes = makeList([3])
        for v in [2, 1] {
            DoublyLinkList<Int>.insertBeforeGivenNode(node: nodes[0], value: v)
        }
        let h = head(from: nodes[0])
        #expect(forward(h) == [2, 1, 3])
        #expect(backward(h) == [3, 1, 2])
    }

    @Test func duplicate_values_are_allowed() {
        let nodes = makeList([1, 1])
        DoublyLinkList<Int>.insertBeforeGivenNode(node: nodes[1], value: 1)
        let h = head(from: nodes[0])
        #expect(forward(h) == [1, 1, 1])
        #expect(backward(h) == [1, 1, 1])
    }

    @Test func works_with_strings() {
        let nodes = makeList(["a", "c"])
        DoublyLinkList<String>.insertBeforeGivenNode(node: nodes[1], value: "b")
        #expect(forward(head(from: nodes[0])) == ["a", "b", "c"])
    }
}

import Testing
@testable import AriasTools

struct DoublyLinkedListInsertAfterGivenNodeTests {

    private func makeList<T>(_ values: [T]) -> [DoubleNode<T>] {
        var nodes: [DoubleNode<T>] = []
        for v in values {
            let node = DoubleNode(value: v)
            if let last = nodes.last {
                last.next = node
                node.previous = last
            }
            nodes.append(node)
        }
        return nodes
    }

    private func forward<T>(_ first: DoubleNode<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    private func backward<T>(_ first: DoubleNode<T>?) -> [T] {
        var tail = first
        while let next = tail?.next { tail = next }
        var result: [T] = []
        var current = tail
        while let node = current {
            result.append(node.value)
            current = node.previous
        }
        return result
    }

    @Test func nil_node_is_a_no_op() {
        DoublyLinkList<Int>.insertAfterGivenNode(node: nil, value: 1)
    }

    @Test func insert_after_single_node() {
        let nodes = makeList([1])
        DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[0], value: 2)
        #expect(forward(nodes[0]) == [1, 2])
        #expect(backward(nodes[0]) == [2, 1])
    }

    @Test func insert_after_head_of_multi_node_list() {
        let nodes = makeList([1, 3, 4])
        DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[0], value: 2)
        #expect(forward(nodes[0]) == [1, 2, 3, 4])
        #expect(backward(nodes[0]) == [4, 3, 2, 1])
    }

    @Test func insert_after_middle_node() {
        let nodes = makeList([1, 2, 4])
        DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[1], value: 3)
        #expect(forward(nodes[0]) == [1, 2, 3, 4])
        #expect(backward(nodes[0]) == [4, 3, 2, 1])
    }

    @Test func insert_after_tail_node() {
        let nodes = makeList([1, 2, 3])
        DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[2], value: 4)
        #expect(forward(nodes[0]) == [1, 2, 3, 4])
        #expect(backward(nodes[0]) == [4, 3, 2, 1])
        #expect(nodes[2].next?.next == nil)
    }

    @Test func new_node_is_linked_on_both_sides() {
        let nodes = makeList([1, 3])
        DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[0], value: 2)
        let inserted = nodes[0].next
        #expect(inserted?.value == 2)
        #expect(inserted?.previous === nodes[0])
        #expect(inserted?.next === nodes[1])
        #expect(nodes[1].previous === inserted)
    }

    @Test func given_node_is_not_copied_or_moved() {
        let nodes = makeList([1, 2, 3])
        DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[1], value: 9)
        #expect(nodes[1].value == 2)
        #expect(nodes[1].previous === nodes[0])
        #expect(nodes[0].next === nodes[1])
    }

    @Test func head_is_unchanged() {
        let nodes = makeList([1, 2])
        DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[0], value: 9)
        #expect(nodes[0].previous == nil)
    }

    @Test func repeated_inserts_after_same_node() {
        let nodes = makeList([1])
        for v in [3, 2] {
            DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[0], value: v)
        }
        #expect(forward(nodes[0]) == [1, 2, 3])
        #expect(backward(nodes[0]) == [3, 2, 1])
    }

    @Test func duplicate_values_are_allowed() {
        let nodes = makeList([1, 1])
        DoublyLinkList<Int>.insertAfterGivenNode(node: nodes[0], value: 1)
        #expect(forward(nodes[0]) == [1, 1, 1])
        #expect(backward(nodes[0]) == [1, 1, 1])
    }

    @Test func works_with_strings() {
        let nodes = makeList(["a", "c"])
        DoublyLinkList<String>.insertAfterGivenNode(node: nodes[0], value: "b")
        #expect(forward(nodes[0]) == ["a", "b", "c"])
    }
}


import Testing
@testable import AriasTools

struct DoublyLinkedListRemoveNodeTests {

    private func makeList<T>(_ values: [T]) -> [DoubleNode<T>] {
        var nodes: [DoubleNode<T>] = []
        for v in values {
            let node = DoubleNode(value: v)
            if let last = nodes.last {
                last.next = node
                node.previous = last
            }
            nodes.append(node)
        }
        return nodes
    }

    private func forward<T>(_ first: DoubleNode<T>?) -> [T] {
        var result: [T] = []
        var current = first
        while let node = current {
            result.append(node.value)
            current = node.next
        }
        return result
    }

    private func backward<T>(_ first: DoubleNode<T>?) -> [T] {
        var tail = first
        while let next = tail?.next { tail = next }
        var result: [T] = []
        var current = tail
        while let node = current {
            result.append(node.value)
            current = node.previous
        }
        return result
    }

    @Test func nil_node_is_a_no_op() {
        DoublyLinkList<Int>.removeNode(node: nil)
    }

    @Test func remove_only_node() {
        let nodes = makeList([1])
        DoublyLinkList<Int>.removeNode(node: nodes[0])
        #expect(nodes[0].next == nil)
        #expect(nodes[0].previous == nil)
    }

    @Test func remove_head_of_multi_node_list() {
        let nodes = makeList([1, 2, 3])
        DoublyLinkList<Int>.removeNode(node: nodes[0])
        #expect(forward(nodes[1]) == [2, 3])
        #expect(backward(nodes[1]) == [3, 2])
        #expect(nodes[1].previous == nil)
    }

    @Test func remove_middle_node() {
        let nodes = makeList([1, 2, 3, 4])
        DoublyLinkList<Int>.removeNode(node: nodes[1])
        #expect(forward(nodes[0]) == [1, 3, 4])
        #expect(backward(nodes[0]) == [4, 3, 1])
    }

    @Test func remove_tail_node() {
        let nodes = makeList([1, 2, 3])
        DoublyLinkList<Int>.removeNode(node: nodes[2])
        #expect(forward(nodes[0]) == [1, 2])
        #expect(backward(nodes[0]) == [2, 1])
        #expect(nodes[1].next == nil)
    }

    @Test func neighbors_are_linked_to_each_other() {
        let nodes = makeList([1, 2, 3])
        DoublyLinkList<Int>.removeNode(node: nodes[1])
        #expect(nodes[0].next === nodes[2])
        #expect(nodes[2].previous === nodes[0])
    }

    @Test func removed_node_is_fully_unlinked() {
        let nodes = makeList([1, 2, 3])
        DoublyLinkList<Int>.removeNode(node: nodes[1])
        #expect(nodes[1].next == nil)
        #expect(nodes[1].previous == nil)
    }

    @Test func remaining_nodes_are_not_copied() {
        let nodes = makeList([1, 2, 3])
        DoublyLinkList<Int>.removeNode(node: nodes[1])
        #expect(nodes[0].value == 1)
        #expect(nodes[2].value == 3)
        #expect(nodes[0].previous == nil)
        #expect(nodes[2].next == nil)
    }

    @Test func repeated_removals_drain_the_list() {
        let nodes = makeList([1, 2, 3, 4, 5])
        for node in nodes.reversed().dropLast() {
            DoublyLinkList<Int>.removeNode(node: node)
        }
        #expect(forward(nodes[0]) == [1])
        #expect(nodes[0].next == nil)
        #expect(nodes[0].previous == nil)
    }

    @Test func duplicate_values_remove_only_the_given_node() {
        let nodes = makeList([1, 1, 1])
        DoublyLinkList<Int>.removeNode(node: nodes[1])
        #expect(forward(nodes[0]) == [1, 1])
        #expect(nodes[0].next === nodes[2])
    }

    @Test func works_with_strings() {
        let nodes = makeList(["a", "b", "c"])
        DoublyLinkList<String>.removeNode(node: nodes[1])
        #expect(forward(nodes[0]) == ["a", "c"])
    }
}


import XCTest
// @testable import YourModule

final class StequeTests: XCTestCase {

    var steque: Steque<Int>!

    override func setUp() {
        super.setUp()
        steque = Steque<Int>()
    }

    override func tearDown() {
        steque = nil
        super.tearDown()
    }

    // MARK: - Empty state

    func testNewStequeIsEmpty() {
        XCTAssertTrue(steque.isEmpty())
        XCTAssertEqual(steque.size(), 0)
    }

    func testPopOnEmptyReturnsNil() {
        XCTAssertNil(steque.pop())
        XCTAssertTrue(steque.isEmpty())
        XCTAssertEqual(steque.size(), 0)
    }

    // MARK: - Push / pop

    func testPushSingleItem() {
        steque.push(item: 1)
        XCTAssertFalse(steque.isEmpty())
        XCTAssertEqual(steque.size(), 1)
    }

    func testPushThenPopSingleItem() {
        steque.push(item: 1)
        XCTAssertEqual(steque.pop(), 1)
        XCTAssertTrue(steque.isEmpty())
        XCTAssertEqual(steque.size(), 0)
    }

    func testPopIsLIFO() {
        steque.push(item: 1)
        steque.push(item: 2)
        steque.push(item: 3)
        XCTAssertEqual(steque.pop(), 3)
        XCTAssertEqual(steque.pop(), 2)
        XCTAssertEqual(steque.pop(), 1)
        XCTAssertNil(steque.pop())
    }

    func testSizeAfterPushesAndPops() {
        steque.push(item: 1)
        steque.push(item: 2)
        steque.push(item: 3)
        XCTAssertEqual(steque.size(), 3)
        _ = steque.pop()
        XCTAssertEqual(steque.size(), 2)
        _ = steque.pop()
        _ = steque.pop()
        XCTAssertEqual(steque.size(), 0)
    }

    func testSizeDoesNotGoNegativeOnExtraPops() {
        steque.push(item: 1)
        _ = steque.pop()
        _ = steque.pop()
        _ = steque.pop()
        XCTAssertEqual(steque.size(), 0)
    }

    // MARK: - Enqueue

    func testEnqueueSingleItem() {
        steque.enqueue(item: 1)
        XCTAssertFalse(steque.isEmpty())
        XCTAssertEqual(steque.size(), 1)
    }

    func testEnqueueThenPopSingleItem() {
        steque.enqueue(item: 1)
        XCTAssertEqual(steque.pop(), 1)
        XCTAssertTrue(steque.isEmpty())
        XCTAssertEqual(steque.size(), 0)
    }

    func testEnqueuedItemsComeOutOfTheBottom() {
        steque.enqueue(item: 1)
        steque.enqueue(item: 2)
        steque.enqueue(item: 3)
        XCTAssertEqual(steque.pop(), 1)
        XCTAssertEqual(steque.pop(), 2)
        XCTAssertEqual(steque.pop(), 3)
        XCTAssertNil(steque.pop())
    }

    func testEnqueueSizeTracking() {
        steque.enqueue(item: 1)
        steque.enqueue(item: 2)
        XCTAssertEqual(steque.size(), 2)
        _ = steque.pop()
        XCTAssertEqual(steque.size(), 1)
    }

    // MARK: - Mixed operations

    func testEnqueueGoesBelowPushedItems() {
        steque.push(item: 1)
        steque.enqueue(item: 2)
        steque.push(item: 3)
        // bottom -> top: 2, 1, 3
        XCTAssertEqual(steque.pop(), 3)
        XCTAssertEqual(steque.pop(), 1)
        XCTAssertEqual(steque.pop(), 2)
        XCTAssertNil(steque.pop())
    }

    func testPushAfterEnqueueOnEmpty() {
        steque.enqueue(item: 1)
        steque.push(item: 2)
        XCTAssertEqual(steque.size(), 2)
        XCTAssertEqual(steque.pop(), 2)
        XCTAssertEqual(steque.pop(), 1)
        XCTAssertTrue(steque.isEmpty())
    }

    func testEnqueueAfterPopToEmpty() {
        steque.push(item: 1)
        _ = steque.pop()
        steque.enqueue(item: 2)
        steque.push(item: 3)
        XCTAssertEqual(steque.pop(), 3)
        XCTAssertEqual(steque.pop(), 2)
        XCTAssertTrue(steque.isEmpty())
    }

    func testReuseAfterEmptying() {
        steque.push(item: 1)
        steque.push(item: 2)
        _ = steque.pop()
        _ = steque.pop()
        XCTAssertTrue(steque.isEmpty())

        steque.push(item: 10)
        steque.enqueue(item: 20)
        XCTAssertEqual(steque.size(), 2)
        XCTAssertEqual(steque.pop(), 10)
        XCTAssertEqual(steque.pop(), 20)
        XCTAssertTrue(steque.isEmpty())
    }

    func testInterleavedOperations() {
        steque.push(item: 1)      // [1]
        steque.push(item: 2)      // [1, 2]
        XCTAssertEqual(steque.pop(), 2)   // [1]
        steque.enqueue(item: 3)   // [3, 1]
        steque.push(item: 4)      // [3, 1, 4]
        XCTAssertEqual(steque.size(), 3)
        XCTAssertEqual(steque.pop(), 4)
        XCTAssertEqual(steque.pop(), 1)
        XCTAssertEqual(steque.pop(), 3)
        XCTAssertNil(steque.pop())
        XCTAssertEqual(steque.size(), 0)
    }

    // MARK: - Non-trivial item type

    func testWorksWithStrings() {
        let s = Steque<String>()
        s.push(item: "b")
        s.enqueue(item: "a")
        s.push(item: "c")
        XCTAssertEqual(s.pop(), "c")
        XCTAssertEqual(s.pop(), "b")
        XCTAssertEqual(s.pop(), "a")
    }
}
