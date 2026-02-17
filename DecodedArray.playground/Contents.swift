import Foundation

struct DynamicCodingKeys: CodingKey {

    // Use for string-keyed dictionary
    var stringValue: String
    init?(stringValue: String) {
        self.stringValue = stringValue
    }

    // Use for integer-keyed dictionary
    var intValue: Int?
    init?(intValue: Int) {
        // We are not using this, thus just return nil
        return nil
    }
}

struct DecodedArray<T: Decodable>: Decodable {

    typealias DecodedArrayType = [T]

    var array: DecodedArrayType

    init(from decoder: Decoder) throws {

        let container = try decoder.container(keyedBy: DynamicCodingKeys.self)

        var tempArray = DecodedArrayType()
        for key in container.allKeys {
            let nestedDecoder = try container.superDecoder(forKey: key)
            let decodedObject = try T(from: nestedDecoder)
            tempArray.append(decodedObject)
        }

        array = tempArray
    }
}


//let json = """
//    {
//        "Product Badges": [
//            {
//                "name": {
//                    "default": "Inflight Exclusives"
//                },
//                "filterId": "2",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/4cf755140aac1d2a.png",
//                "include": true
//            },
//            {
//                "name": {
//                    "default": "New On Board"
//                },
//                "filterId": "3",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/5b7f01e6a418aa60.png",
//                "include": true
//            },
//            {
//                "name": {
//                    "default": "Emirates Exclusive"
//                },
//                "filterId": "4",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/3190433543219d1d.png",
//                "include": true
//            },
//            {
//                "name": {
//                    "default": "Budget Parfums"
//                },
//                "filterId": "5",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/1c47887c9e14e8b4.png",
//                "include": true
//            },
//            {
//                "name": {
//                    "default": "Gifts under 50 Dollars"
//                },
//                "filterId": "6",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/15bba40035a86c1e.png",
//                "include": true
//            },
//            {
//                "name": {
//                    "default": "Gifts for her"
//                },
//                "filterId": "7",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/a1b3473584f65b8d.png",
//                "include": true
//            },
//            {
//                "name": {
//                    "default": "Gifts for him"
//                },
//                "filterId": "8",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/9111391112bd8801.png",
//                "include": true
//            }
//        ],
//        "Allergens": [
//            {
//                "name": {
//                    "default": "Peanuts"
//                },
//                "filterId": "9",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/d5129b7360b2a064.png",
//                "include": false
//            },
//            {
//                "name": {
//                    "default": "Gluten"
//                },
//                "filterId": "10",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/9e0265dcebb527b1.png",
//                "include": false
//            }
//        ],
//        "Religions": [
//            {
//                "name": {
//                    "default": "Halal"
//                },
//                "filterId": "19",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/09d05231c8892b8f.png",
//                "include": true
//            },
//            {
//                "name": {
//                    "default": "kosher"
//                },
//                "filterId": "24",
//                "icon": "https://erp.latest.uae.omnevo.cloud/input/filters/1e4dcbbae8844ec8.png",
//                "include": true
//            }
//        ]
//    }
//    """.data(using: .utf8)!
//
//struct Filter: Identifiable, Decodable {
//    let id: String
//    let name: String
//    let icon: URL
//    let include: Bool
//    let category: String
//
//    enum CodingKeys: String, CodingKey {
//        case id = "filterId"
//        case name = "name"
//        case icon
//        case include
//    }
//
//    enum NameKeys: String, CodingKey {
//        case `default`
//    }
//
//    init(from decoder: Decoder) throws {
//        let container = try decoder.container(keyedBy: CodingKeys.self)
//
//        id = try container.decode(String.self, forKey: CodingKeys.id)
//        icon = try container.decode(URL.self, forKey: CodingKeys.icon)
//        include = try container.decode(Bool.self, forKey: CodingKeys.include)
//        category = container.codingPath.first!.stringValue
//        name = try container.decode(NestedKey<String>.self, forKey: .name).wrappedValue
//    }
//}
//
//let filters = try JSONDecoder().decode(DecodedArray<[Filter]>.self, from: json)
//print(filters)



//let json = """
//        {
//                "tiPrc": {
//                    "AED": 1075,
//                    "USD": 295
//                },
//                "catalogPrices": {
//                    "4": {
//                        "AED": 2000
//                    },
//                    "1": {
//                        "AED": 500
//                    }
//                },
//                "displayOrder": [
//                    {
//                        "catalogueId": "1",
//                        "position": 8
//                    },
//                    {
//                        "catalogueId": "4",
//                        "position": 1
//                    }
//                ]
//            }
//    """.data(using: .utf8)!

//struct Product: Decodable {
//    let tiPrc: [String: Double]
//    let displayOrder: [ProductDisplay]
//    private(set) var catalogPrices: [CatalogPrice]
//
//    enum CodingKeys: String, CodingKey {
//        case tiPrc
//        case catalogPrices
//        case displayOrder
//    }
//
//    init(from decoder: Decoder) throws {
//        let container = try decoder.container(keyedBy: CodingKeys.self)
//
//        tiPrc = try container.decode([String: Double].self, forKey: .tiPrc)
//        displayOrder = try container.decode([ProductDisplay].self, forKey: .displayOrder)
//        catalogPrices = try container.decode(DecodedArray<CatalogPrice>.self, forKey: .catalogPrices).array
//    }
//}
//
//struct CatalogPrice: Decodable {
//    let catalogId: String
//    let price: [String: Double]
//
//    enum CodingKeys: CodingKey {
//        case catalogId
//        case price
//    }
//
//    init(from decoder: any Decoder) throws {
//        let container = try decoder.container(keyedBy: DynamicCodingKeys.self)
//
//        var tmpProductPrices = [String: Double]()
//        for key in container.allKeys {
//            let price = try container.decode(Double.self, forKey: key)
//            tmpProductPrices[key.stringValue] = price
//        }
//
//        // Extracting catalogId from the coding path
//        self.catalogId = container.codingPath.last!.stringValue
//        self.price = tmpProductPrices
//    }
//}
//
//struct ProductDisplay: Codable {
//    let catalogueId: String
//    let position: Int
//}
//
//let product = try JSONDecoder().decode(Product.self, from: json)
//
//dump(product)




let json = """
{
    "ABJ-ACC": {
        "BULKHEAD_SEATS": {
            "AED": 103.5,
            "USD": 28.181999999999999
        },
        "EXTRA_LEGROOM_SEAT": {
            "AED": 117,
            "USD": 31.857900000000001
        },
        "Upgrade_Y-J": {
            "AED": 1836.5,
            "USD": 500
        },
        "Upgrade_J-F": {
            "AED": 7346,
            "USD": 2000
        }
    },
    "ABV-DXB": {
        "BULKHEAD_SEATS": {
            "AED": 310.5,
            "USD": 84.546000000000006
        },
        "EXTRA_LEGROOM_SEAT": {
            "AED": 351,
            "USD": 95.573800000000006
        },
        "Upgrade_Y-J": {
            "AED": 5142.1999999999998,
            "USD": 1400
        },
        "Upgrade_J-F": {
            "AED": 11019,
            "USD": 3000
        }
    }
}
""".data(using: .utf8)!

struct UpgradeResponse: Decodable {

    let route: String
    let products: [ProductPrice]

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: DynamicCodingKeys.self)

        var tempArray = [ProductPrice]()
        for key in container.allKeys {
            let decodedObject = try container.decode(ProductPrice.self, forKey: DynamicCodingKeys(stringValue: key.stringValue)!)
            tempArray.append(decodedObject)
        }

        route = container.codingPath.last!.stringValue
        products = tempArray
    }

    struct ProductPrice: Decodable {
        let id: String
        let price: [String: Double]

        init(from decoder: any Decoder) throws {
            let container = try decoder.container(keyedBy: DynamicCodingKeys.self)

            var tmpProductPrices = [String: Double]()
            for key in container.allKeys {
                let price = try container.decode(Double.self, forKey: key)
                tmpProductPrices[key.stringValue] = price
            }

            self.id = container.codingPath.last!.stringValue
            self.price = tmpProductPrices
        }
    }
}

let response = try JSONDecoder().decode(DecodedArray<UpgradeResponse>.self, from: json).array

dump(response)
