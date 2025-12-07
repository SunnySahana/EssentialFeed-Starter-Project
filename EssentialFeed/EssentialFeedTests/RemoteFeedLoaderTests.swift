//
//  RemoteFeedLoaderTests.swift
//  EssentialFeedTests
//
//  Created by Sahana Pachimatla on 12/7/25.
//

import XCTest

class RemoteFeedLoader{
    func load(){
        HTTPClient.shared.requestedUrl = URL(string: "https://dummyjson.com/")
    }
}

class HTTPClient{
    static let shared = HTTPClient()
    
    private init(){}
    var requestedUrl : URL?
}

 class RemoteFeedLoaderTests: XCTestCase {

     func test_init_withNoURLRequested() {
         let client = HTTPClient.shared
         
         _ = RemoteFeedLoader()
         
         XCTAssertNil(client.requestedUrl)
     }
     
     func test_load_withURLRequested() {
         let client = HTTPClient.shared
         let sut = RemoteFeedLoader()
         sut.load()
         
         XCTAssertNotNil(client.requestedUrl)
         
     }
     

}
