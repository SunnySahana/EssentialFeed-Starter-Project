//
//  RemoteFeedLoaderTests.swift
//  EssentialFeedTests
//
//  Created by Sahana Pachimatla on 12/7/25.
//

import XCTest

class RemoteFeedLoader{
    let client : HTTPClient
    
    init(client: HTTPClient){
        self.client = client
    }
    func load(){
        client.get(from: URL(string: "https://dummyjson.com/")!)
    }
}

protocol HTTPClient{
    
    func get(from url : URL)

}

class HTTPClientSpy : HTTPClient{
    
    func get(from url : URL){
        requestedUrl = url
    }
    
    var requestedUrl : URL?
}


 class RemoteFeedLoaderTests: XCTestCase {

     func test_init_withNoURLRequested() {
         let client = HTTPClientSpy()
         
         _ = RemoteFeedLoader()
         
         XCTAssertNil(client.requestedUrl)
     }
     
     func test_load_withURLRequested() {
         let client = HTTPClientSpy()
         let sut = RemoteFeedLoader(client: client)
         sut.load()
         
         XCTAssertNotNil(client.requestedUrl)
         
     }
     

}
