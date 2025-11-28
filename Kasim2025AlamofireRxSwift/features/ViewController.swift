//
//  ViewController.swift
//  Kasim2025AlamofireRxSwift
//
//  Created by Sefa Aycicek on 27.11.2025.
//

import UIKit
import RxSwift

class ViewController: UIViewController {

    let CELL_PADDING : CGFloat = 10
    
    @IBOutlet var collectionView : UICollectionView!
    
    let viewModel = MainViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        configureCollectionView()
        
        viewModel.loadingState
            .subscribe { isLoading in
            if isLoading {
                self.showLoader()
            } else {
                self.hideLoader()
            }
        }.disposed(by: viewModel.disposeBase)
        
        
        viewModel.needUpdateUI
            .subscribe { _ in
            self.collectionView.reloadData()
        }.disposed(by: viewModel.disposeBase)
        
        viewModel.getList()
    }
    
    func showLoader() {
        
    }
    
    func hideLoader() {
        
    }
    
    func configureCollectionView() {
        collectionView.delegate = self
        collectionView.dataSource = self
        
        collectionView.register(UINib(nibName: "MovieCell", bundle: nil), forCellWithReuseIdentifier: "portakal") // cell'leri ayrı bir xib'de hazırladıysak
        
        let viewLayout = UICollectionViewFlowLayout()
        viewLayout.scrollDirection = .vertical
        collectionView.collectionViewLayout = viewLayout
        
    }
}

extension ViewController : UICollectionViewDelegate {
    
}

extension ViewController : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.itemCount
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "portakal", for: indexPath) as! MovieCell
        
        let item = viewModel.getItem(index: indexPath.row)
        cell.configure(model: item)
        return cell
    }
}

extension ViewController : UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let collectionViewSize = collectionView.frame.size.width - CELL_PADDING * 3
        let width = collectionViewSize / 2
        let ratio: CGFloat = 1.5
        let height = width * ratio
        
        return CGSize(width: width, height: height)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: CELL_PADDING, left: CELL_PADDING, bottom: CELL_PADDING, right: CELL_PADDING)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return CELL_PADDING
    }
}
