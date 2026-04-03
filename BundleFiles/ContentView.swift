//
//  ContentView.swift
//  BundleFiles
//
//  Created by Duncan Champney on 4/3/26.
//

import SwiftUI

struct ContentView: View {
    
    static var scopeTemplates: [ScopeTemplate] = {
        
        let fileManager = FileManager.default
        let folderName = "Kaleidoscope_Templates"
        do {
            if let bundlePath = Bundle.main.resourcePath {
                print("bundlePath = \(bundlePath)")
            } else {
                print("Can't resolve bundle path")
            }
            guard let kaleidoscopeTemplateURLs = Bundle.main.urls(forResourcesWithExtension: "json", subdirectory: folderName) else {
                fatalError("Can't find folder \(folderName)")
            }
            
            print("Directory \(folderName) in bundle resources contains \(kaleidoscopeTemplateURLs.count) files.")
            
            let decoder = JSONDecoder()
            var scopeTemplates = [ScopeTemplate]()
            for aFileURL in kaleidoscopeTemplateURLs {
                print("filename = \(aFileURL.path)")
                let data = try Data(contentsOf: aFileURL)
                let aScopeTemplate = try decoder.decode(ScopeTemplate.self, from: data)
                scopeTemplates.append(aScopeTemplate)
            }
            return scopeTemplates.sorted() { lhv, rhv in
                return lhv.index < rhv.index
                
            }
        } catch {
            fatalError("Error \(error) reading template files")
        }
    }()
    
    var body: some View {
        VStack {
            Spacer()
            Text("scopeTemplates contains \(ContentView.scopeTemplates.count) items")
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
