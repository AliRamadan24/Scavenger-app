//
//  thirdView.swift
//  MeetXcode
//
//  Created by ali ramadan on 3/27/26.
//

import SwiftUI

struct thirdView: View {
    @State private var rating=0
    
    
    var body: some View {
        

        NavigationStack{
            ZStack{ Color(.background)
                VStack(alignment: .leading, spacing:20)
                {
                    Text("Scavenger!")
                        .font(.largeTitle).fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding(.top, 1)
                        .foregroundStyle(.title)
                    
                    Text("Appendix:")
                        .font(.title)
                        .fontWeight(.bold)
                    
                        Menu("Open Appendix")
                        {
                            Menu("Cardio")
                            {
                                Text("Run a mile")
                                Text("Jumping Rope")
                                Text("Jumping Jacks")
                                Text("High Knees")
                            }
                            Menu("Full Body")
                            {
                                Text("Pushups")
                                Text("Plank")
                                Text("Pike-Ups")
                                Text("Pull-Ups")
                            }
                            Menu("Dance")
                            {
                                Text("Brazilian Jive")
                                Text("Cha-Cha-Cha")
                                Text("Hip-Hop")
                                Text("Tap")
                            }
                            Menu("Lower Body")
                            {
                                Text("Hack Squats")
                                Text("Walking Lunges")
                                Text("Regular Squats")
                                Text("Bulgarian Squats")
                            }
                            Menu("Upper Body")
                            {
                                Text("Bicep Curl")
                                Text("Bench Press")
                                Text("Dips")
                                Text("Lateral Arm Raises")
                            }
                        } .font(.title).fontWeight(.bold).foregroundColor(.textBackground).frame(maxWidth: .infinity)


                    Text("Rewards:")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    ScrollView(.horizontal)
                    {
                        HStack{
                            VStack{
                                ZStack
                                {
                                    UnevenRoundedRectangle(
                                        topLeadingRadius: 12.0,
                                        bottomLeadingRadius:0.0,
                                        bottomTrailingRadius:0.0,
                                        topTrailingRadius:12.0)
                                    .fill(.rewards).stroke(Color.title, lineWidth:4).opacity(0.6)
                                    .frame(width:350, height: 50)
                                    Text("Complete 3 workout sessions")
                                }
                                .padding(-1)

                                ZStack
                                {
                                    UnevenRoundedRectangle(
                                        topLeadingRadius: 0.0,
                                        bottomLeadingRadius:12.0,
                                        bottomTrailingRadius:12.0,
                                        topTrailingRadius:0.0)
                                    .fill(.textbox).stroke(Color.title, lineWidth:4)
                                    .frame(width:350, height: 80)
                                    Text("Go get a smoothie!")
                                }
                                
                            }
                            
                            VStack
                            {
                                ZStack
                                {
                                    UnevenRoundedRectangle(
                                        topLeadingRadius: 12.0,
                                        bottomLeadingRadius:0.0,
                                        bottomTrailingRadius:0.0,
                                        topTrailingRadius:12.0)
                                    .fill(.rewards).stroke(Color.title, lineWidth:4).opacity(0.6)
                                    .frame(width:350, height: 50)
                                    Text("Complete 5 workout sessions")
                                }
                                .padding(-1)

                                ZStack
                                {
                                    UnevenRoundedRectangle(
                                        topLeadingRadius: 0.0,
                                        bottomLeadingRadius:12.0,
                                        bottomTrailingRadius:12.0,
                                        topTrailingRadius:0.0)
                                    .fill(.textbox).stroke(Color .title, lineWidth:4)
                                    .frame(width:350, height: 80)
                                    Text("Go get a rice bowl!")
                                }
                            }
                        }
                    }
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    
                    Text("Feedback")
                        .font(.title3)
                        .foregroundColor(.textBackground)
                        .frame(maxWidth: .infinity)
                        .multilineTextAlignment(.center)
                    
                    Text("My last workout:")
                        .font(.title3)
                        .foregroundColor(.finaltext)
                        RatingView()
                        
                        
                    
                        
                    Text("My experience of this app:")
                        .font(.title3)
                        .foregroundColor(.finaltext)
                    RatingView()
                    
                    
                    NavigationLink{
                        ContentView()
                    }label: {
                            Text("New Session")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: 200, minHeight:50)
                                .background(Color("generate").opacity(0.4))
                                .cornerRadius(25)
                            
                                .frame(maxWidth: .infinity)
                                .padding(.top, 20)
                        
                    }
                    
                    
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                .background(Color(.background))
                
            }
                    
        }
                
    }
            
}
        

#Preview {
    thirdView()
}
