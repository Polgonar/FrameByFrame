import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel:ViewModel
    var body: some View {
        GeometryReader { geometry in
            ZStack{
                LinearGradient(
                    gradient: Gradient(colors: [Color.black, Color.blue.opacity(0.3)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                //player
                if let player = viewModel.player{
                    Rectangle()
                    .fill(Color.black)
                    .frame(width: player.width, height: player.height)
                    .position(player.center)
                    .gesture(DragGesture().onChanged(){value in viewModel.updatePlayerPosition(value.location)})
                }
                
                // Obstacles
                ForEach(viewModel.obstacles) { obstacle in
                    Circle()
                        .fill(Color.blue)
                        .frame(width: obstacle.width, height: obstacle.height)
                        .position(obstacle.center)
                }
            }
            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity)
            .edgesIgnoringSafeArea(.all)
            .onAppear(){
                viewModel.startGame(gameArea: geometry.size)
            }
            .alert(isPresented: $viewModel.isGameOver){
                Alert(title: Text("Game Over"), message: Text("Do you want to play again?"), dismissButton: .default(Text("OK")){
                    viewModel.startGame(gameArea: geometry.size)
                })
            }
        }
        
            
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
