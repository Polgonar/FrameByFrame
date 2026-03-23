import SwiftUI

class ViewModel:ObservableObject{
    
    @Published  var player:Player?
    
    private var displayLink: CADisplayLink?
    private let PLAYER_WIDTH:CGFloat = 100
    private let PLAYER_HEIGHT:CGFloat = 50
    
    private func startGameLoop() {
        displayLink = CADisplayLink(target: self, selector: #selector(gameLoop))
        displayLink?.add(to: .current, forMode: .common)
    }
    
    @objc private func gameLoop(displayLink: CADisplayLink) {
    }
    
    
    func startGame(gameArea : CGSize){
        let center = CGPoint(x: gameArea.width/2, y: gameArea.height-PLAYER_HEIGHT)
        self.player = Player(center: center, width: PLAYER_WIDTH, height: PLAYER_HEIGHT)
    }
    
    func updatePlayerPosition(_ point:CGPoint){
        objectWillChange.send()
        self.player?.moveToPoint(point)
    }
    
}
