
import SwiftUI
class Aboba:ObservableObject{
    @Published var num = 0
    @Published var num2 = 2
    func add2(){
        num += num2
    }
}
struct ContentView: View {
    @State private var countries = ["Austria", "Belgium","Bulgaria","China","Czech republic","Europe","France","Germany","Israel","Japan", "North korea", "Russia", "Switzerland", "Turkey", "Ukraine", "United kingdom", "United States of America", "Finland", "Slovakia", "Norway", "Georgia", "Belarus", "Greece", "Italy", "Poland", "Spain", "Egypt", "Iran", "Portugal", "Sweden", "Kazakhstan", "India", "Pakistan", "Mexico", "Argentina", "Afganistan", "Canada", "Serbia"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...3)
    @State private var score = 0
    var body: some View {
        ZStack{
            LinearGradient(gradient: Gradient(colors: [.red, .blue]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack{
                Button(action: {
                    restart()
                }, label: {
                    Text("Restart")
                        .font(.system(size: 20))
                        .foregroundColor(Color.white)
                })
                Text("Choose flag")
                    .foregroundColor(Color.white)
                    .font(.system(size: 25))
                    .padding()
                Text(countries[correctAnswer])
                    .foregroundColor(Color.white)
                    .font(.system(size: 25))
                    .fontWeight(Font.Weight.heavy)
                    .fontDesign(Font.Design.monospaced)
                VStack{
                    ForEach(0..<4){i in
                        Button(action: {
                            if(i == correctAnswer){
                                score += 1
                            }
                            else{
                                if (score >= 1){
                                    score -= 1
                                }
                                
                            }
                            play()
                        }, label: {
                            Image(countries[i])
                                
                                .scaledToFit()
                                .frame(width: 210, height: 120)
                                
                                
                        })
                        .clipShape(.buttonBorder)
                    }
                }
                Text("Score: \(score)")
                    .font(.system(size: 25))
                    .foregroundColor(.white)
                
            }
            
        }
    }
    func play(){
        correctAnswer = Int.random(in: 0...3)
        countries.shuffle()
    }
    func restart(){
        correctAnswer = Int.random(in: 0...3)
        countries.shuffle()
        score = 0
    }
    
    
}
#Preview {
    ContentView()
}
