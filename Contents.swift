print("---------------[ Part 1 ]---------------")
var closur : () -> Void = {}
@MainActor func showNumber(_ number : Int, closure : @escaping () -> Void){
    for count in 0...number {
        print("number is :\(count)")
    }
    closur = closure
}
func printMessage(){
    print("Thsis is closure working")
}
showNumber(10){
    printMessage()
}
closur()

print("---------------[ done part 1 ]---------------\n")

print("---------------[ Part 2 ]---------------")

func printMessage(_ message : String, trailingClosure : () -> Void){
    print("\(message)")
    trailingClosure()
}

printMessage("Hello this is IOS") {
    print("Trailing closure executed")
}

