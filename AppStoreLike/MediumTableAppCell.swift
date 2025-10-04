//
//  MediumTableAppCell.swift
//  AppStoreLike
//
//  Created by Mizuo Nagayama on 2021/05/23.
//

import SwiftUI
import UIKit

struct MediumTableAppCellView: View {

    let app: App

    var body: some View {
        HStack {
            if let image = UIImage(named: app.image) {
                Image(uiImage: image)
                    .resizable()
                    .cornerRadius(10)
                    .aspectRatio(1, contentMode: .fit)
            } else {
                Spacer()
                    .aspectRatio(1, contentMode: .fit)
            }

            Spacer()

            VStack(alignment: .leading) {
                Text(app.name)
                    .font(.subheadline)
                Text(app.subheading)
                    .foregroundColor(.gray)
                    .font(.caption)
            }

            Spacer()

            Button {
                // TODO: ボタン押した時の処理
            } label: {
                Text("入手")
                    .padding([.leading, .trailing], 20)
                    .padding([.top, .bottom], 5)
                    .background {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(.gray.opacity(0.1))
                    }
            }
        }
    }
}
