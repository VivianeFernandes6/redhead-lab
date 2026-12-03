//
//  HomeView.swift
//  RedheadLab
//
//  Created by Viviane Fernandes on 26/11/26.
//

import UIKit

final class HomeView: UIView {
    override init(frame: CGRect){
        super.init(frame: frame)
        setupView()
    }
    // minha implementação não oferece suporte à criação por Storyboard ou XIB, logo esse inicializador é obrigatório
    required init?(coder: NSCoder){
        fatalError("HomeView does not support NSCoder initialization")
    }
    
    private let title = UILabel()
    private let saveButton = UIButton()
    private let historyButton = UIButton()
    private let contentStackView = UIStackView()
    var onSaveTapped: (() -> Void)?
    
    private func configureElements(){
        contentStackView.axis = .vertical
        contentStackView.alignment = .center
        contentStackView.spacing = 16
        
        saveButton.addTarget(self, action: #selector(saveButtonTapped), for: .touchUpInside)
    }
    
    private func addElements(){
        contentStackView.addArrangedSubview(title)
        contentStackView.addArrangedSubview(saveButton)
        contentStackView.addArrangedSubview(historyButton)
        addSubview(contentStackView)
        
       
    }
    
    private func setupConstraints(){
        contentStackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            contentStackView.centerXAnchor.constraint(equalTo: centerXAnchor),
            contentStackView.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
    
    private func setupView(){
        configureElements()
        addElements()
        setupConstraints()
    }
    
    @objc private func saveButtonTapped() {
        
        onSaveTapped?()
    }
}


#Preview{
    HomeView()
}
