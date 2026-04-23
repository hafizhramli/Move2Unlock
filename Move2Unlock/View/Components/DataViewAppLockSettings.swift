//
//  dataView2.swift
//  Move2Unlock
//
//  Created by Hafizh Ramli on 15/04/26.
//
import SwiftUI

struct DataViewAppLockSettings: View {
    var body: some View {
            ZStack(){
                VStack{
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
                                .foregroundColor(.primary)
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
                                .foregroundColor(.primary)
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
                                .foregroundColor(.primary)
                        }
                        .padding(5)
                        
                        // Menambahkan komponen AddApp di samping aplikasi lainnya
                        VStack(alignment: .center) {
                            AddApp()
                            
                            Text("Add App")
                                .font(.caption2)
                                .foregroundColor(.primary)
                        }
                        .padding(5)
                    }
                    Text("Lock App")
                        .font(.headline)
                        .bold()
                        .foregroundColor(.black)
                        .padding(.top, 10)
                }
                
            }
            .frame(width: 365, height: 155)
            .background(.ultraThinMaterial)
            .cornerRadius(20)
            .shadow(color: Color.black.opacity(0.04), radius: 10, x: 0, y: 4)
            .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 10)
    }
}

#Preview {
    DataViewAppLockSettings()
}
