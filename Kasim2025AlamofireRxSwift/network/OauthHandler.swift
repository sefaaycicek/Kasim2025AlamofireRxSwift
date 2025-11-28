//
//  OauthHandler.swift
//  Kasim2025AlamofireRxSwift
//
//  Created by Sefa Aycicek on 27.11.2025.
//

import UIKit
import RxAlamofire
import Alamofire

final class OauthHandler: RequestInterceptor {
    
    let maxRetryCount = 2

    func retry(_ request: Request, for session: Session, dueTo error: any Error, completion: @escaping (RetryResult) -> Void) {
        
        guard let statusCode = request.response?.statusCode else {
            completion(.doNotRetry)
            return
        }
        
        guard request.retryCount < maxRetryCount else {
            completion(.doNotRetry)
            return
        }
        
        if statusCode == 503 {
            completion(.doNotRetry)
        } else if statusCode == 401 {
            // login, token, refreshtoken apisine gidip yeni token almaya çalışmak gerekli.
            Constants.token = "apikey 43ATokk6r6PEGrGPckhvh5:5zESrIDX0wQja2pBe86Ki9"
            completion(.retry)
        } else {
            completion(.doNotRetry)
        }
    }
    
    
    func adapt(_ urlRequest: URLRequest, for session: Session, completion: @escaping (Result<URLRequest, any Error>) -> Void) {
        var mutableRequest = urlRequest
        mutableRequest.setValue(Constants.token, forHTTPHeaderField: "authorization")
        completion(.success(mutableRequest))
    }
}
