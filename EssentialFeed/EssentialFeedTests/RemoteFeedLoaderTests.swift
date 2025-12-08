//
//  RemoteFeedLoaderTests.swift
//  EssentialFeedTests
//
//  Created by Sahana Pachimatla on 12/7/25.
//

import XCTest

class RemoteFeedLoader{
    let client : HTTPClient
    let url : URL
    
    init(url: URL = URL(string: "https://dummyjson.com/")!, client: HTTPClient){
        self.client = client
        self.url = url
    }
    func load(){
        client.get(from: url)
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
         
         _ = RemoteFeedLoader(client: client)
         
         XCTAssertNil(client.requestedUrl)
     }
     
     func test_load_withURLRequested() {
         let url = URL(string :"https://1-given.com")!
         let client = HTTPClientSpy()
         let sut = RemoteFeedLoader(url: url, client: client)
         sut.load()
         
         XCTAssertEqual(client.requestedUrl, url)
         
     }
     

}
