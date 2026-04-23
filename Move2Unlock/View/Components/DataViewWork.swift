//
//  dataView2.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 15/04/26.
//
import SwiftUI

struct DataViewWork: View {
    var body: some View {
            ZStack(){
                HStack{
                    Image("Work")
                        .resizable()
                        .frame(width: 155, height: 155)
                        .clipShape(UnevenRoundedRectangle(
                            topLeadingRadius: 20,
                            bottomLeadingRadius: 20,
                            bottomTrailingRadius: 0,
                            topTrailingRadius: 0
                            ))
                        .blur(radius: 1)
                        .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 10)
                    ZStack{
                        Rectangle()
                            .fill(.ultraThinMaterial)
                            .frame(width: 215, height: 155)
                            .overlay(
                                    RoundedRectangle(cornerRadius: 20)
                                        .stroke(Color.white.opacity(0.2), lineWidth: 1) // Garis tepi tipis agar terlihat seperti kaca
                                )
                            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 10)
                            .opacity(0)
                            .clipShape(UnevenRoundedRectangle(
                                topLeadingRadius: 20,
                                bottomLeadingRadius: 20,
                                bottomTrailingRadius: 0,
                                topTrailingRadius: 0
                                
                            ))
                        VStack(spacing : 5){
                            Text("27")
                                .font(.largeTitle)
                                .bold()
                                .foregroundStyle(Color.white)
                            Text("Minutes")
                                .font(.caption2)
                                .foregroundStyle(Color.white)
                            Spacer()
                                .frame(height: 12)
                            Text("Time Work")
                                .font(.headline)
                                .bold()
                                .foregroundStyle(Color.white)
                        }
                        .padding(16)
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .frame(width: 365, height: 155)
            .background(Color(red: 129/255, green: 142/255, blue: 155/255))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
    }
}

#Preview {
    DataViewWork()
}
