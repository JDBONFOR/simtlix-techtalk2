import SwiftUI
import Alamofire

final class NetworkingProvider {
    static let shared = NetworkingProvider()
    
    // Get Data
    func fetchData<T: Codable>(_ kind: ClientResources, callback: @escaping (T?, Error?) -> Void) {
        AF.request(kind.request)
            .prettyPrintedJsonResponse()
            .responseDecodable(of: T.self) { response in
                
                if let response = response.value {
                    callback(response, nil)
                } else if let error = response.error {
                    
                    if let data: ErrorModel = try? JSONDecoder().decode(ErrorModel.self, from: response.data!) {
                        callback(nil, NSError(domain: data.status, code: data.code, userInfo: nil))
                    } else {
                        callback(nil, error)
                    }
                }
            }
    }
}

extension DataRequest {

    @discardableResult
    func prettyPrintedJsonResponse() -> Self {
        return responseJSON { (response) in
            switch response.result {
            case .success(let result):
                if let data = try? JSONSerialization.data(withJSONObject: result, options: .prettyPrinted),
                    let text = String(data: data, encoding: .utf8) {
                    print("✅ JSON response: \n \(text)")
                }
            case .failure(let error):
                print("💥 JSON error: \n \(error)")
                break
            }
        }
    }
}

struct HTTPMethod {
    static let Get = "GET"
    static let Post = "POST"
    static let Put = "PUT"
    static let Delete = "DELETE"
    static let Patch = "PATCH"
}

protocol EndpointResource {
    var path: String { get }
    var parameters: [URLQueryItem] { get }
    var method: String { get }
    var bodyParameters: Data? { get }
    var responseType: Decodable.Type { get }
}

protocol Endpoint: EndpointResource {
    var base: String { get }
    var headers: [String: String] { get }
}

extension Endpoint {
    
    var request: URLRequest {
        let path = self.path.addingPercentEncoding(withAllowedCharacters: .urlPathAllowed) ?? self.path
        let urlString = (base + path)
        var components = URLComponents(string: urlString)!
        if (!parameters.isEmpty) {
            components.queryItems = parameters
        }
        
        let url = URL(string: parameters.isEmpty ? urlString : (components.url!).absoluteString)!
        var request = URLRequest(url: url)
        request.httpMethod = method
        request.httpBody = bodyParameters
        request.cachePolicy = .reloadIgnoringLocalAndRemoteCacheData

        for (key, value) in headers {
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        log(request: request)
        
        return request
    }
    
    private func log(request: URLRequest) {
        
        print("Printing request: 🤘🏼")
        
        if let httpMethod = request.httpMethod,
           let url = request.url {
            print("Resource: \n \(httpMethod) \(url)")
        }
        
        let secureHeaders: [String] = ["apikey", "Authorization"]
        if var headers = request.allHTTPHeaderFields {
            for key in secureHeaders {
                if let token = headers.removeValue(forKey: key), !token.isEmpty {
                    headers[key] = "******"
                }
            }
            print("Headers: \n \(headers)")
        }
        
        if let httpBody = request.httpBody {
            let body = String(decoding: httpBody, as: UTF8.self)
            print("Body: \n \(body)")
        }
    }
}

enum ClientResources {
    
    enum Hero {
        case heroes
        case hero(id: Int)
    }
    
    case hero(Hero)
}

extension ClientResources: Endpoint {
    var base: String {
        return Constants.Server.baseUrl
    }
    
    var headers: [String: String] {
        var headers = [String: String]()
        headers["Content-Type"] = "application/json"
        headers["Accept"] = "application/json"
        return headers
    }
    
    var path: String {
        switch self {
        case .hero(let endpoint):
            return endpoint.path
        }
    }
    
    var parameters: [URLQueryItem] {
        switch self {
        case .hero(let endpoint):
            return endpoint.parameters
        }
    }
    
    var bodyParameters: Data? {
        switch self {
        case .hero(let endpoint):
            return endpoint.bodyParameters
        }
    }
    
    var method: String {
        switch self {
        case .hero(let endpoint):
            return endpoint.method
        }
    }
    
    var responseType: Decodable.Type {
        switch self {
        case .hero(let endpoint):
            return endpoint.responseType
        }
    }
}

extension ClientResources.Hero: EndpointResource {
    var responseType: Decodable.Type {
        switch self {
        case .heroes:
            return String.self
        case .hero:
            return String.self
        }
    }
    
    var path: String {
        switch self {
        case .heroes:
            return Constants.Server.Path.heroes
        case .hero(let id):
            return "\(Constants.Server.Path.hero)/\(id).json"
        }
    }
    
    var parameters: [URLQueryItem] {
        let parameters = [URLQueryItem]()
        return parameters
    }
    
    var bodyParameters: Data? {
        return nil
    }
    
    var method: String {
        switch self {
        case .heroes, .hero:
            return HTTPMethod.Get
        }
    }
}
