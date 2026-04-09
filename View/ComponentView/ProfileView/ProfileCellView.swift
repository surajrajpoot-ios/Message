//
//  ProfileCellView.swift
//  Google Message
//
//  Created by surajkumar on 04/04/26.
//

import SwiftUI
import PhotosUI

struct ProfileCellView: View {
    @State private var showOptions = false
    @State private var selectedImage: UIImage?
    @State private var showCamera = false
    @State private var selectedItem: PhotosPickerItem?
    @State private var showGallery = false
    var body: some View {
        ZStack {
            if let image = selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(Circle())
            } else {
                Image(systemName: "person.crop.circle")
                    .resizable()
                    .frame(width: 100, height: 100)
                    .foregroundStyle(.black)
            }
            Button {
                showCamera = true
                showOptions = true
            } label: {
                Image(systemName: "camera.fill")
                    .resizable()
                    .frame(width: 25, height: 20)
                    .foregroundStyle(.white)
                    .padding(8)
                    .background(Color.pink)
                    .clipShape(Circle())
            }
            .offset(x: 35, y: 35)
        }
        
        // 📷 Open Camera
        .sheet(isPresented: $showCamera) {
            CameraView(image: $selectedImage)
            
            
        }
        .confirmationDialog("Select Image", isPresented: $showOptions) {
            Button("Camera") {
                showCamera = true
            }
            Button("Gallery") {
               showGallery = true // trigger picker manually if needed
            }
        }
        // 📁 Gallery Picker
        .photosPicker(
            isPresented: $showGallery, // optional trigger later
            selection: $selectedItem,
            matching: .images
        )
        .onChange(of: selectedItem) { newItem in
            loadImage(from: newItem)
        }
    }
    
    // Load image from gallery
    func loadImage(from item: PhotosPickerItem?) {
        Task {
            if let data = try? await item?.loadTransferable(type: Data.self),
               let uiImage = UIImage(data: data) {
                selectedImage = uiImage
            }
        }
    }
}
import SwiftUI
import UIKit

struct CameraView: UIViewControllerRepresentable {
    
    @Binding var image: UIImage?
    @Environment(\.dismiss) var dismiss

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        
        let parent: CameraView

        init(_ parent: CameraView) {
            self.parent = parent
        }

        func imagePickerController(_ picker: UIImagePickerController,
                                   didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
            
            if let image = info[.originalImage] as? UIImage {
                parent.image = image
            }
            
            parent.dismiss()
        }
        
    }
}
