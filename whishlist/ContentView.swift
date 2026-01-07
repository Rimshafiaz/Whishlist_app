//
//  ContentView.swift
//  whishlist
//
//  Created by Rimsha on 07/01/2026.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var wishes: [Wish]
    
    @State private var isAlertShowing: Bool = false
    @State private var title: String = ""
    var body: some View {
        VStack {
            NavigationStack{
                List{
                    ForEach(wishes){
                        wish in
                        Text(wish.title)
                            .font(.title.weight(.light))
                            .padding(.vertical,2
                            )
                            .swipeActions{
                                Button("Delete",role: .destructive){
                                    modelContext.delete(wish)
                                }
                            }
                    }
                }
                .navigationTitle("Whishlist")
                .toolbar{
                    ToolbarItem(placement:.topBarTrailing){
                        Button{
                            isAlertShowing.toggle()
                            
                        }label:{
                            Image(systemName:"plus")
                                .imageScale(.large)
                        }
                    }
                    if wishes.isEmpty != true {
                        ToolbarItem(placement: .bottomBar){
                            Text("\(wishes.count) wish\(wishes.count>1 ? "es" : "")")
                        }
                        
                    }
                }.alert("Create a new wish", isPresented: $isAlertShowing){
                    TextField("Enter a wish",text: $title)
                    Button {
                        modelContext.insert(Wish(title : title))
                        title = ""
                    } label: {
                        Text("Save")
                    }
                    
                }
                .overlay{
                    if wishes.isEmpty{
                        ContentUnavailableView("My Wishlist",systemImage: "heart.circle",
                                               description:Text("No wishes yet.Add one to get started."))
                    }
                }
            }
        }
    }
}
#Preview("List with Sample Data"){
    let container=try! ModelContainer(for: Wish.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    container.mainContext.insert(Wish(title: "Have a chill day with cats and coffee ☕🐱"))
    container.mainContext.insert(Wish(title: "Finally finish a project without losing my mind 😅"))
    container.mainContext.insert(Wish(title: "Find the purr-fect Instagram cat content for @whiskerslog"))
    container.mainContext.insert(Wish(title: "Take spontaneous adventures and make memories ✨"))
    container.mainContext.insert(Wish(title: "Laugh until my stomach hurts with friends 😂"))
    container.mainContext.insert(Wish(title: "Wake up feeling motivated, not just caffeinated 🌞"))
    container.mainContext.insert(Wish(title: "Discover a new favorite snack that’s too good to share 😋"))
    container.mainContext.insert(Wish(title: "Make someone smile just because 💖"))
    container.mainContext.insert(Wish(title: "Have a weekend with zero responsibilities 🛌🎶"))
    container.mainContext.insert(Wish(title: "Turn chaos into creativity — my signature move 🎨🔥"))
    
        
    return ContentView()
    .modelContainer(container)
}

#Preview("Emprty List") {
    ContentView()
        .modelContainer(for:Wish.self,inMemory: true)
}
