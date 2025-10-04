//
//  FeaturedAppCell.swift
//  AppStoreLike
//
//  Created by Mizuo Nagayama on 2021/05/23.
//

import SwiftUI
import UIKit

struct FeaturedAppCellView: View {

    let app: App

    var body: some View {
        VStack(alignment: .leading) {
            Text(app.tagline)
                .foregroundColor(.blue)
                .font(.caption)

            Text(app.name)
                .font(.title)

            Text(app.subheading)
                .foregroundColor(.gray)
                .font(.title3)
        }

        if let image = UIImage(named: app.image) {
            Image(uiImage: image)
                .resizable()
                .aspectRatio(16 / 9, contentMode: .fit)
        }
    }
}
