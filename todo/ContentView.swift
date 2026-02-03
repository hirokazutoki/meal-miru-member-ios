//
//  ContentView.swift
//  todo
//
//  Created by Hirokazu Toki on 2026/01/31.
//

import SwiftUI

struct ContentView: View {

    @State private var searchText: String = ""
    @Namespace private var animation

    @available(iOS 26.0, *)
    var body: some View {
        NaticeTabView()
    }

    @ViewBuilder
    private func NaticeTabView() -> some View {
        TabView{
            Tab.init("Home", systemImage: "house.fill") {
                NavigationStack{
                    List {
                        
                    }
                    .navigationTitle("Home")
                    .toolbarBackground(.orange, for: .navigationBar)
                    .toolbarBackground(.visible, for: .navigationBar)
                    .toolbar {
                        ToolbarItem(placement: .topBarTrailing) {
                            Button {
                                // プロフィール画面へ
                            } label: {
                                Image("avatar") // Assetsに追加した画像
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 32, height: 32)
                                    .clipShape(Circle())
                                    .background(.blue)
                            }
                        }
                    }
                }
            }

            Tab.init("To Eat", systemImage: "refrigerator.fill") {
                NavigationStack{
                    List {
                        
                    }
                    .navigationTitle("To Eat")
                }
            }

            Tab.init("Want", systemImage: "fork.knife") {
                NavigationStack{
                    List {
                        
                    }
                    .navigationTitle("Want")
                }
            }
            
            Tab.init("Calendar", systemImage: "calendar") {
                NavigationStack{
                    List {
                        
                    }
                    .navigationTitle("Calendar")
                }
            }

            Tab.init("To Buy", systemImage: "basket.fill") {
                NavigationStack{
                    List {
                        
                    }
                    .navigationTitle("To Buy")
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
