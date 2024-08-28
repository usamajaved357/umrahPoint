//
//  PaymentManager.swift
//  UMRAHFLEX
//
//  Created by Mian Usama on 24/05/2024.
//

import Foundation
import Stripe
import Alamofire

class PaymentManager {
    
    //MARK: - Variables
    static let shared = PaymentManager()
    private let apiKey = Constants.STRIPE_SECRET_KEY
    private var baseURL = Constants.stripeBaseURL
    private let queue = DispatchQueue(label: "com.usama.ios.UMRAHFLEX.PaymentManger", qos: .background)
    
    //MARK: - Methods
    /// Create a customer on Stripe Server
    func createStripeCustomer(completion: @escaping (Result<Customer, StripeError>) -> Void){
        let url = baseURL + "customers"
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(apiKey)",
            "Content-Type": "application/json"
        ]
        AF.request(url, method: .post, headers: headers).validate(statusCode: 200..<300).responseDecodable(of: Customer.self, queue: queue){ response in
            DispatchQueue.main.async {
                switch response.result {
                case .success(let data):
                    completion(.success(data))
                case .failure(let error):
                    if let data = response.data {
                        do {
                            let stripeError = try JSONDecoder().decode(StripeError.self, from: data)
                            if let paymentError = stripeError.error {
                                completion(.failure(StripeError(error: paymentError)))
                            } else {
                                completion(.failure(StripeError(error: PaymentError(message: "Unknown error", type: nil))))
                            }
                        } catch {
                            let errorMessage = String(data: data, encoding: .utf8) ?? "Unknown error"
                            completion(.failure(StripeError(error: PaymentError(message: errorMessage, type: nil))))
                        }
                    } else {
                        completion(.failure(StripeError(error: PaymentError(message: error.localizedDescription, type: nil))))
                    }
                }
            }
        }
    }
    
    /// Create EphemeralKeys with the help of customer Id getting from the createCustomerAPI
    func createEphemeralKeys(customer: String, completion: @escaping (Result<EphemeralKeys, StripeError>) -> Void){
        let url = baseURL + "ephemeral_keys"
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(apiKey)",
            "Content-Type": "application/x-www-form-urlencoded",
            "Stripe-Version": "2023-10-16"
        ]
        let parameters: [String: String] = ["customer": customer]
        AF.request(url, method: .post, parameters: parameters, headers: headers).validate(statusCode: 200..<300).responseDecodable(of: EphemeralKeys.self, queue: queue) { response in
            DispatchQueue.main.async {
                switch response.result {
                case .success(let data):
                    completion(.success(data))
                case .failure(let error):
                    if let data = response.data {
                        do {
                            let stripeError = try JSONDecoder().decode(StripeError.self, from: data)
                            if let paymentError = stripeError.error {
                                completion(.failure(StripeError(error: paymentError)))
                            } else {
                                completion(.failure(StripeError(error: PaymentError(message: "Unknown error", type: nil))))
                            }
                        } catch {
                            let errorMessage = String(data: data, encoding: .utf8) ?? "Unknown error"
                            completion(.failure(StripeError(error: PaymentError(message: errorMessage, type: nil))))
                        }
                    } else {
                        completion(.failure(StripeError(error: PaymentError(message: error.localizedDescription, type: nil))))
                    }
                }
            }
        }
    }
    
    /// createPaymentIntent By sending Customer ID from CustomerAPI,  amount and currency
    func createPaymentIntent(data: PaymentIntent, completion: @escaping (Result<PaymentIntentResponse, StripeError>) -> Void) {
        let url = baseURL + "payment_intents"
        let headers: HTTPHeaders = [
            "Authorization": "Bearer \(apiKey)",
            "Content-Type": "application/x-www-form-urlencoded"
        ]
        let parameters: [String: Any] = [
            "customer": data.customerID ?? "",
            "amount" : data.amount ?? 0,
            "currency" : data.currency ?? "pkr",
            "description" : data.description ?? ""
        ]
        AF.request(url, method: .post, parameters: parameters, headers: headers).validate(statusCode: 200..<300).responseDecodable(of: PaymentIntentResponse.self, queue: queue) { response in
            DispatchQueue.main.async {
                switch response.result {
                case .success(let data):
                    completion(.success(data))
                case .failure(let error):
                    if let data = response.data {
                        do {
                            let stripeError = try JSONDecoder().decode(StripeError.self, from: data)
                            if let paymentError = stripeError.error {
                                completion(.failure(StripeError(error: paymentError)))
                            } else {
                                completion(.failure(StripeError(error: PaymentError(message: "Unknown error", type: nil))))
                            }
                        } catch {
                            let errorMessage = String(data: data, encoding: .utf8) ?? "Unknown error"
                            completion(.failure(StripeError(error: PaymentError(message: errorMessage, type: nil))))
                        }
                    } else {
                        completion(.failure(StripeError(error: PaymentError(message: error.localizedDescription, type: nil))))
                    }
                }
            }
        }
    }
}

