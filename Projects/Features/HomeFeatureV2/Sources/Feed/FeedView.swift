//
//  FeedView.swift
//  HomeFeatureV2
//
//  Created by 김동현 on 4/21/26.
//

import UIKit
import DSKit
import Core

final class FeedView: UIView {

    lazy var collectionView: UICollectionView = {
        let collectionView = UICollectionView(
            frame: .zero,
            collectionViewLayout:
                UICollectionViewFlowLayout()
        )
        collectionView.backgroundColor = .clear
        collectionView.showsVerticalScrollIndicator = false
        collectionView.alwaysBounceVertical = true
        collectionView.accessibilityIdentifier = UITestID.Feed.collectionView
        return collectionView
    }()

    let bubbleView: BubbleView = {
        let bubbleView = BubbleView(text: LocalizationKey.homeFeedBubbleAddPhoto.localized)
        // 말풍선에 가려진 사진도 누를 수 있게 터치를 통과시킵니다.
        bubbleView.isUserInteractionEnabled = false
        return bubbleView
    }()

    lazy var cameraBtn: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(systemName: "button.programmable"), for: .normal)
        button.tintColor = .mainWhite
        button.setPreferredSymbolConfiguration(UIImage.SymbolConfiguration(pointSize: 70.scaled), forImageIn: .normal)
        button.imageView?.contentMode = .scaleAspectFit
        button.uiTestID(UITestID.Feed.cameraButton)
        return button
    }()

    lazy var emptyLabel: UILabel = {
        let label = UILabel()
        label.text = LocalizationKey.homeDescription.localized
        label.numberOfLines = 0
        label.lineBreakMode = .byWordWrapping
        label.font = UIFont.hcFont(.medium, size: 20.scaled)
        label.textColor = .mainWhite
        label.textAlignment = .center
        label.isHidden = true
        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        setupUI()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupUI() {
        backgroundColor = .background
        [collectionView, cameraBtn, bubbleView, emptyLabel].forEach {
            addSubview($0)
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        updateFeedBottomInset()
    }

    /// 마지막 줄 사진을 말풍선 위까지 스크롤할 수 있게 아래 여백을 둡니다.
    private func updateFeedBottomInset() {
        let controlsHeight = cameraBtn.isHidden
            ? 0
            : bounds.maxY - bubbleView.frame.minY + 10 - safeAreaInsets.bottom
        let bottomInset = max(0, controlsHeight)
        guard collectionView.contentInset.bottom != bottomInset else { return }
        collectionView.contentInset.bottom = bottomInset
    }

    private func setupConstraints() {
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: bottomAnchor),

            cameraBtn.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -50),
            cameraBtn.centerXAnchor.constraint(equalTo: centerXAnchor),

            bubbleView.bottomAnchor.constraint(equalTo: cameraBtn.topAnchor, constant: -10),
            bubbleView.centerXAnchor.constraint(equalTo: centerXAnchor),

            emptyLabel.centerYAnchor.constraint(equalTo: centerYAnchor, constant: -50),
            emptyLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            emptyLabel.widthAnchor.constraint(lessThanOrEqualToConstant: 320)
        ])
    }
}
