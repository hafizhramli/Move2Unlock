//
//  dataView2.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 15/04/26.
//
import SwiftUI

struct DataViewSleep: View {
    var body: some View {
            ZStack(){
                HStack{
                    ZStack{
                        Rectangle()
                            .frame(width: 210, height: 155)
                            .opacity(0)
                            .clipShape(UnevenRoundedRectangle(
                                topLeadingRadius: 20,
                                bottomLeadingRadius: 20,
                                bottomTrailingRadius: 0,
                                topTrailingRadius: 0
                            ))
                        VStack(spacing : 2){
                            Text("8")
                                .font(.largeTitle)
                                .bold()
                                .foregroundStyle(Color.white)
                            Text("Hours")
                                .font(.caption2)
                                .bold()
                                .foregroundStyle(Color.white)
                            Spacer()
                                .frame(height: 12)
                            Text("Sleep")
                                .font(.headline)
                                .bold()
                                .foregroundStyle(Color.white)
                        }
                        .padding(16)
                    }
                    Image("Sleep")
                        .resizable()
                        .frame(width: 155, height: 155)
                        .clipShape(UnevenRoundedRectangle(
                            topLeadingRadius: 0,
                            bottomLeadingRadius: 0,
                            bottomTrailingRadius: 20,
                            topTrailingRadius: 20
                            ))
                        .blur(radius: 1)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .frame(width: 365, height: 155)
            .background(Color(red: 68/255, green: 40/255, blue: 16/255))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
    }
}

#Preview {
    DataViewSleep()
}
