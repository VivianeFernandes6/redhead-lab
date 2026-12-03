//
//  HomeViewController.swift
//  RedheadLab
//
//  Created by Viviane Fernandes on 12/11/26.
//

import UIKit

final class HomeViewController: UIViewController {
    
    private let homeView = HomeView()
    private var colorings = ColoringMockData.colorings
    private var products = ColoringMockData.products
  
    override func viewDidLoad() {
        
        super.viewDidLoad()
        setupView()
    }
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        view = homeView
        
        homeView.onSaveTapped = { [weak self] in
            self?.showColoringForm()
            
        }
    }
    
    @objc private func showColoringHistory() {
        
        let historyViewController = ColoringHistoryViewController(colorings: colorings)

        historyViewController.onColoringSelected = { [weak self, weak historyViewController] coloring in
            guard let self, let historyViewController else {
                return
            }

            let detailViewController = ColoringDetailViewController(
                coloring: coloring,
                products: self.products
            )

            detailViewController.onColoringUpdated = { [weak self, weak historyViewController] updatedColoring in
                guard let self,
                      let coloringIndex = self.colorings.firstIndex(where: { $0.id == updatedColoring.id }) else {
                    return
                }

                self.colorings[coloringIndex] = updatedColoring
                historyViewController?.updateColoring(updatedColoring)
            }

            detailViewController.onColoringDeleted = { [weak self, weak historyViewController] coloringID in
                guard let self else {
                    return
                }

                self.colorings.removeAll { $0.id == coloringID }
                historyViewController?.removeColoring(withID: coloringID)
            }

            detailViewController.onProductCreated = { [weak self] product in
                self?.products.append(product)
            }

            historyViewController.navigationController?.pushViewController(
                detailViewController,
                animated: true
            )
        }

        let navigationController = UINavigationController(rootViewController: historyViewController)
        navigationController.modalPresentationStyle = .fullScreen
      
        present(navigationController, animated: true)
    }
  
    @objc private func showColoringForm() {

        let formViewController = ColoringFormViewController(products: products)

        // Define o comportamento que será executado quando
        // um novo produto for cadastrado no formulário.
        formViewController.onProductCreated = { [weak self] product in
            self?.products.append(product)
        }

        // Define o comportamento que será executado quando
        // o formulário informar que uma coloração foi salva.
        formViewController.onSave = { [weak self] coloring in
            self?.colorings.insert(coloring, at: 0)
            self?.dismiss(animated: true)
        }
        // Cria um controlador de navegação tendo o formulário
        // como sua tela raiz.
        let navigationController = UINavigationController(rootViewController: formViewController)
        // Define que a apresentação modal ocupará a tela inteira
        navigationController.modalPresentationStyle = .fullScreen
        // apresenta com animação
        present(navigationController, animated: true)
    }
}

#Preview {
    HomeViewController()
}
