import Testing
@testable import CueCore

// Domain tests run on the Mac, no simulator needed:
//   swift test --package-path Packages/CueCore
//
// Swift Testing in one line each, compared with Jest:
//   @Test func name()           ~ test("name", () => { ... })
//   #expect(a == b)             ~ expect(a).toBe(b)
//   try #require(optional)      ~ expect + stop the test if it fails
//   @Test(arguments: [...])     ~ test.each([...])
//
// TODO(eu): session 4. Write the first test here with @Test and #expect.
