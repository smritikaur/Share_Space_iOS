//
//  createListing.swift
//  ShareSpace
//
//  Created by Apple on 17/11/26.
//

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
    
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                HStack {
                    ForEach(photos.indices, id: \.self){ index in
                        PhotoSlotView()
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
    }
}

#Preview {
    CreateListing()
}
