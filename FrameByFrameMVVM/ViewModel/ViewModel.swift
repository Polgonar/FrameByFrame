import SwiftUI

class ViewModel:ObservableObject{
    
    @Published  private(set) var player:Player?
    @Published private(set) var obstacles: [Obstacle] = []
    
    
    private var displayLink: CADisplayLink?
    private var accumulatedTime: TimeInterval = 0
    
    
    private let PLAYER_WIDTH:CGFloat = 100
    private let PLAYER_HEIGHT:CGFloat = 50
    private let OBSTACLE_WIDTH:CGFloat=50
    private let OBSTACLE_HEIGHT:CGFloat=50
    private let OBSTACLE_GENERATION_INTERVAL: TimeInterval = 5.0 // 5s entre cada obstaculo
    
    
    
    private func startGameLoop() {
        displayLink = CADisplayLink(target: self, selector: #selector(gameLoop))
        displayLink?.add(to: .current, forMode: RunLoop.Mode.default)
    }
    
    @objc private func gameLoop() {
        
        // Actualizo tiempo acumulado
        accumulatedTime += displayLink?.duration ?? 0
        // Genero nuevo obstacle
        if accumulatedTime >= OBSTACLE_GENERATION_INTERVAL {
            generateObstacle()
            accumulatedTime = 0 // Reinicio contador
        }
        
        moveObstacles()
    }
    
    
    func startGame(gameArea : CGSize){
        let center = CGPoint(x: gameArea.width/2, y: gameArea.height-PLAYER_HEIGHT)
        self.player = Player(center: center, width: PLAYER_WIDTH, height: PLAYER_HEIGHT)
        startGameLoop()
    }
    
    func updatePlayerPosition(_ point:CGPoint){
        objectWillChange.send()
        self.player?.moveToPoint(point)
    }
    
    private func generateObstacle(){
        objectWillChange.send()
        let randomX = CGFloat.random(in: OBSTACLE_WIDTH/2..<(UIScreen.main.bounds.width - (OBSTACLE_WIDTH/2)))
        let obstacle = Obstacle(center: CGPoint(x: randomX, y: 0), width: OBSTACLE_WIDTH, height: OBSTACLE_HEIGHT)
        obstacles.append(obstacle)
    }
    
    private func moveObstacles() {
        objectWillChange.send()
        obstacles.forEach { obstacle in
            obstacle.move()
        }
    }
    
    private func pauseGame(){
        self.displayLink?.remove(from: .current, forMode: RunLoop.Mode.default)
    }
    
}
