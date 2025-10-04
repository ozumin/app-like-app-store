//
//  SmallTableAppCell.swift
//  AppStoreLike
//
//  Created by Mizuo Nagayama on 2021/05/23.
//

import SwiftUI
import UIKit

struct SmallTableAppCellView: View {

    let app: App

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            if let image = UIImage(named: app.image) {
                Image(uiImage: image)
                    .resizable()
                    .aspectRatio(16 / 9, contentMode: .fit)
            }
            Text(app.name)
                .font(.subheadline)
        }
    }
}
