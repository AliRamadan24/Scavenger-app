//
//  secondView.swift
//  MeetXcode
//
//  Created by ali ramadan on 3/25/26.
//

import SwiftUI
import Combine

struct secondView: View {
    @State private var warmupTimeRemaining = 300
    @State private var warmupTimerActive = false
    
    @State private var workoutTimeRemaining = 300
    @State private var workoutTimerActive = false
    
    @State private var cooldownTimeRemaining = 300
    @State private var cooldownTimerActive = false
    
    var players: Int
    var workout: String
    var location: String
    
    var warmupText: String {
        switch workout{
        case "Cardio":
            switch location {
            case "YMCA":
                return "Resistance Bands"
            case "Home Gym":
                return "Resistance Bands"
            case "Nature":
                return "Stretching"
            case "Parking Lot":
                return "Stretching"
            default:
                return "Location"
            }
        case "Full Body":
            switch location {
            case "YMCA":
                return "Shadow Boxing"
            case "Home Gym":
                return "Shadow Boxing"
            case "Nature":
                return "Shadow Boxing"
            case "Parking Lot":
                return "Shadow Boxing"
            default:
                return "Location"
            }
        case "Dance":
            switch location {
            case "YMCA":
                return "Stanky Legs"
            case "Home Gym":
                return "Stanky Legs"
            case "Nature":
                return "Parkour"
            case "Parking Lot":
                return "Parkour"
            default:
                return "Location"
            }
        case "Lower Body":
            switch location {
            case "YMCA":
                return "Leg Circles"
            case "Home Gym":
                return "Leg Circles"
            case "Nature":
                return "Hamstring Stretch"
            case "Parking Lot":
                return "Quad Stretch"
            default:
                return "Location"
            }
        
        case "Upper Body":
            switch location {
            case "YMCA":
                return "Arm Circles"
            case "Home Gym":
                return "Weighted Stretch"
            case "Nature":
                return "Isometrics"
            case "Parking Lot":
                return "Isometrics"
            default:
                return "Location"
            }
        default:
            return "Warm up"
        }
    }
    
    
    var workoutText: String {
        switch workout{
        case "Cardio":
            switch location {
            case "YMCA":
                return "Jumping Jacks"
            case "Home Gym":
                return "Jumping Rope"
            case "Nature":
                return "Run a mile"
            case "Parking Lot":
                return "High Knees"
            default:
                return "Location"
            }
        case "Full Body":
            switch location {
            case "YMCA":
                return "Pike Ups"
            case "Home Gym":
                return "Pull-ups"
            case "Nature":
                return "Planks"
            case "Parking Lot":
                return "Burpees"
            default:
                return "Location"
            }
        case "Dance":
            switch location {
            case "YMCA":
                return "Hip-Hop"
            case "Home Gym":
                return "Tap"
            case "Nature":
                return "Cha-Cha"
            case "Parking Lot":
                return "Brazilian jive"
            default:
                return "Location"
            }
        case "Lower Body":
            switch location {
            case "YMCA":
                return "Hack Squats"
            case "Home Gym":
                return "Bulgarian Squats"
            case "Nature":
                return "Regular Squats"
            case "Parking Lot":
                return "Walking Lunges"
            default:
                return "Location"
            }
        
        case "Upper Body":
            switch location {
            case "YMCA":
                return "Bicep Curls"
            case "Home Gym":
                return "Bench Press"
            case "Nature":
                return "Dips"
            case "Parking Lot":
                return "Lateral Arm Raises"
            default:
                return "Location"
            }
        default:
            return "Warm up"
        }
    }
    
    
    
    var cooldownText: String {
        switch workout{
        case "Cardio":
            switch location {
            case "YMCA":
                return "Sit Down"
            case "Home Gym":
                return "Sit Down"
            case "Nature":
                return "Walk+Breathe"
            case "Parking Lot":
                return "Walk+Breathe"
            default:
                return "Location"
            }
        case "Full Body":
            switch location {
            case "YMCA":
                return "Full Stretch"
            case "Home Gym":
                return "Static Stretches"
            case "Nature":
                return "Lay on the Grass"
            case "Parking Lot":
                return "Sit+Breathe"
            default:
                return "Location"
            }
        case "Dance":
            switch location {
            case "YMCA":
                return "Easy Cycling"
            case "Home Gym":
                return "Child Pose"
            case "Nature":
                return "Side Stretch"
            case "Parking Lot":
                return "Flow in the air"
            default:
                return "Location"
            }
        case "Lower Body":
            switch location {
            case "YMCA":
                return "Foam Roller"
            case "Home Gym":
                return "Foam Roller"
            case "Nature":
                return "Pigeon Pose"
            case "Parking Lot":
                return "Figure4 Stretch"
            default:
                return "Location"
            }
        
        case "Upper Body":
            switch location {
            case "YMCA":
                return "Light Stretching"
            case "Home Gym":
                return "Foam Roller"
            case "Nature":
                return "Sit on Grass"
            case "Parking Lot":
                return "Breathe+Relax"
            default:
                return "Location"
            }
        default:
            return "Warm up"
        }
    }
    
    var warmupJokesByWorkout: [String: [String]] =
    ["Cardio":["Run like you're \n chased by a duck"],
    "Full Body":["As if the floor is lava!"],
     "Dance":["Like you have ants in your pants!"],
     "Lower Body":["While doing the stanky leg!"],
     "Upper Body":["While doing Rick Ross grunts"]
    ]
    var workoutJokesByWorkout: [String: [String]] =
    ["Cardio":["Like you're being chased by a zombie!"],
    "Full Body":["While charging up \nlike a Super Saiyan!"],
     "Dance":["Cha-Cha \n between reps!"],
     "Lower Body":["& move as if you're sneaking through someone's house!"],
     "Upper Body":["But you're the incredicble hulk!"]
    ]
    var cooldownJokesByWorkout: [String: [String]] =
    ["Cardio":["But you are \n also a bird!"],
    "Full Body":["Like you're moving through a minefield!"],
     "Dance":["Dance like you have\n never before!"],
     "Lower Body":["But do it as if you just got a new set of legs!"],
     "Upper Body":["Like your life depends on it!"]
    ]
    
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    
    var body: some View {
        NavigationStack{
            VStack(alignment: .leading, spacing:5) {
                
                
                
                Text("Scavenger!")
                    .font(.largeTitle).fontWeight(.bold)
                    .frame(maxWidth: .infinity)
                    .padding(.top, 1)
                    .foregroundStyle(.title)
                Spacer()
                HStack {
                    Text("Warm-Up")
                        .font(.title)
                        .fontWeight(.bold)
                    Spacer()
                    Button(action:{warmupTimerActive.toggle()}){
                        Image(systemName: "timer")
                            .font(.title2)
                            .foregroundColor(.black)
                            .fontWeight(.bold)
                    }
                    Text("\(warmupTimeRemaining/60):\(String(format:"%02d", warmupTimeRemaining % 60))")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                        .onReceive(timer) { _ in
                            guard self.warmupTimerActive else { return }
                            
                            if self.warmupTimeRemaining > 0 {
                                self.warmupTimeRemaining -= 1
                            } else {
                                self.warmupTimerActive = false
                            }
                        }
                    
                }
                
                HStack{
                    ZStack{
                        UnevenRoundedRectangle(cornerRadii:.init(
                            topLeading: 20.0,
                            bottomLeading:20.0,
                            bottomTrailing:0.0,
                            topTrailing:0.0
                        ),style: .continuous)
                        .fill(.textbox)
                        .stroke(Color.title, lineWidth: 4)
                        .frame(width:180, height: 120)
                        
                        Text(warmupText)
                    }
                    ZStack
                    {
                        UnevenRoundedRectangle(cornerRadii:.init(
                            topLeading: 0.0,
                            bottomLeading:0.0,
                            bottomTrailing:20.0,
                            topTrailing:20.0
                        ),style: .continuous)
                        .fill(.textbox)
                        .stroke(Color.title, lineWidth: 4)
                        .frame(width:180, height: 120)
                        Text(warmupJokesByWorkout[workout]?.randomElement() ?? "")
                    }
                }
                
                .frame(maxWidth: .infinity, alignment: .center)
                HStack{
                    Button(action: {}){
                        Image(systemName: "shuffle")
                            .foregroundColor(.black)
                            .padding()
                            .clipShape(Circle())
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    
                    Button(action: {}){
                        Image(systemName: "shuffle")
                            .foregroundColor(.black)
                            .padding()
                            .clipShape(Circle())
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        
                    }
                }
                
                
                HStack {
                    Text("Work-Out")
                        .font(.title)
                        .fontWeight(.bold)
                    Spacer()
                    Button(action:{workoutTimerActive.toggle()}){
                        Image(systemName: "timer")
                            .font(.title2)
                            .foregroundColor(.black)
                            .fontWeight(.bold)
                    }
                    Text("\(workoutTimeRemaining/60):\(String(format:"%02d", workoutTimeRemaining % 60))")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                        .onReceive(timer) { _ in
                            guard self.workoutTimerActive else { return }
                            
                            if self.workoutTimeRemaining > 0 {
                                self.workoutTimeRemaining -= 1
                            } else {
                                self.workoutTimerActive = false
                            }
                        }
                    
                }
                HStack{
                    ZStack
                    {
                        UnevenRoundedRectangle(cornerRadii:.init(
                            topLeading: 20.0,
                            bottomLeading:20.0,
                            bottomTrailing:0.0,
                            topTrailing:0.0
                        ),style: .continuous)
                        .fill(.textbox)
                        .stroke(Color.title, lineWidth: 4)
                        .frame(width:180, height: 120)
                        Text(workoutText)
                    }
                    ZStack{
                        UnevenRoundedRectangle(cornerRadii:.init(
                            topLeading: 0.0,
                            bottomLeading:0.0,
                            bottomTrailing:20.0,
                            topTrailing:20.0
                        ),style: .continuous)
                        .fill(.textbox)
                        .stroke(Color.title, lineWidth: 4)
                        .frame(width:180, height: 120)
                        Text(workoutJokesByWorkout[workout]?.randomElement() ?? "")
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)
                HStack{
                    Button(action: {}){
                        Image(systemName: "shuffle")
                            .foregroundColor(.black)
                            .padding()
                            .clipShape(Circle())
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    
                    Button(action: {}){
                        Image(systemName: "shuffle")
                            .foregroundColor(.black)
                            .padding()
                            .clipShape(Circle())
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        
                    }
                }
                
                
                HStack {
                    Text("Cool-Down")
                        .font(.title)
                        .fontWeight(.bold)
                    Spacer()
                    Button(action:{cooldownTimerActive.toggle()}){
                        Image(systemName: "timer")
                            .font(.title2)
                            .foregroundColor(.black)
                            .fontWeight(.bold)
                    }
                    Text("\(cooldownTimeRemaining/60):\(String(format:"%02d", cooldownTimeRemaining % 60))")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                        .onReceive(timer) { _ in
                            guard self.cooldownTimerActive else { return }
                            
                            if self.cooldownTimeRemaining > 0 {
                                self.cooldownTimeRemaining -= 1
                            } else {
                                self.cooldownTimerActive = false
                            }
                        }
                    
                }
                HStack{
                    ZStack
                    {
                        UnevenRoundedRectangle(cornerRadii:.init(
                            topLeading: 20.0,
                            bottomLeading:20.0,
                            bottomTrailing:0.0,
                            topTrailing:0.0
                        ),style: .continuous)
                        .fill(.textbox)
                        .stroke(Color.title, lineWidth: 4)
                        .frame(width:180, height: 120)
                        Text(cooldownText)
                    }
                    
                    ZStack
                    {
                        UnevenRoundedRectangle(cornerRadii:.init(
                            topLeading: 0.0,
                            bottomLeading:0.0,
                            bottomTrailing:20.0,
                            topTrailing:20.0
                        ),style: .continuous)
                        .fill(.textbox)
                        .stroke(Color.title, lineWidth: 4)
                        .frame(width:180, height: 120)
                        Text(cooldownJokesByWorkout[workout]?.randomElement() ?? "")
                    }
                }
                .frame(maxWidth: .infinity, alignment: .center)
                HStack{
                    Button(action: {}){
                        Image(systemName: "shuffle")
                            .foregroundColor(.black)
                            .padding()
                            .clipShape(Circle())
                            .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                    
                    Button(action: {}){
                        Image(systemName: "shuffle")
                            .foregroundColor(.black)
                            .padding()
                            .clipShape(Circle())
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        
                    }
                }
                NavigationLink{
                    thirdView()
                }label: {
                    Text("Wrap-Up!")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: 200, minHeight:50)
                        .background(Color("generate").opacity(0.4))
                        .cornerRadius(25)
                    
                        .frame(maxWidth: .infinity)
                    
                }
            }
            .padding()
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(Color(.background))
        }
    }
}

#Preview {
    secondView(players: 1, workout: "Cardio", location: "YMCA")
}
