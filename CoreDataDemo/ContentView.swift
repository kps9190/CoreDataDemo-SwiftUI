//
//  ContentView.swift
//  CoreDataDemo
//
//  Created by ming on 11/29/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    
    @State var name: String = ""
    @State var quantity: String = ""
    
    @Environment(\.managedObjectContext) private var viewContext
    
    @FetchRequest(entity: Product.entity(), sortDescriptors: [NSSortDescriptor(key: "name", ascending: true)])
    private var products: FetchedResults<Product>
    
    var body: some View {
        
        NavigationView {
            VStack {
                TextField("제품 이름", text: $name)
                TextField("제품 수량", text: $quantity)
                
                HStack {
                    Spacer()
                    Button("추가") {
                        addproduct()
                    }
                    Spacer()
                    NavigationLink(destination: resultView(name: name, viewContext: viewContext)) {
                        Text("검색")
                    }
                    Spacer()
                    Button("지우기") {
                        name = ""
                        quantity = ""
                    }
                    Spacer()
                }
                .padding()
                .frame(maxWidth: .infinity)
                
                List {
                    ForEach(products) { product in
                        HStack {
                            Text(product.name ?? "찾을 수 없습니다")
                            Spacer()
                            Text(product.quantity ?? "찾을 수 없습니다")
                        }
                    }
                    .onDelete(perform: deleteProducts)
                }
                .navigationTitle("제품 데이터베이스")
            }
            .padding()
            .textFieldStyle(RoundedBorderTextFieldStyle())
        }
    }
    
    private func addproduct() {
        withAnimation {
            let product = Product(context: viewContext)
            product.name = name
            product.quantity = quantity
            
            saveContext()
        }
    }
    
    private func saveContext() {
        do {
            try viewContext.save()
        } catch {
            let error = error as NSError
            fatalError("\(error)이라는 오류가 발생 했습니다.")
        }
    }
    
    private func deleteProducts(offsets: IndexSet) {
        withAnimation {
            offsets.map {
                products[$0]
            }.forEach(viewContext.delete)
            saveContext()
        }
    }
    
}
struct resultView: View {
    var name: String
    var viewContext: NSManagedObjectContext
    
    @State var matches: [Product]?
    
    var body: some View {
        return VStack {
            
            List {
                ForEach(matches ?? []) {
                    match in
                    HStack {
                        Text(match.name ?? "찾을 수 없음")
                        Spacer()
                        Text(match.quantity ?? "찾을 수 없음")
                    }
                }
            }
            .navigationTitle("검색 결과")
        }
        .task {
            let fetchRequest: NSFetchRequest<Product> = Product.fetchRequest()
            fetchRequest.entity = Product.entity()
//            얘는 한국어 해석이 불가함.
            fetchRequest.predicate = NSPredicate(format: "name CONTAINS %@", name)
            matches = try? viewContext.fetch(fetchRequest)
        }
    }
}




#Preview {
    ContentView()
}
