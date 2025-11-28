//
//  MainViewModel.swift
//  Kasim2025AlamofireRxSwift
//
//  Created by Sefa Aycicek on 27.11.2025.
//

import UIKit
import RxSwift
import RxCocoa
import RxRelay

class MainViewModel : BaseViewModel {
    
    let apiService : ApiServiceProtocol
    
    private var movieResponse : MovieResponse? = nil
    private var movieList: [MovieUIModel] = []
    
    var needUpdateUI : BehaviorRelay<Bool> = .init(value: false)
    
    var loadingState : BehaviorRelay<Bool> = .init(value: false)
    
    init(apiService: ApiServiceProtocol = ApiService()) {
        self.apiService = apiService
    }
    
    func getList() {
        loadingState.accept(true)
        
        apiService.searchMovies(searchTerm: "interceptor")
            .observe(on: MainScheduler.instance)
            .subscribe { response in
                self.movieResponse = response
                self.movieList = response?.result?.map({ MovieUIModel(model: $0) }) ?? []
                
                self.needUpdateUI.accept(true)
                self.loadingState.accept(false)
            } onFailure: { error in
                self.needUpdateUI.accept(true)
                self.loadingState.accept(false)
            }.disposed(by: self.disposeBase)
    }
    
    var itemCount : Int {
        return movieList.count
    }
    
    func getItem(index : Int) -> MovieUIModel {
        return movieList[index]
    }
    
}
