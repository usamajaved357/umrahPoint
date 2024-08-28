//
//  InvoiceHandler.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 07/06/2024.
//

import Foundation
import Alamofire

class InvoiceHandler {
    
    //MARK: - Variables
    static let shared = InvoiceHandler()
    private let token = UserDefaults.standard.string(forKey: UserdefaultKeys.ACCESS_TOKEN) ?? ""
    
    //MARK: - Methods
    func fetchBookingInvoicesDetails(from url: String, completion: @escaping (Result<PackageInvoices, ApiError>) -> Void) {
        let headers: HTTPHeaders = [
            Constants.HttpHeaderField.acceptType.rawValue: Constants.ContentType.json.rawValue,
            Constants.HttpHeaderField.contentType.rawValue: Constants.ContentType.json.rawValue,
            Constants.HttpHeaderField.accessToken.rawValue: token
        ]
        DispatchQueue.global(qos: .background).async {
            AF.request(url, headers: headers)
                .validate(statusCode: 200..<300)
                .responseData { response in
                    switch response.result {
                    case .success(let data):
                        do {
                            let decoder = JSONDecoder()
                            let bookingInvoice = try decoder.decode(PackageInvoices.self, from: data)
                            DispatchQueue.main.async {
                                self.didConvertJSONPretty(data: response.data)
                                completion(.success(bookingInvoice))
                            }
                        } catch {
                            let apiError = ApiError(message: error.localizedDescription, statusCode: response.response?.statusCode ?? 0)
                            DispatchQueue.main.async {
                                completion(.failure(apiError))
                            }
                        }
                    case .failure(let error):
                        if let data = response.data, let utf8Text = String(data: data, encoding: .utf8) {
                            print("<<<<<<<<<<<<<<<<< Error Response: \(utf8Text)")
                            print("<<<<<<<<<< Error Message = ", error)
                            do {
                                let apiError = try JSONDecoder().decode(ApiError.self, from: data)
                                DispatchQueue.main.async {
                                    completion(.failure(apiError))
                                }
                            } catch {
                                let apiError = ApiError(message: error.localizedDescription, statusCode: response.response?.statusCode ?? 0)
                                DispatchQueue.main.async {
                                    completion(.failure(apiError))
                                }
                            }
                        } else {
                            let apiError = ApiError(message: error.localizedDescription, statusCode: response.response?.statusCode ?? 0)
                            DispatchQueue.main.async {
                                completion(.failure(apiError))
                            }
                        }
                    }
                }
        }
    }
    
    func fetchCustomInvoicesDetails(from url: String, completion: @escaping (Result<CustomInvoices, ApiError>) -> Void) {
        let headers: HTTPHeaders = [
            Constants.HttpHeaderField.acceptType.rawValue: Constants.ContentType.json.rawValue,
            Constants.HttpHeaderField.contentType.rawValue: Constants.ContentType.json.rawValue,
            Constants.HttpHeaderField.accessToken.rawValue: token
        ]
        
        DispatchQueue.global(qos: .background).async {
            AF.request(url, headers: headers)
                .validate(statusCode: 200..<300)
                .responseData { response in
                    switch response.result {
                    case .success(let data):
                        do {
                            let decoder = JSONDecoder()
                            let customInvoice = try decoder.decode(CustomInvoices.self, from: data)
                            DispatchQueue.main.async {
                                self.didConvertJSONPretty(data: response.data)
                                completion(.success(customInvoice))
                            }
                        } catch {
                            let apiError = ApiError(message: error.localizedDescription, statusCode: response.response?.statusCode ?? 0)
                            DispatchQueue.main.async {
                                completion(.failure(apiError))
                            }
                        }
                    case .failure(let error):
                        if let data = response.data, let utf8Text = String(data: data, encoding: .utf8) {
                            print("<<<<<<<<<<<<<<<<< Error Response: \(utf8Text)")
                            print("<<<<<<<<<< Error Message = ", error)
                            do {
                                let apiError = try JSONDecoder().decode(ApiError.self, from: data)
                                DispatchQueue.main.async {
                                    completion(.failure(apiError))
                                }
                            } catch {
                                let apiError = ApiError(message: error.localizedDescription, statusCode: response.response?.statusCode ?? 0)
                                DispatchQueue.main.async {
                                    completion(.failure(apiError))
                                }
                            }
                        } else {
                            let apiError = ApiError(message: error.localizedDescription, statusCode: response.response?.statusCode ?? 0)
                            DispatchQueue.main.async {
                                completion(.failure(apiError))
                            }
                        }
                    }
                }
        }
    }
    
    private func didConvertJSONPretty(data : Data?){
        if let data = data {
            if let prettyJson = JSONHandler.arrangedResponseData(data){
                print("<<<<<<<<<<<<<<<<< Data:\n\(String(describing: prettyJson))")
            } else {
                print("Failed to get pretty JSON")
            }
        }
    }
}
