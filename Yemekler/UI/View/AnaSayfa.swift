//
//  ContentView.swift
//  Yemekler
//
//  Created by Rabia Lafcı on 29.03.2026.
//

import SwiftUI

struct AnaSayfa: View {
    
    @ObservedObject var viewModel = AnaSayfaViewModel()
    
    
    init () {
        viewModel.yemekleriYukle()
    }
    
    var body: some View {
        NavigationStack {
          
                List {
                    ForEach(viewModel.yemeklerListesi){ yemek in
                        NavigationLink(destination: YemekDetay(yemek: yemek)){
                            YemekSatir(yemek: yemek)
                        }
                    }
                    
                
            }.navigationTitle("Yemekler")
                    
                
           
        }
    }
}

#Preview {
    AnaSayfa()
}

