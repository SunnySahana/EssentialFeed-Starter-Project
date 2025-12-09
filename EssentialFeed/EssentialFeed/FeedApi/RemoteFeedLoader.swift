//
//  RemoteFeedLoader.swift
//  EssentialFeed
//
//  Created by Sahana Pachimatla on 12/9/25.
//

import Foundation

public protocol HTTPClient{
    
    func get(from url : URL)

}


public final class RemoteFeedLoader{
    private let client : HTTPClient
    private let url : URL
    
    public init(url: URL = URL(string: "https://dummyjson.com/")!, client: HTTPClient){
        self.client = client
        self.url = url
    }
    public func load(){
        client.get(from: url)
    }
}

