//
//  RemoteFeedLoaderTests.swift
//  EssentialFeedTests
//
//  Created by Sahana Pachimatla on 12/7/25.
//

import XCTest

class RemoteFeedLoader{
    func load(){
        HTTPClient.shared.get(from: URL(string: "https://dummyjson.com/")!)
    }
}

class HTTPClient{
    static var shared = HTTPClient()
    
    func get(from url : URL){
        
    }

}

class HTTPClientSpy : HTTPClient{
    
    override func get(from url : URL){
        requestedUrl = url
    }
    
    var requestedUrl : URL?
}

 class RemoteFeedLoaderTests: XCTestCase {

     func test_init_withNoURLRequested() {
         let client = HTTPClientSpy()
         HTTPClient.shared = client
         
         _ = RemoteFeedLoader()
         
         XCTAssertNil(client.requestedUrl)
     }
     
     func test_load_withURLRequested() {
         let client = HTTPClientSpy()
         HTTPClient.shared = client
         let sut = RemoteFeedLoader()
         sut.load()
         
         XCTAssertNotNil(client.requestedUrl)
         
     }
     

}
