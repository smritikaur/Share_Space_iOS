import SwiftUI
import PhotosUI

struct DeliveryOptions: Identifiable, Hashable {
    let id = UUID()
    let name: String
}

struct CreateListing: View {
    @State private var title = ""
    @State private var description = ""
    @State private var price: Decimal? = nil
    @State private var quantity: Int?
    @State private var pricePerDay: Decimal? = nil
    @State private var pricePerMonth: Decimal? = nil
    @State private var securityDeposit: Decimal? = nil
    let deliveryOptions = [
        DeliveryOptions(name: "No Delivery"),
        DeliveryOptions(name: "Cash on delivery"),
        DeliveryOptions(name: "Paid Delivery"),
    ]
    @State var selectedDelivery: DeliveryOptions? = nil
    @State private var photos: [UIImage?] =  [nil, nil, nil]
    @State private var selectedSlot: Int?
    @State private var showSourceDialog = false
    @State private var showGallery = false
    @State private var showCamera = false
    @State private var pickerItem: PhotosPickerItem?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                HStack {
                    ForEach(photos.indices, id: \.self){ index in
                        Button {
                            selectedSlot = index
                            showSourceDialog = true
                            debugPrint("Button tapped at index \(String(describing: selectedSlot))")
                        } label: {
                            PhotoSlotView(image: photos[index])
                        }
                    }
                }
                
                Text("Title")
                TextField("Enter title", text: $title)
                    .textFieldStyle(.roundedBorder)
                
                Text("Description")
                TextField("Enter description", text: $description)
                    .textFieldStyle(.roundedBorder)
                
                Text("Price")
                TextField("Enter price", value: $price, format: .number)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(.roundedBorder)
                
                Text("Quantity")
                TextField("Enter quantity", value: $quantity, format: .number)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                
                Text("Price per day")
                TextField("S$5", value: $pricePerDay, format: .number)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                
                Text("Price per month")
                TextField("S$5", value: $pricePerMonth, format: .number)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                
                Text("Security Deposit")
                TextField("0.00", value: $securityDeposit, format: .number)
                    .keyboardType(.numberPad)
                    .textFieldStyle(.roundedBorder)
                
                Text("Delivery (optional)")
                CustomRadioButtonView(deliveryOptions, selection: $selectedDelivery) { deliveryOption in
                    HStack {
                        Image(systemName: deliveryOption == selectedDelivery ? "checkmark.circle.fill" : "circle")
                        Text(deliveryOption.name)
                    }
                }
            }.padding()
        }
        
        .confirmationDialog("Add Photo", isPresented: $showSourceDialog, titleVisibility: .visible) {
            if UIImagePickerController.isSourceTypeAvailable(.camera)
            {
                Button("Camera") {
                    showCamera = true
                }
            }
            Button("Gallery"){
                showGallery = true
            }
            Button("Cancel", role: .cancel) {
                selectedSlot = nil
            }
        }
        ///.photosPicker - opens the image gallery
        .photosPicker(isPresented: $showGallery, selection: $pickerItem, matching: .images)
        /// .onChange allows to pick different image
        /// It takes the picked photo, loads it, turns it into an image and puts it in the right box.
        .onChange(of: pickerItem) { _, newItem in
            guard let newItem, let slot = selectedSlot else {return}
            Task{
                if let data = try? await newItem.loadTransferable(type: Data.self),
                   let image = UIImage(data: data){
                    photos[slot] = image
                }
                pickerItem = nil
            }
        }
        
    }
}

#Preview {
    CreateListing()
}
