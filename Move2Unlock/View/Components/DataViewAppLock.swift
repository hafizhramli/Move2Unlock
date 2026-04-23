//
//  dataView2.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 15/04/26.
//
import SwiftUI

struct DataViewAppLock: View {
    var body: some View {
            ZStack(){
                VStack(spacing : 2){
                    HStack{
                        VStack(alignment: .center){
                            ZStack{
                                GlassCardView()
                                ZStack{
                                    Image("instagram")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .foregroundColor(.white)
                                }
                                
                            }
                            Text("Instagram")
                                .font(.caption2)
                                .foregroundColor(.white)
                        }
                        .padding(5)
                        
                        VStack(alignment: .center){
                            ZStack{
                                GlassCardView()
                                ZStack{
                                    Image("tiktok")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .foregroundColor(.white)
                                }
                                
                            }
                            Text("TikTok")
                                .font(.caption2)
                                .foregroundColor(.white)
                        }
                        .padding(5)
                        
                        VStack(alignment: .center){
                            ZStack{
                                GlassCardView()
                                ZStack{
                                    Image("x")
                                        .resizable()
                                        .frame(width: 30, height: 30)
                                        .foregroundColor(.white)
                                }
                                
                            }
                            Text("X")
                                .font(.caption2)
                                .foregroundColor(.white)
                        }
                        .padding(5)
                    }
                    Spacer()
                        .frame(height: 12)
                    Text("Lock App")
                        .font(.headline)
                        .bold()
                        .foregroundStyle(Color.white)
                        .foregroundColor(.black)
                        .padding(.top, 10)
                }
                
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .frame(width: 365, height: 155)
            .background(Color(red: 115/255, green: 127/255, blue: 139/255))
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
    }
}

#Preview {
    DataViewAppLock()
}
