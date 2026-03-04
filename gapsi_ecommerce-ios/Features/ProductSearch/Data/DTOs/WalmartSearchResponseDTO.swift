//
//  WalmartSearchResponseDTO.swift
//  gapsi_ecommerce-ios
//
//  Created by Jorge Luis Rivera on 04/03/26.
//

import Foundation

struct WalmartSearchResponseDTO: Decodable {
    let item: ItemDTO

    struct ItemDTO: Decodable {
        let props: PropsDTO
    }

    struct PropsDTO: Decodable {
        let pageProps: PagePropsDTO
    }

    struct PagePropsDTO: Decodable {
        let initialData: InitialDataDTO
    }

    struct InitialDataDTO: Decodable {
        let searchResult: SearchResultDTO
    }

    struct SearchResultDTO: Decodable {
        let itemStacks: [ItemStackDTO]
        let paginationV2: PaginationDTO
    }

    struct ItemStackDTO: Decodable {
        let items: [ProductDTO]
    }

    struct PaginationDTO: Decodable {
        let maxPage: Int
    }
}
