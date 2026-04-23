//
//  dataView2.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 15/04/26.
//
import SwiftUI

struct DataViewApp: View {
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
                    ZStack{
                        Rectangle()
                            .frame(width: 155, height: 155)
                            .opacity(0)
                            .clipShape(UnevenRoundedRectangle(
                                topLeadingRadius: 20,
                                bottomLeadingRadius: 20,
                                bottomTrailingRadius: 0,
                                topTrailingRadius: 0
                            ))
                        VStack(spacing : 5){
                            Text("27")
                                .font(.system(size: 41))
                                .bold()
                            Text("Minutess")
                                .font(.system(size: 16))
                                .bold()
                            Text("Time Screen")
                                .font(.system(size: 18))
                                .bold()
                        }
                        .padding(16)
                    }
                    
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .frame(width: 315, height: 155)
            .background(Color.gray)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
    }
}

#Preview {
    DataViewApp()
}
