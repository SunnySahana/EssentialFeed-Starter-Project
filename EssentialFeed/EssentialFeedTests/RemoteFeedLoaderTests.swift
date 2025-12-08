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

 class RemoteFeedLoaderTests: XCTestCase {

     func test_init_withNoURLRequested() {
         let (_, client) = makeSUV()
         
         XCTAssertNil(client.requestedUrl)
     }
     
     func test_load_withURLRequested() {
         let url = URL(string :"https://1-given.com")!
         let (sut, client) = makeSUV()
         sut.load()
         
         XCTAssertEqual(client.requestedUrl, url)
         
     }
     
     //helpers
     
     private func makeSUV(url: URL = URL(string :"https://1-given.com")!) -> (RemoteFeedLoader, HTTPClientSpy){
         let client = HTTPClientSpy()
         let sut = RemoteFeedLoader(url: url, client: client)
         
         return (sut,client)
         
     }
     
     private class HTTPClientSpy : HTTPClient{
         
         var requestedUrl : URL?
         func get(from url : URL){
             requestedUrl = url
         }
         
        
     }

     

}
