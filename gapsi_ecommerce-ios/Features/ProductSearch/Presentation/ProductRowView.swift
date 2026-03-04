//
//  ProductRowView.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import SwiftUI

struct ProductRowView: View {
    let product: Product

    var body: some View {
        HStack(spacing: 12) {
            AsyncImage(url: product.imageURL) { image in
                image
                    .resizable()
                    .aspectRatio(contentMode: .fit)
            } placeholder: {
                ProgressView()
            }
            .frame(
                width: 80,
                height: 80
            )

            VStack(alignment: .leading, spacing: 4) {
                Text(product.name)
                    .font(.subheadline)
                    .lineLimit(2)

                if let price = product.price {
                    Text(
                        price,
                        format: .currency(code: "USD")
                    )
                    .font(.headline)
                    .foregroundStyle(.blue)
                }
            }

            Spacer()
        }
        .padding(.vertical, 4)
    }
}
