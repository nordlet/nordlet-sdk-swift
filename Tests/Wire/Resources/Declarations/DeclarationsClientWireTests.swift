import Foundation
import Testing
import Api

@Suite("DeclarationsClient Wire Tests") struct DeclarationsClientWireTests {
    @Test func ltIntrastatCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "flow": "arrivals",
                  "referencePeriod": "referencePeriod",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "rows": [
                    {
                      "itemNumber": 1000000,
                      "cnCode": "cnCode",
                      "description": "description",
                      "transactionNature": "transactionNature",
                      "deliveryTerms": "deliveryTerms",
                      "transportMode": "transportMode",
                      "regionCode": "regionCode",
                      "country": "country",
                      "originCountry": "originCountry",
                      "partnerVat": "partnerVat",
                      "netMassKg": "netMassKg",
                      "supplementaryUnit": "supplementaryUnit",
                      "supplementaryQty": "supplementaryQty",
                      "invoicedValue": "invoicedValue",
                      "statisticalValue": "statisticalValue"
                    }
                  ],
                  "totals": {
                    "invoicedValue": "invoicedValue",
                    "statisticalValue": "statisticalValue",
                    "netMassKg": "netMassKg",
                    "lines": 1000000
                  },
                  "counts": {
                    "invoices": 1000000,
                    "linesIncluded": 1000000,
                    "linesSkipped": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIntrastatComputeDeclarationsResponse(
            flow: .arrivals,
            referencePeriod: "referencePeriod",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            rows: [
                LtIntrastatComputeDeclarationsResponseRowsItem(
                    itemNumber: 1000000,
                    cnCode: "cnCode",
                    description: Nullable<String>.value("description"),
                    transactionNature: "transactionNature",
                    deliveryTerms: Nullable<String>.value("deliveryTerms"),
                    transportMode: Nullable<String>.value("transportMode"),
                    regionCode: Nullable<String>.value("regionCode"),
                    country: "country",
                    originCountry: Nullable<String>.value("originCountry"),
                    partnerVat: Nullable<String>.value("partnerVat"),
                    netMassKg: "netMassKg",
                    supplementaryUnit: Nullable<String>.value("supplementaryUnit"),
                    supplementaryQty: Nullable<String>.value("supplementaryQty"),
                    invoicedValue: "invoicedValue",
                    statisticalValue: "statisticalValue"
                )
            ],
            totals: LtIntrastatComputeDeclarationsResponseTotals(
                invoicedValue: "invoicedValue",
                statisticalValue: "statisticalValue",
                netMassKg: "netMassKg",
                lines: 1000000
            ),
            counts: LtIntrastatComputeDeclarationsResponseCounts(
                invoices: 1000000,
                linesIncluded: 1000000,
                linesSkipped: 1000000
            ),
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIntrastatCompute(
            request: .init(
                year: 1000000,
                month: 1000000,
                flow: .arrivals
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIntrastatCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "flow": "arrivals",
                  "referencePeriod": "referencePeriod",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "fileName": "fileName",
                  "fileId": "x",
                  "rows": [
                    {
                      "itemNumber": 1000000,
                      "cnCode": "cnCode",
                      "description": "description",
                      "transactionNature": "transactionNature",
                      "deliveryTerms": "deliveryTerms",
                      "transportMode": "transportMode",
                      "regionCode": "regionCode",
                      "country": "country",
                      "originCountry": "originCountry",
                      "partnerVat": "partnerVat",
                      "netMassKg": "netMassKg",
                      "supplementaryUnit": "supplementaryUnit",
                      "supplementaryQty": "supplementaryQty",
                      "invoicedValue": "invoicedValue",
                      "statisticalValue": "statisticalValue"
                    },
                    {
                      "itemNumber": 1000000,
                      "cnCode": "cnCode",
                      "description": "description",
                      "transactionNature": "transactionNature",
                      "deliveryTerms": "deliveryTerms",
                      "transportMode": "transportMode",
                      "regionCode": "regionCode",
                      "country": "country",
                      "originCountry": "originCountry",
                      "partnerVat": "partnerVat",
                      "netMassKg": "netMassKg",
                      "supplementaryUnit": "supplementaryUnit",
                      "supplementaryQty": "supplementaryQty",
                      "invoicedValue": "invoicedValue",
                      "statisticalValue": "statisticalValue"
                    }
                  ],
                  "totals": {
                    "invoicedValue": "invoicedValue",
                    "statisticalValue": "statisticalValue",
                    "netMassKg": "netMassKg",
                    "lines": 1000000
                  },
                  "counts": {
                    "invoices": 1000000,
                    "linesIncluded": 1000000,
                    "linesSkipped": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIntrastatComputeDeclarationsResponse(
            flow: .arrivals,
            referencePeriod: "referencePeriod",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            rows: [
                LtIntrastatComputeDeclarationsResponseRowsItem(
                    itemNumber: 1000000,
                    cnCode: "cnCode",
                    description: Nullable<String>.value("description"),
                    transactionNature: "transactionNature",
                    deliveryTerms: Nullable<String>.value("deliveryTerms"),
                    transportMode: Nullable<String>.value("transportMode"),
                    regionCode: Nullable<String>.value("regionCode"),
                    country: "country",
                    originCountry: Nullable<String>.value("originCountry"),
                    partnerVat: Nullable<String>.value("partnerVat"),
                    netMassKg: "netMassKg",
                    supplementaryUnit: Nullable<String>.value("supplementaryUnit"),
                    supplementaryQty: Nullable<String>.value("supplementaryQty"),
                    invoicedValue: "invoicedValue",
                    statisticalValue: "statisticalValue"
                ),
                LtIntrastatComputeDeclarationsResponseRowsItem(
                    itemNumber: 1000000,
                    cnCode: "cnCode",
                    description: Nullable<String>.value("description"),
                    transactionNature: "transactionNature",
                    deliveryTerms: Nullable<String>.value("deliveryTerms"),
                    transportMode: Nullable<String>.value("transportMode"),
                    regionCode: Nullable<String>.value("regionCode"),
                    country: "country",
                    originCountry: Nullable<String>.value("originCountry"),
                    partnerVat: Nullable<String>.value("partnerVat"),
                    netMassKg: "netMassKg",
                    supplementaryUnit: Nullable<String>.value("supplementaryUnit"),
                    supplementaryQty: Nullable<String>.value("supplementaryQty"),
                    invoicedValue: "invoicedValue",
                    statisticalValue: "statisticalValue"
                )
            ],
            totals: LtIntrastatComputeDeclarationsResponseTotals(
                invoicedValue: "invoicedValue",
                statisticalValue: "statisticalValue",
                netMassKg: "netMassKg",
                lines: 1000000
            ),
            counts: LtIntrastatComputeDeclarationsResponseCounts(
                invoices: 1000000,
                linesIncluded: 1000000,
                linesSkipped: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIntrastatCompute(
            request: .init(
                year: 1000000,
                month: 1000000,
                flow: .arrivals
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIvazGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "counts": {
                    "documents": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIvazGenerateDeclarationsResponse(
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            counts: LtIvazGenerateDeclarationsResponseCounts(
                documents: 1000000
            ),
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIvazGenerate(
            request: .init(waybillIds: [
                "waybillIds"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIvazGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "fileId": "x",
                  "counts": {
                    "documents": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIvazGenerateDeclarationsResponse(
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            counts: LtIvazGenerateDeclarationsResponseCounts(
                documents: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIvazGenerate(
            request: .init(waybillIds: [
                "waybillIds",
                "waybillIds"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIntrastatObligation1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "isVatPayer": true,
                  "notes": [
                    "notes"
                  ],
                  "thresholds": {
                    "arrivalsReporting": "arrivalsReporting",
                    "dispatchesReporting": "dispatchesReporting",
                    "arrivalsStatistical": "arrivalsStatistical",
                    "dispatchesStatistical": "dispatchesStatistical"
                  },
                  "arrivals": {
                    "previousYearValue": "previousYearValue",
                    "obligatedFromMonth": 1000000,
                    "statisticalValueRequired": true,
                    "monthly": [
                      {
                        "month": 1000000,
                        "value": "value",
                        "cumulative": "cumulative"
                      }
                    ]
                  },
                  "dispatches": {
                    "previousYearValue": "previousYearValue",
                    "obligatedFromMonth": 1000000,
                    "statisticalValueRequired": true,
                    "monthly": [
                      {
                        "month": 1000000,
                        "value": "value",
                        "cumulative": "cumulative"
                      }
                    ]
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIntrastatObligationDeclarationsResponse(
            year: 1000000,
            isVatPayer: true,
            notes: [
                "notes"
            ],
            thresholds: LtIntrastatObligationDeclarationsResponseThresholds(
                arrivalsReporting: "arrivalsReporting",
                dispatchesReporting: "dispatchesReporting",
                arrivalsStatistical: "arrivalsStatistical",
                dispatchesStatistical: "dispatchesStatistical"
            ),
            arrivals: LtIntrastatObligationDeclarationsResponseArrivals(
                previousYearValue: "previousYearValue",
                obligatedFromMonth: Nullable<Int64>.value(1000000),
                statisticalValueRequired: true,
                monthly: [
                    LtIntrastatObligationDeclarationsResponseArrivalsMonthlyItem(
                        month: 1000000,
                        value: "value",
                        cumulative: "cumulative"
                    )
                ]
            ),
            dispatches: LtIntrastatObligationDeclarationsResponseDispatches(
                previousYearValue: "previousYearValue",
                obligatedFromMonth: Nullable<Int64>.value(1000000),
                statisticalValueRequired: true,
                monthly: [
                    LtIntrastatObligationDeclarationsResponseDispatchesMonthlyItem(
                        month: 1000000,
                        value: "value",
                        cumulative: "cumulative"
                    )
                ]
            )
        )
        let response = try await client.declarations.ltIntrastatObligation(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIntrastatObligation2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "isVatPayer": true,
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "thresholds": {
                    "arrivalsReporting": "arrivalsReporting",
                    "dispatchesReporting": "dispatchesReporting",
                    "arrivalsStatistical": "arrivalsStatistical",
                    "dispatchesStatistical": "dispatchesStatistical"
                  },
                  "arrivals": {
                    "previousYearValue": "previousYearValue",
                    "obligatedFromMonth": 1000000,
                    "statisticalValueRequired": true,
                    "monthly": [
                      {
                        "month": 1000000,
                        "value": "value",
                        "cumulative": "cumulative"
                      },
                      {
                        "month": 1000000,
                        "value": "value",
                        "cumulative": "cumulative"
                      }
                    ]
                  },
                  "dispatches": {
                    "previousYearValue": "previousYearValue",
                    "obligatedFromMonth": 1000000,
                    "statisticalValueRequired": true,
                    "monthly": [
                      {
                        "month": 1000000,
                        "value": "value",
                        "cumulative": "cumulative"
                      },
                      {
                        "month": 1000000,
                        "value": "value",
                        "cumulative": "cumulative"
                      }
                    ]
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIntrastatObligationDeclarationsResponse(
            year: 1000000,
            isVatPayer: true,
            notes: [
                "notes",
                "notes"
            ],
            thresholds: LtIntrastatObligationDeclarationsResponseThresholds(
                arrivalsReporting: "arrivalsReporting",
                dispatchesReporting: "dispatchesReporting",
                arrivalsStatistical: "arrivalsStatistical",
                dispatchesStatistical: "dispatchesStatistical"
            ),
            arrivals: LtIntrastatObligationDeclarationsResponseArrivals(
                previousYearValue: "previousYearValue",
                obligatedFromMonth: Nullable<Int64>.value(1000000),
                statisticalValueRequired: true,
                monthly: [
                    LtIntrastatObligationDeclarationsResponseArrivalsMonthlyItem(
                        month: 1000000,
                        value: "value",
                        cumulative: "cumulative"
                    ),
                    LtIntrastatObligationDeclarationsResponseArrivalsMonthlyItem(
                        month: 1000000,
                        value: "value",
                        cumulative: "cumulative"
                    )
                ]
            ),
            dispatches: LtIntrastatObligationDeclarationsResponseDispatches(
                previousYearValue: "previousYearValue",
                obligatedFromMonth: Nullable<Int64>.value(1000000),
                statisticalValueRequired: true,
                monthly: [
                    LtIntrastatObligationDeclarationsResponseDispatchesMonthlyItem(
                        month: 1000000,
                        value: "value",
                        cumulative: "cumulative"
                    ),
                    LtIntrastatObligationDeclarationsResponseDispatchesMonthlyItem(
                        month: 1000000,
                        value: "value",
                        cumulative: "cumulative"
                    )
                ]
            )
        )
        let response = try await client.declarations.ltIntrastatObligation(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIsafGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "counts": {
                    "salesInvoices": 1000000,
                    "purchaseInvoices": 1000000,
                    "customers": 1000000,
                    "suppliers": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIsafGenerateDeclarationsResponse(
            fileName: "fileName",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            counts: LtIsafGenerateDeclarationsResponseCounts(
                salesInvoices: 1000000,
                purchaseInvoices: 1000000,
                customers: 1000000,
                suppliers: 1000000
            ),
            warnings: [
                "warnings"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIsafGenerate(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIsafGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "counts": {
                    "salesInvoices": 1000000,
                    "purchaseInvoices": 1000000,
                    "customers": 1000000,
                    "suppliers": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIsafGenerateDeclarationsResponse(
            fileName: "fileName",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            counts: LtIsafGenerateDeclarationsResponseCounts(
                salesInvoices: 1000000,
                purchaseInvoices: 1000000,
                customers: 1000000,
                suppliers: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIsafGenerate(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltFr0600Compute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "deductionPercent": 1000000,
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "breakdown": [
                    {
                      "direction": "sales",
                      "taxCode": "taxCode",
                      "net": "net",
                      "vat": "vat",
                      "taxableFields": [
                        "taxableFields"
                      ],
                      "vatFields": [
                        "vatFields"
                      ]
                    }
                  ],
                  "counts": {
                    "salesInvoices": 1000000,
                    "purchaseInvoices": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtFr0600ComputeDeclarationsResponse(
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            deductionPercent: 1000000,
            fields: [
                LtFr0600ComputeDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            breakdown: [
                LtFr0600ComputeDeclarationsResponseBreakdownItem(
                    direction: .sales,
                    taxCode: Nullable<String>.value("taxCode"),
                    net: "net",
                    vat: "vat",
                    taxableFields: [
                        "taxableFields"
                    ],
                    vatFields: [
                        "vatFields"
                    ]
                )
            ],
            counts: LtFr0600ComputeDeclarationsResponseCounts(
                salesInvoices: 1000000,
                purchaseInvoices: 1000000
            ),
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.ltFr0600Compute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltFr0600Compute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "deductionPercent": 1000000,
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "breakdown": [
                    {
                      "direction": "sales",
                      "taxCode": "taxCode",
                      "net": "net",
                      "vat": "vat",
                      "taxableFields": [
                        "taxableFields",
                        "taxableFields"
                      ],
                      "vatFields": [
                        "vatFields",
                        "vatFields"
                      ]
                    },
                    {
                      "direction": "sales",
                      "taxCode": "taxCode",
                      "net": "net",
                      "vat": "vat",
                      "taxableFields": [
                        "taxableFields",
                        "taxableFields"
                      ],
                      "vatFields": [
                        "vatFields",
                        "vatFields"
                      ]
                    }
                  ],
                  "counts": {
                    "salesInvoices": 1000000,
                    "purchaseInvoices": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtFr0600ComputeDeclarationsResponse(
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            deductionPercent: 1000000,
            fields: [
                LtFr0600ComputeDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                LtFr0600ComputeDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            breakdown: [
                LtFr0600ComputeDeclarationsResponseBreakdownItem(
                    direction: .sales,
                    taxCode: Nullable<String>.value("taxCode"),
                    net: "net",
                    vat: "vat",
                    taxableFields: [
                        "taxableFields",
                        "taxableFields"
                    ],
                    vatFields: [
                        "vatFields",
                        "vatFields"
                    ]
                ),
                LtFr0600ComputeDeclarationsResponseBreakdownItem(
                    direction: .sales,
                    taxCode: Nullable<String>.value("taxCode"),
                    net: "net",
                    vat: "vat",
                    taxableFields: [
                        "taxableFields",
                        "taxableFields"
                    ],
                    vatFields: [
                        "vatFields",
                        "vatFields"
                    ]
                )
            ],
            counts: LtFr0600ComputeDeclarationsResponseCounts(
                salesInvoices: 1000000,
                purchaseInvoices: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.ltFr0600Compute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltGpm313Compute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "declarationYear": 1000000,
                  "declarationMonth": 1000000,
                  "runPeriod": {
                    "year": 1000000,
                    "month": 1000000
                  },
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtGpm313ComputeDeclarationsResponse(
            declarationYear: 1000000,
            declarationMonth: 1000000,
            runPeriod: Nullable<LtGpm313ComputeDeclarationsResponseRunPeriod>.value(LtGpm313ComputeDeclarationsResponseRunPeriod(
                year: 1000000,
                month: 1000000
            )),
            fields: [
                LtGpm313ComputeDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.ltGpm313Compute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltGpm313Compute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "declarationYear": 1000000,
                  "declarationMonth": 1000000,
                  "runPeriod": {
                    "year": 1000000,
                    "month": 1000000
                  },
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtGpm313ComputeDeclarationsResponse(
            declarationYear: 1000000,
            declarationMonth: 1000000,
            runPeriod: Nullable<LtGpm313ComputeDeclarationsResponseRunPeriod>.value(LtGpm313ComputeDeclarationsResponseRunPeriod(
                year: 1000000,
                month: 1000000
            )),
            fields: [
                LtGpm313ComputeDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                LtGpm313ComputeDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.ltGpm313Compute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSamCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "insuredCount": 1000000,
                  "insuredIncomeTotal": "insuredIncomeTotal",
                  "contributionsTotal": "contributionsTotal",
                  "persons": [
                    {
                      "employeeId": "employeeId",
                      "personalCode": "personalCode",
                      "socialInsuranceNo": "socialInsuranceNo",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "insuredIncome": "insuredIncome",
                      "contributions": "contributions",
                      "tariffPercent": "tariffPercent"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSamComputeDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            insuredCount: 1000000,
            insuredIncomeTotal: "insuredIncomeTotal",
            contributionsTotal: "contributionsTotal",
            persons: [
                LtSamComputeDeclarationsResponsePersonsItem(
                    employeeId: "employeeId",
                    personalCode: Nullable<String>.value("personalCode"),
                    socialInsuranceNo: Nullable<String>.value("socialInsuranceNo"),
                    firstName: "firstName",
                    lastName: "lastName",
                    insuredIncome: "insuredIncome",
                    contributions: "contributions",
                    tariffPercent: "tariffPercent"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.ltSamCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSamCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "insuredCount": 1000000,
                  "insuredIncomeTotal": "insuredIncomeTotal",
                  "contributionsTotal": "contributionsTotal",
                  "persons": [
                    {
                      "employeeId": "x",
                      "personalCode": "personalCode",
                      "socialInsuranceNo": "socialInsuranceNo",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "insuredIncome": "insuredIncome",
                      "contributions": "contributions",
                      "tariffPercent": "tariffPercent"
                    },
                    {
                      "employeeId": "x",
                      "personalCode": "personalCode",
                      "socialInsuranceNo": "socialInsuranceNo",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "insuredIncome": "insuredIncome",
                      "contributions": "contributions",
                      "tariffPercent": "tariffPercent"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSamComputeDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            insuredCount: 1000000,
            insuredIncomeTotal: "insuredIncomeTotal",
            contributionsTotal: "contributionsTotal",
            persons: [
                LtSamComputeDeclarationsResponsePersonsItem(
                    employeeId: "x",
                    personalCode: Nullable<String>.value("personalCode"),
                    socialInsuranceNo: Nullable<String>.value("socialInsuranceNo"),
                    firstName: "firstName",
                    lastName: "lastName",
                    insuredIncome: "insuredIncome",
                    contributions: "contributions",
                    tariffPercent: "tariffPercent"
                ),
                LtSamComputeDeclarationsResponsePersonsItem(
                    employeeId: "x",
                    personalCode: Nullable<String>.value("personalCode"),
                    socialInsuranceNo: Nullable<String>.value("socialInsuranceNo"),
                    firstName: "firstName",
                    lastName: "lastName",
                    insuredIncome: "insuredIncome",
                    contributions: "contributions",
                    tariffPercent: "tariffPercent"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.ltSamCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSdGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "type": "1-SD",
                  "fromDate": "2026-07-01",
                  "toDate": "2026-07-01",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "contractId": "contractId",
                      "contractNo": "contractNo",
                      "personalCode": "personalCode",
                      "socialInsuranceNo": "socialInsuranceNo",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "date": "2026-07-01",
                      "professionCode": "professionCode",
                      "endReason": "endReason",
                      "finalInsuredIncome": "finalInsuredIncome",
                      "finalContributions": "finalContributions"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSdGenerateDeclarationsResponse(
            type: .oneSd,
            fromDate: CalendarDate("2026-07-01")!,
            toDate: CalendarDate("2026-07-01")!,
            rows: [
                LtSdGenerateDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    contractId: "contractId",
                    contractNo: "contractNo",
                    personalCode: Nullable<String>.value("personalCode"),
                    socialInsuranceNo: Nullable<String>.value("socialInsuranceNo"),
                    firstName: "firstName",
                    lastName: "lastName",
                    date: CalendarDate("2026-07-01")!,
                    professionCode: Nullable<String>.value("professionCode"),
                    endReason: Nullable<String>.value("endReason"),
                    finalInsuredIncome: Nullable<String>.value("finalInsuredIncome"),
                    finalContributions: Nullable<String>.value("finalContributions")
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.ltSdGenerate(
            request: .init(
                type: .oneSd,
                fromDate: CalendarDate("2026-07-01")!,
                toDate: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSdGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "type": "1-SD",
                  "fromDate": "2023-01-15",
                  "toDate": "2023-01-15",
                  "rows": [
                    {
                      "employeeId": "x",
                      "contractId": "x",
                      "contractNo": "contractNo",
                      "personalCode": "personalCode",
                      "socialInsuranceNo": "socialInsuranceNo",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "date": "2023-01-15",
                      "professionCode": "professionCode",
                      "endReason": "endReason",
                      "finalInsuredIncome": "finalInsuredIncome",
                      "finalContributions": "finalContributions"
                    },
                    {
                      "employeeId": "x",
                      "contractId": "x",
                      "contractNo": "contractNo",
                      "personalCode": "personalCode",
                      "socialInsuranceNo": "socialInsuranceNo",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "date": "2023-01-15",
                      "professionCode": "professionCode",
                      "endReason": "endReason",
                      "finalInsuredIncome": "finalInsuredIncome",
                      "finalContributions": "finalContributions"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSdGenerateDeclarationsResponse(
            type: .oneSd,
            fromDate: CalendarDate("2023-01-15")!,
            toDate: CalendarDate("2023-01-15")!,
            rows: [
                LtSdGenerateDeclarationsResponseRowsItem(
                    employeeId: "x",
                    contractId: "x",
                    contractNo: "contractNo",
                    personalCode: Nullable<String>.value("personalCode"),
                    socialInsuranceNo: Nullable<String>.value("socialInsuranceNo"),
                    firstName: "firstName",
                    lastName: "lastName",
                    date: CalendarDate("2023-01-15")!,
                    professionCode: Nullable<String>.value("professionCode"),
                    endReason: Nullable<String>.value("endReason"),
                    finalInsuredIncome: Nullable<String>.value("finalInsuredIncome"),
                    finalContributions: Nullable<String>.value("finalContributions")
                ),
                LtSdGenerateDeclarationsResponseRowsItem(
                    employeeId: "x",
                    contractId: "x",
                    contractNo: "contractNo",
                    personalCode: Nullable<String>.value("personalCode"),
                    socialInsuranceNo: Nullable<String>.value("socialInsuranceNo"),
                    firstName: "firstName",
                    lastName: "lastName",
                    date: CalendarDate("2023-01-15")!,
                    professionCode: Nullable<String>.value("professionCode"),
                    endReason: Nullable<String>.value("endReason"),
                    finalInsuredIncome: Nullable<String>.value("finalInsuredIncome"),
                    finalContributions: Nullable<String>.value("finalContributions")
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.ltSdGenerate(
            request: .init(
                type: .oneSd,
                fromDate: CalendarDate("2023-01-15")!,
                toDate: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSaftGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "counts": {
                    "accounts": 1000000,
                    "customers": 1000000,
                    "suppliers": 1000000,
                    "glTransactions": 1000000,
                    "salesInvoices": 1000000,
                    "purchaseInvoices": 1000000,
                    "payments": 1000000,
                    "stockMovements": 1000000,
                    "assetTransactions": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSaftGenerateDeclarationsResponse(
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            counts: LtSaftGenerateDeclarationsResponseCounts(
                accounts: 1000000,
                customers: 1000000,
                suppliers: 1000000,
                glTransactions: 1000000,
                salesInvoices: 1000000,
                purchaseInvoices: 1000000,
                payments: 1000000,
                stockMovements: 1000000,
                assetTransactions: 1000000
            ),
            warnings: [
                "warnings"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltSaftGenerate(
            request: .init(
                fromDate: CalendarDate("2026-07-01")!,
                toDate: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSaftGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "fileId": "x",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "counts": {
                    "accounts": 1000000,
                    "customers": 1000000,
                    "suppliers": 1000000,
                    "glTransactions": 1000000,
                    "salesInvoices": 1000000,
                    "purchaseInvoices": 1000000,
                    "payments": 1000000,
                    "stockMovements": 1000000,
                    "assetTransactions": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSaftGenerateDeclarationsResponse(
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            counts: LtSaftGenerateDeclarationsResponseCounts(
                accounts: 1000000,
                customers: 1000000,
                suppliers: 1000000,
                glTransactions: 1000000,
                salesInvoices: 1000000,
                purchaseInvoices: 1000000,
                payments: 1000000,
                stockMovements: 1000000,
                assetTransactions: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltSaftGenerate(
            request: .init(
                fromDate: CalendarDate("2023-01-15")!,
                toDate: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIvazAmend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "counts": {
                    "documents": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIvazAmendDeclarationsResponse(
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            counts: LtIvazAmendDeclarationsResponseCounts(
                documents: 1000000
            ),
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIvazAmend(
            request: .init(waybillIds: [
                "waybillIds"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIvazAmend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "fileId": "x",
                  "counts": {
                    "documents": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIvazAmendDeclarationsResponse(
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            counts: LtIvazAmendDeclarationsResponseCounts(
                documents: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIvazAmend(
            request: .init(waybillIds: [
                "waybillIds",
                "waybillIds"
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIvazCancel1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "counts": {
                    "documents": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIvazCancelDeclarationsResponse(
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            counts: LtIvazCancelDeclarationsResponseCounts(
                documents: 1000000
            ),
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIvazCancel(
            request: .init(entries: [
                LtIvazCancelDeclarationsRequestEntriesItem(
                    waybillId: "waybillId",
                    reason: .one
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltIvazCancel2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "fileId": "x",
                  "counts": {
                    "documents": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "xml": "xml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtIvazCancelDeclarationsResponse(
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            counts: LtIvazCancelDeclarationsResponseCounts(
                documents: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            xml: "xml"
        )
        let response = try await client.declarations.ltIvazCancel(
            request: .init(entries: [
                LtIvazCancelDeclarationsRequestEntriesItem(
                    waybillId: "x",
                    reason: .one
                ),
                LtIvazCancelDeclarationsRequestEntriesItem(
                    waybillId: "x",
                    reason: .one
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltFr0564Compute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "registrationNumber": "registrationNumber",
                  "vatCode": "vatCode",
                  "companyName": "companyName",
                  "rows": [
                    {
                      "vatCode": "vatCode",
                      "partnerName": "partnerName",
                      "countryCode": "countryCode",
                      "goods": "goods",
                      "triangular": "triangular",
                      "services": "services"
                    }
                  ],
                  "totals": {
                    "goods": "goods",
                    "triangular": "triangular",
                    "services": "services",
                    "rows": 1000000
                  },
                  "counts": {
                    "salesInvoices": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtFr0564ComputeDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            registrationNumber: "registrationNumber",
            vatCode: "vatCode",
            companyName: "companyName",
            rows: [
                LtFr0564ComputeDeclarationsResponseRowsItem(
                    vatCode: "vatCode",
                    partnerName: "partnerName",
                    countryCode: "countryCode",
                    goods: "goods",
                    triangular: "triangular",
                    services: "services"
                )
            ],
            totals: LtFr0564ComputeDeclarationsResponseTotals(
                goods: "goods",
                triangular: "triangular",
                services: "services",
                rows: 1000000
            ),
            counts: LtFr0564ComputeDeclarationsResponseCounts(
                salesInvoices: 1000000
            ),
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ltFr0564Compute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltFr0564Compute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "registrationNumber": "registrationNumber",
                  "vatCode": "vatCode",
                  "companyName": "companyName",
                  "rows": [
                    {
                      "vatCode": "vatCode",
                      "partnerName": "partnerName",
                      "countryCode": "countryCode",
                      "goods": "goods",
                      "triangular": "triangular",
                      "services": "services"
                    },
                    {
                      "vatCode": "vatCode",
                      "partnerName": "partnerName",
                      "countryCode": "countryCode",
                      "goods": "goods",
                      "triangular": "triangular",
                      "services": "services"
                    }
                  ],
                  "totals": {
                    "goods": "goods",
                    "triangular": "triangular",
                    "services": "services",
                    "rows": 1000000
                  },
                  "counts": {
                    "salesInvoices": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtFr0564ComputeDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            registrationNumber: "registrationNumber",
            vatCode: "vatCode",
            companyName: "companyName",
            rows: [
                LtFr0564ComputeDeclarationsResponseRowsItem(
                    vatCode: "vatCode",
                    partnerName: "partnerName",
                    countryCode: "countryCode",
                    goods: "goods",
                    triangular: "triangular",
                    services: "services"
                ),
                LtFr0564ComputeDeclarationsResponseRowsItem(
                    vatCode: "vatCode",
                    partnerName: "partnerName",
                    countryCode: "countryCode",
                    goods: "goods",
                    triangular: "triangular",
                    services: "services"
                )
            ],
            totals: LtFr0564ComputeDeclarationsResponseTotals(
                goods: "goods",
                triangular: "triangular",
                services: "services",
                rows: 1000000
            ),
            counts: LtFr0564ComputeDeclarationsResponseCounts(
                salesInvoices: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ltFr0564Compute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltGpm312Compute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "payoutTiming": "same-month",
                  "payoutFrom": {
                    "year": 1000000,
                    "month": 1000000
                  },
                  "payoutTo": {
                    "year": 1000000,
                    "month": 1000000
                  },
                  "registrationNumber": "registrationNumber",
                  "companyName": "companyName",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "personalCode": "personalCode",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "paymentCode": "paymentCode",
                      "paidAmount": "paidAmount",
                      "gpmWithheld": "gpmWithheld",
                      "gpmRatePercent": "gpmRatePercent"
                    }
                  ],
                  "totals": {
                    "paidAmount": "paidAmount",
                    "gpmWithheld": "gpmWithheld",
                    "persons": 1000000
                  },
                  "runsFound": 1000000,
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtGpm312ComputeDeclarationsResponse(
            year: 1000000,
            payoutTiming: .sameMonth,
            payoutFrom: LtGpm312ComputeDeclarationsResponsePayoutFrom(
                year: 1000000,
                month: 1000000
            ),
            payoutTo: LtGpm312ComputeDeclarationsResponsePayoutTo(
                year: 1000000,
                month: 1000000
            ),
            registrationNumber: "registrationNumber",
            companyName: "companyName",
            rows: [
                LtGpm312ComputeDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    personalCode: Nullable<String>.value("personalCode"),
                    firstName: "firstName",
                    lastName: "lastName",
                    paymentCode: "paymentCode",
                    paidAmount: "paidAmount",
                    gpmWithheld: "gpmWithheld",
                    gpmRatePercent: "gpmRatePercent"
                )
            ],
            totals: LtGpm312ComputeDeclarationsResponseTotals(
                paidAmount: "paidAmount",
                gpmWithheld: "gpmWithheld",
                persons: 1000000
            ),
            runsFound: 1000000,
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ltGpm312Compute(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltGpm312Compute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "payoutTiming": "same-month",
                  "payoutFrom": {
                    "year": 1000000,
                    "month": 1000000
                  },
                  "payoutTo": {
                    "year": 1000000,
                    "month": 1000000
                  },
                  "registrationNumber": "registrationNumber",
                  "companyName": "companyName",
                  "rows": [
                    {
                      "employeeId": "x",
                      "personalCode": "personalCode",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "paymentCode": "paymentCode",
                      "paidAmount": "paidAmount",
                      "gpmWithheld": "gpmWithheld",
                      "gpmRatePercent": "gpmRatePercent"
                    },
                    {
                      "employeeId": "x",
                      "personalCode": "personalCode",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "paymentCode": "paymentCode",
                      "paidAmount": "paidAmount",
                      "gpmWithheld": "gpmWithheld",
                      "gpmRatePercent": "gpmRatePercent"
                    }
                  ],
                  "totals": {
                    "paidAmount": "paidAmount",
                    "gpmWithheld": "gpmWithheld",
                    "persons": 1000000
                  },
                  "runsFound": 1000000,
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtGpm312ComputeDeclarationsResponse(
            year: 1000000,
            payoutTiming: .sameMonth,
            payoutFrom: LtGpm312ComputeDeclarationsResponsePayoutFrom(
                year: 1000000,
                month: 1000000
            ),
            payoutTo: LtGpm312ComputeDeclarationsResponsePayoutTo(
                year: 1000000,
                month: 1000000
            ),
            registrationNumber: "registrationNumber",
            companyName: "companyName",
            rows: [
                LtGpm312ComputeDeclarationsResponseRowsItem(
                    employeeId: "x",
                    personalCode: Nullable<String>.value("personalCode"),
                    firstName: "firstName",
                    lastName: "lastName",
                    paymentCode: "paymentCode",
                    paidAmount: "paidAmount",
                    gpmWithheld: "gpmWithheld",
                    gpmRatePercent: "gpmRatePercent"
                ),
                LtGpm312ComputeDeclarationsResponseRowsItem(
                    employeeId: "x",
                    personalCode: Nullable<String>.value("personalCode"),
                    firstName: "firstName",
                    lastName: "lastName",
                    paymentCode: "paymentCode",
                    paidAmount: "paidAmount",
                    gpmWithheld: "gpmWithheld",
                    gpmRatePercent: "gpmRatePercent"
                )
            ],
            totals: LtGpm312ComputeDeclarationsResponseTotals(
                paidAmount: "paidAmount",
                gpmWithheld: "gpmWithheld",
                persons: 1000000
            ),
            runsFound: 1000000,
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ltGpm312Compute(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltPln204Compute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "variant": "PLN204",
                  "registrationNumber": "registrationNumber",
                  "companyName": "companyName",
                  "ratePercent": "ratePercent",
                  "rateCode": "rateCode",
                  "smallEntity": true,
                  "criteria": {
                    "netTurnover": "netTurnover",
                    "avgEmployees": 1.1
                  },
                  "totalIncome": "totalIncome",
                  "boxes": {
                    "key": "value"
                  },
                  "annexS": [
                    {
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    }
                  ],
                  "annexZ": [
                    {
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    }
                  ],
                  "lines": [
                    {
                      "key": "key",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtPln204ComputeDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            variant: .pln204,
            registrationNumber: "registrationNumber",
            companyName: "companyName",
            ratePercent: "ratePercent",
            rateCode: "rateCode",
            smallEntity: true,
            criteria: LtPln204ComputeDeclarationsResponseCriteria(
                netTurnover: "netTurnover",
                avgEmployees: 1.1
            ),
            totalIncome: "totalIncome",
            boxes: [
                "key": "value"
            ],
            annexS: [
                LtPln204ComputeDeclarationsResponseAnnexSItem(
                    code: "code",
                    amount: "amount",
                    description: "description"
                )
            ],
            annexZ: [
                LtPln204ComputeDeclarationsResponseAnnexZItem(
                    code: "code",
                    amount: "amount",
                    description: "description"
                )
            ],
            lines: [
                LtPln204ComputeDeclarationsResponseLinesItem(
                    key: "key",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ltPln204Compute(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltPln204Compute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "variant": "PLN204",
                  "registrationNumber": "registrationNumber",
                  "companyName": "companyName",
                  "ratePercent": "ratePercent",
                  "rateCode": "rateCode",
                  "smallEntity": true,
                  "criteria": {
                    "netTurnover": "netTurnover",
                    "avgEmployees": 1.1
                  },
                  "totalIncome": "totalIncome",
                  "boxes": {
                    "boxes": "boxes"
                  },
                  "annexS": [
                    {
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    },
                    {
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    }
                  ],
                  "annexZ": [
                    {
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    },
                    {
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    }
                  ],
                  "lines": [
                    {
                      "key": "key",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "key": "key",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtPln204ComputeDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            variant: .pln204,
            registrationNumber: "registrationNumber",
            companyName: "companyName",
            ratePercent: "ratePercent",
            rateCode: "rateCode",
            smallEntity: true,
            criteria: LtPln204ComputeDeclarationsResponseCriteria(
                netTurnover: "netTurnover",
                avgEmployees: 1.1
            ),
            totalIncome: "totalIncome",
            boxes: [
                "boxes": "boxes"
            ],
            annexS: [
                LtPln204ComputeDeclarationsResponseAnnexSItem(
                    code: "code",
                    amount: "amount",
                    description: "description"
                ),
                LtPln204ComputeDeclarationsResponseAnnexSItem(
                    code: "code",
                    amount: "amount",
                    description: "description"
                )
            ],
            annexZ: [
                LtPln204ComputeDeclarationsResponseAnnexZItem(
                    code: "code",
                    amount: "amount",
                    description: "description"
                ),
                LtPln204ComputeDeclarationsResponseAnnexZItem(
                    code: "code",
                    amount: "amount",
                    description: "description"
                )
            ],
            lines: [
                LtPln204ComputeDeclarationsResponseLinesItem(
                    key: "key",
                    label: "label",
                    value: "value"
                ),
                LtPln204ComputeDeclarationsResponseLinesItem(
                    key: "key",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ltPln204Compute(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euOssCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodYear": 1000000,
                  "fromDate": "2026-07-01",
                  "toDate": "2026-07-01",
                  "memberStateOfIdentification": "memberStateOfIdentification",
                  "rows": [
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "totals": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "corrections": [
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "correctionsTotal": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "periodQuarter": 1000000
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuOssComputeDeclarationsResponse(
            periodYear: 1000000,
            fromDate: CalendarDate("2026-07-01")!,
            toDate: CalendarDate("2026-07-01")!,
            memberStateOfIdentification: "memberStateOfIdentification",
            rows: [
                EuOssComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            totals: EuOssComputeDeclarationsResponseTotals(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            corrections: [
                EuOssComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            correctionsTotal: EuOssComputeDeclarationsResponseCorrectionsTotal(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            warnings: [
                "warnings"
            ],
            periodQuarter: 1000000
        )
        let response = try await client.declarations.euOssCompute(
            request: .init(
                year: 1000000,
                quarter: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euOssCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodYear": 1000000,
                  "fromDate": "2023-01-15",
                  "toDate": "2023-01-15",
                  "memberStateOfIdentification": "memberStateOfIdentification",
                  "rows": [
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    },
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "totals": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "corrections": [
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    },
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "correctionsTotal": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "periodQuarter": 1000000
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuOssComputeDeclarationsResponse(
            periodYear: 1000000,
            fromDate: CalendarDate("2023-01-15")!,
            toDate: CalendarDate("2023-01-15")!,
            memberStateOfIdentification: "memberStateOfIdentification",
            rows: [
                EuOssComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                ),
                EuOssComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            totals: EuOssComputeDeclarationsResponseTotals(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            corrections: [
                EuOssComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                ),
                EuOssComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            correctionsTotal: EuOssComputeDeclarationsResponseCorrectionsTotal(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            periodQuarter: 1000000
        )
        let response = try await client.declarations.euOssCompute(
            request: .init(
                year: 1000000,
                quarter: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euOssNonUnionCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodYear": 1000000,
                  "fromDate": "2026-07-01",
                  "toDate": "2026-07-01",
                  "memberStateOfIdentification": "memberStateOfIdentification",
                  "rows": [
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "totals": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "corrections": [
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "correctionsTotal": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "periodQuarter": 1000000
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuOssNonUnionComputeDeclarationsResponse(
            periodYear: 1000000,
            fromDate: CalendarDate("2026-07-01")!,
            toDate: CalendarDate("2026-07-01")!,
            memberStateOfIdentification: "memberStateOfIdentification",
            rows: [
                EuOssNonUnionComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            totals: EuOssNonUnionComputeDeclarationsResponseTotals(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            corrections: [
                EuOssNonUnionComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            correctionsTotal: EuOssNonUnionComputeDeclarationsResponseCorrectionsTotal(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            warnings: [
                "warnings"
            ],
            periodQuarter: 1000000
        )
        let response = try await client.declarations.euOssNonUnionCompute(
            request: .init(
                year: 1000000,
                quarter: 1000000,
                memberStateOfIdentification: .at
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euOssNonUnionCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodYear": 1000000,
                  "fromDate": "2023-01-15",
                  "toDate": "2023-01-15",
                  "memberStateOfIdentification": "memberStateOfIdentification",
                  "rows": [
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    },
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "totals": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "corrections": [
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    },
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "correctionsTotal": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "periodQuarter": 1000000
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuOssNonUnionComputeDeclarationsResponse(
            periodYear: 1000000,
            fromDate: CalendarDate("2023-01-15")!,
            toDate: CalendarDate("2023-01-15")!,
            memberStateOfIdentification: "memberStateOfIdentification",
            rows: [
                EuOssNonUnionComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                ),
                EuOssNonUnionComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            totals: EuOssNonUnionComputeDeclarationsResponseTotals(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            corrections: [
                EuOssNonUnionComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                ),
                EuOssNonUnionComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            correctionsTotal: EuOssNonUnionComputeDeclarationsResponseCorrectionsTotal(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            periodQuarter: 1000000
        )
        let response = try await client.declarations.euOssNonUnionCompute(
            request: .init(
                year: 1000000,
                quarter: 1000000,
                memberStateOfIdentification: .at
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euIossCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodYear": 1000000,
                  "fromDate": "2026-07-01",
                  "toDate": "2026-07-01",
                  "memberStateOfIdentification": "memberStateOfIdentification",
                  "rows": [
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "totals": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "corrections": [
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "correctionsTotal": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "periodMonth": 1000000
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuIossComputeDeclarationsResponse(
            periodYear: 1000000,
            fromDate: CalendarDate("2026-07-01")!,
            toDate: CalendarDate("2026-07-01")!,
            memberStateOfIdentification: "memberStateOfIdentification",
            rows: [
                EuIossComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            totals: EuIossComputeDeclarationsResponseTotals(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            corrections: [
                EuIossComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            correctionsTotal: EuIossComputeDeclarationsResponseCorrectionsTotal(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            warnings: [
                "warnings"
            ],
            periodMonth: 1000000
        )
        let response = try await client.declarations.euIossCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euIossCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodYear": 1000000,
                  "fromDate": "2023-01-15",
                  "toDate": "2023-01-15",
                  "memberStateOfIdentification": "memberStateOfIdentification",
                  "rows": [
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    },
                    {
                      "countryCode": "countryCode",
                      "rateType": "STANDARD",
                      "vatRatePercent": "vatRatePercent",
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "totals": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "corrections": [
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    },
                    {
                      "countryCode": "countryCode",
                      "periodYear": 1000000,
                      "periodQuarter": 1000000,
                      "periodMonth": 1000000,
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "documents": 1000000
                    }
                  ],
                  "correctionsTotal": {
                    "taxableAmount": "taxableAmount",
                    "vatAmount": "vatAmount"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "periodMonth": 1000000
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuIossComputeDeclarationsResponse(
            periodYear: 1000000,
            fromDate: CalendarDate("2023-01-15")!,
            toDate: CalendarDate("2023-01-15")!,
            memberStateOfIdentification: "memberStateOfIdentification",
            rows: [
                EuIossComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                ),
                EuIossComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    rateType: .standard,
                    vatRatePercent: "vatRatePercent",
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            totals: EuIossComputeDeclarationsResponseTotals(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            corrections: [
                EuIossComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                ),
                EuIossComputeDeclarationsResponseCorrectionsItem(
                    countryCode: "countryCode",
                    periodYear: 1000000,
                    periodQuarter: Nullable<Int64>.value(1000000),
                    periodMonth: Nullable<Int64>.value(1000000),
                    taxableAmount: "taxableAmount",
                    vatAmount: "vatAmount",
                    documents: 1000000
                )
            ],
            correctionsTotal: EuIossComputeDeclarationsResponseCorrectionsTotal(
                taxableAmount: "taxableAmount",
                vatAmount: "vatAmount"
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            periodMonth: 1000000
        )
        let response = try await client.declarations.euIossCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euOwnGoodsTransfersCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "fromDate": "2026-07-01",
                  "toDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "memberStateOfIdentification": "memberStateOfIdentification",
                  "currency": "currency",
                  "rows": [
                    {
                      "destinationCountryCode": "destinationCountryCode",
                      "dispatchCountryCode": "dispatchCountryCode",
                      "taxableAmount": "taxableAmount",
                      "transfers": 1000000
                    }
                  ],
                  "total": "total",
                  "transfers": [
                    {
                      "movementId": "movementId",
                      "date": "2026-07-01",
                      "itemId": "itemId",
                      "itemName": "itemName",
                      "quantity": "quantity",
                      "cost": "cost",
                      "fromCountryCode": "fromCountryCode",
                      "toCountryCode": "toCountryCode"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuOwnGoodsTransfersComputeDeclarationsResponse(
            periodYear: 1000000,
            periodMonth: 1000000,
            fromDate: CalendarDate("2026-07-01")!,
            toDate: CalendarDate("2026-07-01")!,
            dueDate: CalendarDate("2026-07-01")!,
            memberStateOfIdentification: "memberStateOfIdentification",
            currency: "currency",
            rows: [
                EuOwnGoodsTransfersComputeDeclarationsResponseRowsItem(
                    destinationCountryCode: "destinationCountryCode",
                    dispatchCountryCode: "dispatchCountryCode",
                    taxableAmount: "taxableAmount",
                    transfers: 1000000
                )
            ],
            total: "total",
            transfers: [
                EuOwnGoodsTransfersComputeDeclarationsResponseTransfersItem(
                    movementId: "movementId",
                    date: CalendarDate("2026-07-01")!,
                    itemId: "itemId",
                    itemName: "itemName",
                    quantity: "quantity",
                    cost: "cost",
                    fromCountryCode: "fromCountryCode",
                    toCountryCode: "toCountryCode"
                )
            ],
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.euOwnGoodsTransfersCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euOwnGoodsTransfersCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "fromDate": "2023-01-15",
                  "toDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "memberStateOfIdentification": "memberStateOfIdentification",
                  "currency": "currency",
                  "rows": [
                    {
                      "destinationCountryCode": "destinationCountryCode",
                      "dispatchCountryCode": "dispatchCountryCode",
                      "taxableAmount": "taxableAmount",
                      "transfers": 1000000
                    },
                    {
                      "destinationCountryCode": "destinationCountryCode",
                      "dispatchCountryCode": "dispatchCountryCode",
                      "taxableAmount": "taxableAmount",
                      "transfers": 1000000
                    }
                  ],
                  "total": "total",
                  "transfers": [
                    {
                      "movementId": "movementId",
                      "date": "2023-01-15",
                      "itemId": "itemId",
                      "itemName": "itemName",
                      "quantity": "quantity",
                      "cost": "cost",
                      "fromCountryCode": "fromCountryCode",
                      "toCountryCode": "toCountryCode"
                    },
                    {
                      "movementId": "movementId",
                      "date": "2023-01-15",
                      "itemId": "itemId",
                      "itemName": "itemName",
                      "quantity": "quantity",
                      "cost": "cost",
                      "fromCountryCode": "fromCountryCode",
                      "toCountryCode": "toCountryCode"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuOwnGoodsTransfersComputeDeclarationsResponse(
            periodYear: 1000000,
            periodMonth: 1000000,
            fromDate: CalendarDate("2023-01-15")!,
            toDate: CalendarDate("2023-01-15")!,
            dueDate: CalendarDate("2023-01-15")!,
            memberStateOfIdentification: "memberStateOfIdentification",
            currency: "currency",
            rows: [
                EuOwnGoodsTransfersComputeDeclarationsResponseRowsItem(
                    destinationCountryCode: "destinationCountryCode",
                    dispatchCountryCode: "dispatchCountryCode",
                    taxableAmount: "taxableAmount",
                    transfers: 1000000
                ),
                EuOwnGoodsTransfersComputeDeclarationsResponseRowsItem(
                    destinationCountryCode: "destinationCountryCode",
                    dispatchCountryCode: "dispatchCountryCode",
                    taxableAmount: "taxableAmount",
                    transfers: 1000000
                )
            ],
            total: "total",
            transfers: [
                EuOwnGoodsTransfersComputeDeclarationsResponseTransfersItem(
                    movementId: "movementId",
                    date: CalendarDate("2023-01-15")!,
                    itemId: "itemId",
                    itemName: "itemName",
                    quantity: "quantity",
                    cost: "cost",
                    fromCountryCode: "fromCountryCode",
                    toCountryCode: "toCountryCode"
                ),
                EuOwnGoodsTransfersComputeDeclarationsResponseTransfersItem(
                    movementId: "movementId",
                    date: CalendarDate("2023-01-15")!,
                    itemId: "itemId",
                    itemName: "itemName",
                    quantity: "quantity",
                    cost: "cost",
                    fromCountryCode: "fromCountryCode",
                    toCountryCode: "toCountryCode"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.euOwnGoodsTransfersCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euDigitalReportingList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fromDate": "2026-07-01",
                  "toDate": "2026-07-01",
                  "appliesFrom": "appliesFrom",
                  "reportTo": "reportTo",
                  "transactions": [
                    {
                      "direction": "supply",
                      "article": "262(1)(a)",
                      "documentId": "documentId",
                      "documentType": "invoice",
                      "number": "number",
                      "issueDate": "2026-07-01",
                      "partnerName": "partnerName",
                      "supplierVatNumber": "supplierVatNumber",
                      "customerVatNumber": "customerVatNumber",
                      "currency": "currency",
                      "lines": [
                        {
                          "description": "description",
                          "quantity": "quantity",
                          "unit": "unit",
                          "unitPrice": null,
                          "taxableAmount": "taxableAmount",
                          "vatRatePercent": "vatRatePercent",
                          "vatAmount": "vatAmount"
                        }
                      ],
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "exemptionReference": "exemptionReference",
                      "reverseCharge": true,
                      "correctedInvoiceNumber": "correctedInvoiceNumber",
                      "supplierAccounts": [
                        "supplierAccounts"
                      ],
                      "reportTo": "reportTo",
                      "deadline": "deadline",
                      "missing": [
                        "missing"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuDigitalReportingListDeclarationsResponse(
            fromDate: CalendarDate("2026-07-01")!,
            toDate: CalendarDate("2026-07-01")!,
            appliesFrom: "appliesFrom",
            reportTo: "reportTo",
            transactions: [
                EuDigitalReportingListDeclarationsResponseTransactionsItem(
                    direction: .supply,
                    article: .twoHundredSixtyTwo1A,
                    documentId: "documentId",
                    documentType: .invoice,
                    number: Nullable<String>.value("number"),
                    issueDate: CalendarDate("2026-07-01")!,
                    partnerName: "partnerName",
                    supplierVatNumber: Nullable<String>.value("supplierVatNumber"),
                    customerVatNumber: Nullable<String>.value("customerVatNumber"),
                    currency: "currency",
                    lines: [
                        EuDigitalReportingListDeclarationsResponseTransactionsItemLinesItem(
                            description: "description",
                            quantity: "quantity",
                            unit: "unit",
                            unitPrice: .null,
                            taxableAmount: "taxableAmount",
                            vatRatePercent: "vatRatePercent",
                            vatAmount: "vatAmount"
                        )
                    ],
                    taxableAmount: "taxableAmount",
                    vatAmount: Nullable<String>.value("vatAmount"),
                    exemptionReference: Nullable<String>.value("exemptionReference"),
                    reverseCharge: true,
                    correctedInvoiceNumber: Nullable<String>.value("correctedInvoiceNumber"),
                    supplierAccounts: [
                        "supplierAccounts"
                    ],
                    reportTo: "reportTo",
                    deadline: "deadline",
                    missing: [
                        "missing"
                    ]
                )
            ],
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.euDigitalReportingList(
            request: .init(
                fromDate: CalendarDate("2026-07-01")!,
                toDate: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euDigitalReportingList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fromDate": "2023-01-15",
                  "toDate": "2023-01-15",
                  "appliesFrom": "appliesFrom",
                  "reportTo": "reportTo",
                  "transactions": [
                    {
                      "direction": "supply",
                      "article": "262(1)(a)",
                      "documentId": "documentId",
                      "documentType": "invoice",
                      "number": "number",
                      "issueDate": "2023-01-15",
                      "partnerName": "partnerName",
                      "supplierVatNumber": "supplierVatNumber",
                      "customerVatNumber": "customerVatNumber",
                      "currency": "currency",
                      "lines": [
                        {
                          "description": "description",
                          "quantity": "quantity",
                          "unit": "unit",
                          "unitPrice": "unitPrice",
                          "taxableAmount": "taxableAmount",
                          "vatRatePercent": "vatRatePercent",
                          "vatAmount": "vatAmount"
                        },
                        {
                          "description": "description",
                          "quantity": "quantity",
                          "unit": "unit",
                          "unitPrice": "unitPrice",
                          "taxableAmount": "taxableAmount",
                          "vatRatePercent": "vatRatePercent",
                          "vatAmount": "vatAmount"
                        }
                      ],
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "exemptionReference": "exemptionReference",
                      "reverseCharge": true,
                      "correctedInvoiceNumber": "correctedInvoiceNumber",
                      "supplierAccounts": [
                        "supplierAccounts",
                        "supplierAccounts"
                      ],
                      "reportTo": "reportTo",
                      "deadline": "deadline",
                      "missing": [
                        "missing",
                        "missing"
                      ]
                    },
                    {
                      "direction": "supply",
                      "article": "262(1)(a)",
                      "documentId": "documentId",
                      "documentType": "invoice",
                      "number": "number",
                      "issueDate": "2023-01-15",
                      "partnerName": "partnerName",
                      "supplierVatNumber": "supplierVatNumber",
                      "customerVatNumber": "customerVatNumber",
                      "currency": "currency",
                      "lines": [
                        {
                          "description": "description",
                          "quantity": "quantity",
                          "unit": "unit",
                          "unitPrice": "unitPrice",
                          "taxableAmount": "taxableAmount",
                          "vatRatePercent": "vatRatePercent",
                          "vatAmount": "vatAmount"
                        },
                        {
                          "description": "description",
                          "quantity": "quantity",
                          "unit": "unit",
                          "unitPrice": "unitPrice",
                          "taxableAmount": "taxableAmount",
                          "vatRatePercent": "vatRatePercent",
                          "vatAmount": "vatAmount"
                        }
                      ],
                      "taxableAmount": "taxableAmount",
                      "vatAmount": "vatAmount",
                      "exemptionReference": "exemptionReference",
                      "reverseCharge": true,
                      "correctedInvoiceNumber": "correctedInvoiceNumber",
                      "supplierAccounts": [
                        "supplierAccounts",
                        "supplierAccounts"
                      ],
                      "reportTo": "reportTo",
                      "deadline": "deadline",
                      "missing": [
                        "missing",
                        "missing"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuDigitalReportingListDeclarationsResponse(
            fromDate: CalendarDate("2023-01-15")!,
            toDate: CalendarDate("2023-01-15")!,
            appliesFrom: "appliesFrom",
            reportTo: "reportTo",
            transactions: [
                EuDigitalReportingListDeclarationsResponseTransactionsItem(
                    direction: .supply,
                    article: .twoHundredSixtyTwo1A,
                    documentId: "documentId",
                    documentType: .invoice,
                    number: Nullable<String>.value("number"),
                    issueDate: CalendarDate("2023-01-15")!,
                    partnerName: "partnerName",
                    supplierVatNumber: Nullable<String>.value("supplierVatNumber"),
                    customerVatNumber: Nullable<String>.value("customerVatNumber"),
                    currency: "currency",
                    lines: [
                        EuDigitalReportingListDeclarationsResponseTransactionsItemLinesItem(
                            description: "description",
                            quantity: "quantity",
                            unit: "unit",
                            unitPrice: Nullable<String>.value("unitPrice"),
                            taxableAmount: "taxableAmount",
                            vatRatePercent: "vatRatePercent",
                            vatAmount: "vatAmount"
                        ),
                        EuDigitalReportingListDeclarationsResponseTransactionsItemLinesItem(
                            description: "description",
                            quantity: "quantity",
                            unit: "unit",
                            unitPrice: Nullable<String>.value("unitPrice"),
                            taxableAmount: "taxableAmount",
                            vatRatePercent: "vatRatePercent",
                            vatAmount: "vatAmount"
                        )
                    ],
                    taxableAmount: "taxableAmount",
                    vatAmount: Nullable<String>.value("vatAmount"),
                    exemptionReference: Nullable<String>.value("exemptionReference"),
                    reverseCharge: true,
                    correctedInvoiceNumber: Nullable<String>.value("correctedInvoiceNumber"),
                    supplierAccounts: [
                        "supplierAccounts",
                        "supplierAccounts"
                    ],
                    reportTo: "reportTo",
                    deadline: "deadline",
                    missing: [
                        "missing",
                        "missing"
                    ]
                ),
                EuDigitalReportingListDeclarationsResponseTransactionsItem(
                    direction: .supply,
                    article: .twoHundredSixtyTwo1A,
                    documentId: "documentId",
                    documentType: .invoice,
                    number: Nullable<String>.value("number"),
                    issueDate: CalendarDate("2023-01-15")!,
                    partnerName: "partnerName",
                    supplierVatNumber: Nullable<String>.value("supplierVatNumber"),
                    customerVatNumber: Nullable<String>.value("customerVatNumber"),
                    currency: "currency",
                    lines: [
                        EuDigitalReportingListDeclarationsResponseTransactionsItemLinesItem(
                            description: "description",
                            quantity: "quantity",
                            unit: "unit",
                            unitPrice: Nullable<String>.value("unitPrice"),
                            taxableAmount: "taxableAmount",
                            vatRatePercent: "vatRatePercent",
                            vatAmount: "vatAmount"
                        ),
                        EuDigitalReportingListDeclarationsResponseTransactionsItemLinesItem(
                            description: "description",
                            quantity: "quantity",
                            unit: "unit",
                            unitPrice: Nullable<String>.value("unitPrice"),
                            taxableAmount: "taxableAmount",
                            vatRatePercent: "vatRatePercent",
                            vatAmount: "vatAmount"
                        )
                    ],
                    taxableAmount: "taxableAmount",
                    vatAmount: Nullable<String>.value("vatAmount"),
                    exemptionReference: Nullable<String>.value("exemptionReference"),
                    reverseCharge: true,
                    correctedInvoiceNumber: Nullable<String>.value("correctedInvoiceNumber"),
                    supplierAccounts: [
                        "supplierAccounts",
                        "supplierAccounts"
                    ],
                    reportTo: "reportTo",
                    deadline: "deadline",
                    missing: [
                        "missing",
                        "missing"
                    ]
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.euDigitalReportingList(
            request: .init(
                fromDate: CalendarDate("2023-01-15")!,
                toDate: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euDac7Preview1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "country": "country",
                  "system": "system",
                  "sendsDirectly": true,
                  "messageTypeIndic": "messageTypeIndic",
                  "currency": "currency",
                  "sellers": [
                    {
                      "sellerId": "sellerId",
                      "name": "name",
                      "reportable": true,
                      "reason": "reason",
                      "consideration": "consideration",
                      "activities": 1000000,
                      "warnings": [
                        "warnings"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuDac7PreviewDeclarationsResponse(
            year: 1000000,
            country: "country",
            system: "system",
            sendsDirectly: true,
            messageTypeIndic: "messageTypeIndic",
            currency: "currency",
            sellers: [
                EuDac7PreviewDeclarationsResponseSellersItem(
                    sellerId: "sellerId",
                    name: "name",
                    reportable: true,
                    reason: Nullable<String>.value("reason"),
                    consideration: "consideration",
                    activities: 1000000,
                    warnings: [
                        "warnings"
                    ]
                )
            ],
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.euDac7Preview(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euDac7Preview2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "country": "country",
                  "system": "system",
                  "sendsDirectly": true,
                  "messageTypeIndic": "messageTypeIndic",
                  "currency": "currency",
                  "sellers": [
                    {
                      "sellerId": "sellerId",
                      "name": "name",
                      "reportable": true,
                      "reason": "reason",
                      "consideration": "consideration",
                      "activities": 1000000,
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    },
                    {
                      "sellerId": "sellerId",
                      "name": "name",
                      "reportable": true,
                      "reason": "reason",
                      "consideration": "consideration",
                      "activities": 1000000,
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuDac7PreviewDeclarationsResponse(
            year: 1000000,
            country: "country",
            system: "system",
            sendsDirectly: true,
            messageTypeIndic: "messageTypeIndic",
            currency: "currency",
            sellers: [
                EuDac7PreviewDeclarationsResponseSellersItem(
                    sellerId: "sellerId",
                    name: "name",
                    reportable: true,
                    reason: Nullable<String>.value("reason"),
                    consideration: "consideration",
                    activities: 1000000,
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                ),
                EuDac7PreviewDeclarationsResponseSellersItem(
                    sellerId: "sellerId",
                    name: "name",
                    reportable: true,
                    reason: Nullable<String>.value("reason"),
                    consideration: "consideration",
                    activities: 1000000,
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.euDac7Preview(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euDac7Xml1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuDac7XmlDeclarationsResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.euDac7Xml(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euDac7Xml2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuDac7XmlDeclarationsResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.euDac7Xml(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euDistanceSalesThresholdGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "thresholdEur": "thresholdEur",
                  "homeCountryCode": "homeCountryCode",
                  "currentYear": {
                    "year": 1000000,
                    "totalAmount": "totalAmount",
                    "documents": 1000000
                  },
                  "precedingYear": {
                    "year": 1000000,
                    "totalAmount": "totalAmount",
                    "documents": 1000000
                  },
                  "belowThreshold": true,
                  "headroomAmount": "headroomAmount",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuDistanceSalesThresholdGetDeclarationsResponse(
            thresholdEur: "thresholdEur",
            homeCountryCode: "homeCountryCode",
            currentYear: EuDistanceSalesThresholdGetDeclarationsResponseCurrentYear(
                year: 1000000,
                totalAmount: "totalAmount",
                documents: 1000000
            ),
            precedingYear: EuDistanceSalesThresholdGetDeclarationsResponsePrecedingYear(
                year: 1000000,
                totalAmount: "totalAmount",
                documents: 1000000
            ),
            belowThreshold: true,
            headroomAmount: "headroomAmount",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.euDistanceSalesThresholdGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euDistanceSalesThresholdGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "thresholdEur": "thresholdEur",
                  "homeCountryCode": "homeCountryCode",
                  "currentYear": {
                    "year": 1000000,
                    "totalAmount": "totalAmount",
                    "documents": 1000000
                  },
                  "precedingYear": {
                    "year": 1000000,
                    "totalAmount": "totalAmount",
                    "documents": 1000000
                  },
                  "belowThreshold": true,
                  "headroomAmount": "headroomAmount",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuDistanceSalesThresholdGetDeclarationsResponse(
            thresholdEur: "thresholdEur",
            homeCountryCode: "homeCountryCode",
            currentYear: EuDistanceSalesThresholdGetDeclarationsResponseCurrentYear(
                year: 1000000,
                totalAmount: "totalAmount",
                documents: 1000000
            ),
            precedingYear: EuDistanceSalesThresholdGetDeclarationsResponsePrecedingYear(
                year: 1000000,
                totalAmount: "totalAmount",
                documents: 1000000
            ),
            belowThreshold: true,
            headroomAmount: "headroomAmount",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.euDistanceSalesThresholdGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euUnionTurnoverGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "capEur": "capEur",
                  "currency": "currency",
                  "isVatPayer": true,
                  "currentYear": {
                    "year": 1000000,
                    "amount": "amount",
                    "documents": 1000000
                  },
                  "previousYear": {
                    "year": 1000000,
                    "amount": "amount",
                    "documents": 1000000
                  },
                  "status": "below",
                  "headroomAmount": "headroomAmount",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuUnionTurnoverGetDeclarationsResponse(
            capEur: "capEur",
            currency: "currency",
            isVatPayer: true,
            currentYear: EuUnionTurnoverGetDeclarationsResponseCurrentYear(
                year: 1000000,
                amount: "amount",
                documents: 1000000
            ),
            previousYear: EuUnionTurnoverGetDeclarationsResponsePreviousYear(
                year: 1000000,
                amount: "amount",
                documents: 1000000
            ),
            status: .below,
            headroomAmount: Nullable<String>.value("headroomAmount"),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.euUnionTurnoverGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euUnionTurnoverGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "capEur": "capEur",
                  "currency": "currency",
                  "isVatPayer": true,
                  "currentYear": {
                    "year": 1000000,
                    "amount": "amount",
                    "documents": 1000000
                  },
                  "previousYear": {
                    "year": 1000000,
                    "amount": "amount",
                    "documents": 1000000
                  },
                  "status": "below",
                  "headroomAmount": "headroomAmount",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuUnionTurnoverGetDeclarationsResponse(
            capEur: "capEur",
            currency: "currency",
            isVatPayer: true,
            currentYear: EuUnionTurnoverGetDeclarationsResponseCurrentYear(
                year: 1000000,
                amount: "amount",
                documents: 1000000
            ),
            previousYear: EuUnionTurnoverGetDeclarationsResponsePreviousYear(
                year: 1000000,
                amount: "amount",
                documents: 1000000
            ),
            status: .below,
            headroomAmount: Nullable<String>.value("headroomAmount"),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.euUnionTurnoverGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euSmeCrossBorderReportCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "quarter": 1000000,
                  "fromDate": "2026-07-01",
                  "toDate": "2026-07-01",
                  "currency": "currency",
                  "rows": [
                    {
                      "countryCode": "countryCode",
                      "amount": "amount",
                      "documents": 1000000
                    }
                  ],
                  "total": "total",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuSmeCrossBorderReportComputeDeclarationsResponse(
            year: 1000000,
            quarter: 1000000,
            fromDate: CalendarDate("2026-07-01")!,
            toDate: CalendarDate("2026-07-01")!,
            currency: "currency",
            rows: [
                EuSmeCrossBorderReportComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    amount: "amount",
                    documents: 1000000
                )
            ],
            total: "total",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.euSmeCrossBorderReportCompute(
            request: .init(
                year: 1000000,
                quarter: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euSmeCrossBorderReportCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "quarter": 1000000,
                  "fromDate": "2023-01-15",
                  "toDate": "2023-01-15",
                  "currency": "currency",
                  "rows": [
                    {
                      "countryCode": "countryCode",
                      "amount": "amount",
                      "documents": 1000000
                    },
                    {
                      "countryCode": "countryCode",
                      "amount": "amount",
                      "documents": 1000000
                    }
                  ],
                  "total": "total",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuSmeCrossBorderReportComputeDeclarationsResponse(
            year: 1000000,
            quarter: 1000000,
            fromDate: CalendarDate("2023-01-15")!,
            toDate: CalendarDate("2023-01-15")!,
            currency: "currency",
            rows: [
                EuSmeCrossBorderReportComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    amount: "amount",
                    documents: 1000000
                ),
                EuSmeCrossBorderReportComputeDeclarationsResponseRowsItem(
                    countryCode: "countryCode",
                    amount: "amount",
                    documents: 1000000
                )
            ],
            total: "total",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.euSmeCrossBorderReportCompute(
            request: .init(
                year: 1000000,
                quarter: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euSmeThresholdsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "nationalCapEur": "nationalCapEur",
                  "unionTurnoverCapEur": "unionTurnoverCapEur",
                  "thresholds": [
                    {
                      "countryCode": "countryCode",
                      "currency": "currency",
                      "nationalThreshold": "nationalThreshold",
                      "sectors": [
                        {
                          "label": "label",
                          "amount": "amount"
                        }
                      ],
                      "intraEuAcquisitionsTrigger": {
                        "amount": "amount",
                        "currency": "currency",
                        "note": "note"
                      },
                      "note": "note",
                      "source": "source"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuSmeThresholdsListDeclarationsResponse(
            nationalCapEur: "nationalCapEur",
            unionTurnoverCapEur: "unionTurnoverCapEur",
            thresholds: [
                EuSmeThresholdsListDeclarationsResponseThresholdsItem(
                    countryCode: "countryCode",
                    currency: "currency",
                    nationalThreshold: Nullable<String>.value("nationalThreshold"),
                    sectors: Optional([
                        EuSmeThresholdsListDeclarationsResponseThresholdsItemSectorsItem(
                            label: "label",
                            amount: "amount"
                        )
                    ]),
                    intraEuAcquisitionsTrigger: Optional(EuSmeThresholdsListDeclarationsResponseThresholdsItemIntraEuAcquisitionsTrigger(
                        amount: "amount",
                        currency: "currency",
                        note: "note"
                    )),
                    note: Optional("note"),
                    source: "source"
                )
            ]
        )
        let response = try await client.declarations.euSmeThresholdsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euSmeThresholdsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "nationalCapEur": "nationalCapEur",
                  "unionTurnoverCapEur": "unionTurnoverCapEur",
                  "thresholds": [
                    {
                      "countryCode": "countryCode",
                      "currency": "currency",
                      "nationalThreshold": "nationalThreshold",
                      "sectors": [
                        {
                          "label": "label",
                          "amount": "amount",
                          "note": "note"
                        },
                        {
                          "label": "label",
                          "amount": "amount",
                          "note": "note"
                        }
                      ],
                      "intraEuAcquisitionsTrigger": {
                        "amount": "amount",
                        "currency": "currency",
                        "note": "note"
                      },
                      "note": "note",
                      "source": "source"
                    },
                    {
                      "countryCode": "countryCode",
                      "currency": "currency",
                      "nationalThreshold": "nationalThreshold",
                      "sectors": [
                        {
                          "label": "label",
                          "amount": "amount",
                          "note": "note"
                        },
                        {
                          "label": "label",
                          "amount": "amount",
                          "note": "note"
                        }
                      ],
                      "intraEuAcquisitionsTrigger": {
                        "amount": "amount",
                        "currency": "currency",
                        "note": "note"
                      },
                      "note": "note",
                      "source": "source"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuSmeThresholdsListDeclarationsResponse(
            nationalCapEur: "nationalCapEur",
            unionTurnoverCapEur: "unionTurnoverCapEur",
            thresholds: [
                EuSmeThresholdsListDeclarationsResponseThresholdsItem(
                    countryCode: "countryCode",
                    currency: "currency",
                    nationalThreshold: Nullable<String>.value("nationalThreshold"),
                    sectors: Optional([
                        EuSmeThresholdsListDeclarationsResponseThresholdsItemSectorsItem(
                            label: "label",
                            amount: "amount",
                            note: Optional("note")
                        ),
                        EuSmeThresholdsListDeclarationsResponseThresholdsItemSectorsItem(
                            label: "label",
                            amount: "amount",
                            note: Optional("note")
                        )
                    ]),
                    intraEuAcquisitionsTrigger: Optional(EuSmeThresholdsListDeclarationsResponseThresholdsItemIntraEuAcquisitionsTrigger(
                        amount: "amount",
                        currency: "currency",
                        note: "note"
                    )),
                    note: Optional("note"),
                    source: "source"
                ),
                EuSmeThresholdsListDeclarationsResponseThresholdsItem(
                    countryCode: "countryCode",
                    currency: "currency",
                    nationalThreshold: Nullable<String>.value("nationalThreshold"),
                    sectors: Optional([
                        EuSmeThresholdsListDeclarationsResponseThresholdsItemSectorsItem(
                            label: "label",
                            amount: "amount",
                            note: Optional("note")
                        ),
                        EuSmeThresholdsListDeclarationsResponseThresholdsItemSectorsItem(
                            label: "label",
                            amount: "amount",
                            note: Optional("note")
                        )
                    ]),
                    intraEuAcquisitionsTrigger: Optional(EuSmeThresholdsListDeclarationsResponseThresholdsItemIntraEuAcquisitionsTrigger(
                        amount: "amount",
                        currency: "currency",
                        note: "note"
                    )),
                    note: Optional("note"),
                    source: "source"
                )
            ]
        )
        let response = try await client.declarations.euSmeThresholdsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euSmeThresholdGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "countryCode": "countryCode",
                  "isVatPayer": true,
                  "baseCurrency": "baseCurrency",
                  "year": 1000000,
                  "threshold": {
                    "currency": "currency",
                    "nationalThreshold": "nationalThreshold",
                    "sectors": [
                      {
                        "label": "label",
                        "amount": "amount"
                      }
                    ],
                    "note": "note",
                    "source": "source"
                  },
                  "turnover": {
                    "amount": "amount",
                    "currency": "currency",
                    "documents": 1000000
                  },
                  "precedingTurnover": {
                    "year": 1000000,
                    "amount": "amount",
                    "documents": 1000000
                  },
                  "status": "not_applicable",
                  "headroomAmount": "headroomAmount",
                  "intraEu": {
                    "trigger": "trigger",
                    "currency": "currency",
                    "acquisitionsFromMemberStates": "acquisitionsFromMemberStates",
                    "servicesToMemberStates": "servicesToMemberStates",
                    "total": "total",
                    "status": "below",
                    "note": "note"
                  },
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuSmeThresholdGetDeclarationsResponse(
            countryCode: "countryCode",
            isVatPayer: true,
            baseCurrency: "baseCurrency",
            year: 1000000,
            threshold: Nullable<EuSmeThresholdGetDeclarationsResponseThreshold>.value(EuSmeThresholdGetDeclarationsResponseThreshold(
                currency: "currency",
                nationalThreshold: Nullable<String>.value("nationalThreshold"),
                sectors: Optional([
                    EuSmeThresholdGetDeclarationsResponseThresholdSectorsItem(
                        label: "label",
                        amount: "amount"
                    )
                ]),
                note: Optional("note"),
                source: "source"
            )),
            turnover: EuSmeThresholdGetDeclarationsResponseTurnover(
                amount: "amount",
                currency: "currency",
                documents: 1000000
            ),
            precedingTurnover: EuSmeThresholdGetDeclarationsResponsePrecedingTurnover(
                year: 1000000,
                amount: "amount",
                documents: 1000000
            ),
            status: .notApplicable,
            headroomAmount: Nullable<String>.value("headroomAmount"),
            intraEu: Nullable<EuSmeThresholdGetDeclarationsResponseIntraEu>.value(EuSmeThresholdGetDeclarationsResponseIntraEu(
                trigger: "trigger",
                currency: "currency",
                acquisitionsFromMemberStates: "acquisitionsFromMemberStates",
                servicesToMemberStates: "servicesToMemberStates",
                total: "total",
                status: .below,
                note: "note"
            )),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.euSmeThresholdGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euSmeThresholdGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "countryCode": "countryCode",
                  "isVatPayer": true,
                  "baseCurrency": "baseCurrency",
                  "year": 1000000,
                  "threshold": {
                    "currency": "currency",
                    "nationalThreshold": "nationalThreshold",
                    "sectors": [
                      {
                        "label": "label",
                        "amount": "amount",
                        "note": "note"
                      },
                      {
                        "label": "label",
                        "amount": "amount",
                        "note": "note"
                      }
                    ],
                    "note": "note",
                    "source": "source"
                  },
                  "turnover": {
                    "amount": "amount",
                    "currency": "currency",
                    "documents": 1000000
                  },
                  "precedingTurnover": {
                    "year": 1000000,
                    "amount": "amount",
                    "documents": 1000000
                  },
                  "status": "not_applicable",
                  "headroomAmount": "headroomAmount",
                  "intraEu": {
                    "trigger": "trigger",
                    "currency": "currency",
                    "acquisitionsFromMemberStates": "acquisitionsFromMemberStates",
                    "servicesToMemberStates": "servicesToMemberStates",
                    "total": "total",
                    "status": "below",
                    "note": "note"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuSmeThresholdGetDeclarationsResponse(
            countryCode: "countryCode",
            isVatPayer: true,
            baseCurrency: "baseCurrency",
            year: 1000000,
            threshold: Nullable<EuSmeThresholdGetDeclarationsResponseThreshold>.value(EuSmeThresholdGetDeclarationsResponseThreshold(
                currency: "currency",
                nationalThreshold: Nullable<String>.value("nationalThreshold"),
                sectors: Optional([
                    EuSmeThresholdGetDeclarationsResponseThresholdSectorsItem(
                        label: "label",
                        amount: "amount",
                        note: Optional("note")
                    ),
                    EuSmeThresholdGetDeclarationsResponseThresholdSectorsItem(
                        label: "label",
                        amount: "amount",
                        note: Optional("note")
                    )
                ]),
                note: Optional("note"),
                source: "source"
            )),
            turnover: EuSmeThresholdGetDeclarationsResponseTurnover(
                amount: "amount",
                currency: "currency",
                documents: 1000000
            ),
            precedingTurnover: EuSmeThresholdGetDeclarationsResponsePrecedingTurnover(
                year: 1000000,
                amount: "amount",
                documents: 1000000
            ),
            status: .notApplicable,
            headroomAmount: Nullable<String>.value("headroomAmount"),
            intraEu: Nullable<EuSmeThresholdGetDeclarationsResponseIntraEu>.value(EuSmeThresholdGetDeclarationsResponseIntraEu(
                trigger: "trigger",
                currency: "currency",
                acquisitionsFromMemberStates: "acquisitionsFromMemberStates",
                servicesToMemberStates: "servicesToMemberStates",
                total: "total",
                status: .below,
                note: "note"
            )),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.euSmeThresholdGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euVatReturnPacksList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "packs": [
                    {
                      "countryCode": "countryCode",
                      "formKey": "formKey",
                      "formName": "formName",
                      "frequency": "monthly",
                      "source": "source"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuVatReturnPacksListDeclarationsResponse(
            packs: [
                EuVatReturnPacksListDeclarationsResponsePacksItem(
                    countryCode: "countryCode",
                    formKey: "formKey",
                    formName: "formName",
                    frequency: .monthly,
                    source: "source"
                )
            ]
        )
        let response = try await client.declarations.euVatReturnPacksList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euVatReturnPacksList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "packs": [
                    {
                      "countryCode": "countryCode",
                      "formKey": "formKey",
                      "formName": "formName",
                      "frequency": "monthly",
                      "source": "source"
                    },
                    {
                      "countryCode": "countryCode",
                      "formKey": "formKey",
                      "formName": "formName",
                      "frequency": "monthly",
                      "source": "source"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuVatReturnPacksListDeclarationsResponse(
            packs: [
                EuVatReturnPacksListDeclarationsResponsePacksItem(
                    countryCode: "countryCode",
                    formKey: "formKey",
                    formName: "formName",
                    frequency: .monthly,
                    source: "source"
                ),
                EuVatReturnPacksListDeclarationsResponsePacksItem(
                    countryCode: "countryCode",
                    formKey: "formKey",
                    formName: "formName",
                    frequency: .monthly,
                    source: "source"
                )
            ]
        )
        let response = try await client.declarations.euVatReturnPacksList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euVatReturnCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "countryCode": "countryCode",
                  "formKey": "formKey",
                  "formName": "formName",
                  "frequency": "monthly",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "boxes": [
                    {
                      "code": "code",
                      "label": "label",
                      "amount": "amount"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuVatReturnComputeDeclarationsResponse(
            countryCode: "countryCode",
            formKey: "formKey",
            formName: "formName",
            frequency: .monthly,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            boxes: [
                EuVatReturnComputeDeclarationsResponseBoxesItem(
                    code: "code",
                    label: "label",
                    amount: "amount"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.euVatReturnCompute(
            request: .init(
                countryCode: "countryCode",
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func euVatReturnCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "countryCode": "countryCode",
                  "formKey": "formKey",
                  "formName": "formName",
                  "frequency": "monthly",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "boxes": [
                    {
                      "code": "code",
                      "label": "label",
                      "amount": "amount"
                    },
                    {
                      "code": "code",
                      "label": "label",
                      "amount": "amount"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EuVatReturnComputeDeclarationsResponse(
            countryCode: "countryCode",
            formKey: "formKey",
            formName: "formName",
            frequency: .monthly,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            boxes: [
                EuVatReturnComputeDeclarationsResponseBoxesItem(
                    code: "code",
                    label: "label",
                    amount: "amount"
                ),
                EuVatReturnComputeDeclarationsResponseBoxesItem(
                    code: "code",
                    label: "label",
                    amount: "amount"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.euVatReturnCompute(
            request: .init(
                countryCode: "xy",
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plJpkV7MGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "xml": "xml",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "declaration": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "counts": {
                    "salesRows": 1000000,
                    "purchaseRows": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlJpkV7MGenerateDeclarationsResponse(
            fileName: "fileName",
            xml: "xml",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            declaration: [
                PlJpkV7MGenerateDeclarationsResponseDeclarationItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            counts: PlJpkV7MGenerateDeclarationsResponseCounts(
                salesRows: 1000000,
                purchaseRows: 1000000
            ),
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.plJpkV7MGenerate(
            request: .init(
                year: 1000000,
                month: 1000000,
                kodUrzedu: "kodUrzedu",
                email: "email"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plJpkV7MGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "xml": "xml",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "declaration": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "counts": {
                    "salesRows": 1000000,
                    "purchaseRows": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlJpkV7MGenerateDeclarationsResponse(
            fileName: "fileName",
            xml: "xml",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            declaration: [
                PlJpkV7MGenerateDeclarationsResponseDeclarationItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                PlJpkV7MGenerateDeclarationsResponseDeclarationItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            counts: PlJpkV7MGenerateDeclarationsResponseCounts(
                salesRows: 1000000,
                purchaseRows: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.plJpkV7MGenerate(
            request: .init(
                year: 1000000,
                month: 1000000,
                kodUrzedu: "kodUrzedu",
                email: "email"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plVatUeGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "nip": "nip",
                  "companyName": "companyName",
                  "rows": [
                    {
                      "section": "C",
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "partnerName": "partnerName",
                      "amount": "amount",
                      "documents": [
                        "documents"
                      ]
                    }
                  ],
                  "totals": [
                    {
                      "section": "C",
                      "counterparties": 1000000,
                      "amount": "amount"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlVatUeGenerateDeclarationsResponse(
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            nip: "nip",
            companyName: "companyName",
            rows: [
                PlVatUeGenerateDeclarationsResponseRowsItem(
                    section: .c,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    partnerName: "partnerName",
                    amount: "amount",
                    documents: [
                        "documents"
                    ]
                )
            ],
            totals: [
                PlVatUeGenerateDeclarationsResponseTotalsItem(
                    section: .c,
                    counterparties: 1000000,
                    amount: "amount"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.plVatUeGenerate(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plVatUeGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "nip": "nip",
                  "companyName": "companyName",
                  "rows": [
                    {
                      "section": "C",
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "partnerName": "partnerName",
                      "amount": "amount",
                      "documents": [
                        "documents",
                        "documents"
                      ]
                    },
                    {
                      "section": "C",
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "partnerName": "partnerName",
                      "amount": "amount",
                      "documents": [
                        "documents",
                        "documents"
                      ]
                    }
                  ],
                  "totals": [
                    {
                      "section": "C",
                      "counterparties": 1000000,
                      "amount": "amount"
                    },
                    {
                      "section": "C",
                      "counterparties": 1000000,
                      "amount": "amount"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlVatUeGenerateDeclarationsResponse(
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            nip: "nip",
            companyName: "companyName",
            rows: [
                PlVatUeGenerateDeclarationsResponseRowsItem(
                    section: .c,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    partnerName: "partnerName",
                    amount: "amount",
                    documents: [
                        "documents",
                        "documents"
                    ]
                ),
                PlVatUeGenerateDeclarationsResponseRowsItem(
                    section: .c,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    partnerName: "partnerName",
                    amount: "amount",
                    documents: [
                        "documents",
                        "documents"
                    ]
                )
            ],
            totals: [
                PlVatUeGenerateDeclarationsResponseTotalsItem(
                    section: .c,
                    counterparties: 1000000,
                    amount: "amount"
                ),
                PlVatUeGenerateDeclarationsResponseTotalsItem(
                    section: .c,
                    counterparties: 1000000,
                    amount: "amount"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.plVatUeGenerate(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plIntrastatGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "flow": "arrivals",
                  "referencePeriod": "referencePeriod",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "nip": "nip",
                  "companyName": "companyName",
                  "detailedThreshold": true,
                  "rows": [
                    {
                      "itemNumber": 1000000,
                      "cnCode": "cnCode",
                      "description": "description",
                      "countryCode": "countryCode",
                      "originCountry": "originCountry",
                      "partnerVat": "partnerVat",
                      "transactionNature": "transactionNature",
                      "transportMode": "transportMode",
                      "deliveryTerms": "deliveryTerms",
                      "netMassKg": "netMassKg",
                      "supplementaryUnit": "supplementaryUnit",
                      "supplementaryQty": "supplementaryQty",
                      "invoicedValue": "invoicedValue",
                      "statisticalValue": "statisticalValue"
                    }
                  ],
                  "totals": {
                    "invoicedValue": "invoicedValue",
                    "statisticalValue": "statisticalValue",
                    "netMassKg": "netMassKg",
                    "lines": 1000000
                  },
                  "counts": {
                    "invoices": 1000000,
                    "linesIncluded": 1000000,
                    "linesSkipped": 1000000,
                    "returns": 1000000
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlIntrastatGenerateDeclarationsResponse(
            flow: .arrivals,
            referencePeriod: "referencePeriod",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            nip: "nip",
            companyName: "companyName",
            detailedThreshold: true,
            rows: [
                PlIntrastatGenerateDeclarationsResponseRowsItem(
                    itemNumber: 1000000,
                    cnCode: "cnCode",
                    description: Nullable<String>.value("description"),
                    countryCode: "countryCode",
                    originCountry: Nullable<String>.value("originCountry"),
                    partnerVat: Nullable<String>.value("partnerVat"),
                    transactionNature: "transactionNature",
                    transportMode: Nullable<String>.value("transportMode"),
                    deliveryTerms: Nullable<String>.value("deliveryTerms"),
                    netMassKg: Nullable<String>.value("netMassKg"),
                    supplementaryUnit: Nullable<String>.value("supplementaryUnit"),
                    supplementaryQty: Nullable<String>.value("supplementaryQty"),
                    invoicedValue: "invoicedValue",
                    statisticalValue: Nullable<String>.value("statisticalValue")
                )
            ],
            totals: PlIntrastatGenerateDeclarationsResponseTotals(
                invoicedValue: "invoicedValue",
                statisticalValue: Nullable<String>.value("statisticalValue"),
                netMassKg: "netMassKg",
                lines: 1000000
            ),
            counts: PlIntrastatGenerateDeclarationsResponseCounts(
                invoices: 1000000,
                linesIncluded: 1000000,
                linesSkipped: 1000000,
                returns: 1000000
            ),
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.plIntrastatGenerate(
            request: .init(
                year: 1000000,
                month: 1000000,
                flow: .arrivals
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plIntrastatGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "flow": "arrivals",
                  "referencePeriod": "referencePeriod",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "nip": "nip",
                  "companyName": "companyName",
                  "detailedThreshold": true,
                  "rows": [
                    {
                      "itemNumber": 1000000,
                      "cnCode": "cnCode",
                      "description": "description",
                      "countryCode": "countryCode",
                      "originCountry": "originCountry",
                      "partnerVat": "partnerVat",
                      "transactionNature": "transactionNature",
                      "transportMode": "transportMode",
                      "deliveryTerms": "deliveryTerms",
                      "netMassKg": "netMassKg",
                      "supplementaryUnit": "supplementaryUnit",
                      "supplementaryQty": "supplementaryQty",
                      "invoicedValue": "invoicedValue",
                      "statisticalValue": "statisticalValue"
                    },
                    {
                      "itemNumber": 1000000,
                      "cnCode": "cnCode",
                      "description": "description",
                      "countryCode": "countryCode",
                      "originCountry": "originCountry",
                      "partnerVat": "partnerVat",
                      "transactionNature": "transactionNature",
                      "transportMode": "transportMode",
                      "deliveryTerms": "deliveryTerms",
                      "netMassKg": "netMassKg",
                      "supplementaryUnit": "supplementaryUnit",
                      "supplementaryQty": "supplementaryQty",
                      "invoicedValue": "invoicedValue",
                      "statisticalValue": "statisticalValue"
                    }
                  ],
                  "totals": {
                    "invoicedValue": "invoicedValue",
                    "statisticalValue": "statisticalValue",
                    "netMassKg": "netMassKg",
                    "lines": 1000000
                  },
                  "counts": {
                    "invoices": 1000000,
                    "linesIncluded": 1000000,
                    "linesSkipped": 1000000,
                    "returns": 1000000
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlIntrastatGenerateDeclarationsResponse(
            flow: .arrivals,
            referencePeriod: "referencePeriod",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            nip: "nip",
            companyName: "companyName",
            detailedThreshold: true,
            rows: [
                PlIntrastatGenerateDeclarationsResponseRowsItem(
                    itemNumber: 1000000,
                    cnCode: "cnCode",
                    description: Nullable<String>.value("description"),
                    countryCode: "countryCode",
                    originCountry: Nullable<String>.value("originCountry"),
                    partnerVat: Nullable<String>.value("partnerVat"),
                    transactionNature: "transactionNature",
                    transportMode: Nullable<String>.value("transportMode"),
                    deliveryTerms: Nullable<String>.value("deliveryTerms"),
                    netMassKg: Nullable<String>.value("netMassKg"),
                    supplementaryUnit: Nullable<String>.value("supplementaryUnit"),
                    supplementaryQty: Nullable<String>.value("supplementaryQty"),
                    invoicedValue: "invoicedValue",
                    statisticalValue: Nullable<String>.value("statisticalValue")
                ),
                PlIntrastatGenerateDeclarationsResponseRowsItem(
                    itemNumber: 1000000,
                    cnCode: "cnCode",
                    description: Nullable<String>.value("description"),
                    countryCode: "countryCode",
                    originCountry: Nullable<String>.value("originCountry"),
                    partnerVat: Nullable<String>.value("partnerVat"),
                    transactionNature: "transactionNature",
                    transportMode: Nullable<String>.value("transportMode"),
                    deliveryTerms: Nullable<String>.value("deliveryTerms"),
                    netMassKg: Nullable<String>.value("netMassKg"),
                    supplementaryUnit: Nullable<String>.value("supplementaryUnit"),
                    supplementaryQty: Nullable<String>.value("supplementaryQty"),
                    invoicedValue: "invoicedValue",
                    statisticalValue: Nullable<String>.value("statisticalValue")
                )
            ],
            totals: PlIntrastatGenerateDeclarationsResponseTotals(
                invoicedValue: "invoicedValue",
                statisticalValue: Nullable<String>.value("statisticalValue"),
                netMassKg: "netMassKg",
                lines: 1000000
            ),
            counts: PlIntrastatGenerateDeclarationsResponseCounts(
                invoices: 1000000,
                linesIncluded: 1000000,
                linesSkipped: 1000000,
                returns: 1000000
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.plIntrastatGenerate(
            request: .init(
                year: 1000000,
                month: 1000000,
                flow: .arrivals
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plKsefReceivedList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "ksefReferenceNumber": "ksefReferenceNumber",
                      "invoiceNumber": "invoiceNumber",
                      "issuerNip": "issuerNip",
                      "issueDate": "2026-07-01",
                      "acquisitionTimestamp": "acquisitionTimestamp",
                      "grossAmount": "grossAmount",
                      "purchaseInvoiceId": "purchaseInvoiceId"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlKsefReceivedListDeclarationsResponse(
            rows: [
                PlKsefReceivedListDeclarationsResponseRowsItem(
                    ksefReferenceNumber: "ksefReferenceNumber",
                    invoiceNumber: Nullable<String>.value("invoiceNumber"),
                    issuerNip: Nullable<String>.value("issuerNip"),
                    issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    acquisitionTimestamp: Nullable<String>.value("acquisitionTimestamp"),
                    grossAmount: Nullable<String>.value("grossAmount"),
                    purchaseInvoiceId: Nullable<String>.value("purchaseInvoiceId")
                )
            ]
        )
        let response = try await client.declarations.plKsefReceivedList(
            request: .init(
                from: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                to: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plKsefReceivedList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "ksefReferenceNumber": "ksefReferenceNumber",
                      "invoiceNumber": "invoiceNumber",
                      "issuerNip": "issuerNip",
                      "issueDate": "2023-01-15",
                      "acquisitionTimestamp": "acquisitionTimestamp",
                      "grossAmount": "grossAmount",
                      "purchaseInvoiceId": "x"
                    },
                    {
                      "ksefReferenceNumber": "ksefReferenceNumber",
                      "invoiceNumber": "invoiceNumber",
                      "issuerNip": "issuerNip",
                      "issueDate": "2023-01-15",
                      "acquisitionTimestamp": "acquisitionTimestamp",
                      "grossAmount": "grossAmount",
                      "purchaseInvoiceId": "x"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlKsefReceivedListDeclarationsResponse(
            rows: [
                PlKsefReceivedListDeclarationsResponseRowsItem(
                    ksefReferenceNumber: "ksefReferenceNumber",
                    invoiceNumber: Nullable<String>.value("invoiceNumber"),
                    issuerNip: Nullable<String>.value("issuerNip"),
                    issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    acquisitionTimestamp: Nullable<String>.value("acquisitionTimestamp"),
                    grossAmount: Nullable<String>.value("grossAmount"),
                    purchaseInvoiceId: Nullable<String>.value("x")
                ),
                PlKsefReceivedListDeclarationsResponseRowsItem(
                    ksefReferenceNumber: "ksefReferenceNumber",
                    invoiceNumber: Nullable<String>.value("invoiceNumber"),
                    issuerNip: Nullable<String>.value("issuerNip"),
                    issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    acquisitionTimestamp: Nullable<String>.value("acquisitionTimestamp"),
                    grossAmount: Nullable<String>.value("grossAmount"),
                    purchaseInvoiceId: Nullable<String>.value("x")
                )
            ]
        )
        let response = try await client.declarations.plKsefReceivedList(
            request: .init(
                from: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                to: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plKsefReceivedFetch1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ksefNumber": "ksefNumber",
                  "xml": "xml",
                  "attachedTo": "attachedTo"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlKsefReceivedFetchDeclarationsResponse(
            ksefNumber: "ksefNumber",
            xml: "xml",
            attachedTo: Nullable<String>.value("attachedTo")
        )
        let response = try await client.declarations.plKsefReceivedFetch(
            request: .init(ksefNumber: "ksefNumber"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plKsefReceivedFetch2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ksefNumber": "ksefNumber",
                  "xml": "xml",
                  "attachedTo": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlKsefReceivedFetchDeclarationsResponse(
            ksefNumber: "ksefNumber",
            xml: "xml",
            attachedTo: Nullable<String>.value("x")
        )
        let response = try await client.declarations.plKsefReceivedFetch(
            request: .init(ksefNumber: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plKsefReceivedSync1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "state": "started",
                  "from": "from",
                  "stored": 1000000,
                  "linked": 1000000,
                  "skipped": 1000000
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlKsefReceivedSyncDeclarationsResponse(
            state: .started,
            from: Nullable<String>.value("from"),
            stored: 1000000,
            linked: 1000000,
            skipped: 1000000
        )
        let response = try await client.declarations.plKsefReceivedSync(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plKsefReceivedSync2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "state": "started",
                  "from": "from",
                  "stored": 1000000,
                  "linked": 1000000,
                  "skipped": 1000000
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlKsefReceivedSyncDeclarationsResponse(
            state: .started,
            from: Nullable<String>.value("from"),
            stored: 1000000,
            linked: 1000000,
            skipped: 1000000
        )
        let response = try await client.declarations.plKsefReceivedSync(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plKsefReceipt1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "referenceNumber": "referenceNumber",
                  "state": "sent",
                  "detail": "detail",
                  "invoiceCount": 1000000,
                  "upoXml": "upoXml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlKsefReceiptDeclarationsResponse(
            referenceNumber: "referenceNumber",
            state: .sent,
            detail: Nullable<String>.value("detail"),
            invoiceCount: Nullable<Int64>.value(1000000),
            upoXml: Nullable<String>.value("upoXml")
        )
        let response = try await client.declarations.plKsefReceipt(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plKsefReceipt2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "referenceNumber": "referenceNumber",
                  "state": "sent",
                  "detail": "detail",
                  "invoiceCount": 1000000,
                  "upoXml": "upoXml"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlKsefReceiptDeclarationsResponse(
            referenceNumber: "referenceNumber",
            state: .sent,
            detail: Nullable<String>.value("detail"),
            invoiceCount: Nullable<Int64>.value(1000000),
            upoXml: Nullable<String>.value("upoXml")
        )
        let response = try await client.declarations.plKsefReceipt(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxAdjustmentsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "year": 1000000,
                      "kind": "non_deductible",
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxAdjustmentsListDeclarationsResponse(
            rows: [
                TaxAdjustmentsListDeclarationsResponseRowsItem(
                    id: "id",
                    year: 1000000,
                    kind: .nonDeductible,
                    code: Nullable<String>.value("code"),
                    amount: "amount",
                    description: "description"
                )
            ]
        )
        let response = try await client.declarations.taxAdjustmentsList(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxAdjustmentsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "year": 1000000,
                      "kind": "non_deductible",
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    },
                    {
                      "id": "x",
                      "year": 1000000,
                      "kind": "non_deductible",
                      "code": "code",
                      "amount": "amount",
                      "description": "description"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxAdjustmentsListDeclarationsResponse(
            rows: [
                TaxAdjustmentsListDeclarationsResponseRowsItem(
                    id: "x",
                    year: 1000000,
                    kind: .nonDeductible,
                    code: Nullable<String>.value("code"),
                    amount: "amount",
                    description: "description"
                ),
                TaxAdjustmentsListDeclarationsResponseRowsItem(
                    id: "x",
                    year: 1000000,
                    kind: .nonDeductible,
                    code: Nullable<String>.value("code"),
                    amount: "amount",
                    description: "description"
                )
            ]
        )
        let response = try await client.declarations.taxAdjustmentsList(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxAdjustmentsCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "year": 1000000,
                  "kind": "non_deductible",
                  "code": "code",
                  "amount": "amount",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxAdjustmentsCreateDeclarationsResponse(
            id: "id",
            year: 1000000,
            kind: .nonDeductible,
            code: Nullable<String>.value("code"),
            amount: "amount",
            description: "description"
        )
        let response = try await client.declarations.taxAdjustmentsCreate(
            request: .init(
                year: 1000000,
                kind: .nonDeductible,
                amount: "121.00",
                description: "description"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxAdjustmentsCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "year": 1000000,
                  "kind": "non_deductible",
                  "code": "code",
                  "amount": "amount",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxAdjustmentsCreateDeclarationsResponse(
            id: "x",
            year: 1000000,
            kind: .nonDeductible,
            code: Nullable<String>.value("code"),
            amount: "amount",
            description: "description"
        )
        let response = try await client.declarations.taxAdjustmentsCreate(
            request: .init(
                year: 1000000,
                kind: .nonDeductible,
                amount: "amount",
                description: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxAdjustmentsUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "year": 1000000,
                  "kind": "non_deductible",
                  "code": "code",
                  "amount": "amount",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxAdjustmentsUpdateDeclarationsResponse(
            id: "id",
            year: 1000000,
            kind: .nonDeductible,
            code: Nullable<String>.value("code"),
            amount: "amount",
            description: "description"
        )
        let response = try await client.declarations.taxAdjustmentsUpdate(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxAdjustmentsUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "year": 1000000,
                  "kind": "non_deductible",
                  "code": "code",
                  "amount": "amount",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxAdjustmentsUpdateDeclarationsResponse(
            id: "x",
            year: 1000000,
            kind: .nonDeductible,
            code: Nullable<String>.value("code"),
            amount: "amount",
            description: "description"
        )
        let response = try await client.declarations.taxAdjustmentsUpdate(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxAdjustmentsDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxAdjustmentsDeleteDeclarationsResponse(
            id: "id"
        )
        let response = try await client.declarations.taxAdjustmentsDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxAdjustmentsDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxAdjustmentsDeleteDeclarationsResponse(
            id: "x"
        )
        let response = try await client.declarations.taxAdjustmentsDelete(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxPaymentsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "tax": "tax",
                      "year": 1000000,
                      "month": 1000000,
                      "kind": "advance",
                      "amount": "amount",
                      "paidOn": "paidOn",
                      "reference": "reference",
                      "description": "description"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxPaymentsListDeclarationsResponse(
            rows: [
                TaxPaymentsListDeclarationsResponseRowsItem(
                    id: "id",
                    tax: "tax",
                    year: 1000000,
                    month: Nullable<Int64>.value(1000000),
                    kind: .advance,
                    amount: "amount",
                    paidOn: "paidOn",
                    reference: Nullable<String>.value("reference"),
                    description: "description"
                )
            ]
        )
        let response = try await client.declarations.taxPaymentsList(
            request: .init(
                tax: .corporateIncomeTax,
                year: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxPaymentsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "tax": "tax",
                      "year": 1000000,
                      "month": 1000000,
                      "kind": "advance",
                      "amount": "amount",
                      "paidOn": "paidOn",
                      "reference": "reference",
                      "description": "description"
                    },
                    {
                      "id": "x",
                      "tax": "tax",
                      "year": 1000000,
                      "month": 1000000,
                      "kind": "advance",
                      "amount": "amount",
                      "paidOn": "paidOn",
                      "reference": "reference",
                      "description": "description"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxPaymentsListDeclarationsResponse(
            rows: [
                TaxPaymentsListDeclarationsResponseRowsItem(
                    id: "x",
                    tax: "tax",
                    year: 1000000,
                    month: Nullable<Int64>.value(1000000),
                    kind: .advance,
                    amount: "amount",
                    paidOn: "paidOn",
                    reference: Nullable<String>.value("reference"),
                    description: "description"
                ),
                TaxPaymentsListDeclarationsResponseRowsItem(
                    id: "x",
                    tax: "tax",
                    year: 1000000,
                    month: Nullable<Int64>.value(1000000),
                    kind: .advance,
                    amount: "amount",
                    paidOn: "paidOn",
                    reference: Nullable<String>.value("reference"),
                    description: "description"
                )
            ]
        )
        let response = try await client.declarations.taxPaymentsList(
            request: .init(
                tax: .corporateIncomeTax,
                year: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxPaymentsCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "tax": "tax",
                  "year": 1000000,
                  "month": 1000000,
                  "kind": "advance",
                  "amount": "amount",
                  "paidOn": "paidOn",
                  "reference": "reference",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxPaymentsCreateDeclarationsResponse(
            id: "id",
            tax: "tax",
            year: 1000000,
            month: Nullable<Int64>.value(1000000),
            kind: .advance,
            amount: "amount",
            paidOn: "paidOn",
            reference: Nullable<String>.value("reference"),
            description: "description"
        )
        let response = try await client.declarations.taxPaymentsCreate(
            request: .init(
                tax: .corporateIncomeTax,
                year: 1000000,
                kind: .advance,
                amount: "121.00",
                paidOn: CalendarDate("2026-07-01")!,
                description: "description"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxPaymentsCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "tax": "tax",
                  "year": 1000000,
                  "month": 1000000,
                  "kind": "advance",
                  "amount": "amount",
                  "paidOn": "paidOn",
                  "reference": "reference",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxPaymentsCreateDeclarationsResponse(
            id: "x",
            tax: "tax",
            year: 1000000,
            month: Nullable<Int64>.value(1000000),
            kind: .advance,
            amount: "amount",
            paidOn: "paidOn",
            reference: Nullable<String>.value("reference"),
            description: "description"
        )
        let response = try await client.declarations.taxPaymentsCreate(
            request: .init(
                tax: .corporateIncomeTax,
                year: 1000000,
                kind: .advance,
                amount: "amount",
                paidOn: CalendarDate("2023-01-15")!,
                description: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxPaymentsUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "tax": "tax",
                  "year": 1000000,
                  "month": 1000000,
                  "kind": "advance",
                  "amount": "amount",
                  "paidOn": "paidOn",
                  "reference": "reference",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxPaymentsUpdateDeclarationsResponse(
            id: "id",
            tax: "tax",
            year: 1000000,
            month: Nullable<Int64>.value(1000000),
            kind: .advance,
            amount: "amount",
            paidOn: "paidOn",
            reference: Nullable<String>.value("reference"),
            description: "description"
        )
        let response = try await client.declarations.taxPaymentsUpdate(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxPaymentsUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "tax": "tax",
                  "year": 1000000,
                  "month": 1000000,
                  "kind": "advance",
                  "amount": "amount",
                  "paidOn": "paidOn",
                  "reference": "reference",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxPaymentsUpdateDeclarationsResponse(
            id: "x",
            tax: "tax",
            year: 1000000,
            month: Nullable<Int64>.value(1000000),
            kind: .advance,
            amount: "amount",
            paidOn: "paidOn",
            reference: Nullable<String>.value("reference"),
            description: "description"
        )
        let response = try await client.declarations.taxPaymentsUpdate(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxPaymentsDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxPaymentsDeleteDeclarationsResponse(
            id: "id"
        )
        let response = try await client.declarations.taxPaymentsDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func taxPaymentsDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = TaxPaymentsDeleteDeclarationsResponse(
            id: "x"
        )
        let response = try await client.declarations.taxPaymentsDelete(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataSet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fiscalYear": 1000000,
                  "percent": "percent"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataSetDeclarationsResponse(
            fiscalYear: 1000000,
            percent: "percent"
        )
        let response = try await client.declarations.vatProrataSet(
            request: .init(
                fiscalYear: 1000000,
                percent: "percent"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataSet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fiscalYear": 1000000,
                  "percent": "percent"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataSetDeclarationsResponse(
            fiscalYear: 1000000,
            percent: "percent"
        )
        let response = try await client.declarations.vatProrataSet(
            request: .init(
                fiscalYear: 1000000,
                percent: "percent"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fiscalYear": 1000000,
                  "percent": "percent"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataGetDeclarationsResponse(
            fiscalYear: 1000000,
            percent: "percent"
        )
        let response = try await client.declarations.vatProrataGet(
            request: .init(fiscalYear: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fiscalYear": 1000000,
                  "percent": "percent"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataGetDeclarationsResponse(
            fiscalYear: 1000000,
            percent: "percent"
        )
        let response = try await client.declarations.vatProrataGet(
            request: .init(fiscalYear: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataAdjustmentGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fiscalYear": 1000000,
                  "provisionalPercent": "provisionalPercent",
                  "computedPercent": "computedPercent",
                  "definitivePercent": "definitivePercent",
                  "turnoverWithDeduction": "turnoverWithDeduction",
                  "turnoverWithoutDeduction": "turnoverWithoutDeduction",
                  "capitalGoodsSales": "capitalGoodsSales",
                  "proRataVat": "proRataVat",
                  "deductedVat": "deductedVat",
                  "definitiveDeductibleVat": "definitiveDeductibleVat",
                  "adjustment": "adjustment",
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataAdjustmentGetDeclarationsResponse(
            fiscalYear: 1000000,
            provisionalPercent: Nullable<String>.value("provisionalPercent"),
            computedPercent: Nullable<String>.value("computedPercent"),
            definitivePercent: Nullable<String>.value("definitivePercent"),
            turnoverWithDeduction: "turnoverWithDeduction",
            turnoverWithoutDeduction: "turnoverWithoutDeduction",
            capitalGoodsSales: "capitalGoodsSales",
            proRataVat: "proRataVat",
            deductedVat: "deductedVat",
            definitiveDeductibleVat: Nullable<String>.value("definitiveDeductibleVat"),
            adjustment: Nullable<String>.value("adjustment"),
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.vatProrataAdjustmentGet(
            request: .init(fiscalYear: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataAdjustmentGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fiscalYear": 1000000,
                  "provisionalPercent": "provisionalPercent",
                  "computedPercent": "computedPercent",
                  "definitivePercent": "definitivePercent",
                  "turnoverWithDeduction": "turnoverWithDeduction",
                  "turnoverWithoutDeduction": "turnoverWithoutDeduction",
                  "capitalGoodsSales": "capitalGoodsSales",
                  "proRataVat": "proRataVat",
                  "deductedVat": "deductedVat",
                  "definitiveDeductibleVat": "definitiveDeductibleVat",
                  "adjustment": "adjustment",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataAdjustmentGetDeclarationsResponse(
            fiscalYear: 1000000,
            provisionalPercent: Nullable<String>.value("provisionalPercent"),
            computedPercent: Nullable<String>.value("computedPercent"),
            definitivePercent: Nullable<String>.value("definitivePercent"),
            turnoverWithDeduction: "turnoverWithDeduction",
            turnoverWithoutDeduction: "turnoverWithoutDeduction",
            capitalGoodsSales: "capitalGoodsSales",
            proRataVat: "proRataVat",
            deductedVat: "deductedVat",
            definitiveDeductibleVat: Nullable<String>.value("definitiveDeductibleVat"),
            adjustment: Nullable<String>.value("adjustment"),
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.vatProrataAdjustmentGet(
            request: .init(fiscalYear: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataAdjustmentPost1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "date": "2026-07-01",
                  "fiscalYear": 1000000,
                  "definitivePercent": "definitivePercent",
                  "amount": "amount"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataAdjustmentPostDeclarationsResponse(
            id: "id",
            date: CalendarDate("2026-07-01")!,
            fiscalYear: 1000000,
            definitivePercent: "definitivePercent",
            amount: "amount"
        )
        let response = try await client.declarations.vatProrataAdjustmentPost(
            request: .init(
                fiscalYear: 1000000,
                accountCode: "accountCode"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataAdjustmentPost2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "date": "2023-01-15",
                  "fiscalYear": 1000000,
                  "definitivePercent": "definitivePercent",
                  "amount": "amount"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataAdjustmentPostDeclarationsResponse(
            id: "id",
            date: CalendarDate("2023-01-15")!,
            fiscalYear: 1000000,
            definitivePercent: "definitivePercent",
            amount: "amount"
        )
        let response = try await client.declarations.vatProrataAdjustmentPost(
            request: .init(
                fiscalYear: 1000000,
                accountCode: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "fiscalYear": 1000000,
                      "percent": "percent"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataListDeclarationsResponse(
            rows: [
                VatProrataListDeclarationsResponseRowsItem(
                    fiscalYear: 1000000,
                    percent: "percent"
                )
            ]
        )
        let response = try await client.declarations.vatProrataList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func vatProrataList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "fiscalYear": 1000000,
                      "percent": "percent"
                    },
                    {
                      "fiscalYear": 1000000,
                      "percent": "percent"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = VatProrataListDeclarationsResponse(
            rows: [
                VatProrataListDeclarationsResponseRowsItem(
                    fiscalYear: 1000000,
                    percent: "percent"
                ),
                VatProrataListDeclarationsResponseRowsItem(
                    fiscalYear: 1000000,
                    percent: "percent"
                )
            ]
        )
        let response = try await client.declarations.vatProrataList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "approval": {
                    "id": "id",
                    "year": 1000000,
                    "adopted": true,
                    "adoptionDate": "2026-07-01",
                    "dateOfPreparation": "dateOfPreparation",
                    "audited": true,
                    "auditReportQualified": true,
                    "auditorNotElected": true,
                    "notesText": "notesText",
                    "managementReportText": "managementReportText",
                    "auditorReportText": "auditorReportText",
                    "auditorReportDate": "2026-07-01",
                    "resultToReserves": "resultToReserves",
                    "resultToLossCompensation": "resultToLossCompensation",
                    "resultToRemainder": "resultToRemainder",
                    "signatures": [
                      {
                        "id": "id",
                        "directorName": "directorName",
                        "directorType": "managing_current",
                        "signed": true,
                        "signedOn": null,
                        "signedAt": "2026-07-01T09:30:00Z",
                        "reasonNotSigned": null
                      }
                    ],
                    "distributions": [
                      {
                        "id": "id",
                        "decidedOn": "decidedOn",
                        "kind": "dividend",
                        "amount": "amount",
                        "description": null
                      }
                    ],
                    "attachments": [
                      {
                        "id": "id",
                        "kind": "full_report",
                        "name": "name",
                        "fileId": "fileId",
                        "fileName": "fileName",
                        "mimeType": "mimeType",
                        "sizeBytes": 1000000,
                        "storageKey": "storageKey"
                      }
                    ]
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsGetDeclarationsResponse(
            approval: Nullable<AnnualAccountsGetDeclarationsResponseApproval>.value(AnnualAccountsGetDeclarationsResponseApproval(
                id: "id",
                year: 1000000,
                adopted: true,
                adoptionDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                dateOfPreparation: "dateOfPreparation",
                audited: true,
                auditReportQualified: Nullable<Bool>.value(true),
                auditorNotElected: true,
                notesText: Nullable<String>.value("notesText"),
                managementReportText: Nullable<String>.value("managementReportText"),
                auditorReportText: Nullable<String>.value("auditorReportText"),
                auditorReportDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                resultToReserves: Nullable<String>.value("resultToReserves"),
                resultToLossCompensation: Nullable<String>.value("resultToLossCompensation"),
                resultToRemainder: Nullable<String>.value("resultToRemainder"),
                signatures: [
                    AnnualAccountsGetDeclarationsResponseApprovalSignaturesItem(
                        id: "id",
                        directorName: "directorName",
                        directorType: .managingCurrent,
                        signed: true,
                        signedOn: .null,
                        signedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                        reasonNotSigned: .null
                    )
                ],
                distributions: [
                    AnnualAccountsGetDeclarationsResponseApprovalDistributionsItem(
                        id: "id",
                        decidedOn: "decidedOn",
                        kind: .dividend,
                        amount: "amount",
                        description: .null
                    )
                ],
                attachments: [
                    AnnualAccountsGetDeclarationsResponseApprovalAttachmentsItem(
                        id: "id",
                        kind: .fullReport,
                        name: "name",
                        fileId: "fileId",
                        fileName: "fileName",
                        mimeType: "mimeType",
                        sizeBytes: 1000000,
                        storageKey: "storageKey"
                    )
                ]
            ))
        )
        let response = try await client.declarations.annualAccountsGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "approval": {
                    "id": "x",
                    "year": 1000000,
                    "adopted": true,
                    "adoptionDate": "2023-01-15",
                    "dateOfPreparation": "dateOfPreparation",
                    "audited": true,
                    "auditReportQualified": true,
                    "auditorNotElected": true,
                    "notesText": "notesText",
                    "managementReportText": "managementReportText",
                    "auditorReportText": "auditorReportText",
                    "auditorReportDate": "2023-01-15",
                    "resultToReserves": "resultToReserves",
                    "resultToLossCompensation": "resultToLossCompensation",
                    "resultToRemainder": "resultToRemainder",
                    "signatures": [
                      {
                        "id": "x",
                        "directorName": "directorName",
                        "directorType": "managing_current",
                        "signed": true,
                        "signedOn": "signedOn",
                        "signedAt": "2024-01-15T09:30:00Z",
                        "reasonNotSigned": "reasonNotSigned"
                      },
                      {
                        "id": "x",
                        "directorName": "directorName",
                        "directorType": "managing_current",
                        "signed": true,
                        "signedOn": "signedOn",
                        "signedAt": "2024-01-15T09:30:00Z",
                        "reasonNotSigned": "reasonNotSigned"
                      }
                    ],
                    "distributions": [
                      {
                        "id": "x",
                        "decidedOn": "decidedOn",
                        "kind": "dividend",
                        "amount": "amount",
                        "description": "description"
                      },
                      {
                        "id": "x",
                        "decidedOn": "decidedOn",
                        "kind": "dividend",
                        "amount": "amount",
                        "description": "description"
                      }
                    ],
                    "attachments": [
                      {
                        "id": "x",
                        "kind": "full_report",
                        "name": "name",
                        "fileId": "x",
                        "fileName": "fileName",
                        "mimeType": "mimeType",
                        "sizeBytes": 1000000,
                        "storageKey": "storageKey"
                      },
                      {
                        "id": "x",
                        "kind": "full_report",
                        "name": "name",
                        "fileId": "x",
                        "fileName": "fileName",
                        "mimeType": "mimeType",
                        "sizeBytes": 1000000,
                        "storageKey": "storageKey"
                      }
                    ]
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsGetDeclarationsResponse(
            approval: Nullable<AnnualAccountsGetDeclarationsResponseApproval>.value(AnnualAccountsGetDeclarationsResponseApproval(
                id: "x",
                year: 1000000,
                adopted: true,
                adoptionDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                dateOfPreparation: "dateOfPreparation",
                audited: true,
                auditReportQualified: Nullable<Bool>.value(true),
                auditorNotElected: true,
                notesText: Nullable<String>.value("notesText"),
                managementReportText: Nullable<String>.value("managementReportText"),
                auditorReportText: Nullable<String>.value("auditorReportText"),
                auditorReportDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                resultToReserves: Nullable<String>.value("resultToReserves"),
                resultToLossCompensation: Nullable<String>.value("resultToLossCompensation"),
                resultToRemainder: Nullable<String>.value("resultToRemainder"),
                signatures: [
                    AnnualAccountsGetDeclarationsResponseApprovalSignaturesItem(
                        id: "x",
                        directorName: "directorName",
                        directorType: .managingCurrent,
                        signed: true,
                        signedOn: Nullable<String>.value("signedOn"),
                        signedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        reasonNotSigned: Nullable<String>.value("reasonNotSigned")
                    ),
                    AnnualAccountsGetDeclarationsResponseApprovalSignaturesItem(
                        id: "x",
                        directorName: "directorName",
                        directorType: .managingCurrent,
                        signed: true,
                        signedOn: Nullable<String>.value("signedOn"),
                        signedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                        reasonNotSigned: Nullable<String>.value("reasonNotSigned")
                    )
                ],
                distributions: [
                    AnnualAccountsGetDeclarationsResponseApprovalDistributionsItem(
                        id: "x",
                        decidedOn: "decidedOn",
                        kind: .dividend,
                        amount: "amount",
                        description: Nullable<String>.value("description")
                    ),
                    AnnualAccountsGetDeclarationsResponseApprovalDistributionsItem(
                        id: "x",
                        decidedOn: "decidedOn",
                        kind: .dividend,
                        amount: "amount",
                        description: Nullable<String>.value("description")
                    )
                ],
                attachments: [
                    AnnualAccountsGetDeclarationsResponseApprovalAttachmentsItem(
                        id: "x",
                        kind: .fullReport,
                        name: "name",
                        fileId: "x",
                        fileName: "fileName",
                        mimeType: "mimeType",
                        sizeBytes: 1000000,
                        storageKey: "storageKey"
                    ),
                    AnnualAccountsGetDeclarationsResponseApprovalAttachmentsItem(
                        id: "x",
                        kind: .fullReport,
                        name: "name",
                        fileId: "x",
                        fileName: "fileName",
                        mimeType: "mimeType",
                        sizeBytes: 1000000,
                        storageKey: "storageKey"
                    )
                ]
            ))
        )
        let response = try await client.declarations.annualAccountsGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsSet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "year": 1000000,
                  "adopted": true,
                  "adoptionDate": "2026-07-01",
                  "dateOfPreparation": "dateOfPreparation",
                  "audited": true,
                  "auditReportQualified": true,
                  "auditorNotElected": true,
                  "notesText": "notesText",
                  "managementReportText": "managementReportText",
                  "auditorReportText": "auditorReportText",
                  "auditorReportDate": "2026-07-01",
                  "resultToReserves": "resultToReserves",
                  "resultToLossCompensation": "resultToLossCompensation",
                  "resultToRemainder": "resultToRemainder",
                  "signatures": [
                    {
                      "id": "id",
                      "directorName": "directorName",
                      "directorType": "managing_current",
                      "signed": true,
                      "signedOn": "signedOn",
                      "signedAt": "2026-07-01T09:30:00Z",
                      "reasonNotSigned": "reasonNotSigned"
                    }
                  ],
                  "distributions": [
                    {
                      "id": "id",
                      "decidedOn": "decidedOn",
                      "kind": "dividend",
                      "amount": "amount",
                      "description": "description"
                    }
                  ],
                  "attachments": [
                    {
                      "id": "id",
                      "kind": "full_report",
                      "name": "name",
                      "fileId": "fileId",
                      "fileName": "fileName",
                      "mimeType": "mimeType",
                      "sizeBytes": 1000000,
                      "storageKey": "storageKey"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsSetDeclarationsResponse(
            id: "id",
            year: 1000000,
            adopted: true,
            adoptionDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dateOfPreparation: "dateOfPreparation",
            audited: true,
            auditReportQualified: Nullable<Bool>.value(true),
            auditorNotElected: true,
            notesText: Nullable<String>.value("notesText"),
            managementReportText: Nullable<String>.value("managementReportText"),
            auditorReportText: Nullable<String>.value("auditorReportText"),
            auditorReportDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            resultToReserves: Nullable<String>.value("resultToReserves"),
            resultToLossCompensation: Nullable<String>.value("resultToLossCompensation"),
            resultToRemainder: Nullable<String>.value("resultToRemainder"),
            signatures: [
                AnnualAccountsSetDeclarationsResponseSignaturesItem(
                    id: "id",
                    directorName: "directorName",
                    directorType: .managingCurrent,
                    signed: true,
                    signedOn: Nullable<String>.value("signedOn"),
                    signedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    reasonNotSigned: Nullable<String>.value("reasonNotSigned")
                )
            ],
            distributions: [
                AnnualAccountsSetDeclarationsResponseDistributionsItem(
                    id: "id",
                    decidedOn: "decidedOn",
                    kind: .dividend,
                    amount: "amount",
                    description: Nullable<String>.value("description")
                )
            ],
            attachments: [
                AnnualAccountsSetDeclarationsResponseAttachmentsItem(
                    id: "id",
                    kind: .fullReport,
                    name: "name",
                    fileId: "fileId",
                    fileName: "fileName",
                    mimeType: "mimeType",
                    sizeBytes: 1000000,
                    storageKey: "storageKey"
                )
            ]
        )
        let response = try await client.declarations.annualAccountsSet(
            request: .init(
                year: 1000000,
                adopted: true,
                dateOfPreparation: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsSet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "year": 1000000,
                  "adopted": true,
                  "adoptionDate": "2023-01-15",
                  "dateOfPreparation": "dateOfPreparation",
                  "audited": true,
                  "auditReportQualified": true,
                  "auditorNotElected": true,
                  "notesText": "notesText",
                  "managementReportText": "managementReportText",
                  "auditorReportText": "auditorReportText",
                  "auditorReportDate": "2023-01-15",
                  "resultToReserves": "resultToReserves",
                  "resultToLossCompensation": "resultToLossCompensation",
                  "resultToRemainder": "resultToRemainder",
                  "signatures": [
                    {
                      "id": "x",
                      "directorName": "directorName",
                      "directorType": "managing_current",
                      "signed": true,
                      "signedOn": "signedOn",
                      "signedAt": "2024-01-15T09:30:00Z",
                      "reasonNotSigned": "reasonNotSigned"
                    },
                    {
                      "id": "x",
                      "directorName": "directorName",
                      "directorType": "managing_current",
                      "signed": true,
                      "signedOn": "signedOn",
                      "signedAt": "2024-01-15T09:30:00Z",
                      "reasonNotSigned": "reasonNotSigned"
                    }
                  ],
                  "distributions": [
                    {
                      "id": "x",
                      "decidedOn": "decidedOn",
                      "kind": "dividend",
                      "amount": "amount",
                      "description": "description"
                    },
                    {
                      "id": "x",
                      "decidedOn": "decidedOn",
                      "kind": "dividend",
                      "amount": "amount",
                      "description": "description"
                    }
                  ],
                  "attachments": [
                    {
                      "id": "x",
                      "kind": "full_report",
                      "name": "name",
                      "fileId": "x",
                      "fileName": "fileName",
                      "mimeType": "mimeType",
                      "sizeBytes": 1000000,
                      "storageKey": "storageKey"
                    },
                    {
                      "id": "x",
                      "kind": "full_report",
                      "name": "name",
                      "fileId": "x",
                      "fileName": "fileName",
                      "mimeType": "mimeType",
                      "sizeBytes": 1000000,
                      "storageKey": "storageKey"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsSetDeclarationsResponse(
            id: "x",
            year: 1000000,
            adopted: true,
            adoptionDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dateOfPreparation: "dateOfPreparation",
            audited: true,
            auditReportQualified: Nullable<Bool>.value(true),
            auditorNotElected: true,
            notesText: Nullable<String>.value("notesText"),
            managementReportText: Nullable<String>.value("managementReportText"),
            auditorReportText: Nullable<String>.value("auditorReportText"),
            auditorReportDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            resultToReserves: Nullable<String>.value("resultToReserves"),
            resultToLossCompensation: Nullable<String>.value("resultToLossCompensation"),
            resultToRemainder: Nullable<String>.value("resultToRemainder"),
            signatures: [
                AnnualAccountsSetDeclarationsResponseSignaturesItem(
                    id: "x",
                    directorName: "directorName",
                    directorType: .managingCurrent,
                    signed: true,
                    signedOn: Nullable<String>.value("signedOn"),
                    signedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    reasonNotSigned: Nullable<String>.value("reasonNotSigned")
                ),
                AnnualAccountsSetDeclarationsResponseSignaturesItem(
                    id: "x",
                    directorName: "directorName",
                    directorType: .managingCurrent,
                    signed: true,
                    signedOn: Nullable<String>.value("signedOn"),
                    signedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    reasonNotSigned: Nullable<String>.value("reasonNotSigned")
                )
            ],
            distributions: [
                AnnualAccountsSetDeclarationsResponseDistributionsItem(
                    id: "x",
                    decidedOn: "decidedOn",
                    kind: .dividend,
                    amount: "amount",
                    description: Nullable<String>.value("description")
                ),
                AnnualAccountsSetDeclarationsResponseDistributionsItem(
                    id: "x",
                    decidedOn: "decidedOn",
                    kind: .dividend,
                    amount: "amount",
                    description: Nullable<String>.value("description")
                )
            ],
            attachments: [
                AnnualAccountsSetDeclarationsResponseAttachmentsItem(
                    id: "x",
                    kind: .fullReport,
                    name: "name",
                    fileId: "x",
                    fileName: "fileName",
                    mimeType: "mimeType",
                    sizeBytes: 1000000,
                    storageKey: "storageKey"
                ),
                AnnualAccountsSetDeclarationsResponseAttachmentsItem(
                    id: "x",
                    kind: .fullReport,
                    name: "name",
                    fileId: "x",
                    fileName: "fileName",
                    mimeType: "mimeType",
                    sizeBytes: 1000000,
                    storageKey: "storageKey"
                )
            ]
        )
        let response = try await client.declarations.annualAccountsSet(
            request: .init(
                year: 1000000,
                adopted: true,
                dateOfPreparation: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsSignaturesCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "directorName": "directorName",
                  "directorType": "managing_current",
                  "signed": true,
                  "signedOn": "signedOn",
                  "signedAt": "2026-07-01T09:30:00Z",
                  "reasonNotSigned": "reasonNotSigned"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsSignaturesCreateDeclarationsResponse(
            id: "id",
            directorName: "directorName",
            directorType: .managingCurrent,
            signed: true,
            signedOn: Nullable<String>.value("signedOn"),
            signedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reasonNotSigned: Nullable<String>.value("reasonNotSigned")
        )
        let response = try await client.declarations.annualAccountsSignaturesCreate(
            request: .init(
                year: 1000000,
                directorName: "directorName",
                directorType: .managingCurrent,
                signed: true
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsSignaturesCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "directorName": "directorName",
                  "directorType": "managing_current",
                  "signed": true,
                  "signedOn": "signedOn",
                  "signedAt": "2024-01-15T09:30:00Z",
                  "reasonNotSigned": "reasonNotSigned"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsSignaturesCreateDeclarationsResponse(
            id: "x",
            directorName: "directorName",
            directorType: .managingCurrent,
            signed: true,
            signedOn: Nullable<String>.value("signedOn"),
            signedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reasonNotSigned: Nullable<String>.value("reasonNotSigned")
        )
        let response = try await client.declarations.annualAccountsSignaturesCreate(
            request: .init(
                year: 1000000,
                directorName: "x",
                directorType: .managingCurrent,
                signed: true
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsSignaturesUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "directorName": "directorName",
                  "directorType": "managing_current",
                  "signed": true,
                  "signedOn": "signedOn",
                  "signedAt": "2026-07-01T09:30:00Z",
                  "reasonNotSigned": "reasonNotSigned"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsSignaturesUpdateDeclarationsResponse(
            id: "id",
            directorName: "directorName",
            directorType: .managingCurrent,
            signed: true,
            signedOn: Nullable<String>.value("signedOn"),
            signedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reasonNotSigned: Nullable<String>.value("reasonNotSigned")
        )
        let response = try await client.declarations.annualAccountsSignaturesUpdate(
            request: .init(
                id: "id",
                directorName: "directorName",
                directorType: .managingCurrent,
                signed: true
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsSignaturesUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "directorName": "directorName",
                  "directorType": "managing_current",
                  "signed": true,
                  "signedOn": "signedOn",
                  "signedAt": "2024-01-15T09:30:00Z",
                  "reasonNotSigned": "reasonNotSigned"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsSignaturesUpdateDeclarationsResponse(
            id: "x",
            directorName: "directorName",
            directorType: .managingCurrent,
            signed: true,
            signedOn: Nullable<String>.value("signedOn"),
            signedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reasonNotSigned: Nullable<String>.value("reasonNotSigned")
        )
        let response = try await client.declarations.annualAccountsSignaturesUpdate(
            request: .init(
                id: "x",
                directorName: "x",
                directorType: .managingCurrent,
                signed: true
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsSignaturesDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsSignaturesDeleteDeclarationsResponse(
            id: "id"
        )
        let response = try await client.declarations.annualAccountsSignaturesDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsSignaturesDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsSignaturesDeleteDeclarationsResponse(
            id: "x"
        )
        let response = try await client.declarations.annualAccountsSignaturesDelete(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsDistributionsCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "decidedOn": "decidedOn",
                  "kind": "dividend",
                  "amount": "amount",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsDistributionsCreateDeclarationsResponse(
            id: "id",
            decidedOn: "decidedOn",
            kind: .dividend,
            amount: "amount",
            description: Nullable<String>.value("description")
        )
        let response = try await client.declarations.annualAccountsDistributionsCreate(
            request: .init(
                year: 1000000,
                decidedOn: CalendarDate("2026-07-01")!,
                kind: .dividend,
                amount: "121.00"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsDistributionsCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "decidedOn": "decidedOn",
                  "kind": "dividend",
                  "amount": "amount",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsDistributionsCreateDeclarationsResponse(
            id: "x",
            decidedOn: "decidedOn",
            kind: .dividend,
            amount: "amount",
            description: Nullable<String>.value("description")
        )
        let response = try await client.declarations.annualAccountsDistributionsCreate(
            request: .init(
                year: 1000000,
                decidedOn: CalendarDate("2023-01-15")!,
                kind: .dividend,
                amount: "amount"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsDistributionsUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "decidedOn": "decidedOn",
                  "kind": "dividend",
                  "amount": "amount",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsDistributionsUpdateDeclarationsResponse(
            id: "id",
            decidedOn: "decidedOn",
            kind: .dividend,
            amount: "amount",
            description: Nullable<String>.value("description")
        )
        let response = try await client.declarations.annualAccountsDistributionsUpdate(
            request: .init(
                id: "id",
                decidedOn: CalendarDate("2026-07-01")!,
                kind: .dividend,
                amount: "121.00"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsDistributionsUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "decidedOn": "decidedOn",
                  "kind": "dividend",
                  "amount": "amount",
                  "description": "description"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsDistributionsUpdateDeclarationsResponse(
            id: "x",
            decidedOn: "decidedOn",
            kind: .dividend,
            amount: "amount",
            description: Nullable<String>.value("description")
        )
        let response = try await client.declarations.annualAccountsDistributionsUpdate(
            request: .init(
                id: "x",
                decidedOn: CalendarDate("2023-01-15")!,
                kind: .dividend,
                amount: "amount"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsDistributionsDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsDistributionsDeleteDeclarationsResponse(
            id: "id"
        )
        let response = try await client.declarations.annualAccountsDistributionsDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsDistributionsDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsDistributionsDeleteDeclarationsResponse(
            id: "x"
        )
        let response = try await client.declarations.annualAccountsDistributionsDelete(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsAttachmentsAdd1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "kind": "full_report",
                  "name": "name",
                  "fileId": "fileId",
                  "fileName": "fileName",
                  "mimeType": "mimeType",
                  "sizeBytes": 1000000,
                  "storageKey": "storageKey"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsAttachmentsAddDeclarationsResponse(
            id: "id",
            kind: .fullReport,
            name: "name",
            fileId: "fileId",
            fileName: "fileName",
            mimeType: "mimeType",
            sizeBytes: 1000000,
            storageKey: "storageKey"
        )
        let response = try await client.declarations.annualAccountsAttachmentsAdd(
            request: .init(
                year: 1000000,
                kind: .fullReport,
                ref: "ref"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsAttachmentsAdd2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "kind": "full_report",
                  "name": "name",
                  "fileId": "x",
                  "fileName": "fileName",
                  "mimeType": "mimeType",
                  "sizeBytes": 1000000,
                  "storageKey": "storageKey"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsAttachmentsAddDeclarationsResponse(
            id: "x",
            kind: .fullReport,
            name: "name",
            fileId: "x",
            fileName: "fileName",
            mimeType: "mimeType",
            sizeBytes: 1000000,
            storageKey: "storageKey"
        )
        let response = try await client.declarations.annualAccountsAttachmentsAdd(
            request: .init(
                year: 1000000,
                kind: .fullReport,
                ref: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsAttachmentsDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsAttachmentsDeleteDeclarationsResponse(
            id: "id"
        )
        let response = try await client.declarations.annualAccountsAttachmentsDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func annualAccountsAttachmentsDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AnnualAccountsAttachmentsDeleteDeclarationsResponse(
            id: "x"
        )
        let response = try await client.declarations.annualAccountsAttachmentsDelete(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cyTd4Generate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "taxIdentificationCode": "taxIdentificationCode",
                  "fileName": "fileName",
                  "xml": "xml",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CyTd4GenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            taxIdentificationCode: "taxIdentificationCode",
            fileName: "fileName",
            xml: "xml",
            fields: [
                CyTd4GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.cyTd4Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cyTd4Generate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "taxIdentificationCode": "taxIdentificationCode",
                  "fileName": "fileName",
                  "xml": "xml",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CyTd4GenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            taxIdentificationCode: "taxIdentificationCode",
            fileName: "fileName",
            xml: "xml",
            fields: [
                CyTd4GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                CyTd4GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.cyTd4Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cyHe32Generate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "madeUpTo": "madeUpTo",
                  "registrarNumber": "registrarNumber",
                  "companyName": "companyName",
                  "fileName": "fileName",
                  "xml": "xml",
                  "pdfFileName": "pdfFileName",
                  "pdf": "pdf",
                  "formSource": "formSource",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "members": [
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "shares": "shares",
                      "nominalValue": "nominalValue",
                      "shareClass": "shareClass"
                    }
                  ],
                  "officers": [
                    {
                      "position": "position",
                      "name": "name",
                      "identifier": "identifier"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CyHe32GenerateDeclarationsResponse(
            year: 1000000,
            madeUpTo: "madeUpTo",
            registrarNumber: "registrarNumber",
            companyName: "companyName",
            fileName: "fileName",
            xml: "xml",
            pdfFileName: "pdfFileName",
            pdf: "pdf",
            formSource: "formSource",
            fields: [
                CyHe32GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            members: [
                CyHe32GenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: "identifier",
                    shares: "shares",
                    nominalValue: "nominalValue",
                    shareClass: "shareClass"
                )
            ],
            officers: [
                CyHe32GenerateDeclarationsResponseOfficersItem(
                    position: "position",
                    name: "name",
                    identifier: Nullable<String>.value("identifier")
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.cyHe32Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func cyHe32Generate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "madeUpTo": "madeUpTo",
                  "registrarNumber": "registrarNumber",
                  "companyName": "companyName",
                  "fileName": "fileName",
                  "xml": "xml",
                  "pdfFileName": "pdfFileName",
                  "pdf": "pdf",
                  "formSource": "formSource",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "members": [
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "shares": "shares",
                      "nominalValue": "nominalValue",
                      "shareClass": "shareClass"
                    },
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "shares": "shares",
                      "nominalValue": "nominalValue",
                      "shareClass": "shareClass"
                    }
                  ],
                  "officers": [
                    {
                      "position": "position",
                      "name": "name",
                      "identifier": "identifier"
                    },
                    {
                      "position": "position",
                      "name": "name",
                      "identifier": "identifier"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CyHe32GenerateDeclarationsResponse(
            year: 1000000,
            madeUpTo: "madeUpTo",
            registrarNumber: "registrarNumber",
            companyName: "companyName",
            fileName: "fileName",
            xml: "xml",
            pdfFileName: "pdfFileName",
            pdf: "pdf",
            formSource: "formSource",
            fields: [
                CyHe32GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                CyHe32GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            members: [
                CyHe32GenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: "identifier",
                    shares: "shares",
                    nominalValue: "nominalValue",
                    shareClass: "shareClass"
                ),
                CyHe32GenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: "identifier",
                    shares: "shares",
                    nominalValue: "nominalValue",
                    shareClass: "shareClass"
                )
            ],
            officers: [
                CyHe32GenerateDeclarationsResponseOfficersItem(
                    position: "position",
                    name: "name",
                    identifier: Nullable<String>.value("identifier")
                ),
                CyHe32GenerateDeclarationsResponseOfficersItem(
                    position: "position",
                    name: "name",
                    identifier: Nullable<String>.value("identifier")
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.cyHe32Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deReturnsGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "fileName": "fileName",
                  "mimeType": "mimeType",
                  "variant": "variant",
                  "content": "content",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeReturnsGenerateDeclarationsResponse(
            ruleKey: "ruleKey",
            period: "period",
            fileName: "fileName",
            mimeType: "mimeType",
            variant: Nullable<String>.value("variant"),
            content: "content",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.deReturnsGenerate(
            request: .init(
                ruleKey: .deEBilanz,
                period: "period"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deReturnsGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "fileName": "fileName",
                  "mimeType": "mimeType",
                  "variant": "variant",
                  "content": "content",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeReturnsGenerateDeclarationsResponse(
            ruleKey: "ruleKey",
            period: "period",
            fileName: "fileName",
            mimeType: "mimeType",
            variant: Nullable<String>.value("variant"),
            content: "content",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.deReturnsGenerate(
            request: .init(
                ruleKey: .deEBilanz,
                period: "buzz"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deEuerGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "rows": [
                    {
                      "anlage": "EÜR",
                      "zeile": 1000000,
                      "kennzahl": "kennzahl",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeEuerGetDeclarationsResponse(
            year: 1000000,
            rows: [
                DeEuerGetDeclarationsResponseRowsItem(
                    anlage: .eur,
                    zeile: 1000000,
                    kennzahl: Nullable<String>.value("kennzahl"),
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.deEuerGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deEuerGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "rows": [
                    {
                      "anlage": "EÜR",
                      "zeile": 1000000,
                      "kennzahl": "kennzahl",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "anlage": "EÜR",
                      "zeile": 1000000,
                      "kennzahl": "kennzahl",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeEuerGetDeclarationsResponse(
            year: 1000000,
            rows: [
                DeEuerGetDeclarationsResponseRowsItem(
                    anlage: .eur,
                    zeile: 1000000,
                    kennzahl: Nullable<String>.value("kennzahl"),
                    label: "label",
                    value: "value"
                ),
                DeEuerGetDeclarationsResponseRowsItem(
                    anlage: .eur,
                    zeile: 1000000,
                    kennzahl: Nullable<String>.value("kennzahl"),
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.deEuerGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deReturnFactsGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "facts": {
                    "changedShareholderIds": [
                      "changedShareholderIds"
                    ],
                    "shareholderContracts": true,
                    "contracts": [
                      {
                        "kind": "kind",
                        "date": "2026-07-01",
                        "partner": "partner",
                        "amount": "-121.00"
                      }
                    ],
                    "harmfulShareAcquisition": true,
                    "coronaAid": "-121.00",
                    "lossCarryback": "-121.00",
                    "donationCarryforward": "-121.00",
                    "contributionAccountOpening": "-121.00",
                    "contributions": [
                      {
                        "name": "name",
                        "date": "2026-07-01",
                        "kind": "cash",
                        "amount": "-121.00"
                      }
                    ],
                    "distributions": [
                      {
                        "resolutionDate": "2026-07-01",
                        "paidOn": "2026-07-01",
                        "amount": "-121.00",
                        "certifiedReduction": "-121.00"
                      }
                    ],
                    "taxBalanceEquity": "-121.00",
                    "multipleMunicipalities": true,
                    "relocation": {
                      "date": "2026-07-01",
                      "from": "from",
                      "to": "to"
                    },
                    "municipalities": [
                      {
                        "name": "name",
                        "postalCode": "postalCode",
                        "ags": "ags",
                        "hebesatz": "121.00",
                        "wages": "-121.00"
                      }
                    ],
                    "landHoldings": [
                      {
                        "fileNumber": "fileNumber",
                        "assessedValue": "-121.00",
                        "category": "rental_east"
                      }
                    ],
                    "propertyTaxExpense": "-121.00",
                    "licencesToNonResidents": "-121.00",
                    "participations": [
                      {
                        "name": "name",
                        "countryCode": "countryCode",
                        "sharePercent": "121.0000",
                        "dividends": "-121.00"
                      }
                    ],
                    "foreignIncome": [
                      {
                        "countryCode": "countryCode",
                        "kind": "dividends",
                        "income": "-121.00"
                      }
                    ],
                    "smallBusinessSwitchDate": "2026-07-01",
                    "refundProcedureApplied": true,
                    "bic": "bic",
                    "representative": {
                      "role": "agent",
                      "name": "name",
                      "street": "street",
                      "houseNumber": "houseNumber",
                      "postalCode": "postalCode",
                      "city": "city"
                    },
                    "singleTransportTax": "-121.00",
                    "distanceSales": "-121.00",
                    "euerEinkunftsart": "1",
                    "euerEntnahmen": "-121.00",
                    "euerEinlagen": "-121.00"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeReturnFactsGetDeclarationsResponse(
            year: 1000000,
            facts: DeReturnFactsGetDeclarationsResponseFacts(
                changedShareholderIds: Optional([
                    "changedShareholderIds"
                ]),
                shareholderContracts: Optional(true),
                contracts: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsContractsItem(
                        kind: "kind",
                        date: CalendarDate("2026-07-01")!,
                        partner: "partner",
                        amount: "-121.00"
                    )
                ]),
                harmfulShareAcquisition: Optional(true),
                coronaAid: Optional("-121.00"),
                lossCarryback: Optional("-121.00"),
                donationCarryforward: Optional("-121.00"),
                contributionAccountOpening: Optional("-121.00"),
                contributions: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsContributionsItem(
                        name: "name",
                        date: CalendarDate("2026-07-01")!,
                        kind: .cash,
                        amount: "-121.00"
                    )
                ]),
                distributions: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsDistributionsItem(
                        resolutionDate: CalendarDate("2026-07-01")!,
                        paidOn: CalendarDate("2026-07-01")!,
                        amount: "-121.00",
                        certifiedReduction: "-121.00"
                    )
                ]),
                taxBalanceEquity: Optional("-121.00"),
                multipleMunicipalities: Optional(true),
                relocation: Optional(Nullable<DeReturnFactsGetDeclarationsResponseFactsRelocation>.value(DeReturnFactsGetDeclarationsResponseFactsRelocation(
                    date: CalendarDate("2026-07-01")!,
                    from: "from",
                    to: "to"
                ))),
                municipalities: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsMunicipalitiesItem(
                        name: "name",
                        postalCode: "postalCode",
                        ags: "ags",
                        hebesatz: "121.00",
                        wages: "-121.00"
                    )
                ]),
                landHoldings: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsLandHoldingsItem(
                        fileNumber: "fileNumber",
                        assessedValue: "-121.00",
                        category: .rentalEast
                    )
                ]),
                propertyTaxExpense: Optional("-121.00"),
                licencesToNonResidents: Optional("-121.00"),
                participations: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsParticipationsItem(
                        name: "name",
                        countryCode: "countryCode",
                        sharePercent: "121.0000",
                        dividends: "-121.00"
                    )
                ]),
                foreignIncome: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsForeignIncomeItem(
                        countryCode: "countryCode",
                        kind: .dividends,
                        income: "-121.00"
                    )
                ]),
                smallBusinessSwitchDate: Optional(Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!)),
                refundProcedureApplied: Optional(true),
                bic: Optional("bic"),
                representative: Optional(Nullable<DeReturnFactsGetDeclarationsResponseFactsRepresentative>.value(DeReturnFactsGetDeclarationsResponseFactsRepresentative(
                    role: .agent,
                    name: "name",
                    street: "street",
                    houseNumber: Optional("houseNumber"),
                    postalCode: "postalCode",
                    city: "city"
                ))),
                singleTransportTax: Optional("-121.00"),
                distanceSales: Optional("-121.00"),
                euerEinkunftsart: Optional(.one),
                euerEntnahmen: Optional("-121.00"),
                euerEinlagen: Optional("-121.00")
            )
        )
        let response = try await client.declarations.deReturnFactsGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deReturnFactsGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "facts": {
                    "changedShareholderIds": [
                      "changedShareholderIds",
                      "changedShareholderIds"
                    ],
                    "shareholderContracts": true,
                    "contracts": [
                      {
                        "kind": "x",
                        "date": "2023-01-15",
                        "partner": "x",
                        "amount": "amount"
                      },
                      {
                        "kind": "x",
                        "date": "2023-01-15",
                        "partner": "x",
                        "amount": "amount"
                      }
                    ],
                    "harmfulShareAcquisition": true,
                    "coronaAid": "coronaAid",
                    "lossCarryback": "lossCarryback",
                    "donationCarryforward": "donationCarryforward",
                    "contributionAccountOpening": "contributionAccountOpening",
                    "contributions": [
                      {
                        "name": "x",
                        "date": "2023-01-15",
                        "kind": "cash",
                        "description": "description",
                        "amount": "amount"
                      },
                      {
                        "name": "x",
                        "date": "2023-01-15",
                        "kind": "cash",
                        "description": "description",
                        "amount": "amount"
                      }
                    ],
                    "distributions": [
                      {
                        "resolutionDate": "2023-01-15",
                        "paidOn": "2023-01-15",
                        "amount": "amount",
                        "certifiedReduction": "certifiedReduction"
                      },
                      {
                        "resolutionDate": "2023-01-15",
                        "paidOn": "2023-01-15",
                        "amount": "amount",
                        "certifiedReduction": "certifiedReduction"
                      }
                    ],
                    "taxBalanceEquity": "taxBalanceEquity",
                    "multipleMunicipalities": true,
                    "relocation": {
                      "date": "2023-01-15",
                      "from": "x",
                      "to": "x"
                    },
                    "municipalities": [
                      {
                        "name": "x",
                        "postalCode": "postalCode",
                        "ags": "ags",
                        "hebesatz": "hebesatz",
                        "wages": "wages"
                      },
                      {
                        "name": "x",
                        "postalCode": "postalCode",
                        "ags": "ags",
                        "hebesatz": "hebesatz",
                        "wages": "wages"
                      }
                    ],
                    "landHoldings": [
                      {
                        "fileNumber": "x",
                        "assessedValue": "assessedValue",
                        "category": "rental_east"
                      },
                      {
                        "fileNumber": "x",
                        "assessedValue": "assessedValue",
                        "category": "rental_east"
                      }
                    ],
                    "propertyTaxExpense": "propertyTaxExpense",
                    "licencesToNonResidents": "licencesToNonResidents",
                    "participations": [
                      {
                        "name": "x",
                        "countryCode": "countryCode",
                        "sharePercent": "sharePercent",
                        "dividends": "dividends"
                      },
                      {
                        "name": "x",
                        "countryCode": "countryCode",
                        "sharePercent": "sharePercent",
                        "dividends": "dividends"
                      }
                    ],
                    "foreignIncome": [
                      {
                        "countryCode": "countryCode",
                        "kind": "dividends",
                        "income": "income"
                      },
                      {
                        "countryCode": "countryCode",
                        "kind": "dividends",
                        "income": "income"
                      }
                    ],
                    "smallBusinessSwitchDate": "2023-01-15",
                    "refundProcedureApplied": true,
                    "bic": "bic",
                    "representative": {
                      "role": "agent",
                      "name": "x",
                      "street": "x",
                      "houseNumber": "houseNumber",
                      "postalCode": "x",
                      "city": "x"
                    },
                    "singleTransportTax": "singleTransportTax",
                    "distanceSales": "distanceSales",
                    "euerEinkunftsart": "1",
                    "euerEntnahmen": "euerEntnahmen",
                    "euerEinlagen": "euerEinlagen"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeReturnFactsGetDeclarationsResponse(
            year: 1000000,
            facts: DeReturnFactsGetDeclarationsResponseFacts(
                changedShareholderIds: Optional([
                    "changedShareholderIds",
                    "changedShareholderIds"
                ]),
                shareholderContracts: Optional(true),
                contracts: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsContractsItem(
                        kind: "x",
                        date: CalendarDate("2023-01-15")!,
                        partner: "x",
                        amount: "amount"
                    ),
                    DeReturnFactsGetDeclarationsResponseFactsContractsItem(
                        kind: "x",
                        date: CalendarDate("2023-01-15")!,
                        partner: "x",
                        amount: "amount"
                    )
                ]),
                harmfulShareAcquisition: Optional(true),
                coronaAid: Optional("coronaAid"),
                lossCarryback: Optional("lossCarryback"),
                donationCarryforward: Optional("donationCarryforward"),
                contributionAccountOpening: Optional("contributionAccountOpening"),
                contributions: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsContributionsItem(
                        name: "x",
                        date: CalendarDate("2023-01-15")!,
                        kind: .cash,
                        description: Optional("description"),
                        amount: "amount"
                    ),
                    DeReturnFactsGetDeclarationsResponseFactsContributionsItem(
                        name: "x",
                        date: CalendarDate("2023-01-15")!,
                        kind: .cash,
                        description: Optional("description"),
                        amount: "amount"
                    )
                ]),
                distributions: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsDistributionsItem(
                        resolutionDate: CalendarDate("2023-01-15")!,
                        paidOn: CalendarDate("2023-01-15")!,
                        amount: "amount",
                        certifiedReduction: "certifiedReduction"
                    ),
                    DeReturnFactsGetDeclarationsResponseFactsDistributionsItem(
                        resolutionDate: CalendarDate("2023-01-15")!,
                        paidOn: CalendarDate("2023-01-15")!,
                        amount: "amount",
                        certifiedReduction: "certifiedReduction"
                    )
                ]),
                taxBalanceEquity: Optional("taxBalanceEquity"),
                multipleMunicipalities: Optional(true),
                relocation: Optional(Nullable<DeReturnFactsGetDeclarationsResponseFactsRelocation>.value(DeReturnFactsGetDeclarationsResponseFactsRelocation(
                    date: CalendarDate("2023-01-15")!,
                    from: "x",
                    to: "x"
                ))),
                municipalities: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsMunicipalitiesItem(
                        name: "x",
                        postalCode: "postalCode",
                        ags: "ags",
                        hebesatz: "hebesatz",
                        wages: "wages"
                    ),
                    DeReturnFactsGetDeclarationsResponseFactsMunicipalitiesItem(
                        name: "x",
                        postalCode: "postalCode",
                        ags: "ags",
                        hebesatz: "hebesatz",
                        wages: "wages"
                    )
                ]),
                landHoldings: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsLandHoldingsItem(
                        fileNumber: "x",
                        assessedValue: "assessedValue",
                        category: .rentalEast
                    ),
                    DeReturnFactsGetDeclarationsResponseFactsLandHoldingsItem(
                        fileNumber: "x",
                        assessedValue: "assessedValue",
                        category: .rentalEast
                    )
                ]),
                propertyTaxExpense: Optional("propertyTaxExpense"),
                licencesToNonResidents: Optional("licencesToNonResidents"),
                participations: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsParticipationsItem(
                        name: "x",
                        countryCode: "countryCode",
                        sharePercent: "sharePercent",
                        dividends: "dividends"
                    ),
                    DeReturnFactsGetDeclarationsResponseFactsParticipationsItem(
                        name: "x",
                        countryCode: "countryCode",
                        sharePercent: "sharePercent",
                        dividends: "dividends"
                    )
                ]),
                foreignIncome: Optional([
                    DeReturnFactsGetDeclarationsResponseFactsForeignIncomeItem(
                        countryCode: "countryCode",
                        kind: .dividends,
                        income: "income"
                    ),
                    DeReturnFactsGetDeclarationsResponseFactsForeignIncomeItem(
                        countryCode: "countryCode",
                        kind: .dividends,
                        income: "income"
                    )
                ]),
                smallBusinessSwitchDate: Optional(Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)),
                refundProcedureApplied: Optional(true),
                bic: Optional("bic"),
                representative: Optional(Nullable<DeReturnFactsGetDeclarationsResponseFactsRepresentative>.value(DeReturnFactsGetDeclarationsResponseFactsRepresentative(
                    role: .agent,
                    name: "x",
                    street: "x",
                    houseNumber: Optional("houseNumber"),
                    postalCode: "x",
                    city: "x"
                ))),
                singleTransportTax: Optional("singleTransportTax"),
                distanceSales: Optional("distanceSales"),
                euerEinkunftsart: Optional(.one),
                euerEntnahmen: Optional("euerEntnahmen"),
                euerEinlagen: Optional("euerEinlagen")
            )
        )
        let response = try await client.declarations.deReturnFactsGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deReturnFactsSet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "facts": {
                    "changedShareholderIds": [
                      "changedShareholderIds"
                    ],
                    "shareholderContracts": true,
                    "contracts": [
                      {
                        "kind": "kind",
                        "date": "2026-07-01",
                        "partner": "partner",
                        "amount": "-121.00"
                      }
                    ],
                    "harmfulShareAcquisition": true,
                    "coronaAid": "-121.00",
                    "lossCarryback": "-121.00",
                    "donationCarryforward": "-121.00",
                    "contributionAccountOpening": "-121.00",
                    "contributions": [
                      {
                        "name": "name",
                        "date": "2026-07-01",
                        "kind": "cash",
                        "amount": "-121.00"
                      }
                    ],
                    "distributions": [
                      {
                        "resolutionDate": "2026-07-01",
                        "paidOn": "2026-07-01",
                        "amount": "-121.00",
                        "certifiedReduction": "-121.00"
                      }
                    ],
                    "taxBalanceEquity": "-121.00",
                    "multipleMunicipalities": true,
                    "relocation": {
                      "date": "2026-07-01",
                      "from": "from",
                      "to": "to"
                    },
                    "municipalities": [
                      {
                        "name": "name",
                        "postalCode": "postalCode",
                        "ags": "ags",
                        "hebesatz": "121.00",
                        "wages": "-121.00"
                      }
                    ],
                    "landHoldings": [
                      {
                        "fileNumber": "fileNumber",
                        "assessedValue": "-121.00",
                        "category": "rental_east"
                      }
                    ],
                    "propertyTaxExpense": "-121.00",
                    "licencesToNonResidents": "-121.00",
                    "participations": [
                      {
                        "name": "name",
                        "countryCode": "countryCode",
                        "sharePercent": "121.0000",
                        "dividends": "-121.00"
                      }
                    ],
                    "foreignIncome": [
                      {
                        "countryCode": "countryCode",
                        "kind": "dividends",
                        "income": "-121.00"
                      }
                    ],
                    "smallBusinessSwitchDate": "2026-07-01",
                    "refundProcedureApplied": true,
                    "bic": "bic",
                    "representative": {
                      "role": "agent",
                      "name": "name",
                      "street": "street",
                      "houseNumber": "houseNumber",
                      "postalCode": "postalCode",
                      "city": "city"
                    },
                    "singleTransportTax": "-121.00",
                    "distanceSales": "-121.00",
                    "euerEinkunftsart": "1",
                    "euerEntnahmen": "-121.00",
                    "euerEinlagen": "-121.00"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeReturnFactsSetDeclarationsResponse(
            year: 1000000,
            facts: DeReturnFactsSetDeclarationsResponseFacts(
                changedShareholderIds: Optional([
                    "changedShareholderIds"
                ]),
                shareholderContracts: Optional(true),
                contracts: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsContractsItem(
                        kind: "kind",
                        date: CalendarDate("2026-07-01")!,
                        partner: "partner",
                        amount: "-121.00"
                    )
                ]),
                harmfulShareAcquisition: Optional(true),
                coronaAid: Optional("-121.00"),
                lossCarryback: Optional("-121.00"),
                donationCarryforward: Optional("-121.00"),
                contributionAccountOpening: Optional("-121.00"),
                contributions: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsContributionsItem(
                        name: "name",
                        date: CalendarDate("2026-07-01")!,
                        kind: .cash,
                        amount: "-121.00"
                    )
                ]),
                distributions: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsDistributionsItem(
                        resolutionDate: CalendarDate("2026-07-01")!,
                        paidOn: CalendarDate("2026-07-01")!,
                        amount: "-121.00",
                        certifiedReduction: "-121.00"
                    )
                ]),
                taxBalanceEquity: Optional("-121.00"),
                multipleMunicipalities: Optional(true),
                relocation: Optional(Nullable<DeReturnFactsSetDeclarationsResponseFactsRelocation>.value(DeReturnFactsSetDeclarationsResponseFactsRelocation(
                    date: CalendarDate("2026-07-01")!,
                    from: "from",
                    to: "to"
                ))),
                municipalities: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsMunicipalitiesItem(
                        name: "name",
                        postalCode: "postalCode",
                        ags: "ags",
                        hebesatz: "121.00",
                        wages: "-121.00"
                    )
                ]),
                landHoldings: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsLandHoldingsItem(
                        fileNumber: "fileNumber",
                        assessedValue: "-121.00",
                        category: .rentalEast
                    )
                ]),
                propertyTaxExpense: Optional("-121.00"),
                licencesToNonResidents: Optional("-121.00"),
                participations: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsParticipationsItem(
                        name: "name",
                        countryCode: "countryCode",
                        sharePercent: "121.0000",
                        dividends: "-121.00"
                    )
                ]),
                foreignIncome: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsForeignIncomeItem(
                        countryCode: "countryCode",
                        kind: .dividends,
                        income: "-121.00"
                    )
                ]),
                smallBusinessSwitchDate: Optional(Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!)),
                refundProcedureApplied: Optional(true),
                bic: Optional("bic"),
                representative: Optional(Nullable<DeReturnFactsSetDeclarationsResponseFactsRepresentative>.value(DeReturnFactsSetDeclarationsResponseFactsRepresentative(
                    role: .agent,
                    name: "name",
                    street: "street",
                    houseNumber: Optional("houseNumber"),
                    postalCode: "postalCode",
                    city: "city"
                ))),
                singleTransportTax: Optional("-121.00"),
                distanceSales: Optional("-121.00"),
                euerEinkunftsart: Optional(.one),
                euerEntnahmen: Optional("-121.00"),
                euerEinlagen: Optional("-121.00")
            )
        )
        let response = try await client.declarations.deReturnFactsSet(
            request: .init(
                year: 1000000,
                facts: DeReturnFactsSetDeclarationsRequestFacts(

                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deReturnFactsSet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "facts": {
                    "changedShareholderIds": [
                      "changedShareholderIds",
                      "changedShareholderIds"
                    ],
                    "shareholderContracts": true,
                    "contracts": [
                      {
                        "kind": "x",
                        "date": "2023-01-15",
                        "partner": "x",
                        "amount": "amount"
                      },
                      {
                        "kind": "x",
                        "date": "2023-01-15",
                        "partner": "x",
                        "amount": "amount"
                      }
                    ],
                    "harmfulShareAcquisition": true,
                    "coronaAid": "coronaAid",
                    "lossCarryback": "lossCarryback",
                    "donationCarryforward": "donationCarryforward",
                    "contributionAccountOpening": "contributionAccountOpening",
                    "contributions": [
                      {
                        "name": "x",
                        "date": "2023-01-15",
                        "kind": "cash",
                        "description": "description",
                        "amount": "amount"
                      },
                      {
                        "name": "x",
                        "date": "2023-01-15",
                        "kind": "cash",
                        "description": "description",
                        "amount": "amount"
                      }
                    ],
                    "distributions": [
                      {
                        "resolutionDate": "2023-01-15",
                        "paidOn": "2023-01-15",
                        "amount": "amount",
                        "certifiedReduction": "certifiedReduction"
                      },
                      {
                        "resolutionDate": "2023-01-15",
                        "paidOn": "2023-01-15",
                        "amount": "amount",
                        "certifiedReduction": "certifiedReduction"
                      }
                    ],
                    "taxBalanceEquity": "taxBalanceEquity",
                    "multipleMunicipalities": true,
                    "relocation": {
                      "date": "2023-01-15",
                      "from": "x",
                      "to": "x"
                    },
                    "municipalities": [
                      {
                        "name": "x",
                        "postalCode": "postalCode",
                        "ags": "ags",
                        "hebesatz": "hebesatz",
                        "wages": "wages"
                      },
                      {
                        "name": "x",
                        "postalCode": "postalCode",
                        "ags": "ags",
                        "hebesatz": "hebesatz",
                        "wages": "wages"
                      }
                    ],
                    "landHoldings": [
                      {
                        "fileNumber": "x",
                        "assessedValue": "assessedValue",
                        "category": "rental_east"
                      },
                      {
                        "fileNumber": "x",
                        "assessedValue": "assessedValue",
                        "category": "rental_east"
                      }
                    ],
                    "propertyTaxExpense": "propertyTaxExpense",
                    "licencesToNonResidents": "licencesToNonResidents",
                    "participations": [
                      {
                        "name": "x",
                        "countryCode": "countryCode",
                        "sharePercent": "sharePercent",
                        "dividends": "dividends"
                      },
                      {
                        "name": "x",
                        "countryCode": "countryCode",
                        "sharePercent": "sharePercent",
                        "dividends": "dividends"
                      }
                    ],
                    "foreignIncome": [
                      {
                        "countryCode": "countryCode",
                        "kind": "dividends",
                        "income": "income"
                      },
                      {
                        "countryCode": "countryCode",
                        "kind": "dividends",
                        "income": "income"
                      }
                    ],
                    "smallBusinessSwitchDate": "2023-01-15",
                    "refundProcedureApplied": true,
                    "bic": "bic",
                    "representative": {
                      "role": "agent",
                      "name": "x",
                      "street": "x",
                      "houseNumber": "houseNumber",
                      "postalCode": "x",
                      "city": "x"
                    },
                    "singleTransportTax": "singleTransportTax",
                    "distanceSales": "distanceSales",
                    "euerEinkunftsart": "1",
                    "euerEntnahmen": "euerEntnahmen",
                    "euerEinlagen": "euerEinlagen"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeReturnFactsSetDeclarationsResponse(
            year: 1000000,
            facts: DeReturnFactsSetDeclarationsResponseFacts(
                changedShareholderIds: Optional([
                    "changedShareholderIds",
                    "changedShareholderIds"
                ]),
                shareholderContracts: Optional(true),
                contracts: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsContractsItem(
                        kind: "x",
                        date: CalendarDate("2023-01-15")!,
                        partner: "x",
                        amount: "amount"
                    ),
                    DeReturnFactsSetDeclarationsResponseFactsContractsItem(
                        kind: "x",
                        date: CalendarDate("2023-01-15")!,
                        partner: "x",
                        amount: "amount"
                    )
                ]),
                harmfulShareAcquisition: Optional(true),
                coronaAid: Optional("coronaAid"),
                lossCarryback: Optional("lossCarryback"),
                donationCarryforward: Optional("donationCarryforward"),
                contributionAccountOpening: Optional("contributionAccountOpening"),
                contributions: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsContributionsItem(
                        name: "x",
                        date: CalendarDate("2023-01-15")!,
                        kind: .cash,
                        description: Optional("description"),
                        amount: "amount"
                    ),
                    DeReturnFactsSetDeclarationsResponseFactsContributionsItem(
                        name: "x",
                        date: CalendarDate("2023-01-15")!,
                        kind: .cash,
                        description: Optional("description"),
                        amount: "amount"
                    )
                ]),
                distributions: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsDistributionsItem(
                        resolutionDate: CalendarDate("2023-01-15")!,
                        paidOn: CalendarDate("2023-01-15")!,
                        amount: "amount",
                        certifiedReduction: "certifiedReduction"
                    ),
                    DeReturnFactsSetDeclarationsResponseFactsDistributionsItem(
                        resolutionDate: CalendarDate("2023-01-15")!,
                        paidOn: CalendarDate("2023-01-15")!,
                        amount: "amount",
                        certifiedReduction: "certifiedReduction"
                    )
                ]),
                taxBalanceEquity: Optional("taxBalanceEquity"),
                multipleMunicipalities: Optional(true),
                relocation: Optional(Nullable<DeReturnFactsSetDeclarationsResponseFactsRelocation>.value(DeReturnFactsSetDeclarationsResponseFactsRelocation(
                    date: CalendarDate("2023-01-15")!,
                    from: "x",
                    to: "x"
                ))),
                municipalities: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsMunicipalitiesItem(
                        name: "x",
                        postalCode: "postalCode",
                        ags: "ags",
                        hebesatz: "hebesatz",
                        wages: "wages"
                    ),
                    DeReturnFactsSetDeclarationsResponseFactsMunicipalitiesItem(
                        name: "x",
                        postalCode: "postalCode",
                        ags: "ags",
                        hebesatz: "hebesatz",
                        wages: "wages"
                    )
                ]),
                landHoldings: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsLandHoldingsItem(
                        fileNumber: "x",
                        assessedValue: "assessedValue",
                        category: .rentalEast
                    ),
                    DeReturnFactsSetDeclarationsResponseFactsLandHoldingsItem(
                        fileNumber: "x",
                        assessedValue: "assessedValue",
                        category: .rentalEast
                    )
                ]),
                propertyTaxExpense: Optional("propertyTaxExpense"),
                licencesToNonResidents: Optional("licencesToNonResidents"),
                participations: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsParticipationsItem(
                        name: "x",
                        countryCode: "countryCode",
                        sharePercent: "sharePercent",
                        dividends: "dividends"
                    ),
                    DeReturnFactsSetDeclarationsResponseFactsParticipationsItem(
                        name: "x",
                        countryCode: "countryCode",
                        sharePercent: "sharePercent",
                        dividends: "dividends"
                    )
                ]),
                foreignIncome: Optional([
                    DeReturnFactsSetDeclarationsResponseFactsForeignIncomeItem(
                        countryCode: "countryCode",
                        kind: .dividends,
                        income: "income"
                    ),
                    DeReturnFactsSetDeclarationsResponseFactsForeignIncomeItem(
                        countryCode: "countryCode",
                        kind: .dividends,
                        income: "income"
                    )
                ]),
                smallBusinessSwitchDate: Optional(Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)),
                refundProcedureApplied: Optional(true),
                bic: Optional("bic"),
                representative: Optional(Nullable<DeReturnFactsSetDeclarationsResponseFactsRepresentative>.value(DeReturnFactsSetDeclarationsResponseFactsRepresentative(
                    role: .agent,
                    name: "x",
                    street: "x",
                    houseNumber: Optional("houseNumber"),
                    postalCode: "x",
                    city: "x"
                ))),
                singleTransportTax: Optional("singleTransportTax"),
                distanceSales: Optional("distanceSales"),
                euerEinkunftsart: Optional(.one),
                euerEntnahmen: Optional("euerEntnahmen"),
                euerEinlagen: Optional("euerEinlagen")
            )
        )
        let response = try await client.declarations.deReturnFactsSet(
            request: .init(
                year: 1000000,
                facts: DeReturnFactsSetDeclarationsRequestFacts(

                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deDeuevGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "fileName": "fileName",
                  "content": "content",
                  "source": "source",
                  "records": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "abgabegrund": "abgabegrund",
                      "versicherungsnummer": "versicherungsnummer",
                      "betriebsnummerKrankenkasse": "betriebsnummerKrankenkasse",
                      "personengruppe": "personengruppe",
                      "beitragsgruppe": "beitragsgruppe",
                      "zeitraumBeginn": "zeitraumBeginn",
                      "zeitraumEnde": "zeitraumEnde",
                      "entgelt": "entgelt",
                      "record": "record",
                      "warnings": [
                        "warnings"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeDeuevGenerateDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            fileName: "fileName",
            content: "content",
            source: "source",
            records: [
                DeDeuevGenerateDeclarationsResponseRecordsItem(
                    employeeId: "employeeId",
                    name: "name",
                    abgabegrund: "abgabegrund",
                    versicherungsnummer: "versicherungsnummer",
                    betriebsnummerKrankenkasse: "betriebsnummerKrankenkasse",
                    personengruppe: "personengruppe",
                    beitragsgruppe: "beitragsgruppe",
                    zeitraumBeginn: "zeitraumBeginn",
                    zeitraumEnde: Nullable<String>.value("zeitraumEnde"),
                    entgelt: "entgelt",
                    record: "record",
                    warnings: [
                        "warnings"
                    ]
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.deDeuevGenerate(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deDeuevGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "fileName": "fileName",
                  "content": "content",
                  "source": "source",
                  "records": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "abgabegrund": "abgabegrund",
                      "versicherungsnummer": "versicherungsnummer",
                      "betriebsnummerKrankenkasse": "betriebsnummerKrankenkasse",
                      "personengruppe": "personengruppe",
                      "beitragsgruppe": "beitragsgruppe",
                      "zeitraumBeginn": "zeitraumBeginn",
                      "zeitraumEnde": "zeitraumEnde",
                      "entgelt": "entgelt",
                      "record": "record",
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    },
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "abgabegrund": "abgabegrund",
                      "versicherungsnummer": "versicherungsnummer",
                      "betriebsnummerKrankenkasse": "betriebsnummerKrankenkasse",
                      "personengruppe": "personengruppe",
                      "beitragsgruppe": "beitragsgruppe",
                      "zeitraumBeginn": "zeitraumBeginn",
                      "zeitraumEnde": "zeitraumEnde",
                      "entgelt": "entgelt",
                      "record": "record",
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeDeuevGenerateDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            fileName: "fileName",
            content: "content",
            source: "source",
            records: [
                DeDeuevGenerateDeclarationsResponseRecordsItem(
                    employeeId: "employeeId",
                    name: "name",
                    abgabegrund: "abgabegrund",
                    versicherungsnummer: "versicherungsnummer",
                    betriebsnummerKrankenkasse: "betriebsnummerKrankenkasse",
                    personengruppe: "personengruppe",
                    beitragsgruppe: "beitragsgruppe",
                    zeitraumBeginn: "zeitraumBeginn",
                    zeitraumEnde: Nullable<String>.value("zeitraumEnde"),
                    entgelt: "entgelt",
                    record: "record",
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                ),
                DeDeuevGenerateDeclarationsResponseRecordsItem(
                    employeeId: "employeeId",
                    name: "name",
                    abgabegrund: "abgabegrund",
                    versicherungsnummer: "versicherungsnummer",
                    betriebsnummerKrankenkasse: "betriebsnummerKrankenkasse",
                    personengruppe: "personengruppe",
                    beitragsgruppe: "beitragsgruppe",
                    zeitraumBeginn: "zeitraumBeginn",
                    zeitraumEnde: Nullable<String>.value("zeitraumEnde"),
                    entgelt: "entgelt",
                    record: "record",
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.deDeuevGenerate(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deBeitragsnachweisGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "fileName": "fileName",
                  "content": "content",
                  "source": "source",
                  "records": [
                    {
                      "betriebsnummerKrankenkasse": "betriebsnummerKrankenkasse",
                      "faelligkeitstag": "faelligkeitstag",
                      "kvAllgemein": "kvAllgemein",
                      "kvZusatzbeitrag": "kvZusatzbeitrag",
                      "pauschsteuer": "pauschsteuer",
                      "beitragssatzAllgemein": "beitragssatzAllgemein",
                      "summe": "summe",
                      "positionen": [
                        {
                          "beitragsgruppe": "beitragsgruppe",
                          "betrag": "betrag"
                        }
                      ],
                      "record": "record"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeBeitragsnachweisGenerateDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            fileName: "fileName",
            content: "content",
            source: "source",
            records: [
                DeBeitragsnachweisGenerateDeclarationsResponseRecordsItem(
                    betriebsnummerKrankenkasse: "betriebsnummerKrankenkasse",
                    faelligkeitstag: "faelligkeitstag",
                    kvAllgemein: "kvAllgemein",
                    kvZusatzbeitrag: "kvZusatzbeitrag",
                    pauschsteuer: "pauschsteuer",
                    beitragssatzAllgemein: "beitragssatzAllgemein",
                    summe: "summe",
                    positionen: [
                        DeBeitragsnachweisGenerateDeclarationsResponseRecordsItemPositionenItem(
                            beitragsgruppe: "beitragsgruppe",
                            betrag: "betrag"
                        )
                    ],
                    record: "record"
                )
            ],
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.deBeitragsnachweisGenerate(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func deBeitragsnachweisGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "fileName": "fileName",
                  "content": "content",
                  "source": "source",
                  "records": [
                    {
                      "betriebsnummerKrankenkasse": "betriebsnummerKrankenkasse",
                      "faelligkeitstag": "faelligkeitstag",
                      "kvAllgemein": "kvAllgemein",
                      "kvZusatzbeitrag": "kvZusatzbeitrag",
                      "pauschsteuer": "pauschsteuer",
                      "beitragssatzAllgemein": "beitragssatzAllgemein",
                      "summe": "summe",
                      "positionen": [
                        {
                          "beitragsgruppe": "beitragsgruppe",
                          "betrag": "betrag"
                        },
                        {
                          "beitragsgruppe": "beitragsgruppe",
                          "betrag": "betrag"
                        }
                      ],
                      "record": "record"
                    },
                    {
                      "betriebsnummerKrankenkasse": "betriebsnummerKrankenkasse",
                      "faelligkeitstag": "faelligkeitstag",
                      "kvAllgemein": "kvAllgemein",
                      "kvZusatzbeitrag": "kvZusatzbeitrag",
                      "pauschsteuer": "pauschsteuer",
                      "beitragssatzAllgemein": "beitragssatzAllgemein",
                      "summe": "summe",
                      "positionen": [
                        {
                          "beitragsgruppe": "beitragsgruppe",
                          "betrag": "betrag"
                        },
                        {
                          "beitragsgruppe": "beitragsgruppe",
                          "betrag": "betrag"
                        }
                      ],
                      "record": "record"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DeBeitragsnachweisGenerateDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            fileName: "fileName",
            content: "content",
            source: "source",
            records: [
                DeBeitragsnachweisGenerateDeclarationsResponseRecordsItem(
                    betriebsnummerKrankenkasse: "betriebsnummerKrankenkasse",
                    faelligkeitstag: "faelligkeitstag",
                    kvAllgemein: "kvAllgemein",
                    kvZusatzbeitrag: "kvZusatzbeitrag",
                    pauschsteuer: "pauschsteuer",
                    beitragssatzAllgemein: "beitragssatzAllgemein",
                    summe: "summe",
                    positionen: [
                        DeBeitragsnachweisGenerateDeclarationsResponseRecordsItemPositionenItem(
                            beitragsgruppe: "beitragsgruppe",
                            betrag: "betrag"
                        ),
                        DeBeitragsnachweisGenerateDeclarationsResponseRecordsItemPositionenItem(
                            beitragsgruppe: "beitragsgruppe",
                            betrag: "betrag"
                        )
                    ],
                    record: "record"
                ),
                DeBeitragsnachweisGenerateDeclarationsResponseRecordsItem(
                    betriebsnummerKrankenkasse: "betriebsnummerKrankenkasse",
                    faelligkeitstag: "faelligkeitstag",
                    kvAllgemein: "kvAllgemein",
                    kvZusatzbeitrag: "kvZusatzbeitrag",
                    pauschsteuer: "pauschsteuer",
                    beitragssatzAllgemein: "beitragssatzAllgemein",
                    summe: "summe",
                    positionen: [
                        DeBeitragsnachweisGenerateDeclarationsResponseRecordsItemPositionenItem(
                            beitragsgruppe: "beitragsgruppe",
                            betrag: "betrag"
                        ),
                        DeBeitragsnachweisGenerateDeclarationsResponseRecordsItemPositionenItem(
                            beitragsgruppe: "beitragsgruppe",
                            betrag: "betrag"
                        )
                    ],
                    record: "record"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.deBeitragsnachweisGenerate(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func dkSelskabsskatGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "cvrNummer": "cvrNummer",
                  "fileName": "fileName",
                  "xml": "xml",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DkSelskabsskatGenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            cvrNummer: "cvrNummer",
            fileName: "fileName",
            xml: "xml",
            fields: [
                DkSelskabsskatGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.dkSelskabsskatGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func dkSelskabsskatGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "cvrNummer": "cvrNummer",
                  "fileName": "fileName",
                  "xml": "xml",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = DkSelskabsskatGenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            cvrNummer: "cvrNummer",
            fileName: "fileName",
            xml: "xml",
            fields: [
                DkSelskabsskatGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                DkSelskabsskatGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.dkSelskabsskatGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func eeTsdAnnexesGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "input": {
                    "annex4": {
                      "housing": "121.00",
                      "insurancePremiums": "121.00",
                      "carCompensationAboveLimit": "121.00",
                      "employerVehicle": "121.00",
                      "otherProperty": "121.00",
                      "loanMarketInterest": "121.00",
                      "loanContractInterest": "121.00",
                      "transferMarketPrice": "121.00",
                      "transferAppliedPrice": "121.00",
                      "stockOption": {
                        "event": "sale",
                        "marketPrice": "121.00",
                        "exercisePrice": "121.00",
                        "premium": "121.00"
                      },
                      "purchaseAppliedPrice": "121.00",
                      "purchaseMarketPrice": "121.00",
                      "waivedClaims": "121.00",
                      "education": "121.00",
                      "healthPromotion": "121.00",
                      "other": "121.00",
                      "notTaxedWithIncomeTax": "121.00",
                      "notTaxedWithSocialTax": "121.00"
                    },
                    "annex5": {
                      "gifts": "121.00",
                      "giftsToListedPersons": "121.00",
                      "limit": "socialTax",
                      "lastYearProfit": "121.00",
                      "entertainment": "121.00",
                      "listedPersonTaxableGifts": "121.00"
                    },
                    "annex6": {
                      "relatedParties": [
                        {
                          "registryCode": "registryCode",
                          "name": "name",
                          "country": "country",
                          "amount": "121.00",
                          "typeCode": "621"
                        }
                      ],
                      "fines": "121.00",
                      "taxInterest": "121.00",
                      "confiscatedProperty": "121.00",
                      "environmentalCharges": "121.00",
                      "bribes": "121.00",
                      "membershipFees": "121.00",
                      "undocumentedPayments": "121.00",
                      "nonBusinessExpenses": "121.00",
                      "lowTaxSecurities": "121.00",
                      "lowTaxHoldings": "121.00",
                      "lowTaxPenalties": "121.00",
                      "lowTaxLoans": "121.00",
                      "creditInstitutionLosses": "121.00",
                      "reductions": [
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "121.00"
                        }
                      ]
                    }
                  },
                  "annexes": {
                    "annex4": [
                      {
                        "element": "element",
                        "amount": "amount"
                      }
                    ],
                    "annex5": [
                      {
                        "element": "element",
                        "amount": "amount"
                      }
                    ],
                    "annex6": {
                      "fields": [
                        {
                          "element": "element",
                          "amount": "amount"
                        }
                      ],
                      "reductions": [
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        }
                      ],
                      "relatedParties": [
                        {
                          "registryCode": "registryCode",
                          "name": "name",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "typeCode"
                        }
                      ]
                    },
                    "incomeTax": "incomeTax",
                    "socialTax": "socialTax"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EeTsdAnnexesGetDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            input: EeTsdAnnexesGetDeclarationsResponseInput(
                annex4: Optional(EeTsdAnnexesGetDeclarationsResponseInputAnnex4(
                    housing: Optional("121.00"),
                    insurancePremiums: Optional("121.00"),
                    carCompensationAboveLimit: Optional("121.00"),
                    employerVehicle: Optional("121.00"),
                    otherProperty: Optional("121.00"),
                    loanMarketInterest: Optional("121.00"),
                    loanContractInterest: Optional("121.00"),
                    transferMarketPrice: Optional("121.00"),
                    transferAppliedPrice: Optional("121.00"),
                    stockOption: Optional(EeTsdAnnexesGetDeclarationsResponseInputAnnex4StockOption(
                        event: .sale,
                        marketPrice: "121.00",
                        exercisePrice: Optional("121.00"),
                        premium: "121.00"
                    )),
                    purchaseAppliedPrice: Optional("121.00"),
                    purchaseMarketPrice: Optional("121.00"),
                    waivedClaims: Optional("121.00"),
                    education: Optional("121.00"),
                    healthPromotion: Optional("121.00"),
                    other: Optional("121.00"),
                    notTaxedWithIncomeTax: Optional("121.00"),
                    notTaxedWithSocialTax: Optional("121.00")
                )),
                annex5: Optional(EeTsdAnnexesGetDeclarationsResponseInputAnnex5(
                    gifts: Optional("121.00"),
                    giftsToListedPersons: Optional("121.00"),
                    limit: Optional(.socialTax),
                    lastYearProfit: Optional("121.00"),
                    entertainment: Optional("121.00"),
                    listedPersonTaxableGifts: Optional("121.00")
                )),
                annex6: Optional(EeTsdAnnexesGetDeclarationsResponseInputAnnex6(
                    relatedParties: Optional([
                        EeTsdAnnexesGetDeclarationsResponseInputAnnex6RelatedPartiesItem(
                            registryCode: "registryCode",
                            name: "name",
                            country: "country",
                            amount: "121.00",
                            typeCode: .sixHundredTwentyOne
                        )
                    ]),
                    fines: Optional("121.00"),
                    taxInterest: Optional("121.00"),
                    confiscatedProperty: Optional("121.00"),
                    environmentalCharges: Optional("121.00"),
                    bribes: Optional("121.00"),
                    membershipFees: Optional("121.00"),
                    undocumentedPayments: Optional("121.00"),
                    nonBusinessExpenses: Optional("121.00"),
                    lowTaxSecurities: Optional("121.00"),
                    lowTaxHoldings: Optional("121.00"),
                    lowTaxPenalties: Optional("121.00"),
                    lowTaxLoans: Optional("121.00"),
                    creditInstitutionLosses: Optional("121.00"),
                    reductions: Optional([
                        EeTsdAnnexesGetDeclarationsResponseInputAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "121.00"
                        )
                    ])
                ))
            ),
            annexes: Nullable<EeTsdAnnexesGetDeclarationsResponseAnnexes>.value(EeTsdAnnexesGetDeclarationsResponseAnnexes(
                annex4: Nullable<[EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex4Item]>.value([
                    EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex4Item(
                        element: "element",
                        amount: "amount"
                    )
                ]),
                annex5: Nullable<[EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex5Item]>.value([
                    EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex5Item(
                        element: "element",
                        amount: "amount"
                    )
                ]),
                annex6: Nullable<EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6>.value(EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6(
                    fields: [
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6FieldsItem(
                            element: "element",
                            amount: "amount"
                        )
                    ],
                    reductions: [
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        )
                    ],
                    relatedParties: [
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6RelatedPartiesItem(
                            registryCode: "registryCode",
                            name: "name",
                            country: "country",
                            amount: "amount",
                            typeCode: "typeCode"
                        )
                    ]
                )),
                incomeTax: "incomeTax",
                socialTax: "socialTax"
            ))
        )
        let response = try await client.declarations.eeTsdAnnexesGet(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func eeTsdAnnexesGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "input": {
                    "annex4": {
                      "housing": "housing",
                      "insurancePremiums": "insurancePremiums",
                      "carCompensationAboveLimit": "carCompensationAboveLimit",
                      "employerVehicle": "employerVehicle",
                      "otherProperty": "otherProperty",
                      "loanMarketInterest": "loanMarketInterest",
                      "loanContractInterest": "loanContractInterest",
                      "transferMarketPrice": "transferMarketPrice",
                      "transferAppliedPrice": "transferAppliedPrice",
                      "stockOption": {
                        "event": "sale",
                        "marketPrice": "marketPrice",
                        "exercisePrice": "exercisePrice",
                        "premium": "premium"
                      },
                      "purchaseAppliedPrice": "purchaseAppliedPrice",
                      "purchaseMarketPrice": "purchaseMarketPrice",
                      "waivedClaims": "waivedClaims",
                      "education": "education",
                      "healthPromotion": "healthPromotion",
                      "other": "other",
                      "notTaxedWithIncomeTax": "notTaxedWithIncomeTax",
                      "notTaxedWithSocialTax": "notTaxedWithSocialTax"
                    },
                    "annex5": {
                      "gifts": "gifts",
                      "giftsToListedPersons": "giftsToListedPersons",
                      "limit": "socialTax",
                      "lastYearProfit": "lastYearProfit",
                      "entertainment": "entertainment",
                      "listedPersonTaxableGifts": "listedPersonTaxableGifts"
                    },
                    "annex6": {
                      "relatedParties": [
                        {
                          "registryCode": "x",
                          "name": "x",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "621"
                        },
                        {
                          "registryCode": "x",
                          "name": "x",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "621"
                        }
                      ],
                      "fines": "fines",
                      "taxInterest": "taxInterest",
                      "confiscatedProperty": "confiscatedProperty",
                      "environmentalCharges": "environmentalCharges",
                      "bribes": "bribes",
                      "membershipFees": "membershipFees",
                      "undocumentedPayments": "undocumentedPayments",
                      "nonBusinessExpenses": "nonBusinessExpenses",
                      "lowTaxSecurities": "lowTaxSecurities",
                      "lowTaxHoldings": "lowTaxHoldings",
                      "lowTaxPenalties": "lowTaxPenalties",
                      "lowTaxLoans": "lowTaxLoans",
                      "creditInstitutionLosses": "creditInstitutionLosses",
                      "reductions": [
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        },
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        }
                      ]
                    }
                  },
                  "annexes": {
                    "annex4": [
                      {
                        "element": "element",
                        "amount": "amount"
                      },
                      {
                        "element": "element",
                        "amount": "amount"
                      }
                    ],
                    "annex5": [
                      {
                        "element": "element",
                        "amount": "amount"
                      },
                      {
                        "element": "element",
                        "amount": "amount"
                      }
                    ],
                    "annex6": {
                      "fields": [
                        {
                          "element": "element",
                          "amount": "amount"
                        },
                        {
                          "element": "element",
                          "amount": "amount"
                        }
                      ],
                      "reductions": [
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        },
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        }
                      ],
                      "relatedParties": [
                        {
                          "registryCode": "registryCode",
                          "name": "name",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "typeCode"
                        },
                        {
                          "registryCode": "registryCode",
                          "name": "name",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "typeCode"
                        }
                      ]
                    },
                    "incomeTax": "incomeTax",
                    "socialTax": "socialTax"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EeTsdAnnexesGetDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            input: EeTsdAnnexesGetDeclarationsResponseInput(
                annex4: Optional(EeTsdAnnexesGetDeclarationsResponseInputAnnex4(
                    housing: Optional("housing"),
                    insurancePremiums: Optional("insurancePremiums"),
                    carCompensationAboveLimit: Optional("carCompensationAboveLimit"),
                    employerVehicle: Optional("employerVehicle"),
                    otherProperty: Optional("otherProperty"),
                    loanMarketInterest: Optional("loanMarketInterest"),
                    loanContractInterest: Optional("loanContractInterest"),
                    transferMarketPrice: Optional("transferMarketPrice"),
                    transferAppliedPrice: Optional("transferAppliedPrice"),
                    stockOption: Optional(EeTsdAnnexesGetDeclarationsResponseInputAnnex4StockOption(
                        event: .sale,
                        marketPrice: "marketPrice",
                        exercisePrice: Optional("exercisePrice"),
                        premium: "premium"
                    )),
                    purchaseAppliedPrice: Optional("purchaseAppliedPrice"),
                    purchaseMarketPrice: Optional("purchaseMarketPrice"),
                    waivedClaims: Optional("waivedClaims"),
                    education: Optional("education"),
                    healthPromotion: Optional("healthPromotion"),
                    other: Optional("other"),
                    notTaxedWithIncomeTax: Optional("notTaxedWithIncomeTax"),
                    notTaxedWithSocialTax: Optional("notTaxedWithSocialTax")
                )),
                annex5: Optional(EeTsdAnnexesGetDeclarationsResponseInputAnnex5(
                    gifts: Optional("gifts"),
                    giftsToListedPersons: Optional("giftsToListedPersons"),
                    limit: Optional(.socialTax),
                    lastYearProfit: Optional("lastYearProfit"),
                    entertainment: Optional("entertainment"),
                    listedPersonTaxableGifts: Optional("listedPersonTaxableGifts")
                )),
                annex6: Optional(EeTsdAnnexesGetDeclarationsResponseInputAnnex6(
                    relatedParties: Optional([
                        EeTsdAnnexesGetDeclarationsResponseInputAnnex6RelatedPartiesItem(
                            registryCode: "x",
                            name: "x",
                            country: "country",
                            amount: "amount",
                            typeCode: .sixHundredTwentyOne
                        ),
                        EeTsdAnnexesGetDeclarationsResponseInputAnnex6RelatedPartiesItem(
                            registryCode: "x",
                            name: "x",
                            country: "country",
                            amount: "amount",
                            typeCode: .sixHundredTwentyOne
                        )
                    ]),
                    fines: Optional("fines"),
                    taxInterest: Optional("taxInterest"),
                    confiscatedProperty: Optional("confiscatedProperty"),
                    environmentalCharges: Optional("environmentalCharges"),
                    bribes: Optional("bribes"),
                    membershipFees: Optional("membershipFees"),
                    undocumentedPayments: Optional("undocumentedPayments"),
                    nonBusinessExpenses: Optional("nonBusinessExpenses"),
                    lowTaxSecurities: Optional("lowTaxSecurities"),
                    lowTaxHoldings: Optional("lowTaxHoldings"),
                    lowTaxPenalties: Optional("lowTaxPenalties"),
                    lowTaxLoans: Optional("lowTaxLoans"),
                    creditInstitutionLosses: Optional("creditInstitutionLosses"),
                    reductions: Optional([
                        EeTsdAnnexesGetDeclarationsResponseInputAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        ),
                        EeTsdAnnexesGetDeclarationsResponseInputAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        )
                    ])
                ))
            ),
            annexes: Nullable<EeTsdAnnexesGetDeclarationsResponseAnnexes>.value(EeTsdAnnexesGetDeclarationsResponseAnnexes(
                annex4: Nullable<[EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex4Item]>.value([
                    EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex4Item(
                        element: "element",
                        amount: "amount"
                    ),
                    EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex4Item(
                        element: "element",
                        amount: "amount"
                    )
                ]),
                annex5: Nullable<[EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex5Item]>.value([
                    EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex5Item(
                        element: "element",
                        amount: "amount"
                    ),
                    EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex5Item(
                        element: "element",
                        amount: "amount"
                    )
                ]),
                annex6: Nullable<EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6>.value(EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6(
                    fields: [
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6FieldsItem(
                            element: "element",
                            amount: "amount"
                        ),
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6FieldsItem(
                            element: "element",
                            amount: "amount"
                        )
                    ],
                    reductions: [
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        ),
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        )
                    ],
                    relatedParties: [
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6RelatedPartiesItem(
                            registryCode: "registryCode",
                            name: "name",
                            country: "country",
                            amount: "amount",
                            typeCode: "typeCode"
                        ),
                        EeTsdAnnexesGetDeclarationsResponseAnnexesAnnex6RelatedPartiesItem(
                            registryCode: "registryCode",
                            name: "name",
                            country: "country",
                            amount: "amount",
                            typeCode: "typeCode"
                        )
                    ]
                )),
                incomeTax: "incomeTax",
                socialTax: "socialTax"
            ))
        )
        let response = try await client.declarations.eeTsdAnnexesGet(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func eeTsdAnnexesSet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "input": {
                    "annex4": {
                      "housing": "121.00",
                      "insurancePremiums": "121.00",
                      "carCompensationAboveLimit": "121.00",
                      "employerVehicle": "121.00",
                      "otherProperty": "121.00",
                      "loanMarketInterest": "121.00",
                      "loanContractInterest": "121.00",
                      "transferMarketPrice": "121.00",
                      "transferAppliedPrice": "121.00",
                      "stockOption": {
                        "event": "sale",
                        "marketPrice": "121.00",
                        "exercisePrice": "121.00",
                        "premium": "121.00"
                      },
                      "purchaseAppliedPrice": "121.00",
                      "purchaseMarketPrice": "121.00",
                      "waivedClaims": "121.00",
                      "education": "121.00",
                      "healthPromotion": "121.00",
                      "other": "121.00",
                      "notTaxedWithIncomeTax": "121.00",
                      "notTaxedWithSocialTax": "121.00"
                    },
                    "annex5": {
                      "gifts": "121.00",
                      "giftsToListedPersons": "121.00",
                      "limit": "socialTax",
                      "lastYearProfit": "121.00",
                      "entertainment": "121.00",
                      "listedPersonTaxableGifts": "121.00"
                    },
                    "annex6": {
                      "relatedParties": [
                        {
                          "registryCode": "registryCode",
                          "name": "name",
                          "country": "country",
                          "amount": "121.00",
                          "typeCode": "621"
                        }
                      ],
                      "fines": "121.00",
                      "taxInterest": "121.00",
                      "confiscatedProperty": "121.00",
                      "environmentalCharges": "121.00",
                      "bribes": "121.00",
                      "membershipFees": "121.00",
                      "undocumentedPayments": "121.00",
                      "nonBusinessExpenses": "121.00",
                      "lowTaxSecurities": "121.00",
                      "lowTaxHoldings": "121.00",
                      "lowTaxPenalties": "121.00",
                      "lowTaxLoans": "121.00",
                      "creditInstitutionLosses": "121.00",
                      "reductions": [
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "121.00"
                        }
                      ]
                    }
                  },
                  "annexes": {
                    "annex4": [
                      {
                        "element": "element",
                        "amount": "amount"
                      }
                    ],
                    "annex5": [
                      {
                        "element": "element",
                        "amount": "amount"
                      }
                    ],
                    "annex6": {
                      "fields": [
                        {
                          "element": "element",
                          "amount": "amount"
                        }
                      ],
                      "reductions": [
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        }
                      ],
                      "relatedParties": [
                        {
                          "registryCode": "registryCode",
                          "name": "name",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "typeCode"
                        }
                      ]
                    },
                    "incomeTax": "incomeTax",
                    "socialTax": "socialTax"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EeTsdAnnexesSetDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            input: EeTsdAnnexesSetDeclarationsResponseInput(
                annex4: Optional(EeTsdAnnexesSetDeclarationsResponseInputAnnex4(
                    housing: Optional("121.00"),
                    insurancePremiums: Optional("121.00"),
                    carCompensationAboveLimit: Optional("121.00"),
                    employerVehicle: Optional("121.00"),
                    otherProperty: Optional("121.00"),
                    loanMarketInterest: Optional("121.00"),
                    loanContractInterest: Optional("121.00"),
                    transferMarketPrice: Optional("121.00"),
                    transferAppliedPrice: Optional("121.00"),
                    stockOption: Optional(EeTsdAnnexesSetDeclarationsResponseInputAnnex4StockOption(
                        event: .sale,
                        marketPrice: "121.00",
                        exercisePrice: Optional("121.00"),
                        premium: "121.00"
                    )),
                    purchaseAppliedPrice: Optional("121.00"),
                    purchaseMarketPrice: Optional("121.00"),
                    waivedClaims: Optional("121.00"),
                    education: Optional("121.00"),
                    healthPromotion: Optional("121.00"),
                    other: Optional("121.00"),
                    notTaxedWithIncomeTax: Optional("121.00"),
                    notTaxedWithSocialTax: Optional("121.00")
                )),
                annex5: Optional(EeTsdAnnexesSetDeclarationsResponseInputAnnex5(
                    gifts: Optional("121.00"),
                    giftsToListedPersons: Optional("121.00"),
                    limit: Optional(.socialTax),
                    lastYearProfit: Optional("121.00"),
                    entertainment: Optional("121.00"),
                    listedPersonTaxableGifts: Optional("121.00")
                )),
                annex6: Optional(EeTsdAnnexesSetDeclarationsResponseInputAnnex6(
                    relatedParties: Optional([
                        EeTsdAnnexesSetDeclarationsResponseInputAnnex6RelatedPartiesItem(
                            registryCode: "registryCode",
                            name: "name",
                            country: "country",
                            amount: "121.00",
                            typeCode: .sixHundredTwentyOne
                        )
                    ]),
                    fines: Optional("121.00"),
                    taxInterest: Optional("121.00"),
                    confiscatedProperty: Optional("121.00"),
                    environmentalCharges: Optional("121.00"),
                    bribes: Optional("121.00"),
                    membershipFees: Optional("121.00"),
                    undocumentedPayments: Optional("121.00"),
                    nonBusinessExpenses: Optional("121.00"),
                    lowTaxSecurities: Optional("121.00"),
                    lowTaxHoldings: Optional("121.00"),
                    lowTaxPenalties: Optional("121.00"),
                    lowTaxLoans: Optional("121.00"),
                    creditInstitutionLosses: Optional("121.00"),
                    reductions: Optional([
                        EeTsdAnnexesSetDeclarationsResponseInputAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "121.00"
                        )
                    ])
                ))
            ),
            annexes: Nullable<EeTsdAnnexesSetDeclarationsResponseAnnexes>.value(EeTsdAnnexesSetDeclarationsResponseAnnexes(
                annex4: Nullable<[EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex4Item]>.value([
                    EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex4Item(
                        element: "element",
                        amount: "amount"
                    )
                ]),
                annex5: Nullable<[EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex5Item]>.value([
                    EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex5Item(
                        element: "element",
                        amount: "amount"
                    )
                ]),
                annex6: Nullable<EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6>.value(EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6(
                    fields: [
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6FieldsItem(
                            element: "element",
                            amount: "amount"
                        )
                    ],
                    reductions: [
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        )
                    ],
                    relatedParties: [
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6RelatedPartiesItem(
                            registryCode: "registryCode",
                            name: "name",
                            country: "country",
                            amount: "amount",
                            typeCode: "typeCode"
                        )
                    ]
                )),
                incomeTax: "incomeTax",
                socialTax: "socialTax"
            ))
        )
        let response = try await client.declarations.eeTsdAnnexesSet(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func eeTsdAnnexesSet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "input": {
                    "annex4": {
                      "housing": "housing",
                      "insurancePremiums": "insurancePremiums",
                      "carCompensationAboveLimit": "carCompensationAboveLimit",
                      "employerVehicle": "employerVehicle",
                      "otherProperty": "otherProperty",
                      "loanMarketInterest": "loanMarketInterest",
                      "loanContractInterest": "loanContractInterest",
                      "transferMarketPrice": "transferMarketPrice",
                      "transferAppliedPrice": "transferAppliedPrice",
                      "stockOption": {
                        "event": "sale",
                        "marketPrice": "marketPrice",
                        "exercisePrice": "exercisePrice",
                        "premium": "premium"
                      },
                      "purchaseAppliedPrice": "purchaseAppliedPrice",
                      "purchaseMarketPrice": "purchaseMarketPrice",
                      "waivedClaims": "waivedClaims",
                      "education": "education",
                      "healthPromotion": "healthPromotion",
                      "other": "other",
                      "notTaxedWithIncomeTax": "notTaxedWithIncomeTax",
                      "notTaxedWithSocialTax": "notTaxedWithSocialTax"
                    },
                    "annex5": {
                      "gifts": "gifts",
                      "giftsToListedPersons": "giftsToListedPersons",
                      "limit": "socialTax",
                      "lastYearProfit": "lastYearProfit",
                      "entertainment": "entertainment",
                      "listedPersonTaxableGifts": "listedPersonTaxableGifts"
                    },
                    "annex6": {
                      "relatedParties": [
                        {
                          "registryCode": "x",
                          "name": "x",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "621"
                        },
                        {
                          "registryCode": "x",
                          "name": "x",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "621"
                        }
                      ],
                      "fines": "fines",
                      "taxInterest": "taxInterest",
                      "confiscatedProperty": "confiscatedProperty",
                      "environmentalCharges": "environmentalCharges",
                      "bribes": "bribes",
                      "membershipFees": "membershipFees",
                      "undocumentedPayments": "undocumentedPayments",
                      "nonBusinessExpenses": "nonBusinessExpenses",
                      "lowTaxSecurities": "lowTaxSecurities",
                      "lowTaxHoldings": "lowTaxHoldings",
                      "lowTaxPenalties": "lowTaxPenalties",
                      "lowTaxLoans": "lowTaxLoans",
                      "creditInstitutionLosses": "creditInstitutionLosses",
                      "reductions": [
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        },
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        }
                      ]
                    }
                  },
                  "annexes": {
                    "annex4": [
                      {
                        "element": "element",
                        "amount": "amount"
                      },
                      {
                        "element": "element",
                        "amount": "amount"
                      }
                    ],
                    "annex5": [
                      {
                        "element": "element",
                        "amount": "amount"
                      },
                      {
                        "element": "element",
                        "amount": "amount"
                      }
                    ],
                    "annex6": {
                      "fields": [
                        {
                          "element": "element",
                          "amount": "amount"
                        },
                        {
                          "element": "element",
                          "amount": "amount"
                        }
                      ],
                      "reductions": [
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        },
                        {
                          "month": 1000000,
                          "year": 1000000,
                          "amount": "amount"
                        }
                      ],
                      "relatedParties": [
                        {
                          "registryCode": "registryCode",
                          "name": "name",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "typeCode"
                        },
                        {
                          "registryCode": "registryCode",
                          "name": "name",
                          "country": "country",
                          "amount": "amount",
                          "typeCode": "typeCode"
                        }
                      ]
                    },
                    "incomeTax": "incomeTax",
                    "socialTax": "socialTax"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EeTsdAnnexesSetDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            input: EeTsdAnnexesSetDeclarationsResponseInput(
                annex4: Optional(EeTsdAnnexesSetDeclarationsResponseInputAnnex4(
                    housing: Optional("housing"),
                    insurancePremiums: Optional("insurancePremiums"),
                    carCompensationAboveLimit: Optional("carCompensationAboveLimit"),
                    employerVehicle: Optional("employerVehicle"),
                    otherProperty: Optional("otherProperty"),
                    loanMarketInterest: Optional("loanMarketInterest"),
                    loanContractInterest: Optional("loanContractInterest"),
                    transferMarketPrice: Optional("transferMarketPrice"),
                    transferAppliedPrice: Optional("transferAppliedPrice"),
                    stockOption: Optional(EeTsdAnnexesSetDeclarationsResponseInputAnnex4StockOption(
                        event: .sale,
                        marketPrice: "marketPrice",
                        exercisePrice: Optional("exercisePrice"),
                        premium: "premium"
                    )),
                    purchaseAppliedPrice: Optional("purchaseAppliedPrice"),
                    purchaseMarketPrice: Optional("purchaseMarketPrice"),
                    waivedClaims: Optional("waivedClaims"),
                    education: Optional("education"),
                    healthPromotion: Optional("healthPromotion"),
                    other: Optional("other"),
                    notTaxedWithIncomeTax: Optional("notTaxedWithIncomeTax"),
                    notTaxedWithSocialTax: Optional("notTaxedWithSocialTax")
                )),
                annex5: Optional(EeTsdAnnexesSetDeclarationsResponseInputAnnex5(
                    gifts: Optional("gifts"),
                    giftsToListedPersons: Optional("giftsToListedPersons"),
                    limit: Optional(.socialTax),
                    lastYearProfit: Optional("lastYearProfit"),
                    entertainment: Optional("entertainment"),
                    listedPersonTaxableGifts: Optional("listedPersonTaxableGifts")
                )),
                annex6: Optional(EeTsdAnnexesSetDeclarationsResponseInputAnnex6(
                    relatedParties: Optional([
                        EeTsdAnnexesSetDeclarationsResponseInputAnnex6RelatedPartiesItem(
                            registryCode: "x",
                            name: "x",
                            country: "country",
                            amount: "amount",
                            typeCode: .sixHundredTwentyOne
                        ),
                        EeTsdAnnexesSetDeclarationsResponseInputAnnex6RelatedPartiesItem(
                            registryCode: "x",
                            name: "x",
                            country: "country",
                            amount: "amount",
                            typeCode: .sixHundredTwentyOne
                        )
                    ]),
                    fines: Optional("fines"),
                    taxInterest: Optional("taxInterest"),
                    confiscatedProperty: Optional("confiscatedProperty"),
                    environmentalCharges: Optional("environmentalCharges"),
                    bribes: Optional("bribes"),
                    membershipFees: Optional("membershipFees"),
                    undocumentedPayments: Optional("undocumentedPayments"),
                    nonBusinessExpenses: Optional("nonBusinessExpenses"),
                    lowTaxSecurities: Optional("lowTaxSecurities"),
                    lowTaxHoldings: Optional("lowTaxHoldings"),
                    lowTaxPenalties: Optional("lowTaxPenalties"),
                    lowTaxLoans: Optional("lowTaxLoans"),
                    creditInstitutionLosses: Optional("creditInstitutionLosses"),
                    reductions: Optional([
                        EeTsdAnnexesSetDeclarationsResponseInputAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        ),
                        EeTsdAnnexesSetDeclarationsResponseInputAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        )
                    ])
                ))
            ),
            annexes: Nullable<EeTsdAnnexesSetDeclarationsResponseAnnexes>.value(EeTsdAnnexesSetDeclarationsResponseAnnexes(
                annex4: Nullable<[EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex4Item]>.value([
                    EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex4Item(
                        element: "element",
                        amount: "amount"
                    ),
                    EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex4Item(
                        element: "element",
                        amount: "amount"
                    )
                ]),
                annex5: Nullable<[EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex5Item]>.value([
                    EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex5Item(
                        element: "element",
                        amount: "amount"
                    ),
                    EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex5Item(
                        element: "element",
                        amount: "amount"
                    )
                ]),
                annex6: Nullable<EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6>.value(EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6(
                    fields: [
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6FieldsItem(
                            element: "element",
                            amount: "amount"
                        ),
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6FieldsItem(
                            element: "element",
                            amount: "amount"
                        )
                    ],
                    reductions: [
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        ),
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6ReductionsItem(
                            month: 1000000,
                            year: 1000000,
                            amount: "amount"
                        )
                    ],
                    relatedParties: [
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6RelatedPartiesItem(
                            registryCode: "registryCode",
                            name: "name",
                            country: "country",
                            amount: "amount",
                            typeCode: "typeCode"
                        ),
                        EeTsdAnnexesSetDeclarationsResponseAnnexesAnnex6RelatedPartiesItem(
                            registryCode: "registryCode",
                            name: "name",
                            country: "country",
                            amount: "amount",
                            typeCode: "typeCode"
                        )
                    ]
                )),
                incomeTax: "incomeTax",
                socialTax: "socialTax"
            ))
        )
        let response = try await client.declarations.eeTsdAnnexesSet(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func eeEmploymentRegisterGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "entryDate": "2026-07-01",
                  "xml": "xml",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EeEmploymentRegisterGenerateDeclarationsResponse(
            fileName: "fileName",
            entryDate: CalendarDate("2026-07-01")!,
            xml: "xml",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.eeEmploymentRegisterGenerate(
            request: .init(
                contractId: "contractId",
                event: .start
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func eeEmploymentRegisterGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "entryDate": "2023-01-15",
                  "xml": "xml",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EeEmploymentRegisterGenerateDeclarationsResponse(
            fileName: "fileName",
            entryDate: CalendarDate("2023-01-15")!,
            xml: "xml",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.eeEmploymentRegisterGenerate(
            request: .init(
                contractId: "x",
                event: .start
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func eeEmploymentRegisterSend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "reference": "reference",
                  "state": "submitted",
                  "detail": "detail",
                  "fileName": "fileName",
                  "entryDate": "2026-07-01",
                  "xml": "xml",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EeEmploymentRegisterSendDeclarationsResponse(
            reference: "reference",
            state: .submitted,
            detail: Nullable<String>.value("detail"),
            fileName: "fileName",
            entryDate: CalendarDate("2026-07-01")!,
            xml: "xml",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.eeEmploymentRegisterSend(
            request: .init(
                contractId: "contractId",
                event: .start
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func eeEmploymentRegisterSend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "reference": "reference",
                  "state": "submitted",
                  "detail": "detail",
                  "fileName": "fileName",
                  "entryDate": "2023-01-15",
                  "xml": "xml",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EeEmploymentRegisterSendDeclarationsResponse(
            reference: "reference",
            state: .submitted,
            detail: Nullable<String>.value("detail"),
            fileName: "fileName",
            entryDate: CalendarDate("2023-01-15")!,
            xml: "xml",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.eeEmploymentRegisterSend(
            request: .init(
                contractId: "x",
                event: .start
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func esVerifactuDeclaracionResponsable1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "mimeType": "mimeType",
                  "content": "content",
                  "text": "text",
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EsVerifactuDeclaracionResponsableDeclarationsResponse(
            fileName: "fileName",
            mimeType: "mimeType",
            content: "content",
            text: "text",
            source: "source"
        )
        let response = try await client.declarations.esVerifactuDeclaracionResponsable(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func esVerifactuDeclaracionResponsable2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "mimeType": "mimeType",
                  "content": "content",
                  "text": "text",
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = EsVerifactuDeclaracionResponsableDeclarationsResponse(
            fileName: "fileName",
            mimeType: "mimeType",
            content: "content",
            text: "text",
            source: "source"
        )
        let response = try await client.declarations.esVerifactuDeclaracionResponsable(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ieCt1Generate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "taxRegNumber": "taxRegNumber",
                  "ct1": {
                    "fileName": "fileName",
                    "xml": "xml"
                  },
                  "accounts": {
                    "fileName": "fileName",
                    "xhtml": "xhtml"
                  },
                  "accountsBlocking": [
                    "accountsBlocking"
                  ],
                  "ixbrlMandatory": true,
                  "criteria": {
                    "balanceSheetTotal": "balanceSheetTotal",
                    "turnover": "turnover",
                    "averageEmployees": 1.1
                  },
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = IeCt1GenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            taxRegNumber: "taxRegNumber",
            ct1: IeCt1GenerateDeclarationsResponseCt1(
                fileName: "fileName",
                xml: "xml"
            ),
            accounts: Nullable<IeCt1GenerateDeclarationsResponseAccounts>.value(IeCt1GenerateDeclarationsResponseAccounts(
                fileName: "fileName",
                xhtml: "xhtml"
            )),
            accountsBlocking: [
                "accountsBlocking"
            ],
            ixbrlMandatory: true,
            criteria: IeCt1GenerateDeclarationsResponseCriteria(
                balanceSheetTotal: "balanceSheetTotal",
                turnover: "turnover",
                averageEmployees: 1.1
            ),
            fields: [
                IeCt1GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ieCt1Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ieCt1Generate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "taxRegNumber": "taxRegNumber",
                  "ct1": {
                    "fileName": "fileName",
                    "xml": "xml"
                  },
                  "accounts": {
                    "fileName": "fileName",
                    "xhtml": "xhtml"
                  },
                  "accountsBlocking": [
                    "accountsBlocking",
                    "accountsBlocking"
                  ],
                  "ixbrlMandatory": true,
                  "criteria": {
                    "balanceSheetTotal": "balanceSheetTotal",
                    "turnover": "turnover",
                    "averageEmployees": 1.1
                  },
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = IeCt1GenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            taxRegNumber: "taxRegNumber",
            ct1: IeCt1GenerateDeclarationsResponseCt1(
                fileName: "fileName",
                xml: "xml"
            ),
            accounts: Nullable<IeCt1GenerateDeclarationsResponseAccounts>.value(IeCt1GenerateDeclarationsResponseAccounts(
                fileName: "fileName",
                xhtml: "xhtml"
            )),
            accountsBlocking: [
                "accountsBlocking",
                "accountsBlocking"
            ],
            ixbrlMandatory: true,
            criteria: IeCt1GenerateDeclarationsResponseCriteria(
                balanceSheetTotal: "balanceSheetTotal",
                turnover: "turnover",
                averageEmployees: 1.1
            ),
            fields: [
                IeCt1GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                IeCt1GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ieCt1Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ieB1Generate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "croNumber": "croNumber",
                  "companyName": "companyName",
                  "annualReturnDate": "2026-07-01",
                  "fileName": "fileName",
                  "xml": "xml",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "directors": [
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "appointedOn": "appointedOn"
                    }
                  ],
                  "secretary": {
                    "name": "name",
                    "identifier": "identifier"
                  },
                  "members": [
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "sharesQuantity": "sharesQuantity",
                      "sharesAmount": "sharesAmount",
                      "sharesType": "sharesType",
                      "acquisitionDate": "2026-07-01"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = IeB1GenerateDeclarationsResponse(
            year: 1000000,
            croNumber: "croNumber",
            companyName: "companyName",
            annualReturnDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            fileName: "fileName",
            xml: "xml",
            fields: [
                IeB1GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            directors: [
                IeB1GenerateDeclarationsResponseDirectorsItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    appointedOn: Nullable<String>.value("appointedOn")
                )
            ],
            secretary: Nullable<IeB1GenerateDeclarationsResponseSecretary>.value(IeB1GenerateDeclarationsResponseSecretary(
                name: "name",
                identifier: Nullable<String>.value("identifier")
            )),
            members: [
                IeB1GenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    sharesQuantity: Nullable<String>.value("sharesQuantity"),
                    sharesAmount: Nullable<String>.value("sharesAmount"),
                    sharesType: Nullable<String>.value("sharesType"),
                    acquisitionDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!)
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ieB1Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ieB1Generate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "croNumber": "croNumber",
                  "companyName": "companyName",
                  "annualReturnDate": "2023-01-15",
                  "fileName": "fileName",
                  "xml": "xml",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "directors": [
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "appointedOn": "appointedOn"
                    },
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "appointedOn": "appointedOn"
                    }
                  ],
                  "secretary": {
                    "name": "name",
                    "identifier": "identifier"
                  },
                  "members": [
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "sharesQuantity": "sharesQuantity",
                      "sharesAmount": "sharesAmount",
                      "sharesType": "sharesType",
                      "acquisitionDate": "2023-01-15"
                    },
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "sharesQuantity": "sharesQuantity",
                      "sharesAmount": "sharesAmount",
                      "sharesType": "sharesType",
                      "acquisitionDate": "2023-01-15"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = IeB1GenerateDeclarationsResponse(
            year: 1000000,
            croNumber: "croNumber",
            companyName: "companyName",
            annualReturnDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            fileName: "fileName",
            xml: "xml",
            fields: [
                IeB1GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                IeB1GenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            directors: [
                IeB1GenerateDeclarationsResponseDirectorsItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    appointedOn: Nullable<String>.value("appointedOn")
                ),
                IeB1GenerateDeclarationsResponseDirectorsItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    appointedOn: Nullable<String>.value("appointedOn")
                )
            ],
            secretary: Nullable<IeB1GenerateDeclarationsResponseSecretary>.value(IeB1GenerateDeclarationsResponseSecretary(
                name: "name",
                identifier: Nullable<String>.value("identifier")
            )),
            members: [
                IeB1GenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    sharesQuantity: Nullable<String>.value("sharesQuantity"),
                    sharesAmount: Nullable<String>.value("sharesAmount"),
                    sharesType: Nullable<String>.value("sharesType"),
                    acquisitionDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)
                ),
                IeB1GenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    sharesQuantity: Nullable<String>.value("sharesQuantity"),
                    sharesAmount: Nullable<String>.value("sharesAmount"),
                    sharesType: Nullable<String>.value("sharesType"),
                    acquisitionDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ieB1Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ieRtdGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "taxRegNumber": "taxRegNumber",
                  "rows": [
                    {
                      "rate": "rate",
                      "label": "label",
                      "supplies": "supplies",
                      "acquisitions": "acquisitions",
                      "purchasesResale": "purchasesResale",
                      "purchasesNonResale": "purchasesNonResale"
                    }
                  ],
                  "totals": {
                    "supplies": "supplies",
                    "acquisitions": "acquisitions",
                    "purchasesResale": "purchasesResale",
                    "purchasesNonResale": "purchasesNonResale"
                  },
                  "counts": {
                    "salesInvoices": 1000000,
                    "purchaseInvoices": 1000000
                  },
                  "fileName": "fileName",
                  "xml": "xml",
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = IeRtdGenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            taxRegNumber: "taxRegNumber",
            rows: [
                IeRtdGenerateDeclarationsResponseRowsItem(
                    rate: "rate",
                    label: "label",
                    supplies: "supplies",
                    acquisitions: "acquisitions",
                    purchasesResale: "purchasesResale",
                    purchasesNonResale: "purchasesNonResale"
                )
            ],
            totals: IeRtdGenerateDeclarationsResponseTotals(
                supplies: "supplies",
                acquisitions: "acquisitions",
                purchasesResale: "purchasesResale",
                purchasesNonResale: "purchasesNonResale"
            ),
            counts: IeRtdGenerateDeclarationsResponseCounts(
                salesInvoices: 1000000,
                purchaseInvoices: 1000000
            ),
            fileName: "fileName",
            xml: "xml",
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ieRtdGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ieRtdGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "taxRegNumber": "taxRegNumber",
                  "rows": [
                    {
                      "rate": "rate",
                      "label": "label",
                      "supplies": "supplies",
                      "acquisitions": "acquisitions",
                      "purchasesResale": "purchasesResale",
                      "purchasesNonResale": "purchasesNonResale"
                    },
                    {
                      "rate": "rate",
                      "label": "label",
                      "supplies": "supplies",
                      "acquisitions": "acquisitions",
                      "purchasesResale": "purchasesResale",
                      "purchasesNonResale": "purchasesNonResale"
                    }
                  ],
                  "totals": {
                    "supplies": "supplies",
                    "acquisitions": "acquisitions",
                    "purchasesResale": "purchasesResale",
                    "purchasesNonResale": "purchasesNonResale"
                  },
                  "counts": {
                    "salesInvoices": 1000000,
                    "purchaseInvoices": 1000000
                  },
                  "fileName": "fileName",
                  "xml": "xml",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = IeRtdGenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            taxRegNumber: "taxRegNumber",
            rows: [
                IeRtdGenerateDeclarationsResponseRowsItem(
                    rate: "rate",
                    label: "label",
                    supplies: "supplies",
                    acquisitions: "acquisitions",
                    purchasesResale: "purchasesResale",
                    purchasesNonResale: "purchasesNonResale"
                ),
                IeRtdGenerateDeclarationsResponseRowsItem(
                    rate: "rate",
                    label: "label",
                    supplies: "supplies",
                    acquisitions: "acquisitions",
                    purchasesResale: "purchasesResale",
                    purchasesNonResale: "purchasesNonResale"
                )
            ],
            totals: IeRtdGenerateDeclarationsResponseTotals(
                supplies: "supplies",
                acquisitions: "acquisitions",
                purchasesResale: "purchasesResale",
                purchasesNonResale: "purchasesNonResale"
            ),
            counts: IeRtdGenerateDeclarationsResponseCounts(
                salesInvoices: 1000000,
                purchaseInvoices: 1000000
            ),
            fileName: "fileName",
            xml: "xml",
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.ieRtdGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itSdiPurchaseSend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "sent": true,
                  "system": "system",
                  "transport": "bridge",
                  "tipoDocumento": "TD16",
                  "messageId": "messageId",
                  "nationalNumber": "nationalNumber",
                  "status": "sent",
                  "detail": "detail",
                  "fileId": "fileId",
                  "net": "net",
                  "vat": "vat",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItSdiPurchaseSendDeclarationsResponse(
            sent: true,
            system: "system",
            transport: .bridge,
            tipoDocumento: .td16,
            messageId: "messageId",
            nationalNumber: Nullable<String>.value("nationalNumber"),
            status: .sent,
            detail: Nullable<String>.value("detail"),
            fileId: "fileId",
            net: "net",
            vat: "vat",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.itSdiPurchaseSend(
            request: .init(purchaseInvoiceId: "purchaseInvoiceId"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itSdiPurchaseSend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "sent": true,
                  "system": "system",
                  "transport": "bridge",
                  "tipoDocumento": "TD16",
                  "messageId": "messageId",
                  "nationalNumber": "nationalNumber",
                  "status": "sent",
                  "detail": "detail",
                  "fileId": "x",
                  "net": "net",
                  "vat": "vat",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItSdiPurchaseSendDeclarationsResponse(
            sent: true,
            system: "system",
            transport: .bridge,
            tipoDocumento: .td16,
            messageId: "messageId",
            nationalNumber: Nullable<String>.value("nationalNumber"),
            status: .sent,
            detail: Nullable<String>.value("detail"),
            fileId: "x",
            net: "net",
            vat: "vat",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.itSdiPurchaseSend(
            request: .init(purchaseInvoiceId: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itSdiPurchasePreview1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "tipoDocumento": "TD16",
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "net": "net",
                  "vat": "vat",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItSdiPurchasePreviewDeclarationsResponse(
            tipoDocumento: .td16,
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            net: "net",
            vat: "vat",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.itSdiPurchasePreview(
            request: .init(purchaseInvoiceId: "purchaseInvoiceId"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itSdiPurchasePreview2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "tipoDocumento": "TD16",
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "net": "net",
                  "vat": "vat",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItSdiPurchasePreviewDeclarationsResponse(
            tipoDocumento: .td16,
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            net: "net",
            vat: "vat",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.itSdiPurchasePreview(
            request: .init(purchaseInvoiceId: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itTfrAccrualCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "date": "2026-07-01",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "destination": "azienda",
                      "base": "base",
                      "quota": "quota",
                      "contributionBase": "contributionBase",
                      "contribution": "contribution",
                      "accrual": "accrual",
                      "leftOut": [
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        }
                      ]
                    }
                  ],
                  "totals": {
                    "kept": "kept",
                    "paidOut": "paidOut",
                    "accrual": "accrual"
                  },
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItTfrAccrualComputeDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            date: CalendarDate("2026-07-01")!,
            rows: [
                ItTfrAccrualComputeDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    destination: .azienda,
                    base: "base",
                    quota: "quota",
                    contributionBase: "contributionBase",
                    contribution: "contribution",
                    accrual: "accrual",
                    leftOut: [
                        ItTfrAccrualComputeDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        )
                    ]
                )
            ],
            totals: ItTfrAccrualComputeDeclarationsResponseTotals(
                kept: "kept",
                paidOut: "paidOut",
                accrual: "accrual"
            ),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.itTfrAccrualCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itTfrAccrualCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "date": "2023-01-15",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "destination": "azienda",
                      "base": "base",
                      "quota": "quota",
                      "contributionBase": "contributionBase",
                      "contribution": "contribution",
                      "accrual": "accrual",
                      "leftOut": [
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        },
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        }
                      ]
                    },
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "destination": "azienda",
                      "base": "base",
                      "quota": "quota",
                      "contributionBase": "contributionBase",
                      "contribution": "contribution",
                      "accrual": "accrual",
                      "leftOut": [
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        },
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        }
                      ]
                    }
                  ],
                  "totals": {
                    "kept": "kept",
                    "paidOut": "paidOut",
                    "accrual": "accrual"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItTfrAccrualComputeDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            date: CalendarDate("2023-01-15")!,
            rows: [
                ItTfrAccrualComputeDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    destination: .azienda,
                    base: "base",
                    quota: "quota",
                    contributionBase: "contributionBase",
                    contribution: "contribution",
                    accrual: "accrual",
                    leftOut: [
                        ItTfrAccrualComputeDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        ),
                        ItTfrAccrualComputeDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        )
                    ]
                ),
                ItTfrAccrualComputeDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    destination: .azienda,
                    base: "base",
                    quota: "quota",
                    contributionBase: "contributionBase",
                    contribution: "contribution",
                    accrual: "accrual",
                    leftOut: [
                        ItTfrAccrualComputeDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        ),
                        ItTfrAccrualComputeDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        )
                    ]
                )
            ],
            totals: ItTfrAccrualComputeDeclarationsResponseTotals(
                kept: "kept",
                paidOut: "paidOut",
                accrual: "accrual"
            ),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.itTfrAccrualCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itTfrAccrualPost1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "year": 1000000,
                  "month": 1000000,
                  "date": "2026-07-01",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "destination": "azienda",
                      "base": "base",
                      "quota": "quota",
                      "contributionBase": "contributionBase",
                      "contribution": "contribution",
                      "accrual": "accrual",
                      "leftOut": [
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        }
                      ]
                    }
                  ],
                  "totals": {
                    "kept": "kept",
                    "paidOut": "paidOut",
                    "accrual": "accrual"
                  },
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItTfrAccrualPostDeclarationsResponse(
            id: "id",
            year: 1000000,
            month: 1000000,
            date: CalendarDate("2026-07-01")!,
            rows: [
                ItTfrAccrualPostDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    destination: .azienda,
                    base: "base",
                    quota: "quota",
                    contributionBase: "contributionBase",
                    contribution: "contribution",
                    accrual: "accrual",
                    leftOut: [
                        ItTfrAccrualPostDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        )
                    ]
                )
            ],
            totals: ItTfrAccrualPostDeclarationsResponseTotals(
                kept: "kept",
                paidOut: "paidOut",
                accrual: "accrual"
            ),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.itTfrAccrualPost(
            request: .init(
                year: 1000000,
                month: 1000000,
                expenseAccountCode: "expenseAccountCode"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itTfrAccrualPost2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "year": 1000000,
                  "month": 1000000,
                  "date": "2023-01-15",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "destination": "azienda",
                      "base": "base",
                      "quota": "quota",
                      "contributionBase": "contributionBase",
                      "contribution": "contribution",
                      "accrual": "accrual",
                      "leftOut": [
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        },
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        }
                      ]
                    },
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "destination": "azienda",
                      "base": "base",
                      "quota": "quota",
                      "contributionBase": "contributionBase",
                      "contribution": "contribution",
                      "accrual": "accrual",
                      "leftOut": [
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        },
                        {
                          "paymentType": "paymentType",
                          "amount": "amount"
                        }
                      ]
                    }
                  ],
                  "totals": {
                    "kept": "kept",
                    "paidOut": "paidOut",
                    "accrual": "accrual"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItTfrAccrualPostDeclarationsResponse(
            id: "x",
            year: 1000000,
            month: 1000000,
            date: CalendarDate("2023-01-15")!,
            rows: [
                ItTfrAccrualPostDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    destination: .azienda,
                    base: "base",
                    quota: "quota",
                    contributionBase: "contributionBase",
                    contribution: "contribution",
                    accrual: "accrual",
                    leftOut: [
                        ItTfrAccrualPostDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        ),
                        ItTfrAccrualPostDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        )
                    ]
                ),
                ItTfrAccrualPostDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    destination: .azienda,
                    base: "base",
                    quota: "quota",
                    contributionBase: "contributionBase",
                    contribution: "contribution",
                    accrual: "accrual",
                    leftOut: [
                        ItTfrAccrualPostDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        ),
                        ItTfrAccrualPostDeclarationsResponseRowsItemLeftOutItem(
                            paymentType: "paymentType",
                            amount: "amount"
                        )
                    ]
                )
            ],
            totals: ItTfrAccrualPostDeclarationsResponseTotals(
                kept: "kept",
                paidOut: "paidOut",
                accrual: "accrual"
            ),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.itTfrAccrualPost(
            request: .init(
                year: 1000000,
                month: 1000000,
                expenseAccountCode: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itTfrRevaluationCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "date": "2026-07-01",
                  "rate": "rate",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "fund": "fund",
                      "revaluation": "revaluation",
                      "substituteTax": "substituteTax",
                      "fundAfter": "fundAfter"
                    }
                  ],
                  "totals": {
                    "revaluation": "revaluation",
                    "substituteTax": "substituteTax",
                    "accontoNextYear": "accontoNextYear"
                  },
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItTfrRevaluationComputeDeclarationsResponse(
            year: 1000000,
            date: CalendarDate("2026-07-01")!,
            rate: "rate",
            rows: [
                ItTfrRevaluationComputeDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    fund: "fund",
                    revaluation: "revaluation",
                    substituteTax: "substituteTax",
                    fundAfter: "fundAfter"
                )
            ],
            totals: ItTfrRevaluationComputeDeclarationsResponseTotals(
                revaluation: "revaluation",
                substituteTax: "substituteTax",
                accontoNextYear: "accontoNextYear"
            ),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.itTfrRevaluationCompute(
            request: .init(
                year: 1000000,
                foiPreviousDecember: "121.0000",
                foiDecember: "121.0000",
                funds: [
                    ItTfrRevaluationComputeDeclarationsRequestFundsItem(
                        employeeId: "employeeId",
                        amount: "121.00"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itTfrRevaluationCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "date": "2023-01-15",
                  "rate": "rate",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "fund": "fund",
                      "revaluation": "revaluation",
                      "substituteTax": "substituteTax",
                      "fundAfter": "fundAfter"
                    },
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "fund": "fund",
                      "revaluation": "revaluation",
                      "substituteTax": "substituteTax",
                      "fundAfter": "fundAfter"
                    }
                  ],
                  "totals": {
                    "revaluation": "revaluation",
                    "substituteTax": "substituteTax",
                    "accontoNextYear": "accontoNextYear"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItTfrRevaluationComputeDeclarationsResponse(
            year: 1000000,
            date: CalendarDate("2023-01-15")!,
            rate: "rate",
            rows: [
                ItTfrRevaluationComputeDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    fund: "fund",
                    revaluation: "revaluation",
                    substituteTax: "substituteTax",
                    fundAfter: "fundAfter"
                ),
                ItTfrRevaluationComputeDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    fund: "fund",
                    revaluation: "revaluation",
                    substituteTax: "substituteTax",
                    fundAfter: "fundAfter"
                )
            ],
            totals: ItTfrRevaluationComputeDeclarationsResponseTotals(
                revaluation: "revaluation",
                substituteTax: "substituteTax",
                accontoNextYear: "accontoNextYear"
            ),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.itTfrRevaluationCompute(
            request: .init(
                year: 1000000,
                foiPreviousDecember: "foiPreviousDecember",
                foiDecember: "foiDecember",
                funds: [
                    ItTfrRevaluationComputeDeclarationsRequestFundsItem(
                        employeeId: "x",
                        amount: "amount"
                    ),
                    ItTfrRevaluationComputeDeclarationsRequestFundsItem(
                        employeeId: "x",
                        amount: "amount"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itTfrRevaluationPost1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "year": 1000000,
                  "date": "2026-07-01",
                  "rate": "rate",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "fund": "fund",
                      "revaluation": "revaluation",
                      "substituteTax": "substituteTax",
                      "fundAfter": "fundAfter"
                    }
                  ],
                  "totals": {
                    "revaluation": "revaluation",
                    "substituteTax": "substituteTax",
                    "accontoNextYear": "accontoNextYear"
                  },
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItTfrRevaluationPostDeclarationsResponse(
            id: "id",
            year: 1000000,
            date: CalendarDate("2026-07-01")!,
            rate: "rate",
            rows: [
                ItTfrRevaluationPostDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    fund: "fund",
                    revaluation: "revaluation",
                    substituteTax: "substituteTax",
                    fundAfter: "fundAfter"
                )
            ],
            totals: ItTfrRevaluationPostDeclarationsResponseTotals(
                revaluation: "revaluation",
                substituteTax: "substituteTax",
                accontoNextYear: "accontoNextYear"
            ),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.itTfrRevaluationPost(
            request: .init(
                year: 1000000,
                foiPreviousDecember: "121.0000",
                foiDecember: "121.0000",
                funds: [
                    ItTfrRevaluationPostDeclarationsRequestFundsItem(
                        employeeId: "employeeId",
                        amount: "121.00"
                    )
                ],
                expenseAccountCode: "expenseAccountCode",
                fundAccountCode: "fundAccountCode",
                taxAccountCode: "taxAccountCode"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itTfrRevaluationPost2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "year": 1000000,
                  "date": "2023-01-15",
                  "rate": "rate",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "fund": "fund",
                      "revaluation": "revaluation",
                      "substituteTax": "substituteTax",
                      "fundAfter": "fundAfter"
                    },
                    {
                      "employeeId": "employeeId",
                      "name": "name",
                      "fund": "fund",
                      "revaluation": "revaluation",
                      "substituteTax": "substituteTax",
                      "fundAfter": "fundAfter"
                    }
                  ],
                  "totals": {
                    "revaluation": "revaluation",
                    "substituteTax": "substituteTax",
                    "accontoNextYear": "accontoNextYear"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItTfrRevaluationPostDeclarationsResponse(
            id: "x",
            year: 1000000,
            date: CalendarDate("2023-01-15")!,
            rate: "rate",
            rows: [
                ItTfrRevaluationPostDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    fund: "fund",
                    revaluation: "revaluation",
                    substituteTax: "substituteTax",
                    fundAfter: "fundAfter"
                ),
                ItTfrRevaluationPostDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    name: "name",
                    fund: "fund",
                    revaluation: "revaluation",
                    substituteTax: "substituteTax",
                    fundAfter: "fundAfter"
                )
            ],
            totals: ItTfrRevaluationPostDeclarationsResponseTotals(
                revaluation: "revaluation",
                substituteTax: "substituteTax",
                accontoNextYear: "accontoNextYear"
            ),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.itTfrRevaluationPost(
            request: .init(
                year: 1000000,
                foiPreviousDecember: "foiPreviousDecember",
                foiDecember: "foiDecember",
                funds: [
                    ItTfrRevaluationPostDeclarationsRequestFundsItem(
                        employeeId: "x",
                        amount: "amount"
                    ),
                    ItTfrRevaluationPostDeclarationsRequestFundsItem(
                        employeeId: "x",
                        amount: "amount"
                    )
                ],
                expenseAccountCode: "x",
                fundAccountCode: "x",
                taxAccountCode: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itInailAutoliquidazioneCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "positions": [
                    {
                      "pat": "pat",
                      "patControlCode": "patControlCode",
                      "voce": "voce",
                      "employees": 1000000,
                      "retribuzioni": "retribuzioni",
                      "quoteEsenti": "quoteEsenti",
                      "imponibileRegolazione": "imponibileRegolazione",
                      "premioRegolazione": "premioRegolazione",
                      "riduzioneRegolazione": "riduzioneRegolazione",
                      "totaleRegolazione": "totaleRegolazione",
                      "imponibileRata": "imponibileRata",
                      "premioRata": "premioRata",
                      "riduzioneRata": "riduzioneRata",
                      "totaleRata": "totaleRata"
                    }
                  ],
                  "regolazione": {
                    "totale": "totale",
                    "addizionale": "addizionale",
                    "rataAnticipata": "rataAnticipata",
                    "importo": "importo"
                  },
                  "rata": {
                    "totale": "totale",
                    "addizionale": "addizionale",
                    "importo": "importo"
                  },
                  "total": "total",
                  "instalments": [
                    {
                      "number": 1000000,
                      "dueDate": "2026-07-01",
                      "amount": "amount",
                      "interest": "interest"
                    }
                  ],
                  "f24": [
                    {
                      "codiceSede": "codiceSede",
                      "codiceDitta": "codiceDitta",
                      "cc": "cc",
                      "numeroRiferimento": "numeroRiferimento",
                      "causale": "causale",
                      "importo": "importo",
                      "credito": true
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItInailAutoliquidazioneComputeDeclarationsResponse(
            year: 1000000,
            positions: [
                ItInailAutoliquidazioneComputeDeclarationsResponsePositionsItem(
                    pat: "pat",
                    patControlCode: "patControlCode",
                    voce: "voce",
                    employees: 1000000,
                    retribuzioni: "retribuzioni",
                    quoteEsenti: "quoteEsenti",
                    imponibileRegolazione: "imponibileRegolazione",
                    premioRegolazione: "premioRegolazione",
                    riduzioneRegolazione: "riduzioneRegolazione",
                    totaleRegolazione: "totaleRegolazione",
                    imponibileRata: "imponibileRata",
                    premioRata: "premioRata",
                    riduzioneRata: "riduzioneRata",
                    totaleRata: "totaleRata"
                )
            ],
            regolazione: ItInailAutoliquidazioneComputeDeclarationsResponseRegolazione(
                totale: "totale",
                addizionale: "addizionale",
                rataAnticipata: "rataAnticipata",
                importo: "importo"
            ),
            rata: ItInailAutoliquidazioneComputeDeclarationsResponseRata(
                totale: "totale",
                addizionale: "addizionale",
                importo: "importo"
            ),
            total: "total",
            instalments: [
                ItInailAutoliquidazioneComputeDeclarationsResponseInstalmentsItem(
                    number: 1000000,
                    dueDate: CalendarDate("2026-07-01")!,
                    amount: "amount",
                    interest: Nullable<String>.value("interest")
                )
            ],
            f24: [
                ItInailAutoliquidazioneComputeDeclarationsResponseF24Item(
                    codiceSede: "codiceSede",
                    codiceDitta: "codiceDitta",
                    cc: "cc",
                    numeroRiferimento: "numeroRiferimento",
                    causale: "causale",
                    importo: "importo",
                    credito: Optional(true)
                )
            ],
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.itInailAutoliquidazioneCompute(
            request: .init(
                year: 1000000,
                positions: [
                    ItInailAutoliquidazioneComputeDeclarationsRequestPositionsItem(
                        pat: "pat",
                        patControlCode: "patControlCode",
                        voce: "voce",
                        tassoRegolazione: "121.00000",
                        tassoRata: "121.00000"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itInailAutoliquidazioneCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "positions": [
                    {
                      "pat": "pat",
                      "patControlCode": "patControlCode",
                      "voce": "voce",
                      "employees": 1000000,
                      "retribuzioni": "retribuzioni",
                      "quoteEsenti": "quoteEsenti",
                      "imponibileRegolazione": "imponibileRegolazione",
                      "premioRegolazione": "premioRegolazione",
                      "riduzioneRegolazione": "riduzioneRegolazione",
                      "totaleRegolazione": "totaleRegolazione",
                      "imponibileRata": "imponibileRata",
                      "premioRata": "premioRata",
                      "riduzioneRata": "riduzioneRata",
                      "totaleRata": "totaleRata"
                    },
                    {
                      "pat": "pat",
                      "patControlCode": "patControlCode",
                      "voce": "voce",
                      "employees": 1000000,
                      "retribuzioni": "retribuzioni",
                      "quoteEsenti": "quoteEsenti",
                      "imponibileRegolazione": "imponibileRegolazione",
                      "premioRegolazione": "premioRegolazione",
                      "riduzioneRegolazione": "riduzioneRegolazione",
                      "totaleRegolazione": "totaleRegolazione",
                      "imponibileRata": "imponibileRata",
                      "premioRata": "premioRata",
                      "riduzioneRata": "riduzioneRata",
                      "totaleRata": "totaleRata"
                    }
                  ],
                  "regolazione": {
                    "totale": "totale",
                    "addizionale": "addizionale",
                    "rataAnticipata": "rataAnticipata",
                    "importo": "importo"
                  },
                  "rata": {
                    "totale": "totale",
                    "addizionale": "addizionale",
                    "importo": "importo"
                  },
                  "total": "total",
                  "instalments": [
                    {
                      "number": 1000000,
                      "dueDate": "2023-01-15",
                      "amount": "amount",
                      "interest": "interest"
                    },
                    {
                      "number": 1000000,
                      "dueDate": "2023-01-15",
                      "amount": "amount",
                      "interest": "interest"
                    }
                  ],
                  "f24": [
                    {
                      "codiceSede": "codiceSede",
                      "codiceDitta": "codiceDitta",
                      "cc": "cc",
                      "numeroRiferimento": "numeroRiferimento",
                      "causale": "causale",
                      "importo": "importo",
                      "credito": true
                    },
                    {
                      "codiceSede": "codiceSede",
                      "codiceDitta": "codiceDitta",
                      "cc": "cc",
                      "numeroRiferimento": "numeroRiferimento",
                      "causale": "causale",
                      "importo": "importo",
                      "credito": true
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItInailAutoliquidazioneComputeDeclarationsResponse(
            year: 1000000,
            positions: [
                ItInailAutoliquidazioneComputeDeclarationsResponsePositionsItem(
                    pat: "pat",
                    patControlCode: "patControlCode",
                    voce: "voce",
                    employees: 1000000,
                    retribuzioni: "retribuzioni",
                    quoteEsenti: "quoteEsenti",
                    imponibileRegolazione: "imponibileRegolazione",
                    premioRegolazione: "premioRegolazione",
                    riduzioneRegolazione: "riduzioneRegolazione",
                    totaleRegolazione: "totaleRegolazione",
                    imponibileRata: "imponibileRata",
                    premioRata: "premioRata",
                    riduzioneRata: "riduzioneRata",
                    totaleRata: "totaleRata"
                ),
                ItInailAutoliquidazioneComputeDeclarationsResponsePositionsItem(
                    pat: "pat",
                    patControlCode: "patControlCode",
                    voce: "voce",
                    employees: 1000000,
                    retribuzioni: "retribuzioni",
                    quoteEsenti: "quoteEsenti",
                    imponibileRegolazione: "imponibileRegolazione",
                    premioRegolazione: "premioRegolazione",
                    riduzioneRegolazione: "riduzioneRegolazione",
                    totaleRegolazione: "totaleRegolazione",
                    imponibileRata: "imponibileRata",
                    premioRata: "premioRata",
                    riduzioneRata: "riduzioneRata",
                    totaleRata: "totaleRata"
                )
            ],
            regolazione: ItInailAutoliquidazioneComputeDeclarationsResponseRegolazione(
                totale: "totale",
                addizionale: "addizionale",
                rataAnticipata: "rataAnticipata",
                importo: "importo"
            ),
            rata: ItInailAutoliquidazioneComputeDeclarationsResponseRata(
                totale: "totale",
                addizionale: "addizionale",
                importo: "importo"
            ),
            total: "total",
            instalments: [
                ItInailAutoliquidazioneComputeDeclarationsResponseInstalmentsItem(
                    number: 1000000,
                    dueDate: CalendarDate("2023-01-15")!,
                    amount: "amount",
                    interest: Nullable<String>.value("interest")
                ),
                ItInailAutoliquidazioneComputeDeclarationsResponseInstalmentsItem(
                    number: 1000000,
                    dueDate: CalendarDate("2023-01-15")!,
                    amount: "amount",
                    interest: Nullable<String>.value("interest")
                )
            ],
            f24: [
                ItInailAutoliquidazioneComputeDeclarationsResponseF24Item(
                    codiceSede: "codiceSede",
                    codiceDitta: "codiceDitta",
                    cc: "cc",
                    numeroRiferimento: "numeroRiferimento",
                    causale: "causale",
                    importo: "importo",
                    credito: Optional(true)
                ),
                ItInailAutoliquidazioneComputeDeclarationsResponseF24Item(
                    codiceSede: "codiceSede",
                    codiceDitta: "codiceDitta",
                    cc: "cc",
                    numeroRiferimento: "numeroRiferimento",
                    causale: "causale",
                    importo: "importo",
                    credito: Optional(true)
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.itInailAutoliquidazioneCompute(
            request: .init(
                year: 1000000,
                positions: [
                    ItInailAutoliquidazioneComputeDeclarationsRequestPositionsItem(
                        pat: "pat",
                        patControlCode: "patControlCode",
                        voce: "voce",
                        tassoRegolazione: "tassoRegolazione",
                        tassoRata: "tassoRata"
                    ),
                    ItInailAutoliquidazioneComputeDeclarationsRequestPositionsItem(
                        pat: "pat",
                        patControlCode: "patControlCode",
                        voce: "voce",
                        tassoRegolazione: "tassoRegolazione",
                        tassoRata: "tassoRata"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itInailAutoliquidazioneF241() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "total": "total",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItInailAutoliquidazioneF24DeclarationsResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            total: "total",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.itInailAutoliquidazioneF24(
            request: .init(
                year: 1000000,
                positions: [
                    ItInailAutoliquidazioneF24DeclarationsRequestPositionsItem(
                        pat: "pat",
                        patControlCode: "patControlCode",
                        voce: "voce",
                        tassoRegolazione: "121.00000",
                        tassoRata: "121.00000"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func itInailAutoliquidazioneF242() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "total": "total",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ItInailAutoliquidazioneF24DeclarationsResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            total: "total",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.itInailAutoliquidazioneF24(
            request: .init(
                year: 1000000,
                positions: [
                    ItInailAutoliquidazioneF24DeclarationsRequestPositionsItem(
                        pat: "pat",
                        patControlCode: "patControlCode",
                        voce: "voce",
                        tassoRegolazione: "tassoRegolazione",
                        tassoRata: "tassoRata"
                    ),
                    ItInailAutoliquidazioneF24DeclarationsRequestPositionsItem(
                        pat: "pat",
                        patControlCode: "patControlCode",
                        voce: "voce",
                        tassoRegolazione: "tassoRegolazione",
                        tassoRata: "tassoRata"
                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSaftSend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "submissionId": "submissionId",
                  "caseId": "caseId",
                  "state": "submitted",
                  "detail": "detail",
                  "fileName": "fileName",
                  "confirmed": true,
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSaftSendDeclarationsResponse(
            submissionId: "submissionId",
            caseId: "caseId",
            state: .submitted,
            detail: Nullable<String>.value("detail"),
            fileName: "fileName",
            confirmed: true,
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.ltSaftSend(
            request: .init(
                fromDate: CalendarDate("2026-07-01")!,
                toDate: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSaftSend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "submissionId": "x",
                  "caseId": "caseId",
                  "state": "submitted",
                  "detail": "detail",
                  "fileName": "fileName",
                  "confirmed": true,
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSaftSendDeclarationsResponse(
            submissionId: "x",
            caseId: "caseId",
            state: .submitted,
            detail: Nullable<String>.value("detail"),
            fileName: "fileName",
            confirmed: true,
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.ltSaftSend(
            request: .init(
                fromDate: CalendarDate("2023-01-15")!,
                toDate: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSdFfdata1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "type": "1-SD",
                  "fileName": "fileName",
                  "xml": "xml",
                  "rows": 1000000,
                  "pageCount": 1000000,
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSdFfdataDeclarationsResponse(
            type: .oneSd,
            fileName: "fileName",
            xml: "xml",
            rows: 1000000,
            pageCount: 1000000,
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.ltSdFfdata(
            request: .init(
                type: .oneSd,
                fromDate: CalendarDate("2026-07-01")!,
                toDate: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltSdFfdata2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "type": "1-SD",
                  "fileName": "fileName",
                  "xml": "xml",
                  "rows": 1000000,
                  "pageCount": 1000000,
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtSdFfdataDeclarationsResponse(
            type: .oneSd,
            fileName: "fileName",
            xml: "xml",
            rows: 1000000,
            pageCount: 1000000,
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.ltSdFfdata(
            request: .init(
                type: .oneSd,
                fromDate: CalendarDate("2023-01-15")!,
                toDate: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltPln204Ffdata1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "fileName": "fileName",
                  "xml": "xml",
                  "ratePercent": "ratePercent",
                  "rateCode": "rateCode",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtPln204FfdataDeclarationsResponse(
            year: 1000000,
            fileName: "fileName",
            xml: "xml",
            ratePercent: "ratePercent",
            rateCode: "rateCode",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.ltPln204Ffdata(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func ltPln204Ffdata2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "fileName": "fileName",
                  "xml": "xml",
                  "ratePercent": "ratePercent",
                  "rateCode": "rateCode",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LtPln204FfdataDeclarationsResponse(
            year: 1000000,
            fileName: "fileName",
            xml: "xml",
            ratePercent: "ratePercent",
            rateCode: "rateCode",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.ltPln204Ffdata(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func lvEmployeeNoticeGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "entryDate": "2026-07-01",
                  "xml": "xml",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LvEmployeeNoticeGenerateDeclarationsResponse(
            fileName: "fileName",
            entryDate: CalendarDate("2026-07-01")!,
            xml: "xml",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.lvEmployeeNoticeGenerate(
            request: .init(
                contractId: "contractId",
                event: .start
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func lvEmployeeNoticeGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "entryDate": "2023-01-15",
                  "xml": "xml",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LvEmployeeNoticeGenerateDeclarationsResponse(
            fileName: "fileName",
            entryDate: CalendarDate("2023-01-15")!,
            xml: "xml",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.lvEmployeeNoticeGenerate(
            request: .init(
                contractId: "x",
                event: .start
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func mtFs7Generate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "boxes": [
                    {
                      "box": "box",
                      "description": "description",
                      "value": "value"
                    }
                  ],
                  "leftToPayer": [
                    "leftToPayer"
                  ],
                  "fileName": "fileName",
                  "pdf": "pdf",
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = MtFs7GenerateDeclarationsResponse(
            year: 1000000,
            boxes: [
                MtFs7GenerateDeclarationsResponseBoxesItem(
                    box: "box",
                    description: "description",
                    value: "value"
                )
            ],
            leftToPayer: [
                "leftToPayer"
            ],
            fileName: "fileName",
            pdf: "pdf",
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.mtFs7Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func mtFs7Generate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "boxes": [
                    {
                      "box": "box",
                      "description": "description",
                      "value": "value"
                    },
                    {
                      "box": "box",
                      "description": "description",
                      "value": "value"
                    }
                  ],
                  "leftToPayer": [
                    "leftToPayer",
                    "leftToPayer"
                  ],
                  "fileName": "fileName",
                  "pdf": "pdf",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = MtFs7GenerateDeclarationsResponse(
            year: 1000000,
            boxes: [
                MtFs7GenerateDeclarationsResponseBoxesItem(
                    box: "box",
                    description: "description",
                    value: "value"
                ),
                MtFs7GenerateDeclarationsResponseBoxesItem(
                    box: "box",
                    description: "description",
                    value: "value"
                )
            ],
            leftToPayer: [
                "leftToPayer",
                "leftToPayer"
            ],
            fileName: "fileName",
            pdf: "pdf",
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.mtFs7Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func mtCompanyTaxGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "yearOfAssessment": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "incomeTaxNumber": "incomeTaxNumber",
                  "fileName": "fileName",
                  "xml": "xml",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "taxAccounts": [
                    {
                      "code": "code",
                      "label": "label",
                      "amount": "amount"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = MtCompanyTaxGenerateDeclarationsResponse(
            year: 1000000,
            yearOfAssessment: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            incomeTaxNumber: "incomeTaxNumber",
            fileName: "fileName",
            xml: "xml",
            fields: [
                MtCompanyTaxGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            taxAccounts: [
                MtCompanyTaxGenerateDeclarationsResponseTaxAccountsItem(
                    code: "code",
                    label: "label",
                    amount: "amount"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.mtCompanyTaxGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func mtCompanyTaxGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "yearOfAssessment": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "incomeTaxNumber": "incomeTaxNumber",
                  "fileName": "fileName",
                  "xml": "xml",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "taxAccounts": [
                    {
                      "code": "code",
                      "label": "label",
                      "amount": "amount"
                    },
                    {
                      "code": "code",
                      "label": "label",
                      "amount": "amount"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = MtCompanyTaxGenerateDeclarationsResponse(
            year: 1000000,
            yearOfAssessment: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            incomeTaxNumber: "incomeTaxNumber",
            fileName: "fileName",
            xml: "xml",
            fields: [
                MtCompanyTaxGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                MtCompanyTaxGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            taxAccounts: [
                MtCompanyTaxGenerateDeclarationsResponseTaxAccountsItem(
                    code: "code",
                    label: "label",
                    amount: "amount"
                ),
                MtCompanyTaxGenerateDeclarationsResponseTaxAccountsItem(
                    code: "code",
                    label: "label",
                    amount: "amount"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.mtCompanyTaxGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func mtAnnualReturnGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "madeUpTo": "madeUpTo",
                  "mbrNumber": "mbrNumber",
                  "companyName": "companyName",
                  "fileName": "fileName",
                  "xml": "xml",
                  "pdfFileName": "pdfFileName",
                  "pdf": "pdf",
                  "formSource": "formSource",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "members": [
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "shares": "shares",
                      "nominalValue": "nominalValue",
                      "shareClass": "shareClass"
                    }
                  ],
                  "officers": [
                    {
                      "position": "position",
                      "name": "name",
                      "identifier": "identifier"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = MtAnnualReturnGenerateDeclarationsResponse(
            year: 1000000,
            madeUpTo: Nullable<String>.value("madeUpTo"),
            mbrNumber: "mbrNumber",
            companyName: "companyName",
            fileName: "fileName",
            xml: "xml",
            pdfFileName: "pdfFileName",
            pdf: "pdf",
            formSource: "formSource",
            fields: [
                MtAnnualReturnGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            members: [
                MtAnnualReturnGenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    shares: "shares",
                    nominalValue: "nominalValue",
                    shareClass: "shareClass"
                )
            ],
            officers: [
                MtAnnualReturnGenerateDeclarationsResponseOfficersItem(
                    position: "position",
                    name: "name",
                    identifier: Nullable<String>.value("identifier")
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.mtAnnualReturnGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func mtAnnualReturnGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "madeUpTo": "madeUpTo",
                  "mbrNumber": "mbrNumber",
                  "companyName": "companyName",
                  "fileName": "fileName",
                  "xml": "xml",
                  "pdfFileName": "pdfFileName",
                  "pdf": "pdf",
                  "formSource": "formSource",
                  "fields": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "members": [
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "shares": "shares",
                      "nominalValue": "nominalValue",
                      "shareClass": "shareClass"
                    },
                    {
                      "name": "name",
                      "identifier": "identifier",
                      "shares": "shares",
                      "nominalValue": "nominalValue",
                      "shareClass": "shareClass"
                    }
                  ],
                  "officers": [
                    {
                      "position": "position",
                      "name": "name",
                      "identifier": "identifier"
                    },
                    {
                      "position": "position",
                      "name": "name",
                      "identifier": "identifier"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = MtAnnualReturnGenerateDeclarationsResponse(
            year: 1000000,
            madeUpTo: Nullable<String>.value("madeUpTo"),
            mbrNumber: "mbrNumber",
            companyName: "companyName",
            fileName: "fileName",
            xml: "xml",
            pdfFileName: "pdfFileName",
            pdf: "pdf",
            formSource: "formSource",
            fields: [
                MtAnnualReturnGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                MtAnnualReturnGenerateDeclarationsResponseFieldsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            members: [
                MtAnnualReturnGenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    shares: "shares",
                    nominalValue: "nominalValue",
                    shareClass: "shareClass"
                ),
                MtAnnualReturnGenerateDeclarationsResponseMembersItem(
                    name: "name",
                    identifier: Nullable<String>.value("identifier"),
                    shares: "shares",
                    nominalValue: "nominalValue",
                    shareClass: "shareClass"
                )
            ],
            officers: [
                MtAnnualReturnGenerateDeclarationsResponseOfficersItem(
                    position: "position",
                    name: "name",
                    identifier: Nullable<String>.value("identifier")
                ),
                MtAnnualReturnGenerateDeclarationsResponseOfficersItem(
                    position: "position",
                    name: "name",
                    identifier: Nullable<String>.value("identifier")
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.mtAnnualReturnGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plJpkFaGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "xml": "xml",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source",
                  "counts": {
                    "invoices": 1000000,
                    "lines": 1000000
                  },
                  "totals": {
                    "invoices": "invoices",
                    "lines": "lines"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlJpkFaGenerateDeclarationsResponse(
            fileName: "fileName",
            xml: "xml",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source",
            counts: PlJpkFaGenerateDeclarationsResponseCounts(
                invoices: 1000000,
                lines: 1000000
            ),
            totals: PlJpkFaGenerateDeclarationsResponseTotals(
                invoices: "invoices",
                lines: "lines"
            )
        )
        let response = try await client.declarations.plJpkFaGenerate(
            request: .init(
                dateFrom: CalendarDate("2026-07-01")!,
                dateTo: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plJpkFaGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "xml": "xml",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source",
                  "counts": {
                    "invoices": 1000000,
                    "lines": 1000000
                  },
                  "totals": {
                    "invoices": "invoices",
                    "lines": "lines"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlJpkFaGenerateDeclarationsResponse(
            fileName: "fileName",
            xml: "xml",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source",
            counts: PlJpkFaGenerateDeclarationsResponseCounts(
                invoices: 1000000,
                lines: 1000000
            ),
            totals: PlJpkFaGenerateDeclarationsResponseTotals(
                invoices: "invoices",
                lines: "lines"
            )
        )
        let response = try await client.declarations.plJpkFaGenerate(
            request: .init(
                dateFrom: CalendarDate("2023-01-15")!,
                dateTo: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plJpkKrGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "xml": "xml",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source",
                  "counts": {
                    "accounts": 1000000,
                    "journalRows": 1000000,
                    "entryRows": 1000000
                  },
                  "totals": {
                    "operations": "operations",
                    "debit": "debit",
                    "credit": "credit"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlJpkKrGenerateDeclarationsResponse(
            fileName: "fileName",
            xml: "xml",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source",
            counts: PlJpkKrGenerateDeclarationsResponseCounts(
                accounts: 1000000,
                journalRows: 1000000,
                entryRows: 1000000
            ),
            totals: PlJpkKrGenerateDeclarationsResponseTotals(
                operations: "operations",
                debit: "debit",
                credit: "credit"
            )
        )
        let response = try await client.declarations.plJpkKrGenerate(
            request: .init(
                dateFrom: CalendarDate("2026-07-01")!,
                dateTo: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plJpkKrGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "xml": "xml",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source",
                  "counts": {
                    "accounts": 1000000,
                    "journalRows": 1000000,
                    "entryRows": 1000000
                  },
                  "totals": {
                    "operations": "operations",
                    "debit": "debit",
                    "credit": "credit"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlJpkKrGenerateDeclarationsResponse(
            fileName: "fileName",
            xml: "xml",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source",
            counts: PlJpkKrGenerateDeclarationsResponseCounts(
                accounts: 1000000,
                journalRows: 1000000,
                entryRows: 1000000
            ),
            totals: PlJpkKrGenerateDeclarationsResponseTotals(
                operations: "operations",
                debit: "debit",
                credit: "credit"
            )
        )
        let response = try await client.declarations.plJpkKrGenerate(
            request: .init(
                dateFrom: CalendarDate("2023-01-15")!,
                dateTo: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plJpkMagGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "xml": "xml",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source",
                  "warehouseCode": "warehouseCode",
                  "counts": {
                    "pz": 1000000,
                    "pw": 1000000,
                    "wz": 1000000,
                    "rw": 1000000,
                    "rows": 1000000
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlJpkMagGenerateDeclarationsResponse(
            fileName: "fileName",
            xml: "xml",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source",
            warehouseCode: "warehouseCode",
            counts: PlJpkMagGenerateDeclarationsResponseCounts(
                pz: 1000000,
                pw: 1000000,
                wz: 1000000,
                rw: 1000000,
                rows: 1000000
            )
        )
        let response = try await client.declarations.plJpkMagGenerate(
            request: .init(
                dateFrom: CalendarDate("2026-07-01")!,
                dateTo: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plJpkMagGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "xml": "xml",
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source",
                  "warehouseCode": "warehouseCode",
                  "counts": {
                    "pz": 1000000,
                    "pw": 1000000,
                    "wz": 1000000,
                    "rw": 1000000,
                    "rows": 1000000
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlJpkMagGenerateDeclarationsResponse(
            fileName: "fileName",
            xml: "xml",
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source",
            warehouseCode: "warehouseCode",
            counts: PlJpkMagGenerateDeclarationsResponseCounts(
                pz: 1000000,
                pw: 1000000,
                wz: 1000000,
                rw: 1000000,
                rows: 1000000
            )
        )
        let response = try await client.declarations.plJpkMagGenerate(
            request: .init(
                dateFrom: CalendarDate("2023-01-15")!,
                dateTo: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plPit11Generate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "source": "source",
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "persons": [
                    {
                      "employeeId": "employeeId",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "pesel": "pesel",
                      "revenue": "revenue",
                      "deductibleCosts": "deductibleCosts",
                      "advanceWithheld": "advanceWithheld",
                      "socialContributions": "socialContributions",
                      "healthContributions": "healthContributions",
                      "fileName": "fileName",
                      "xml": "xml",
                      "warnings": [
                        "warnings"
                      ]
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlPit11GenerateDeclarationsResponse(
            year: 1000000,
            source: "source",
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            persons: [
                PlPit11GenerateDeclarationsResponsePersonsItem(
                    employeeId: "employeeId",
                    firstName: "firstName",
                    lastName: "lastName",
                    pesel: Nullable<String>.value("pesel"),
                    revenue: "revenue",
                    deductibleCosts: "deductibleCosts",
                    advanceWithheld: "advanceWithheld",
                    socialContributions: "socialContributions",
                    healthContributions: "healthContributions",
                    fileName: "fileName",
                    xml: "xml",
                    warnings: [
                        "warnings"
                    ]
                )
            ]
        )
        let response = try await client.declarations.plPit11Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plPit11Generate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "source": "source",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "persons": [
                    {
                      "employeeId": "x",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "pesel": "pesel",
                      "revenue": "revenue",
                      "deductibleCosts": "deductibleCosts",
                      "advanceWithheld": "advanceWithheld",
                      "socialContributions": "socialContributions",
                      "healthContributions": "healthContributions",
                      "fileName": "fileName",
                      "xml": "xml",
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    },
                    {
                      "employeeId": "x",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "pesel": "pesel",
                      "revenue": "revenue",
                      "deductibleCosts": "deductibleCosts",
                      "advanceWithheld": "advanceWithheld",
                      "socialContributions": "socialContributions",
                      "healthContributions": "healthContributions",
                      "fileName": "fileName",
                      "xml": "xml",
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlPit11GenerateDeclarationsResponse(
            year: 1000000,
            source: "source",
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            persons: [
                PlPit11GenerateDeclarationsResponsePersonsItem(
                    employeeId: "x",
                    firstName: "firstName",
                    lastName: "lastName",
                    pesel: Nullable<String>.value("pesel"),
                    revenue: "revenue",
                    deductibleCosts: "deductibleCosts",
                    advanceWithheld: "advanceWithheld",
                    socialContributions: "socialContributions",
                    healthContributions: "healthContributions",
                    fileName: "fileName",
                    xml: "xml",
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                ),
                PlPit11GenerateDeclarationsResponsePersonsItem(
                    employeeId: "x",
                    firstName: "firstName",
                    lastName: "lastName",
                    pesel: Nullable<String>.value("pesel"),
                    revenue: "revenue",
                    deductibleCosts: "deductibleCosts",
                    advanceWithheld: "advanceWithheld",
                    socialContributions: "socialContributions",
                    healthContributions: "healthContributions",
                    fileName: "fileName",
                    xml: "xml",
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                )
            ]
        )
        let response = try await client.declarations.plPit11Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plCit8Generate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "fileName": "fileName",
                  "xml": "xml",
                  "positions": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "annexes": [
                    "annexes"
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlCit8GenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            fileName: "fileName",
            xml: "xml",
            positions: [
                PlCit8GenerateDeclarationsResponsePositionsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            annexes: [
                "annexes"
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.plCit8Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plCit8Generate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "fileName": "fileName",
                  "xml": "xml",
                  "positions": [
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    },
                    {
                      "field": "field",
                      "label": "label",
                      "value": "value"
                    }
                  ],
                  "annexes": [
                    "annexes",
                    "annexes"
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlCit8GenerateDeclarationsResponse(
            year: 1000000,
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            fileName: "fileName",
            xml: "xml",
            positions: [
                PlCit8GenerateDeclarationsResponsePositionsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                ),
                PlCit8GenerateDeclarationsResponsePositionsItem(
                    field: "field",
                    label: "label",
                    value: "value"
                )
            ],
            annexes: [
                "annexes",
                "annexes"
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.plCit8Generate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plZusDraCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "source": "source",
                  "runStatus": "runStatus",
                  "insuredCount": 1000000,
                  "rows": [
                    {
                      "code": "code",
                      "label": "label",
                      "insured": "insured",
                      "payer": "payer",
                      "total": "total"
                    }
                  ],
                  "socialTotal": "socialTotal",
                  "healthTotal": "healthTotal",
                  "fundsTotal": "fundsTotal",
                  "total": "total",
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlZusDraComputeDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            source: "source",
            runStatus: Nullable<String>.value("runStatus"),
            insuredCount: 1000000,
            rows: [
                PlZusDraComputeDeclarationsResponseRowsItem(
                    code: "code",
                    label: "label",
                    insured: "insured",
                    payer: "payer",
                    total: "total"
                )
            ],
            socialTotal: "socialTotal",
            healthTotal: "healthTotal",
            fundsTotal: "fundsTotal",
            total: "total",
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.plZusDraCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plZusDraCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "source": "source",
                  "runStatus": "runStatus",
                  "insuredCount": 1000000,
                  "rows": [
                    {
                      "code": "code",
                      "label": "label",
                      "insured": "insured",
                      "payer": "payer",
                      "total": "total"
                    },
                    {
                      "code": "code",
                      "label": "label",
                      "insured": "insured",
                      "payer": "payer",
                      "total": "total"
                    }
                  ],
                  "socialTotal": "socialTotal",
                  "healthTotal": "healthTotal",
                  "fundsTotal": "fundsTotal",
                  "total": "total",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlZusDraComputeDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            source: "source",
            runStatus: Nullable<String>.value("runStatus"),
            insuredCount: 1000000,
            rows: [
                PlZusDraComputeDeclarationsResponseRowsItem(
                    code: "code",
                    label: "label",
                    insured: "insured",
                    payer: "payer",
                    total: "total"
                ),
                PlZusDraComputeDeclarationsResponseRowsItem(
                    code: "code",
                    label: "label",
                    insured: "insured",
                    payer: "payer",
                    total: "total"
                )
            ],
            socialTotal: "socialTotal",
            healthTotal: "healthTotal",
            fundsTotal: "fundsTotal",
            total: "total",
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.plZusDraCompute(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plZusDraKedu1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "fileName": "fileName",
                  "xml": "xml",
                  "source": "source",
                  "insured": [
                    {
                      "employeeId": "employeeId",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "pesel": "pesel",
                      "kodTytulu": {
                        "p1": "p1",
                        "p2": "p2",
                        "p3": "p3"
                      },
                      "pensionBase": "pensionBase",
                      "healthBase": "healthBase"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlZusDraKeduDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            fileName: "fileName",
            xml: "xml",
            source: "source",
            insured: [
                PlZusDraKeduDeclarationsResponseInsuredItem(
                    employeeId: "employeeId",
                    firstName: "firstName",
                    lastName: "lastName",
                    pesel: "pesel",
                    kodTytulu: PlZusDraKeduDeclarationsResponseInsuredItemKodTytulu(
                        p1: "p1",
                        p2: "p2",
                        p3: "p3"
                    ),
                    pensionBase: "pensionBase",
                    healthBase: "healthBase"
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.plZusDraKedu(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plZusDraKedu2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "month": 1000000,
                  "fileName": "fileName",
                  "xml": "xml",
                  "source": "source",
                  "insured": [
                    {
                      "employeeId": "x",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "pesel": "pesel",
                      "kodTytulu": {
                        "p1": "p1",
                        "p2": "p2",
                        "p3": "p3"
                      },
                      "pensionBase": "pensionBase",
                      "healthBase": "healthBase"
                    },
                    {
                      "employeeId": "x",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "pesel": "pesel",
                      "kodTytulu": {
                        "p1": "p1",
                        "p2": "p2",
                        "p3": "p3"
                      },
                      "pensionBase": "pensionBase",
                      "healthBase": "healthBase"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlZusDraKeduDeclarationsResponse(
            year: 1000000,
            month: 1000000,
            fileName: "fileName",
            xml: "xml",
            source: "source",
            insured: [
                PlZusDraKeduDeclarationsResponseInsuredItem(
                    employeeId: "x",
                    firstName: "firstName",
                    lastName: "lastName",
                    pesel: "pesel",
                    kodTytulu: PlZusDraKeduDeclarationsResponseInsuredItemKodTytulu(
                        p1: "p1",
                        p2: "p2",
                        p3: "p3"
                    ),
                    pensionBase: "pensionBase",
                    healthBase: "healthBase"
                ),
                PlZusDraKeduDeclarationsResponseInsuredItem(
                    employeeId: "x",
                    firstName: "firstName",
                    lastName: "lastName",
                    pesel: "pesel",
                    kodTytulu: PlZusDraKeduDeclarationsResponseInsuredItemKodTytulu(
                        p1: "p1",
                        p2: "p2",
                        p3: "p3"
                    ),
                    pensionBase: "pensionBase",
                    healthBase: "healthBase"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.plZusDraKedu(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plZusDraPdf1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "source": "source",
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlZusDraPdfDeclarationsResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            source: "source",
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ]
        )
        let response = try await client.declarations.plZusDraPdf(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func plZusDraPdf2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "source": "source",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = PlZusDraPdfDeclarationsResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            source: "source",
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ]
        )
        let response = try await client.declarations.plZusDraPdf(
            request: .init(
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func roEtransportBuild1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "waybillId": "waybillId",
                  "fileId": "fileId",
                  "fileName": "fileName",
                  "xml": "xml",
                  "operationType": "operationType",
                  "vehiclePlate": "vehiclePlate",
                  "blockers": [
                    "blockers"
                  ],
                  "goods": 1000000,
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RoEtransportBuildDeclarationsResponse(
            waybillId: "waybillId",
            fileId: "fileId",
            fileName: "fileName",
            xml: "xml",
            operationType: "operationType",
            vehiclePlate: "vehiclePlate",
            blockers: [
                "blockers"
            ],
            goods: 1000000,
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.roEtransportBuild(
            request: .init(waybillId: "waybillId"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func roEtransportBuild2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "waybillId": "x",
                  "fileId": "x",
                  "fileName": "fileName",
                  "xml": "xml",
                  "operationType": "operationType",
                  "vehiclePlate": "vehiclePlate",
                  "blockers": [
                    "blockers",
                    "blockers"
                  ],
                  "goods": 1000000,
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RoEtransportBuildDeclarationsResponse(
            waybillId: "x",
            fileId: "x",
            fileName: "fileName",
            xml: "xml",
            operationType: "operationType",
            vehiclePlate: "vehiclePlate",
            blockers: [
                "blockers",
                "blockers"
            ],
            goods: 1000000,
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.roEtransportBuild(
            request: .init(waybillId: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func roEtransportSubmit1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "waybillId": "waybillId",
                  "reference": "reference",
                  "state": "submitted",
                  "uit": "uit",
                  "detail": "detail",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RoEtransportSubmitDeclarationsResponse(
            waybillId: "waybillId",
            reference: "reference",
            state: .submitted,
            uit: Nullable<String>.value("uit"),
            detail: Nullable<String>.value("detail"),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.roEtransportSubmit(
            request: .init(waybillId: "waybillId"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func roEtransportSubmit2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "waybillId": "x",
                  "reference": "reference",
                  "state": "submitted",
                  "uit": "uit",
                  "detail": "detail",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RoEtransportSubmitDeclarationsResponse(
            waybillId: "x",
            reference: "reference",
            state: .submitted,
            uit: Nullable<String>.value("uit"),
            detail: Nullable<String>.value("detail"),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.roEtransportSubmit(
            request: .init(waybillId: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func roEtransportStatus1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "reference": "reference",
                  "state": "submitted",
                  "uit": "uit",
                  "detail": "detail"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RoEtransportStatusDeclarationsResponse(
            reference: "reference",
            state: .submitted,
            uit: Nullable<String>.value("uit"),
            detail: Nullable<String>.value("detail")
        )
        let response = try await client.declarations.roEtransportStatus(
            request: .init(reference: "reference"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func roEtransportStatus2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "reference": "reference",
                  "state": "submitted",
                  "uit": "uit",
                  "detail": "detail"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RoEtransportStatusDeclarationsResponse(
            reference: "reference",
            state: .submitted,
            uit: Nullable<String>.value("uit"),
            detail: Nullable<String>.value("detail")
        )
        let response = try await client.declarations.roEtransportStatus(
            request: .init(reference: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func liLohndeklarationGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "fileName": "fileName",
                  "content": "content",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "versichertennummer": "versichertennummer",
                      "vorname": "vorname",
                      "name": "name",
                      "geschlecht": "geschlecht",
                      "heimatstaat": "heimatstaat",
                      "eintrittsdatum": "eintrittsdatum",
                      "austrittsdatum": "austrittsdatum",
                      "beschaeftigtVon": "beschaeftigtVon",
                      "beschaeftigtBis": "beschaeftigtBis",
                      "beschaeftigungsgrad": "beschaeftigungsgrad",
                      "ahvLohn": "ahvLohn",
                      "alv": "alv",
                      "warnings": [
                        "warnings"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LiLohndeklarationGenerateDeclarationsResponse(
            year: 1000000,
            fileName: "fileName",
            content: "content",
            rows: [
                LiLohndeklarationGenerateDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    versichertennummer: "versichertennummer",
                    vorname: "vorname",
                    name: "name",
                    geschlecht: "geschlecht",
                    heimatstaat: "heimatstaat",
                    eintrittsdatum: "eintrittsdatum",
                    austrittsdatum: "austrittsdatum",
                    beschaeftigtVon: "beschaeftigtVon",
                    beschaeftigtBis: "beschaeftigtBis",
                    beschaeftigungsgrad: "beschaeftigungsgrad",
                    ahvLohn: "ahvLohn",
                    alv: "alv",
                    warnings: [
                        "warnings"
                    ]
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.liLohndeklarationGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func liLohndeklarationGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "fileName": "fileName",
                  "content": "content",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "versichertennummer": "versichertennummer",
                      "vorname": "vorname",
                      "name": "name",
                      "geschlecht": "geschlecht",
                      "heimatstaat": "heimatstaat",
                      "eintrittsdatum": "eintrittsdatum",
                      "austrittsdatum": "austrittsdatum",
                      "beschaeftigtVon": "beschaeftigtVon",
                      "beschaeftigtBis": "beschaeftigtBis",
                      "beschaeftigungsgrad": "beschaeftigungsgrad",
                      "ahvLohn": "ahvLohn",
                      "alv": "alv",
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    },
                    {
                      "employeeId": "employeeId",
                      "versichertennummer": "versichertennummer",
                      "vorname": "vorname",
                      "name": "name",
                      "geschlecht": "geschlecht",
                      "heimatstaat": "heimatstaat",
                      "eintrittsdatum": "eintrittsdatum",
                      "austrittsdatum": "austrittsdatum",
                      "beschaeftigtVon": "beschaeftigtVon",
                      "beschaeftigtBis": "beschaeftigtBis",
                      "beschaeftigungsgrad": "beschaeftigungsgrad",
                      "ahvLohn": "ahvLohn",
                      "alv": "alv",
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LiLohndeklarationGenerateDeclarationsResponse(
            year: 1000000,
            fileName: "fileName",
            content: "content",
            rows: [
                LiLohndeklarationGenerateDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    versichertennummer: "versichertennummer",
                    vorname: "vorname",
                    name: "name",
                    geschlecht: "geschlecht",
                    heimatstaat: "heimatstaat",
                    eintrittsdatum: "eintrittsdatum",
                    austrittsdatum: "austrittsdatum",
                    beschaeftigtVon: "beschaeftigtVon",
                    beschaeftigtBis: "beschaeftigtBis",
                    beschaeftigungsgrad: "beschaeftigungsgrad",
                    ahvLohn: "ahvLohn",
                    alv: "alv",
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                ),
                LiLohndeklarationGenerateDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    versichertennummer: "versichertennummer",
                    vorname: "vorname",
                    name: "name",
                    geschlecht: "geschlecht",
                    heimatstaat: "heimatstaat",
                    eintrittsdatum: "eintrittsdatum",
                    austrittsdatum: "austrittsdatum",
                    beschaeftigtVon: "beschaeftigtVon",
                    beschaeftigtBis: "beschaeftigtBis",
                    beschaeftigungsgrad: "beschaeftigungsgrad",
                    ahvLohn: "ahvLohn",
                    alv: "alv",
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.liLohndeklarationGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func liLohnlistenGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "fileName": "fileName",
                  "content": "content",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "peid": "peid",
                      "name": "name",
                      "vorname": "vorname",
                      "geburtsdatum": "geburtsdatum",
                      "strasse": "strasse",
                      "hausnummer": "hausnummer",
                      "plz": "plz",
                      "ort": "ort",
                      "wohnland": "wohnland",
                      "brutto": "brutto",
                      "lohnsteuer": "lohnsteuer",
                      "abrechnungVon": "abrechnungVon",
                      "abrechnungBis": "abrechnungBis",
                      "warnings": [
                        "warnings"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LiLohnlistenGenerateDeclarationsResponse(
            year: 1000000,
            fileName: "fileName",
            content: "content",
            rows: [
                LiLohnlistenGenerateDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    peid: "peid",
                    name: "name",
                    vorname: "vorname",
                    geburtsdatum: "geburtsdatum",
                    strasse: "strasse",
                    hausnummer: "hausnummer",
                    plz: "plz",
                    ort: "ort",
                    wohnland: "wohnland",
                    brutto: "brutto",
                    lohnsteuer: "lohnsteuer",
                    abrechnungVon: "abrechnungVon",
                    abrechnungBis: "abrechnungBis",
                    warnings: [
                        "warnings"
                    ]
                )
            ],
            warnings: [
                "warnings"
            ],
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.liLohnlistenGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func liLohnlistenGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "fileName": "fileName",
                  "content": "content",
                  "rows": [
                    {
                      "employeeId": "employeeId",
                      "peid": "peid",
                      "name": "name",
                      "vorname": "vorname",
                      "geburtsdatum": "geburtsdatum",
                      "strasse": "strasse",
                      "hausnummer": "hausnummer",
                      "plz": "plz",
                      "ort": "ort",
                      "wohnland": "wohnland",
                      "brutto": "brutto",
                      "lohnsteuer": "lohnsteuer",
                      "abrechnungVon": "abrechnungVon",
                      "abrechnungBis": "abrechnungBis",
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    },
                    {
                      "employeeId": "employeeId",
                      "peid": "peid",
                      "name": "name",
                      "vorname": "vorname",
                      "geburtsdatum": "geburtsdatum",
                      "strasse": "strasse",
                      "hausnummer": "hausnummer",
                      "plz": "plz",
                      "ort": "ort",
                      "wohnland": "wohnland",
                      "brutto": "brutto",
                      "lohnsteuer": "lohnsteuer",
                      "abrechnungVon": "abrechnungVon",
                      "abrechnungBis": "abrechnungBis",
                      "warnings": [
                        "warnings",
                        "warnings"
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = LiLohnlistenGenerateDeclarationsResponse(
            year: 1000000,
            fileName: "fileName",
            content: "content",
            rows: [
                LiLohnlistenGenerateDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    peid: "peid",
                    name: "name",
                    vorname: "vorname",
                    geburtsdatum: "geburtsdatum",
                    strasse: "strasse",
                    hausnummer: "hausnummer",
                    plz: "plz",
                    ort: "ort",
                    wohnland: "wohnland",
                    brutto: "brutto",
                    lohnsteuer: "lohnsteuer",
                    abrechnungVon: "abrechnungVon",
                    abrechnungBis: "abrechnungBis",
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                ),
                LiLohnlistenGenerateDeclarationsResponseRowsItem(
                    employeeId: "employeeId",
                    peid: "peid",
                    name: "name",
                    vorname: "vorname",
                    geburtsdatum: "geburtsdatum",
                    strasse: "strasse",
                    hausnummer: "hausnummer",
                    plz: "plz",
                    ort: "ort",
                    wohnland: "wohnland",
                    brutto: "brutto",
                    lohnsteuer: "lohnsteuer",
                    abrechnungVon: "abrechnungVon",
                    abrechnungBis: "abrechnungBis",
                    warnings: [
                        "warnings",
                        "warnings"
                    ]
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.liLohnlistenGenerate(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbHmrcAuthorizeUrlGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "url": "url"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbHmrcAuthorizeUrlGetDeclarationsResponse(
            url: "url"
        )
        let response = try await client.declarations.gbHmrcAuthorizeUrlGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbHmrcAuthorizeUrlGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "url": "url"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbHmrcAuthorizeUrlGetDeclarationsResponse(
            url: "url"
        )
        let response = try await client.declarations.gbHmrcAuthorizeUrlGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbHmrcConnect1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accessTokenExpiresAt": "2026-07-01T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbHmrcConnectDeclarationsResponse(
            accessTokenExpiresAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.declarations.gbHmrcConnect(
            request: .init(
                code: "code",
                state: "state"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbHmrcConnect2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "accessTokenExpiresAt": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbHmrcConnectDeclarationsResponse(
            accessTokenExpiresAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.declarations.gbHmrcConnect(
            request: .init(
                code: "x",
                state: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbCorporationTaxCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "days": 1.1,
                  "taxableTotalProfits": "taxableTotalProfits",
                  "augmentedProfits": "augmentedProfits",
                  "parts": [
                    {
                      "financialYear": 1.1,
                      "from": "from",
                      "to": "to",
                      "days": 1.1,
                      "profits": "profits",
                      "augmentedProfits": "augmentedProfits",
                      "lowerLimit": "lowerLimit",
                      "upperLimit": "upperLimit",
                      "rate": "main",
                      "taxAtMainRate": "taxAtMainRate",
                      "marginalRelief": "marginalRelief",
                      "tax": "tax"
                    }
                  ],
                  "marginalRelief": "marginalRelief",
                  "tax": "tax",
                  "notes": [
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbCorporationTaxComputeDeclarationsResponse(
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            days: 1.1,
            taxableTotalProfits: "taxableTotalProfits",
            augmentedProfits: "augmentedProfits",
            parts: [
                GbCorporationTaxComputeDeclarationsResponsePartsItem(
                    financialYear: 1.1,
                    from: "from",
                    to: "to",
                    days: 1.1,
                    profits: "profits",
                    augmentedProfits: "augmentedProfits",
                    lowerLimit: Nullable<String>.value("lowerLimit"),
                    upperLimit: Nullable<String>.value("upperLimit"),
                    rate: .main,
                    taxAtMainRate: "taxAtMainRate",
                    marginalRelief: "marginalRelief",
                    tax: "tax"
                )
            ],
            marginalRelief: "marginalRelief",
            tax: "tax",
            notes: [
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.gbCorporationTaxCompute(
            request: .init(
                periodStart: CalendarDate("2026-07-01")!,
                periodEnd: CalendarDate("2026-07-01")!,
                taxableTotalProfits: "taxableTotalProfits"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbCorporationTaxCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodStart": "periodStart",
                  "periodEnd": "periodEnd",
                  "days": 1.1,
                  "taxableTotalProfits": "taxableTotalProfits",
                  "augmentedProfits": "augmentedProfits",
                  "parts": [
                    {
                      "financialYear": 1.1,
                      "from": "from",
                      "to": "to",
                      "days": 1.1,
                      "profits": "profits",
                      "augmentedProfits": "augmentedProfits",
                      "lowerLimit": "lowerLimit",
                      "upperLimit": "upperLimit",
                      "rate": "main",
                      "taxAtMainRate": "taxAtMainRate",
                      "marginalRelief": "marginalRelief",
                      "tax": "tax"
                    },
                    {
                      "financialYear": 1.1,
                      "from": "from",
                      "to": "to",
                      "days": 1.1,
                      "profits": "profits",
                      "augmentedProfits": "augmentedProfits",
                      "lowerLimit": "lowerLimit",
                      "upperLimit": "upperLimit",
                      "rate": "main",
                      "taxAtMainRate": "taxAtMainRate",
                      "marginalRelief": "marginalRelief",
                      "tax": "tax"
                    }
                  ],
                  "marginalRelief": "marginalRelief",
                  "tax": "tax",
                  "notes": [
                    "notes",
                    "notes"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbCorporationTaxComputeDeclarationsResponse(
            periodStart: "periodStart",
            periodEnd: "periodEnd",
            days: 1.1,
            taxableTotalProfits: "taxableTotalProfits",
            augmentedProfits: "augmentedProfits",
            parts: [
                GbCorporationTaxComputeDeclarationsResponsePartsItem(
                    financialYear: 1.1,
                    from: "from",
                    to: "to",
                    days: 1.1,
                    profits: "profits",
                    augmentedProfits: "augmentedProfits",
                    lowerLimit: Nullable<String>.value("lowerLimit"),
                    upperLimit: Nullable<String>.value("upperLimit"),
                    rate: .main,
                    taxAtMainRate: "taxAtMainRate",
                    marginalRelief: "marginalRelief",
                    tax: "tax"
                ),
                GbCorporationTaxComputeDeclarationsResponsePartsItem(
                    financialYear: 1.1,
                    from: "from",
                    to: "to",
                    days: 1.1,
                    profits: "profits",
                    augmentedProfits: "augmentedProfits",
                    lowerLimit: Nullable<String>.value("lowerLimit"),
                    upperLimit: Nullable<String>.value("upperLimit"),
                    rate: .main,
                    taxAtMainRate: "taxAtMainRate",
                    marginalRelief: "marginalRelief",
                    tax: "tax"
                )
            ],
            marginalRelief: "marginalRelief",
            tax: "tax",
            notes: [
                "notes",
                "notes"
            ],
            source: "source"
        )
        let response = try await client.declarations.gbCorporationTaxCompute(
            request: .init(
                periodStart: CalendarDate("2023-01-15")!,
                periodEnd: CalendarDate("2023-01-15")!,
                taxableTotalProfits: "taxableTotalProfits"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbReturnFactsGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "facts": {
                    "companyType": 1000000,
                    "associatedCompanies": 1000000,
                    "partnerInFirm": true,
                    "smallCompaniesRegime": true,
                    "auditExemptionSection477": true,
                    "depreciation": "121.00",
                    "amortisation": "121.00",
                    "lossOrProfitOnSale": "-121.00",
                    "entertaining": "121.00",
                    "otherAdditions": "121.00",
                    "nonTradingLoanCredits": "121.00",
                    "nonTradingLoanDebits": "121.00",
                    "nonTaxableIncome": "121.00",
                    "exemptDistributions": "121.00",
                    "capitalAllowances": {
                      "fullExpensing": "121.00",
                      "annualInvestmentAllowance": "121.00",
                      "specialRatePool": "121.00",
                      "mainPool": "121.00",
                      "structuresAndBuildings": "121.00",
                      "other": "121.00"
                    },
                    "balancingCharges": {
                      "fullExpensing": "121.00",
                      "specialRatePool": "121.00",
                      "mainPool": "121.00",
                      "other": "121.00"
                    },
                    "tradingLossesBroughtForward": "121.00",
                    "grossChargeableGains": "121.00",
                    "allowableLosses": "121.00",
                    "qualifyingDonations": "121.00",
                    "taxAlreadyPaid": "121.00",
                    "declarantName": "declarantName",
                    "declarantStatus": "declarantStatus",
                    "seniorStatutoryAuditor": "seniorStatutoryAuditor"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbReturnFactsGetDeclarationsResponse(
            year: 1000000,
            facts: GbReturnFactsGetDeclarationsResponseFacts(
                companyType: Optional(1000000),
                associatedCompanies: Optional(1000000),
                partnerInFirm: Optional(true),
                smallCompaniesRegime: Optional(true),
                auditExemptionSection477: Optional(true),
                depreciation: Optional("121.00"),
                amortisation: Optional("121.00"),
                lossOrProfitOnSale: Optional("-121.00"),
                entertaining: Optional("121.00"),
                otherAdditions: Optional("121.00"),
                nonTradingLoanCredits: Optional("121.00"),
                nonTradingLoanDebits: Optional("121.00"),
                nonTaxableIncome: Optional("121.00"),
                exemptDistributions: Optional("121.00"),
                capitalAllowances: Optional(GbReturnFactsGetDeclarationsResponseFactsCapitalAllowances(
                    fullExpensing: Optional("121.00"),
                    annualInvestmentAllowance: Optional("121.00"),
                    specialRatePool: Optional("121.00"),
                    mainPool: Optional("121.00"),
                    structuresAndBuildings: Optional("121.00"),
                    other: Optional("121.00")
                )),
                balancingCharges: Optional(GbReturnFactsGetDeclarationsResponseFactsBalancingCharges(
                    fullExpensing: Optional("121.00"),
                    specialRatePool: Optional("121.00"),
                    mainPool: Optional("121.00"),
                    other: Optional("121.00")
                )),
                tradingLossesBroughtForward: Optional("121.00"),
                grossChargeableGains: Optional("121.00"),
                allowableLosses: Optional("121.00"),
                qualifyingDonations: Optional("121.00"),
                taxAlreadyPaid: Optional("121.00"),
                declarantName: Optional("declarantName"),
                declarantStatus: Optional("declarantStatus"),
                seniorStatutoryAuditor: Optional("seniorStatutoryAuditor")
            )
        )
        let response = try await client.declarations.gbReturnFactsGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbReturnFactsGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "facts": {
                    "companyType": 1000000,
                    "associatedCompanies": 1000000,
                    "partnerInFirm": true,
                    "smallCompaniesRegime": true,
                    "auditExemptionSection477": true,
                    "depreciation": "depreciation",
                    "amortisation": "amortisation",
                    "lossOrProfitOnSale": "lossOrProfitOnSale",
                    "entertaining": "entertaining",
                    "otherAdditions": "otherAdditions",
                    "nonTradingLoanCredits": "nonTradingLoanCredits",
                    "nonTradingLoanDebits": "nonTradingLoanDebits",
                    "nonTaxableIncome": "nonTaxableIncome",
                    "exemptDistributions": "exemptDistributions",
                    "capitalAllowances": {
                      "fullExpensing": "fullExpensing",
                      "annualInvestmentAllowance": "annualInvestmentAllowance",
                      "specialRatePool": "specialRatePool",
                      "mainPool": "mainPool",
                      "structuresAndBuildings": "structuresAndBuildings",
                      "other": "other"
                    },
                    "balancingCharges": {
                      "fullExpensing": "fullExpensing",
                      "specialRatePool": "specialRatePool",
                      "mainPool": "mainPool",
                      "other": "other"
                    },
                    "tradingLossesBroughtForward": "tradingLossesBroughtForward",
                    "grossChargeableGains": "grossChargeableGains",
                    "allowableLosses": "allowableLosses",
                    "qualifyingDonations": "qualifyingDonations",
                    "taxAlreadyPaid": "taxAlreadyPaid",
                    "declarantName": "xy",
                    "declarantStatus": "xy",
                    "seniorStatutoryAuditor": "xy"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbReturnFactsGetDeclarationsResponse(
            year: 1000000,
            facts: GbReturnFactsGetDeclarationsResponseFacts(
                companyType: Optional(1000000),
                associatedCompanies: Optional(1000000),
                partnerInFirm: Optional(true),
                smallCompaniesRegime: Optional(true),
                auditExemptionSection477: Optional(true),
                depreciation: Optional("depreciation"),
                amortisation: Optional("amortisation"),
                lossOrProfitOnSale: Optional("lossOrProfitOnSale"),
                entertaining: Optional("entertaining"),
                otherAdditions: Optional("otherAdditions"),
                nonTradingLoanCredits: Optional("nonTradingLoanCredits"),
                nonTradingLoanDebits: Optional("nonTradingLoanDebits"),
                nonTaxableIncome: Optional("nonTaxableIncome"),
                exemptDistributions: Optional("exemptDistributions"),
                capitalAllowances: Optional(GbReturnFactsGetDeclarationsResponseFactsCapitalAllowances(
                    fullExpensing: Optional("fullExpensing"),
                    annualInvestmentAllowance: Optional("annualInvestmentAllowance"),
                    specialRatePool: Optional("specialRatePool"),
                    mainPool: Optional("mainPool"),
                    structuresAndBuildings: Optional("structuresAndBuildings"),
                    other: Optional("other")
                )),
                balancingCharges: Optional(GbReturnFactsGetDeclarationsResponseFactsBalancingCharges(
                    fullExpensing: Optional("fullExpensing"),
                    specialRatePool: Optional("specialRatePool"),
                    mainPool: Optional("mainPool"),
                    other: Optional("other")
                )),
                tradingLossesBroughtForward: Optional("tradingLossesBroughtForward"),
                grossChargeableGains: Optional("grossChargeableGains"),
                allowableLosses: Optional("allowableLosses"),
                qualifyingDonations: Optional("qualifyingDonations"),
                taxAlreadyPaid: Optional("taxAlreadyPaid"),
                declarantName: Optional("xy"),
                declarantStatus: Optional("xy"),
                seniorStatutoryAuditor: Optional("xy")
            )
        )
        let response = try await client.declarations.gbReturnFactsGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbReturnFactsSet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "facts": {
                    "companyType": 1000000,
                    "associatedCompanies": 1000000,
                    "partnerInFirm": true,
                    "smallCompaniesRegime": true,
                    "auditExemptionSection477": true,
                    "depreciation": "121.00",
                    "amortisation": "121.00",
                    "lossOrProfitOnSale": "-121.00",
                    "entertaining": "121.00",
                    "otherAdditions": "121.00",
                    "nonTradingLoanCredits": "121.00",
                    "nonTradingLoanDebits": "121.00",
                    "nonTaxableIncome": "121.00",
                    "exemptDistributions": "121.00",
                    "capitalAllowances": {
                      "fullExpensing": "121.00",
                      "annualInvestmentAllowance": "121.00",
                      "specialRatePool": "121.00",
                      "mainPool": "121.00",
                      "structuresAndBuildings": "121.00",
                      "other": "121.00"
                    },
                    "balancingCharges": {
                      "fullExpensing": "121.00",
                      "specialRatePool": "121.00",
                      "mainPool": "121.00",
                      "other": "121.00"
                    },
                    "tradingLossesBroughtForward": "121.00",
                    "grossChargeableGains": "121.00",
                    "allowableLosses": "121.00",
                    "qualifyingDonations": "121.00",
                    "taxAlreadyPaid": "121.00",
                    "declarantName": "declarantName",
                    "declarantStatus": "declarantStatus",
                    "seniorStatutoryAuditor": "seniorStatutoryAuditor"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbReturnFactsSetDeclarationsResponse(
            year: 1000000,
            facts: GbReturnFactsSetDeclarationsResponseFacts(
                companyType: Optional(1000000),
                associatedCompanies: Optional(1000000),
                partnerInFirm: Optional(true),
                smallCompaniesRegime: Optional(true),
                auditExemptionSection477: Optional(true),
                depreciation: Optional("121.00"),
                amortisation: Optional("121.00"),
                lossOrProfitOnSale: Optional("-121.00"),
                entertaining: Optional("121.00"),
                otherAdditions: Optional("121.00"),
                nonTradingLoanCredits: Optional("121.00"),
                nonTradingLoanDebits: Optional("121.00"),
                nonTaxableIncome: Optional("121.00"),
                exemptDistributions: Optional("121.00"),
                capitalAllowances: Optional(GbReturnFactsSetDeclarationsResponseFactsCapitalAllowances(
                    fullExpensing: Optional("121.00"),
                    annualInvestmentAllowance: Optional("121.00"),
                    specialRatePool: Optional("121.00"),
                    mainPool: Optional("121.00"),
                    structuresAndBuildings: Optional("121.00"),
                    other: Optional("121.00")
                )),
                balancingCharges: Optional(GbReturnFactsSetDeclarationsResponseFactsBalancingCharges(
                    fullExpensing: Optional("121.00"),
                    specialRatePool: Optional("121.00"),
                    mainPool: Optional("121.00"),
                    other: Optional("121.00")
                )),
                tradingLossesBroughtForward: Optional("121.00"),
                grossChargeableGains: Optional("121.00"),
                allowableLosses: Optional("121.00"),
                qualifyingDonations: Optional("121.00"),
                taxAlreadyPaid: Optional("121.00"),
                declarantName: Optional("declarantName"),
                declarantStatus: Optional("declarantStatus"),
                seniorStatutoryAuditor: Optional("seniorStatutoryAuditor")
            )
        )
        let response = try await client.declarations.gbReturnFactsSet(
            request: .init(
                year: 1000000,
                facts: GbReturnFactsSetDeclarationsRequestFacts(

                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbReturnFactsSet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1000000,
                  "facts": {
                    "companyType": 1000000,
                    "associatedCompanies": 1000000,
                    "partnerInFirm": true,
                    "smallCompaniesRegime": true,
                    "auditExemptionSection477": true,
                    "depreciation": "depreciation",
                    "amortisation": "amortisation",
                    "lossOrProfitOnSale": "lossOrProfitOnSale",
                    "entertaining": "entertaining",
                    "otherAdditions": "otherAdditions",
                    "nonTradingLoanCredits": "nonTradingLoanCredits",
                    "nonTradingLoanDebits": "nonTradingLoanDebits",
                    "nonTaxableIncome": "nonTaxableIncome",
                    "exemptDistributions": "exemptDistributions",
                    "capitalAllowances": {
                      "fullExpensing": "fullExpensing",
                      "annualInvestmentAllowance": "annualInvestmentAllowance",
                      "specialRatePool": "specialRatePool",
                      "mainPool": "mainPool",
                      "structuresAndBuildings": "structuresAndBuildings",
                      "other": "other"
                    },
                    "balancingCharges": {
                      "fullExpensing": "fullExpensing",
                      "specialRatePool": "specialRatePool",
                      "mainPool": "mainPool",
                      "other": "other"
                    },
                    "tradingLossesBroughtForward": "tradingLossesBroughtForward",
                    "grossChargeableGains": "grossChargeableGains",
                    "allowableLosses": "allowableLosses",
                    "qualifyingDonations": "qualifyingDonations",
                    "taxAlreadyPaid": "taxAlreadyPaid",
                    "declarantName": "xy",
                    "declarantStatus": "xy",
                    "seniorStatutoryAuditor": "xy"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbReturnFactsSetDeclarationsResponse(
            year: 1000000,
            facts: GbReturnFactsSetDeclarationsResponseFacts(
                companyType: Optional(1000000),
                associatedCompanies: Optional(1000000),
                partnerInFirm: Optional(true),
                smallCompaniesRegime: Optional(true),
                auditExemptionSection477: Optional(true),
                depreciation: Optional("depreciation"),
                amortisation: Optional("amortisation"),
                lossOrProfitOnSale: Optional("lossOrProfitOnSale"),
                entertaining: Optional("entertaining"),
                otherAdditions: Optional("otherAdditions"),
                nonTradingLoanCredits: Optional("nonTradingLoanCredits"),
                nonTradingLoanDebits: Optional("nonTradingLoanDebits"),
                nonTaxableIncome: Optional("nonTaxableIncome"),
                exemptDistributions: Optional("exemptDistributions"),
                capitalAllowances: Optional(GbReturnFactsSetDeclarationsResponseFactsCapitalAllowances(
                    fullExpensing: Optional("fullExpensing"),
                    annualInvestmentAllowance: Optional("annualInvestmentAllowance"),
                    specialRatePool: Optional("specialRatePool"),
                    mainPool: Optional("mainPool"),
                    structuresAndBuildings: Optional("structuresAndBuildings"),
                    other: Optional("other")
                )),
                balancingCharges: Optional(GbReturnFactsSetDeclarationsResponseFactsBalancingCharges(
                    fullExpensing: Optional("fullExpensing"),
                    specialRatePool: Optional("specialRatePool"),
                    mainPool: Optional("mainPool"),
                    other: Optional("other")
                )),
                tradingLossesBroughtForward: Optional("tradingLossesBroughtForward"),
                grossChargeableGains: Optional("grossChargeableGains"),
                allowableLosses: Optional("allowableLosses"),
                qualifyingDonations: Optional("qualifyingDonations"),
                taxAlreadyPaid: Optional("taxAlreadyPaid"),
                declarantName: Optional("xy"),
                declarantStatus: Optional("xy"),
                seniorStatutoryAuditor: Optional("xy")
            )
        )
        let response = try await client.declarations.gbReturnFactsSet(
            request: .init(
                year: 1000000,
                facts: GbReturnFactsSetDeclarationsRequestFacts(

                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbP11DItemsCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "employeeId": "employeeId",
                  "taxYear": 1.1,
                  "section": "section",
                  "class1A": true,
                  "cashEquivalent": "cashEquivalent",
                  "item": {
                    "asset": "cars",
                    "otherDescription": "otherDescription",
                    "cost": "121.00",
                    "madeGood": "121.00",
                    "type": "asset-transferred"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbP11DItemsCreateDeclarationsResponse(
            id: "id",
            employeeId: "employeeId",
            taxYear: 1.1,
            section: "section",
            class1A: true,
            cashEquivalent: "cashEquivalent",
            item: GbP11DItemsCreateDeclarationsResponseItem.assetTransferred(
                .init(
                    asset: .cars,
                    otherDescription: Optional("otherDescription"),
                    cost: "121.00",
                    madeGood: "121.00",
                    additionalProperties: [
                        "type": JSONValue.string("asset-transferred")
                    ]
                )
            )
        )
        let response = try await client.declarations.gbP11DItemsCreate(
            request: .init(
                employeeId: "employeeId",
                taxYear: 1000000,
                item: GbP11DItemsCreateDeclarationsRequestItem.assetTransferred(
                    GbP11DItemsCreateDeclarationsRequestItemAssetTransferred(
                        asset: .cars,
                        cost: "121.00",
                        madeGood: "121.00"
                    )
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbP11DItemsCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "employeeId": "employeeId",
                  "taxYear": 1.1,
                  "section": "section",
                  "class1A": true,
                  "cashEquivalent": "cashEquivalent",
                  "item": {
                    "type": "asset-transferred",
                    "asset": "cars",
                    "otherDescription": "x",
                    "cost": "cost",
                    "madeGood": "madeGood"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbP11DItemsCreateDeclarationsResponse(
            id: "id",
            employeeId: "employeeId",
            taxYear: 1.1,
            section: "section",
            class1A: true,
            cashEquivalent: "cashEquivalent",
            item: GbP11DItemsCreateDeclarationsResponseItem.assetTransferred(
                .init(
                    asset: .cars,
                    otherDescription: Optional("x"),
                    cost: "cost",
                    madeGood: "madeGood",
                    additionalProperties: [
                        "type": JSONValue.string("asset-transferred")
                    ]
                )
            )
        )
        let response = try await client.declarations.gbP11DItemsCreate(
            request: .init(
                employeeId: "employeeId",
                taxYear: 1000000,
                item: GbP11DItemsCreateDeclarationsRequestItem.assetTransferred(
                    GbP11DItemsCreateDeclarationsRequestItemAssetTransferred(
                        asset: .cars,
                        cost: "cost",
                        madeGood: "madeGood"
                    )
                )
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbP11DItemsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "id": "id",
                      "employeeId": "employeeId",
                      "taxYear": 1.1,
                      "section": "section",
                      "class1A": true,
                      "cashEquivalent": "cashEquivalent",
                      "item": {
                        "asset": "cars",
                        "cost": "121.00",
                        "madeGood": "121.00",
                        "type": "asset-transferred"
                      }
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbP11DItemsListDeclarationsResponse(
            items: [
                GbP11DItemsListDeclarationsResponseItemsItem(
                    id: "id",
                    employeeId: "employeeId",
                    taxYear: 1.1,
                    section: "section",
                    class1A: true,
                    cashEquivalent: "cashEquivalent",
                    item: GbP11DItemsListDeclarationsResponseItemsItemItem.assetTransferred(
                        .init(
                            asset: .cars,
                            cost: "121.00",
                            madeGood: "121.00",
                            additionalProperties: [
                                "type": JSONValue.string("asset-transferred")
                            ]
                        )
                    )
                )
            ]
        )
        let response = try await client.declarations.gbP11DItemsList(
            request: .init(taxYear: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbP11DItemsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "items": [
                    {
                      "id": "id",
                      "employeeId": "employeeId",
                      "taxYear": 1.1,
                      "section": "section",
                      "class1A": true,
                      "cashEquivalent": "cashEquivalent",
                      "item": {
                        "type": "asset-transferred",
                        "asset": "cars",
                        "otherDescription": "x",
                        "cost": "cost",
                        "madeGood": "madeGood"
                      }
                    },
                    {
                      "id": "id",
                      "employeeId": "employeeId",
                      "taxYear": 1.1,
                      "section": "section",
                      "class1A": true,
                      "cashEquivalent": "cashEquivalent",
                      "item": {
                        "type": "asset-transferred",
                        "asset": "cars",
                        "otherDescription": "x",
                        "cost": "cost",
                        "madeGood": "madeGood"
                      }
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbP11DItemsListDeclarationsResponse(
            items: [
                GbP11DItemsListDeclarationsResponseItemsItem(
                    id: "id",
                    employeeId: "employeeId",
                    taxYear: 1.1,
                    section: "section",
                    class1A: true,
                    cashEquivalent: "cashEquivalent",
                    item: GbP11DItemsListDeclarationsResponseItemsItemItem.assetTransferred(
                        .init(
                            asset: .cars,
                            otherDescription: Optional("x"),
                            cost: "cost",
                            madeGood: "madeGood",
                            additionalProperties: [
                                "type": JSONValue.string("asset-transferred")
                            ]
                        )
                    )
                ),
                GbP11DItemsListDeclarationsResponseItemsItem(
                    id: "id",
                    employeeId: "employeeId",
                    taxYear: 1.1,
                    section: "section",
                    class1A: true,
                    cashEquivalent: "cashEquivalent",
                    item: GbP11DItemsListDeclarationsResponseItemsItemItem.assetTransferred(
                        .init(
                            asset: .cars,
                            otherDescription: Optional("x"),
                            cost: "cost",
                            madeGood: "madeGood",
                            additionalProperties: [
                                "type": JSONValue.string("asset-transferred")
                            ]
                        )
                    )
                )
            ]
        )
        let response = try await client.declarations.gbP11DItemsList(
            request: .init(taxYear: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbP11DItemsDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ok": true
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbP11DItemsDeleteDeclarationsResponse(
            ok: true
        )
        let response = try await client.declarations.gbP11DItemsDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbP11DItemsDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "ok": true
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbP11DItemsDeleteDeclarationsResponse(
            ok: true
        )
        let response = try await client.declarations.gbP11DItemsDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbP45Get1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "taxYear": 1.1,
                  "completedOn": "completedOn",
                  "employer": {
                    "officeNumber": "officeNumber",
                    "reference": "reference",
                    "name": "name",
                    "address": [
                      "address"
                    ],
                    "postcode": "postcode"
                  },
                  "employee": {
                    "nino": "nino",
                    "surname": "surname",
                    "firstNames": "firstNames",
                    "leavingDate": "2026-07-01",
                    "payrollNumber": "payrollNumber",
                    "gender": "M",
                    "dateOfBirth": "dateOfBirth",
                    "address": [
                      "address"
                    ],
                    "postcode": "postcode"
                  },
                  "studentLoanDeductionsToContinue": true,
                  "taxCode": "taxCode",
                  "week1Month1": true,
                  "lastEntries": {
                    "weekNumber": 1.1,
                    "monthNumber": 1.1,
                    "totalPayToDate": "2026-07-01",
                    "totalTaxToDate": "2026-07-01"
                  },
                  "thisEmployment": {
                    "totalPay": "totalPay",
                    "totalTax": "totalTax"
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbP45GetDeclarationsResponse(
            taxYear: 1.1,
            completedOn: "completedOn",
            employer: GbP45GetDeclarationsResponseEmployer(
                officeNumber: "officeNumber",
                reference: "reference",
                name: "name",
                address: [
                    "address"
                ],
                postcode: Nullable<String>.value("postcode")
            ),
            employee: GbP45GetDeclarationsResponseEmployee(
                nino: Nullable<String>.value("nino"),
                surname: "surname",
                firstNames: "firstNames",
                leavingDate: CalendarDate("2026-07-01")!,
                payrollNumber: Nullable<String>.value("payrollNumber"),
                gender: Nullable<GbP45GetDeclarationsResponseEmployeeGender>.value(.m),
                dateOfBirth: Nullable<String>.value("dateOfBirth"),
                address: [
                    "address"
                ],
                postcode: Nullable<String>.value("postcode")
            ),
            studentLoanDeductionsToContinue: true,
            taxCode: "taxCode",
            week1Month1: true,
            lastEntries: Nullable<GbP45GetDeclarationsResponseLastEntries>.value(GbP45GetDeclarationsResponseLastEntries(
                weekNumber: Nullable<Double>.value(1.1),
                monthNumber: Nullable<Double>.value(1.1),
                totalPayToDate: CalendarDate("2026-07-01")!,
                totalTaxToDate: CalendarDate("2026-07-01")!
            )),
            thisEmployment: Nullable<GbP45GetDeclarationsResponseThisEmployment>.value(GbP45GetDeclarationsResponseThisEmployment(
                totalPay: "totalPay",
                totalTax: "totalTax"
            )),
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.gbP45Get(
            request: .init(employeeId: "employeeId"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbP45Get2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "taxYear": 1.1,
                  "completedOn": "completedOn",
                  "employer": {
                    "officeNumber": "officeNumber",
                    "reference": "reference",
                    "name": "name",
                    "address": [
                      "address",
                      "address"
                    ],
                    "postcode": "postcode"
                  },
                  "employee": {
                    "nino": "nino",
                    "surname": "surname",
                    "firstNames": "firstNames",
                    "leavingDate": "2023-01-15",
                    "payrollNumber": "payrollNumber",
                    "gender": "M",
                    "dateOfBirth": "dateOfBirth",
                    "address": [
                      "address",
                      "address"
                    ],
                    "postcode": "postcode"
                  },
                  "studentLoanDeductionsToContinue": true,
                  "taxCode": "taxCode",
                  "week1Month1": true,
                  "lastEntries": {
                    "weekNumber": 1.1,
                    "monthNumber": 1.1,
                    "totalPayToDate": "2023-01-15",
                    "totalTaxToDate": "2023-01-15"
                  },
                  "thisEmployment": {
                    "totalPay": "totalPay",
                    "totalTax": "totalTax"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbP45GetDeclarationsResponse(
            taxYear: 1.1,
            completedOn: "completedOn",
            employer: GbP45GetDeclarationsResponseEmployer(
                officeNumber: "officeNumber",
                reference: "reference",
                name: "name",
                address: [
                    "address",
                    "address"
                ],
                postcode: Nullable<String>.value("postcode")
            ),
            employee: GbP45GetDeclarationsResponseEmployee(
                nino: Nullable<String>.value("nino"),
                surname: "surname",
                firstNames: "firstNames",
                leavingDate: CalendarDate("2023-01-15")!,
                payrollNumber: Nullable<String>.value("payrollNumber"),
                gender: Nullable<GbP45GetDeclarationsResponseEmployeeGender>.value(.m),
                dateOfBirth: Nullable<String>.value("dateOfBirth"),
                address: [
                    "address",
                    "address"
                ],
                postcode: Nullable<String>.value("postcode")
            ),
            studentLoanDeductionsToContinue: true,
            taxCode: "taxCode",
            week1Month1: true,
            lastEntries: Nullable<GbP45GetDeclarationsResponseLastEntries>.value(GbP45GetDeclarationsResponseLastEntries(
                weekNumber: Nullable<Double>.value(1.1),
                monthNumber: Nullable<Double>.value(1.1),
                totalPayToDate: CalendarDate("2023-01-15")!,
                totalTaxToDate: CalendarDate("2023-01-15")!
            )),
            thisEmployment: Nullable<GbP45GetDeclarationsResponseThisEmployment>.value(GbP45GetDeclarationsResponseThisEmployment(
                totalPay: "totalPay",
                totalTax: "totalTax"
            )),
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.gbP45Get(
            request: .init(employeeId: "employeeId"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatObligationsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "obligations": [
                    {
                      "periodKey": "periodKey",
                      "start": "start",
                      "end": "end",
                      "due": "due",
                      "status": "O",
                      "received": "received"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbVatObligationsListDeclarationsResponse(
            obligations: [
                GbVatObligationsListDeclarationsResponseObligationsItem(
                    periodKey: "periodKey",
                    start: "start",
                    end: "end",
                    due: "due",
                    status: .o,
                    received: Optional("received")
                )
            ]
        )
        let response = try await client.declarations.gbVatObligationsList(
            request: .init(device: GbVatObligationsListDeclarationsRequestDevice(
                userAgent: "userAgent",
                deviceId: "deviceId",
                screens: [
                    GbVatObligationsListDeclarationsRequestDeviceScreensItem(
                        width: 1000000,
                        height: 1000000,
                        scalingFactor: 1.1,
                        colourDepth: 1000000
                    )
                ],
                windowSize: GbVatObligationsListDeclarationsRequestDeviceWindowSize(
                    width: 1000000,
                    height: 1000000
                ),
                timezone: "timezone"
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatObligationsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "obligations": [
                    {
                      "periodKey": "periodKey",
                      "start": "start",
                      "end": "end",
                      "due": "due",
                      "status": "O",
                      "received": "received"
                    },
                    {
                      "periodKey": "periodKey",
                      "start": "start",
                      "end": "end",
                      "due": "due",
                      "status": "O",
                      "received": "received"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbVatObligationsListDeclarationsResponse(
            obligations: [
                GbVatObligationsListDeclarationsResponseObligationsItem(
                    periodKey: "periodKey",
                    start: "start",
                    end: "end",
                    due: "due",
                    status: .o,
                    received: Optional("received")
                ),
                GbVatObligationsListDeclarationsResponseObligationsItem(
                    periodKey: "periodKey",
                    start: "start",
                    end: "end",
                    due: "due",
                    status: .o,
                    received: Optional("received")
                )
            ]
        )
        let response = try await client.declarations.gbVatObligationsList(
            request: .init(device: GbVatObligationsListDeclarationsRequestDevice(
                userAgent: "x",
                deviceId: "deviceId",
                screens: [
                    GbVatObligationsListDeclarationsRequestDeviceScreensItem(
                        width: 1000000,
                        height: 1000000,
                        scalingFactor: 1.1,
                        colourDepth: 1000000
                    ),
                    GbVatObligationsListDeclarationsRequestDeviceScreensItem(
                        width: 1000000,
                        height: 1000000,
                        scalingFactor: 1.1,
                        colourDepth: 1000000
                    )
                ],
                windowSize: GbVatObligationsListDeclarationsRequestDeviceWindowSize(
                    width: 1000000,
                    height: 1000000
                ),
                timezone: "timezone"
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatReturnsGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodKey": "periodKey",
                  "vatDueSales": 1.1,
                  "vatDueAcquisitions": 1.1,
                  "totalVatDue": 1.1,
                  "vatReclaimedCurrPeriod": 1.1,
                  "netVatDue": 1.1,
                  "totalValueSalesExVAT": 1.1,
                  "totalValuePurchasesExVAT": 1.1,
                  "totalValueGoodsSuppliedExVAT": 1.1,
                  "totalAcquisitionsExVAT": 1.1
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbVatReturnsGetDeclarationsResponse(
            periodKey: "periodKey",
            vatDueSales: 1.1,
            vatDueAcquisitions: 1.1,
            totalVatDue: 1.1,
            vatReclaimedCurrPeriod: 1.1,
            netVatDue: 1.1,
            totalValueSalesExVat: 1.1,
            totalValuePurchasesExVat: 1.1,
            totalValueGoodsSuppliedExVat: 1.1,
            totalAcquisitionsExVat: 1.1
        )
        let response = try await client.declarations.gbVatReturnsGet(
            request: .init(
                device: GbVatReturnsGetDeclarationsRequestDevice(
                    userAgent: "userAgent",
                    deviceId: "deviceId",
                    screens: [
                        GbVatReturnsGetDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        )
                    ],
                    windowSize: GbVatReturnsGetDeclarationsRequestDeviceWindowSize(
                        width: 1000000,
                        height: 1000000
                    ),
                    timezone: "timezone"
                ),
                periodKey: "periodKey"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatReturnsGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "periodKey": "periodKey",
                  "vatDueSales": 1.1,
                  "vatDueAcquisitions": 1.1,
                  "totalVatDue": 1.1,
                  "vatReclaimedCurrPeriod": 1.1,
                  "netVatDue": 1.1,
                  "totalValueSalesExVAT": 1.1,
                  "totalValuePurchasesExVAT": 1.1,
                  "totalValueGoodsSuppliedExVAT": 1.1,
                  "totalAcquisitionsExVAT": 1.1
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbVatReturnsGetDeclarationsResponse(
            periodKey: "periodKey",
            vatDueSales: 1.1,
            vatDueAcquisitions: 1.1,
            totalVatDue: 1.1,
            vatReclaimedCurrPeriod: 1.1,
            netVatDue: 1.1,
            totalValueSalesExVat: 1.1,
            totalValuePurchasesExVat: 1.1,
            totalValueGoodsSuppliedExVat: 1.1,
            totalAcquisitionsExVat: 1.1
        )
        let response = try await client.declarations.gbVatReturnsGet(
            request: .init(
                device: GbVatReturnsGetDeclarationsRequestDevice(
                    userAgent: "x",
                    deviceId: "deviceId",
                    screens: [
                        GbVatReturnsGetDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        ),
                        GbVatReturnsGetDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        )
                    ],
                    windowSize: GbVatReturnsGetDeclarationsRequestDeviceWindowSize(
                        width: 1000000,
                        height: 1000000
                    ),
                    timezone: "timezone"
                ),
                periodKey: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatLiabilitiesList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "liabilities": [
                    {
                      "taxPeriod": {
                        "from": "from",
                        "to": "to"
                      },
                      "type": "type",
                      "originalAmount": 1.1,
                      "outstandingAmount": 1.1,
                      "due": "due"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbVatLiabilitiesListDeclarationsResponse(
            liabilities: [
                GbVatLiabilitiesListDeclarationsResponseLiabilitiesItem(
                    taxPeriod: Optional(GbVatLiabilitiesListDeclarationsResponseLiabilitiesItemTaxPeriod(
                        from: "from",
                        to: "to"
                    )),
                    type: "type",
                    originalAmount: 1.1,
                    outstandingAmount: Optional(1.1),
                    due: Optional("due")
                )
            ]
        )
        let response = try await client.declarations.gbVatLiabilitiesList(
            request: .init(
                device: GbVatLiabilitiesListDeclarationsRequestDevice(
                    userAgent: "userAgent",
                    deviceId: "deviceId",
                    screens: [
                        GbVatLiabilitiesListDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        )
                    ],
                    windowSize: GbVatLiabilitiesListDeclarationsRequestDeviceWindowSize(
                        width: 1000000,
                        height: 1000000
                    ),
                    timezone: "timezone"
                ),
                from: CalendarDate("2026-07-01")!,
                to: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatLiabilitiesList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "liabilities": [
                    {
                      "taxPeriod": {
                        "from": "from",
                        "to": "to"
                      },
                      "type": "type",
                      "originalAmount": 1.1,
                      "outstandingAmount": 1.1,
                      "due": "due"
                    },
                    {
                      "taxPeriod": {
                        "from": "from",
                        "to": "to"
                      },
                      "type": "type",
                      "originalAmount": 1.1,
                      "outstandingAmount": 1.1,
                      "due": "due"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbVatLiabilitiesListDeclarationsResponse(
            liabilities: [
                GbVatLiabilitiesListDeclarationsResponseLiabilitiesItem(
                    taxPeriod: Optional(GbVatLiabilitiesListDeclarationsResponseLiabilitiesItemTaxPeriod(
                        from: "from",
                        to: "to"
                    )),
                    type: "type",
                    originalAmount: 1.1,
                    outstandingAmount: Optional(1.1),
                    due: Optional("due")
                ),
                GbVatLiabilitiesListDeclarationsResponseLiabilitiesItem(
                    taxPeriod: Optional(GbVatLiabilitiesListDeclarationsResponseLiabilitiesItemTaxPeriod(
                        from: "from",
                        to: "to"
                    )),
                    type: "type",
                    originalAmount: 1.1,
                    outstandingAmount: Optional(1.1),
                    due: Optional("due")
                )
            ]
        )
        let response = try await client.declarations.gbVatLiabilitiesList(
            request: .init(
                device: GbVatLiabilitiesListDeclarationsRequestDevice(
                    userAgent: "x",
                    deviceId: "deviceId",
                    screens: [
                        GbVatLiabilitiesListDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        ),
                        GbVatLiabilitiesListDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        )
                    ],
                    windowSize: GbVatLiabilitiesListDeclarationsRequestDeviceWindowSize(
                        width: 1000000,
                        height: 1000000
                    ),
                    timezone: "timezone"
                ),
                from: CalendarDate("2023-01-15")!,
                to: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatPaymentsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "payments": [
                    {
                      "amount": 1.1,
                      "received": "received"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbVatPaymentsListDeclarationsResponse(
            payments: [
                GbVatPaymentsListDeclarationsResponsePaymentsItem(
                    amount: 1.1,
                    received: Optional("received")
                )
            ]
        )
        let response = try await client.declarations.gbVatPaymentsList(
            request: .init(
                device: GbVatPaymentsListDeclarationsRequestDevice(
                    userAgent: "userAgent",
                    deviceId: "deviceId",
                    screens: [
                        GbVatPaymentsListDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        )
                    ],
                    windowSize: GbVatPaymentsListDeclarationsRequestDeviceWindowSize(
                        width: 1000000,
                        height: 1000000
                    ),
                    timezone: "timezone"
                ),
                from: CalendarDate("2026-07-01")!,
                to: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatPaymentsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "payments": [
                    {
                      "amount": 1.1,
                      "received": "received"
                    },
                    {
                      "amount": 1.1,
                      "received": "received"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = GbVatPaymentsListDeclarationsResponse(
            payments: [
                GbVatPaymentsListDeclarationsResponsePaymentsItem(
                    amount: 1.1,
                    received: Optional("received")
                ),
                GbVatPaymentsListDeclarationsResponsePaymentsItem(
                    amount: 1.1,
                    received: Optional("received")
                )
            ]
        )
        let response = try await client.declarations.gbVatPaymentsList(
            request: .init(
                device: GbVatPaymentsListDeclarationsRequestDevice(
                    userAgent: "x",
                    deviceId: "deviceId",
                    screens: [
                        GbVatPaymentsListDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        ),
                        GbVatPaymentsListDeclarationsRequestDeviceScreensItem(
                            width: 1000000,
                            height: 1000000,
                            scalingFactor: 1.1,
                            colourDepth: 1000000
                        )
                    ],
                    windowSize: GbVatPaymentsListDeclarationsRequestDeviceWindowSize(
                        width: 1000000,
                        height: 1000000
                    ),
                    timezone: "timezone"
                ),
                from: CalendarDate("2023-01-15")!,
                to: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatPenaltiesGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "key": "value"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            "key": JSONValue.string("value")
        ]
        let response = try await client.declarations.gbVatPenaltiesGet(
            request: .init(device: GbVatPenaltiesGetDeclarationsRequestDevice(
                userAgent: "userAgent",
                deviceId: "deviceId",
                screens: [
                    GbVatPenaltiesGetDeclarationsRequestDeviceScreensItem(
                        width: 1000000,
                        height: 1000000,
                        scalingFactor: 1.1,
                        colourDepth: 1000000
                    )
                ],
                windowSize: GbVatPenaltiesGetDeclarationsRequestDeviceWindowSize(
                    width: 1000000,
                    height: 1000000
                ),
                timezone: "timezone"
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func gbVatPenaltiesGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "string": {
                    "key": "value"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = [
            "string": JSONValue.object(
                [
                    "key": JSONValue.string("value")
                ]
            )
        ]
        let response = try await client.declarations.gbVatPenaltiesGet(
            request: .init(device: GbVatPenaltiesGetDeclarationsRequestDevice(
                userAgent: "x",
                deviceId: "deviceId",
                screens: [
                    GbVatPenaltiesGetDeclarationsRequestDeviceScreensItem(
                        width: 1000000,
                        height: 1000000,
                        scalingFactor: 1.1,
                        colourDepth: 1000000
                    ),
                    GbVatPenaltiesGetDeclarationsRequestDeviceScreensItem(
                        width: 1000000,
                        height: 1000000,
                        scalingFactor: 1.1,
                        colourDepth: 1000000
                    )
                ],
                windowSize: GbVatPenaltiesGetDeclarationsRequestDeviceWindowSize(
                    width: 1000000,
                    height: 1000000
                ),
                timezone: "timezone"
            )),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func us941Get1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "quarter": 1.1,
                  "line1": 1.1,
                  "line2": "line2",
                  "line3": "line3",
                  "line4": true,
                  "line5a": {
                    "wages": "wages",
                    "tax": "tax"
                  },
                  "line5c": {
                    "wages": "wages",
                    "tax": "tax"
                  },
                  "line5d": {
                    "wages": "wages",
                    "tax": "tax"
                  },
                  "line5e": "line5e",
                  "line6": "line6",
                  "line7": "line7",
                  "line10": "line10",
                  "line12": "line12",
                  "line13": "line13",
                  "line14": "line14",
                  "line15": "line15",
                  "line16": {
                    "months": [
                      {
                        "month": 1.1,
                        "liability": "liability"
                      }
                    ],
                    "total": "total"
                  },
                  "scheduleB": [
                    {
                      "payDate": "2026-07-01",
                      "liability": "liability"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Us941GetDeclarationsResponse(
            year: 1.1,
            quarter: 1.1,
            line1: 1.1,
            line2: "line2",
            line3: "line3",
            line4: true,
            line5A: Us941GetDeclarationsResponseLine5A(
                wages: "wages",
                tax: "tax"
            ),
            line5C: Us941GetDeclarationsResponseLine5C(
                wages: "wages",
                tax: "tax"
            ),
            line5D: Us941GetDeclarationsResponseLine5D(
                wages: "wages",
                tax: "tax"
            ),
            line5E: "line5e",
            line6: "line6",
            line7: "line7",
            line10: "line10",
            line12: "line12",
            line13: Nullable<String>.value("line13"),
            line14: Nullable<String>.value("line14"),
            line15: Nullable<String>.value("line15"),
            line16: Us941GetDeclarationsResponseLine16(
                months: [
                    Us941GetDeclarationsResponseLine16MonthsItem(
                        month: 1.1,
                        liability: "liability"
                    )
                ],
                total: "total"
            ),
            scheduleB: [
                Us941GetDeclarationsResponseScheduleBItem(
                    payDate: CalendarDate("2026-07-01")!,
                    liability: "liability"
                )
            ]
        )
        let response = try await client.declarations.us941Get(
            request: .init(
                year: 1000000,
                quarter: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func us941Get2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "quarter": 1.1,
                  "line1": 1.1,
                  "line2": "line2",
                  "line3": "line3",
                  "line4": true,
                  "line5a": {
                    "wages": "wages",
                    "tax": "tax"
                  },
                  "line5c": {
                    "wages": "wages",
                    "tax": "tax"
                  },
                  "line5d": {
                    "wages": "wages",
                    "tax": "tax"
                  },
                  "line5e": "line5e",
                  "line6": "line6",
                  "line7": "line7",
                  "line10": "line10",
                  "line12": "line12",
                  "line13": "line13",
                  "line14": "line14",
                  "line15": "line15",
                  "line16": {
                    "months": [
                      {
                        "month": 1.1,
                        "liability": "liability"
                      },
                      {
                        "month": 1.1,
                        "liability": "liability"
                      }
                    ],
                    "total": "total"
                  },
                  "scheduleB": [
                    {
                      "payDate": "2023-01-15",
                      "liability": "liability"
                    },
                    {
                      "payDate": "2023-01-15",
                      "liability": "liability"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Us941GetDeclarationsResponse(
            year: 1.1,
            quarter: 1.1,
            line1: 1.1,
            line2: "line2",
            line3: "line3",
            line4: true,
            line5A: Us941GetDeclarationsResponseLine5A(
                wages: "wages",
                tax: "tax"
            ),
            line5C: Us941GetDeclarationsResponseLine5C(
                wages: "wages",
                tax: "tax"
            ),
            line5D: Us941GetDeclarationsResponseLine5D(
                wages: "wages",
                tax: "tax"
            ),
            line5E: "line5e",
            line6: "line6",
            line7: "line7",
            line10: "line10",
            line12: "line12",
            line13: Nullable<String>.value("line13"),
            line14: Nullable<String>.value("line14"),
            line15: Nullable<String>.value("line15"),
            line16: Us941GetDeclarationsResponseLine16(
                months: [
                    Us941GetDeclarationsResponseLine16MonthsItem(
                        month: 1.1,
                        liability: "liability"
                    ),
                    Us941GetDeclarationsResponseLine16MonthsItem(
                        month: 1.1,
                        liability: "liability"
                    )
                ],
                total: "total"
            ),
            scheduleB: [
                Us941GetDeclarationsResponseScheduleBItem(
                    payDate: CalendarDate("2023-01-15")!,
                    liability: "liability"
                ),
                Us941GetDeclarationsResponseScheduleBItem(
                    payDate: CalendarDate("2023-01-15")!,
                    liability: "liability"
                )
            ]
        )
        let response = try await client.declarations.us941Get(
            request: .init(
                year: 1000000,
                quarter: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func us940Get1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "line1a": "line1a",
                  "line1b": true,
                  "line3": "line3",
                  "line4": "line4",
                  "line5": "line5",
                  "line6": "line6",
                  "line7": "line7",
                  "line8": "line8",
                  "line12": "line12",
                  "part5": {
                    "line16": [
                      "line16"
                    ],
                    "line17": "line17"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Us940GetDeclarationsResponse(
            year: 1.1,
            line1A: Nullable<String>.value("line1a"),
            line1B: true,
            line3: "line3",
            line4: "line4",
            line5: "line5",
            line6: "line6",
            line7: "line7",
            line8: "line8",
            line12: "line12",
            part5: Nullable<Us940GetDeclarationsResponsePart5>.value(Us940GetDeclarationsResponsePart5(
                line16: [
                    "line16"
                ],
                line17: "line17"
            ))
        )
        let response = try await client.declarations.us940Get(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func us940Get2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "line1a": "line1a",
                  "line1b": true,
                  "line3": "line3",
                  "line4": "line4",
                  "line5": "line5",
                  "line6": "line6",
                  "line7": "line7",
                  "line8": "line8",
                  "line12": "line12",
                  "part5": {
                    "line16": [
                      "line16",
                      "line16"
                    ],
                    "line17": "line17"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Us940GetDeclarationsResponse(
            year: 1.1,
            line1A: Nullable<String>.value("line1a"),
            line1B: true,
            line3: "line3",
            line4: "line4",
            line5: "line5",
            line6: "line6",
            line7: "line7",
            line8: "line8",
            line12: "line12",
            part5: Nullable<Us940GetDeclarationsResponsePart5>.value(Us940GetDeclarationsResponsePart5(
                line16: [
                    "line16",
                    "line16"
                ],
                line17: "line17"
            ))
        )
        let response = try await client.declarations.us940Get(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usW2List1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "forms": [
                    {
                      "employeeId": "employeeId",
                      "boxA": "boxA",
                      "boxE": {
                        "firstName": "firstName",
                        "lastName": "lastName"
                      },
                      "box1": "box1",
                      "box2": "box2",
                      "box3": "box3",
                      "box4": "box4",
                      "box5": "box5",
                      "box6": "box6",
                      "states": [
                        {
                          "box15": {
                            "state": "state",
                            "employerStateId": null
                          },
                          "box16": "box16",
                          "box17": "box17"
                        }
                      ]
                    }
                  ],
                  "w3": {
                    "boxC": 1.1,
                    "boxE": "boxE",
                    "boxF": "boxF",
                    "box1": "box1",
                    "box2": "box2",
                    "box3": "box3",
                    "box4": "box4",
                    "box5": "box5",
                    "box6": "box6",
                    "box16": "box16",
                    "box17": "box17"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsW2ListDeclarationsResponse(
            year: 1.1,
            forms: [
                UsW2ListDeclarationsResponseFormsItem(
                    employeeId: "employeeId",
                    boxA: Nullable<String>.value("boxA"),
                    boxE: UsW2ListDeclarationsResponseFormsItemBoxE(
                        firstName: "firstName",
                        lastName: "lastName"
                    ),
                    box1: "box1",
                    box2: "box2",
                    box3: "box3",
                    box4: "box4",
                    box5: "box5",
                    box6: "box6",
                    states: [
                        UsW2ListDeclarationsResponseFormsItemStatesItem(
                            box15: UsW2ListDeclarationsResponseFormsItemStatesItemBox15(
                                state: "state",
                                employerStateId: .null
                            ),
                            box16: "box16",
                            box17: "box17"
                        )
                    ]
                )
            ],
            w3: UsW2ListDeclarationsResponseW3(
                boxC: 1.1,
                boxE: Nullable<String>.value("boxE"),
                boxF: "boxF",
                box1: "box1",
                box2: "box2",
                box3: "box3",
                box4: "box4",
                box5: "box5",
                box6: "box6",
                box16: "box16",
                box17: "box17"
            )
        )
        let response = try await client.declarations.usW2List(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usW2List2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "forms": [
                    {
                      "employeeId": "employeeId",
                      "boxA": "boxA",
                      "boxE": {
                        "firstName": "firstName",
                        "lastName": "lastName"
                      },
                      "box1": "box1",
                      "box2": "box2",
                      "box3": "box3",
                      "box4": "box4",
                      "box5": "box5",
                      "box6": "box6",
                      "states": [
                        {
                          "box15": {
                            "state": "state",
                            "employerStateId": "employerStateId"
                          },
                          "box16": "box16",
                          "box17": "box17"
                        },
                        {
                          "box15": {
                            "state": "state",
                            "employerStateId": "employerStateId"
                          },
                          "box16": "box16",
                          "box17": "box17"
                        }
                      ]
                    },
                    {
                      "employeeId": "employeeId",
                      "boxA": "boxA",
                      "boxE": {
                        "firstName": "firstName",
                        "lastName": "lastName"
                      },
                      "box1": "box1",
                      "box2": "box2",
                      "box3": "box3",
                      "box4": "box4",
                      "box5": "box5",
                      "box6": "box6",
                      "states": [
                        {
                          "box15": {
                            "state": "state",
                            "employerStateId": "employerStateId"
                          },
                          "box16": "box16",
                          "box17": "box17"
                        },
                        {
                          "box15": {
                            "state": "state",
                            "employerStateId": "employerStateId"
                          },
                          "box16": "box16",
                          "box17": "box17"
                        }
                      ]
                    }
                  ],
                  "w3": {
                    "boxC": 1.1,
                    "boxE": "boxE",
                    "boxF": "boxF",
                    "box1": "box1",
                    "box2": "box2",
                    "box3": "box3",
                    "box4": "box4",
                    "box5": "box5",
                    "box6": "box6",
                    "box16": "box16",
                    "box17": "box17"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsW2ListDeclarationsResponse(
            year: 1.1,
            forms: [
                UsW2ListDeclarationsResponseFormsItem(
                    employeeId: "employeeId",
                    boxA: Nullable<String>.value("boxA"),
                    boxE: UsW2ListDeclarationsResponseFormsItemBoxE(
                        firstName: "firstName",
                        lastName: "lastName"
                    ),
                    box1: "box1",
                    box2: "box2",
                    box3: "box3",
                    box4: "box4",
                    box5: "box5",
                    box6: "box6",
                    states: [
                        UsW2ListDeclarationsResponseFormsItemStatesItem(
                            box15: UsW2ListDeclarationsResponseFormsItemStatesItemBox15(
                                state: "state",
                                employerStateId: Nullable<String>.value("employerStateId")
                            ),
                            box16: "box16",
                            box17: "box17"
                        ),
                        UsW2ListDeclarationsResponseFormsItemStatesItem(
                            box15: UsW2ListDeclarationsResponseFormsItemStatesItemBox15(
                                state: "state",
                                employerStateId: Nullable<String>.value("employerStateId")
                            ),
                            box16: "box16",
                            box17: "box17"
                        )
                    ]
                ),
                UsW2ListDeclarationsResponseFormsItem(
                    employeeId: "employeeId",
                    boxA: Nullable<String>.value("boxA"),
                    boxE: UsW2ListDeclarationsResponseFormsItemBoxE(
                        firstName: "firstName",
                        lastName: "lastName"
                    ),
                    box1: "box1",
                    box2: "box2",
                    box3: "box3",
                    box4: "box4",
                    box5: "box5",
                    box6: "box6",
                    states: [
                        UsW2ListDeclarationsResponseFormsItemStatesItem(
                            box15: UsW2ListDeclarationsResponseFormsItemStatesItemBox15(
                                state: "state",
                                employerStateId: Nullable<String>.value("employerStateId")
                            ),
                            box16: "box16",
                            box17: "box17"
                        ),
                        UsW2ListDeclarationsResponseFormsItemStatesItem(
                            box15: UsW2ListDeclarationsResponseFormsItemStatesItemBox15(
                                state: "state",
                                employerStateId: Nullable<String>.value("employerStateId")
                            ),
                            box16: "box16",
                            box17: "box17"
                        )
                    ]
                )
            ],
            w3: UsW2ListDeclarationsResponseW3(
                boxC: 1.1,
                boxE: Nullable<String>.value("boxE"),
                boxF: "boxF",
                box1: "box1",
                box2: "box2",
                box3: "box3",
                box4: "box4",
                box5: "box5",
                box6: "box6",
                box16: "box16",
                box17: "box17"
            )
        )
        let response = try await client.declarations.usW2List(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usIncomeTaxReturnGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "form": "1065",
                  "scheme": "scheme",
                  "fromDate": "2026-07-01",
                  "toDate": "2026-07-01",
                  "page1": [
                    {
                      "line": "line",
                      "label": "label",
                      "amount": "amount"
                    }
                  ],
                  "scheduleL": [
                    {
                      "line": "line",
                      "label": "label",
                      "beginning": "beginning",
                      "end": "end"
                    }
                  ],
                  "otherLines": [
                    {
                      "line": "line",
                      "label": "label",
                      "amount": "amount"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsIncomeTaxReturnGetDeclarationsResponse(
            form: .oneThousandSixtyFive,
            scheme: "scheme",
            fromDate: CalendarDate("2026-07-01")!,
            toDate: CalendarDate("2026-07-01")!,
            page1: [
                UsIncomeTaxReturnGetDeclarationsResponsePage1Item(
                    line: "line",
                    label: "label",
                    amount: "amount"
                )
            ],
            scheduleL: [
                UsIncomeTaxReturnGetDeclarationsResponseScheduleLItem(
                    line: "line",
                    label: "label",
                    beginning: "beginning",
                    end: "end"
                )
            ],
            otherLines: [
                UsIncomeTaxReturnGetDeclarationsResponseOtherLinesItem(
                    line: "line",
                    label: "label",
                    amount: "amount"
                )
            ],
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.usIncomeTaxReturnGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usIncomeTaxReturnGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "form": "1065",
                  "scheme": "scheme",
                  "fromDate": "2023-01-15",
                  "toDate": "2023-01-15",
                  "page1": [
                    {
                      "line": "line",
                      "label": "label",
                      "amount": "amount"
                    },
                    {
                      "line": "line",
                      "label": "label",
                      "amount": "amount"
                    }
                  ],
                  "scheduleL": [
                    {
                      "line": "line",
                      "label": "label",
                      "beginning": "beginning",
                      "end": "end"
                    },
                    {
                      "line": "line",
                      "label": "label",
                      "beginning": "beginning",
                      "end": "end"
                    }
                  ],
                  "otherLines": [
                    {
                      "line": "line",
                      "label": "label",
                      "amount": "amount"
                    },
                    {
                      "line": "line",
                      "label": "label",
                      "amount": "amount"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsIncomeTaxReturnGetDeclarationsResponse(
            form: .oneThousandSixtyFive,
            scheme: "scheme",
            fromDate: CalendarDate("2023-01-15")!,
            toDate: CalendarDate("2023-01-15")!,
            page1: [
                UsIncomeTaxReturnGetDeclarationsResponsePage1Item(
                    line: "line",
                    label: "label",
                    amount: "amount"
                ),
                UsIncomeTaxReturnGetDeclarationsResponsePage1Item(
                    line: "line",
                    label: "label",
                    amount: "amount"
                )
            ],
            scheduleL: [
                UsIncomeTaxReturnGetDeclarationsResponseScheduleLItem(
                    line: "line",
                    label: "label",
                    beginning: "beginning",
                    end: "end"
                ),
                UsIncomeTaxReturnGetDeclarationsResponseScheduleLItem(
                    line: "line",
                    label: "label",
                    beginning: "beginning",
                    end: "end"
                )
            ],
            otherLines: [
                UsIncomeTaxReturnGetDeclarationsResponseOtherLinesItem(
                    line: "line",
                    label: "label",
                    amount: "amount"
                ),
                UsIncomeTaxReturnGetDeclarationsResponseOtherLinesItem(
                    line: "line",
                    label: "label",
                    amount: "amount"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.usIncomeTaxReturnGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func us1099NecList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "threshold": "threshold",
                  "forms": [
                    {
                      "partnerId": "partnerId",
                      "name": "name",
                      "nameType": "B",
                      "tinType": "tinType",
                      "tin": "tin",
                      "taxClassification": "taxClassification",
                      "box1": "box1"
                    }
                  ],
                  "excluded": [
                    {
                      "partnerId": "partnerId",
                      "name": "name",
                      "paid": "paid",
                      "reason": "reason"
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Us1099NecListDeclarationsResponse(
            year: 1.1,
            threshold: "threshold",
            forms: [
                Us1099NecListDeclarationsResponseFormsItem(
                    partnerId: "partnerId",
                    name: "name",
                    nameType: .b,
                    tinType: Nullable<String>.value("tinType"),
                    tin: Nullable<String>.value("tin"),
                    taxClassification: Nullable<String>.value("taxClassification"),
                    box1: "box1"
                )
            ],
            excluded: [
                Us1099NecListDeclarationsResponseExcludedItem(
                    partnerId: "partnerId",
                    name: "name",
                    paid: "paid",
                    reason: "reason"
                )
            ],
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.us1099NecList(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func us1099NecList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "threshold": "threshold",
                  "forms": [
                    {
                      "partnerId": "partnerId",
                      "name": "name",
                      "nameType": "B",
                      "tinType": "tinType",
                      "tin": "tin",
                      "taxClassification": "taxClassification",
                      "box1": "box1"
                    },
                    {
                      "partnerId": "partnerId",
                      "name": "name",
                      "nameType": "B",
                      "tinType": "tinType",
                      "tin": "tin",
                      "taxClassification": "taxClassification",
                      "box1": "box1"
                    }
                  ],
                  "excluded": [
                    {
                      "partnerId": "partnerId",
                      "name": "name",
                      "paid": "paid",
                      "reason": "reason"
                    },
                    {
                      "partnerId": "partnerId",
                      "name": "name",
                      "paid": "paid",
                      "reason": "reason"
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = Us1099NecListDeclarationsResponse(
            year: 1.1,
            threshold: "threshold",
            forms: [
                Us1099NecListDeclarationsResponseFormsItem(
                    partnerId: "partnerId",
                    name: "name",
                    nameType: .b,
                    tinType: Nullable<String>.value("tinType"),
                    tin: Nullable<String>.value("tin"),
                    taxClassification: Nullable<String>.value("taxClassification"),
                    box1: "box1"
                ),
                Us1099NecListDeclarationsResponseFormsItem(
                    partnerId: "partnerId",
                    name: "name",
                    nameType: .b,
                    tinType: Nullable<String>.value("tinType"),
                    tin: Nullable<String>.value("tin"),
                    taxClassification: Nullable<String>.value("taxClassification"),
                    box1: "box1"
                )
            ],
            excluded: [
                Us1099NecListDeclarationsResponseExcludedItem(
                    partnerId: "partnerId",
                    name: "name",
                    paid: "paid",
                    reason: "reason"
                ),
                Us1099NecListDeclarationsResponseExcludedItem(
                    partnerId: "partnerId",
                    name: "name",
                    paid: "paid",
                    reason: "reason"
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.us1099NecList(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeWithholdingGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "employees": 1.1,
                  "wages": "wages",
                  "taxWithheld": "taxWithheld",
                  "wthTax": {
                    "taxpayerId": "taxpayerId",
                    "taxPeriodBeginning": "taxPeriodBeginning",
                    "taxPeriodEnding": "taxPeriodEnding",
                    "line1": "line1",
                    "line2": "line2"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeWithholdingGetDeclarationsResponse(
            from: "from",
            to: "to",
            employees: 1.1,
            wages: "wages",
            taxWithheld: "taxWithheld",
            wthTax: UsDeWithholdingGetDeclarationsResponseWthTax(
                taxpayerId: Nullable<String>.value("taxpayerId"),
                taxPeriodBeginning: "taxPeriodBeginning",
                taxPeriodEnding: "taxPeriodEnding",
                line1: "line1",
                line2: "line2"
            )
        )
        let response = try await client.declarations.usDeWithholdingGet(
            request: .init(period: "period"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeWithholdingGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "employees": 1.1,
                  "wages": "wages",
                  "taxWithheld": "taxWithheld",
                  "wthTax": {
                    "taxpayerId": "taxpayerId",
                    "taxPeriodBeginning": "taxPeriodBeginning",
                    "taxPeriodEnding": "taxPeriodEnding",
                    "line1": "line1",
                    "line2": "line2"
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeWithholdingGetDeclarationsResponse(
            from: "from",
            to: "to",
            employees: 1.1,
            wages: "wages",
            taxWithheld: "taxWithheld",
            wthTax: UsDeWithholdingGetDeclarationsResponseWthTax(
                taxpayerId: Nullable<String>.value("taxpayerId"),
                taxPeriodBeginning: "taxPeriodBeginning",
                taxPeriodEnding: "taxPeriodEnding",
                line1: "line1",
                line2: "line2"
            )
        )
        let response = try await client.declarations.usDeWithholdingGet(
            request: .init(period: "period"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeWithholdingReconciliationGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "taxpayerId": "taxpayerId",
                  "taxPeriodStarting": "taxPeriodStarting",
                  "taxPeriodEnding": "taxPeriodEnding",
                  "line1": "line1",
                  "line2": 1.1,
                  "line3": "line3",
                  "line4": "line4",
                  "line5a": "line5a",
                  "line5b": "line5b",
                  "line6": "line6",
                  "worksheet": [
                    {
                      "month": 1.1,
                      "taxPaid": "taxPaid",
                      "taxWithheld": "taxWithheld"
                    }
                  ],
                  "totalTaxPaid": "totalTaxPaid",
                  "totalTaxWithheld": "totalTaxWithheld",
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeWithholdingReconciliationGetDeclarationsResponse(
            year: 1.1,
            taxpayerId: Nullable<String>.value("taxpayerId"),
            taxPeriodStarting: "taxPeriodStarting",
            taxPeriodEnding: "taxPeriodEnding",
            line1: "line1",
            line2: 1.1,
            line3: "line3",
            line4: Nullable<String>.value("line4"),
            line5A: Nullable<String>.value("line5a"),
            line5B: Nullable<String>.value("line5b"),
            line6: Nullable<String>.value("line6"),
            worksheet: [
                UsDeWithholdingReconciliationGetDeclarationsResponseWorksheetItem(
                    month: 1.1,
                    taxPaid: Nullable<String>.value("taxPaid"),
                    taxWithheld: "taxWithheld"
                )
            ],
            totalTaxPaid: Nullable<String>.value("totalTaxPaid"),
            totalTaxWithheld: "totalTaxWithheld",
            source: "source"
        )
        let response = try await client.declarations.usDeWithholdingReconciliationGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeWithholdingReconciliationGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "taxpayerId": "taxpayerId",
                  "taxPeriodStarting": "taxPeriodStarting",
                  "taxPeriodEnding": "taxPeriodEnding",
                  "line1": "line1",
                  "line2": 1.1,
                  "line3": "line3",
                  "line4": "line4",
                  "line5a": "line5a",
                  "line5b": "line5b",
                  "line6": "line6",
                  "worksheet": [
                    {
                      "month": 1.1,
                      "taxPaid": "taxPaid",
                      "taxWithheld": "taxWithheld"
                    },
                    {
                      "month": 1.1,
                      "taxPaid": "taxPaid",
                      "taxWithheld": "taxWithheld"
                    }
                  ],
                  "totalTaxPaid": "totalTaxPaid",
                  "totalTaxWithheld": "totalTaxWithheld",
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeWithholdingReconciliationGetDeclarationsResponse(
            year: 1.1,
            taxpayerId: Nullable<String>.value("taxpayerId"),
            taxPeriodStarting: "taxPeriodStarting",
            taxPeriodEnding: "taxPeriodEnding",
            line1: "line1",
            line2: 1.1,
            line3: "line3",
            line4: Nullable<String>.value("line4"),
            line5A: Nullable<String>.value("line5a"),
            line5B: Nullable<String>.value("line5b"),
            line6: Nullable<String>.value("line6"),
            worksheet: [
                UsDeWithholdingReconciliationGetDeclarationsResponseWorksheetItem(
                    month: 1.1,
                    taxPaid: Nullable<String>.value("taxPaid"),
                    taxWithheld: "taxWithheld"
                ),
                UsDeWithholdingReconciliationGetDeclarationsResponseWorksheetItem(
                    month: 1.1,
                    taxPaid: Nullable<String>.value("taxPaid"),
                    taxWithheld: "taxWithheld"
                )
            ],
            totalTaxPaid: Nullable<String>.value("totalTaxPaid"),
            totalTaxWithheld: "totalTaxWithheld",
            source: "source"
        )
        let response = try await client.declarations.usDeWithholdingReconciliationGet(
            request: .init(year: 1000000),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeUnemploymentGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "quarter": 1.1,
                  "totalWages": "totalWages",
                  "excessWages": "excessWages",
                  "taxableWages": "taxableWages",
                  "contributions": "contributions",
                  "employees": [
                    {
                      "employeeId": "employeeId",
                      "socialSecurityNumber": "socialSecurityNumber",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "wages": "wages"
                    }
                  ],
                  "uc8": {
                    "reportingPeriod": "reportingPeriod",
                    "accountNo": "accountNo",
                    "federalIdNumber": "federalIdNumber",
                    "taxRate": "taxRate",
                    "line1": [
                      1.1
                    ],
                    "line2": "line2",
                    "line3": "line3",
                    "line4": "line4",
                    "line5": "line5",
                    "line6": "line6",
                    "line7": "line7",
                    "line8": "line8",
                    "line9": "line9",
                    "line10": "line10"
                  },
                  "uc8a": {
                    "pages": [
                      {
                        "rows": [
                          {
                            "line": 1.1,
                            "socialSecurityNumber": null,
                            "firstInitial": "firstInitial",
                            "middleInitial": null,
                            "lastName": "lastName",
                            "grossCoveredWages": "grossCoveredWages"
                          }
                        ],
                        "line31": "line31"
                      }
                    ],
                    "line32": "line32",
                    "line33": "line33"
                  },
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeUnemploymentGetDeclarationsResponse(
            year: 1.1,
            quarter: 1.1,
            totalWages: "totalWages",
            excessWages: "excessWages",
            taxableWages: "taxableWages",
            contributions: "contributions",
            employees: [
                UsDeUnemploymentGetDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    socialSecurityNumber: Nullable<String>.value("socialSecurityNumber"),
                    firstName: "firstName",
                    lastName: "lastName",
                    wages: "wages"
                )
            ],
            uc8: UsDeUnemploymentGetDeclarationsResponseUc8(
                reportingPeriod: "reportingPeriod",
                accountNo: Nullable<String>.value("accountNo"),
                federalIdNumber: Nullable<String>.value("federalIdNumber"),
                taxRate: Nullable<String>.value("taxRate"),
                line1: [
                    1.1
                ],
                line2: "line2",
                line3: "line3",
                line4: "line4",
                line5: "line5",
                line6: Nullable<String>.value("line6"),
                line7: "line7",
                line8: Nullable<String>.value("line8"),
                line9: Nullable<String>.value("line9"),
                line10: "line10"
            ),
            uc8A: UsDeUnemploymentGetDeclarationsResponseUc8A(
                pages: [
                    UsDeUnemploymentGetDeclarationsResponseUc8APagesItem(
                        rows: [
                            UsDeUnemploymentGetDeclarationsResponseUc8APagesItemRowsItem(
                                line: 1.1,
                                socialSecurityNumber: .null,
                                firstInitial: "firstInitial",
                                middleInitial: .null,
                                lastName: "lastName",
                                grossCoveredWages: "grossCoveredWages"
                            )
                        ],
                        line31: "line31"
                    )
                ],
                line32: "line32",
                line33: "line33"
            ),
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.usDeUnemploymentGet(
            request: .init(
                year: 1000000,
                quarter: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeUnemploymentGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "year": 1.1,
                  "quarter": 1.1,
                  "totalWages": "totalWages",
                  "excessWages": "excessWages",
                  "taxableWages": "taxableWages",
                  "contributions": "contributions",
                  "employees": [
                    {
                      "employeeId": "employeeId",
                      "socialSecurityNumber": "socialSecurityNumber",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "wages": "wages"
                    },
                    {
                      "employeeId": "employeeId",
                      "socialSecurityNumber": "socialSecurityNumber",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "wages": "wages"
                    }
                  ],
                  "uc8": {
                    "reportingPeriod": "reportingPeriod",
                    "accountNo": "accountNo",
                    "federalIdNumber": "federalIdNumber",
                    "taxRate": "taxRate",
                    "line1": [
                      1.1,
                      1.1
                    ],
                    "line2": "line2",
                    "line3": "line3",
                    "line4": "line4",
                    "line5": "line5",
                    "line6": "line6",
                    "line7": "line7",
                    "line8": "line8",
                    "line9": "line9",
                    "line10": "line10"
                  },
                  "uc8a": {
                    "pages": [
                      {
                        "rows": [
                          {
                            "line": 1.1,
                            "socialSecurityNumber": "socialSecurityNumber",
                            "firstInitial": "firstInitial",
                            "middleInitial": "middleInitial",
                            "lastName": "lastName",
                            "grossCoveredWages": "grossCoveredWages"
                          },
                          {
                            "line": 1.1,
                            "socialSecurityNumber": "socialSecurityNumber",
                            "firstInitial": "firstInitial",
                            "middleInitial": "middleInitial",
                            "lastName": "lastName",
                            "grossCoveredWages": "grossCoveredWages"
                          }
                        ],
                        "line31": "line31"
                      },
                      {
                        "rows": [
                          {
                            "line": 1.1,
                            "socialSecurityNumber": "socialSecurityNumber",
                            "firstInitial": "firstInitial",
                            "middleInitial": "middleInitial",
                            "lastName": "lastName",
                            "grossCoveredWages": "grossCoveredWages"
                          },
                          {
                            "line": 1.1,
                            "socialSecurityNumber": "socialSecurityNumber",
                            "firstInitial": "firstInitial",
                            "middleInitial": "middleInitial",
                            "lastName": "lastName",
                            "grossCoveredWages": "grossCoveredWages"
                          }
                        ],
                        "line31": "line31"
                      }
                    ],
                    "line32": "line32",
                    "line33": "line33"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeUnemploymentGetDeclarationsResponse(
            year: 1.1,
            quarter: 1.1,
            totalWages: "totalWages",
            excessWages: "excessWages",
            taxableWages: "taxableWages",
            contributions: "contributions",
            employees: [
                UsDeUnemploymentGetDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    socialSecurityNumber: Nullable<String>.value("socialSecurityNumber"),
                    firstName: "firstName",
                    lastName: "lastName",
                    wages: "wages"
                ),
                UsDeUnemploymentGetDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    socialSecurityNumber: Nullable<String>.value("socialSecurityNumber"),
                    firstName: "firstName",
                    lastName: "lastName",
                    wages: "wages"
                )
            ],
            uc8: UsDeUnemploymentGetDeclarationsResponseUc8(
                reportingPeriod: "reportingPeriod",
                accountNo: Nullable<String>.value("accountNo"),
                federalIdNumber: Nullable<String>.value("federalIdNumber"),
                taxRate: Nullable<String>.value("taxRate"),
                line1: [
                    1.1,
                    1.1
                ],
                line2: "line2",
                line3: "line3",
                line4: "line4",
                line5: "line5",
                line6: Nullable<String>.value("line6"),
                line7: "line7",
                line8: Nullable<String>.value("line8"),
                line9: Nullable<String>.value("line9"),
                line10: "line10"
            ),
            uc8A: UsDeUnemploymentGetDeclarationsResponseUc8A(
                pages: [
                    UsDeUnemploymentGetDeclarationsResponseUc8APagesItem(
                        rows: [
                            UsDeUnemploymentGetDeclarationsResponseUc8APagesItemRowsItem(
                                line: 1.1,
                                socialSecurityNumber: Nullable<String>.value("socialSecurityNumber"),
                                firstInitial: "firstInitial",
                                middleInitial: Nullable<String>.value("middleInitial"),
                                lastName: "lastName",
                                grossCoveredWages: "grossCoveredWages"
                            ),
                            UsDeUnemploymentGetDeclarationsResponseUc8APagesItemRowsItem(
                                line: 1.1,
                                socialSecurityNumber: Nullable<String>.value("socialSecurityNumber"),
                                firstInitial: "firstInitial",
                                middleInitial: Nullable<String>.value("middleInitial"),
                                lastName: "lastName",
                                grossCoveredWages: "grossCoveredWages"
                            )
                        ],
                        line31: "line31"
                    ),
                    UsDeUnemploymentGetDeclarationsResponseUc8APagesItem(
                        rows: [
                            UsDeUnemploymentGetDeclarationsResponseUc8APagesItemRowsItem(
                                line: 1.1,
                                socialSecurityNumber: Nullable<String>.value("socialSecurityNumber"),
                                firstInitial: "firstInitial",
                                middleInitial: Nullable<String>.value("middleInitial"),
                                lastName: "lastName",
                                grossCoveredWages: "grossCoveredWages"
                            ),
                            UsDeUnemploymentGetDeclarationsResponseUc8APagesItemRowsItem(
                                line: 1.1,
                                socialSecurityNumber: Nullable<String>.value("socialSecurityNumber"),
                                firstInitial: "firstInitial",
                                middleInitial: Nullable<String>.value("middleInitial"),
                                lastName: "lastName",
                                grossCoveredWages: "grossCoveredWages"
                            )
                        ],
                        line31: "line31"
                    )
                ],
                line32: "line32",
                line33: "line33"
            ),
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.usDeUnemploymentGet(
            request: .init(
                year: 1000000,
                quarter: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeGrossReceiptsGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "activity": "activity",
                  "grossReceipts": "grossReceipts",
                  "excludedReceipts": "excludedReceipts",
                  "deduction": "deduction",
                  "taxableReceipts": "taxableReceipts",
                  "rate": "rate",
                  "tax": "tax",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeGrossReceiptsGetDeclarationsResponse(
            from: "from",
            to: "to",
            activity: "activity",
            grossReceipts: "grossReceipts",
            excludedReceipts: "excludedReceipts",
            deduction: "deduction",
            taxableReceipts: "taxableReceipts",
            rate: "rate",
            tax: "tax",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.usDeGrossReceiptsGet(
            request: .init(
                period: "period",
                activity: .services
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeGrossReceiptsGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "activity": "activity",
                  "grossReceipts": "grossReceipts",
                  "excludedReceipts": "excludedReceipts",
                  "deduction": "deduction",
                  "taxableReceipts": "taxableReceipts",
                  "rate": "rate",
                  "tax": "tax",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeGrossReceiptsGetDeclarationsResponse(
            from: "from",
            to: "to",
            activity: "activity",
            grossReceipts: "grossReceipts",
            excludedReceipts: "excludedReceipts",
            deduction: "deduction",
            taxableReceipts: "taxableReceipts",
            rate: "rate",
            tax: "tax",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.usDeGrossReceiptsGet(
            request: .init(
                period: "period",
                activity: .services
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usStateSalesGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "states": [
                    {
                      "state": "state",
                      "documents": 1.1,
                      "net": "net"
                    }
                  ],
                  "withoutState": {
                    "documents": 1.1,
                    "net": "net"
                  },
                  "outsideUs": {
                    "documents": 1.1,
                    "net": "net"
                  },
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsStateSalesGetDeclarationsResponse(
            from: "from",
            to: "to",
            states: [
                UsStateSalesGetDeclarationsResponseStatesItem(
                    state: "state",
                    documents: 1.1,
                    net: "net"
                )
            ],
            withoutState: UsStateSalesGetDeclarationsResponseWithoutState(
                documents: 1.1,
                net: "net"
            ),
            outsideUs: UsStateSalesGetDeclarationsResponseOutsideUs(
                documents: 1.1,
                net: "net"
            ),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.usStateSalesGet(
            request: .init(
                from: CalendarDate("2026-07-01")!,
                to: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usStateSalesGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "states": [
                    {
                      "state": "state",
                      "documents": 1.1,
                      "net": "net"
                    },
                    {
                      "state": "state",
                      "documents": 1.1,
                      "net": "net"
                    }
                  ],
                  "withoutState": {
                    "documents": 1.1,
                    "net": "net"
                  },
                  "outsideUs": {
                    "documents": 1.1,
                    "net": "net"
                  },
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsStateSalesGetDeclarationsResponse(
            from: "from",
            to: "to",
            states: [
                UsStateSalesGetDeclarationsResponseStatesItem(
                    state: "state",
                    documents: 1.1,
                    net: "net"
                ),
                UsStateSalesGetDeclarationsResponseStatesItem(
                    state: "state",
                    documents: 1.1,
                    net: "net"
                )
            ],
            withoutState: UsStateSalesGetDeclarationsResponseWithoutState(
                documents: 1.1,
                net: "net"
            ),
            outsideUs: UsStateSalesGetDeclarationsResponseOutsideUs(
                documents: 1.1,
                net: "net"
            ),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.usStateSalesGet(
            request: .init(
                from: CalendarDate("2023-01-15")!,
                to: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usSalesTaxGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "jurisdictions": [
                    {
                      "jurisdiction": "jurisdiction",
                      "documents": 1.1,
                      "taxableSales": "taxableSales",
                      "exemptSales": "exemptSales",
                      "salesTax": "salesTax"
                    }
                  ],
                  "salesTax": "salesTax",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsSalesTaxGetDeclarationsResponse(
            from: "from",
            to: "to",
            jurisdictions: [
                UsSalesTaxGetDeclarationsResponseJurisdictionsItem(
                    jurisdiction: "jurisdiction",
                    documents: 1.1,
                    taxableSales: "taxableSales",
                    exemptSales: "exemptSales",
                    salesTax: "salesTax"
                )
            ],
            salesTax: "salesTax",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.usSalesTaxGet(
            request: .init(
                from: CalendarDate("2026-07-01")!,
                to: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usSalesTaxGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "jurisdictions": [
                    {
                      "jurisdiction": "jurisdiction",
                      "documents": 1.1,
                      "taxableSales": "taxableSales",
                      "exemptSales": "exemptSales",
                      "salesTax": "salesTax"
                    },
                    {
                      "jurisdiction": "jurisdiction",
                      "documents": 1.1,
                      "taxableSales": "taxableSales",
                      "exemptSales": "exemptSales",
                      "salesTax": "salesTax"
                    }
                  ],
                  "salesTax": "salesTax",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsSalesTaxGetDeclarationsResponse(
            from: "from",
            to: "to",
            jurisdictions: [
                UsSalesTaxGetDeclarationsResponseJurisdictionsItem(
                    jurisdiction: "jurisdiction",
                    documents: 1.1,
                    taxableSales: "taxableSales",
                    exemptSales: "exemptSales",
                    salesTax: "salesTax"
                ),
                UsSalesTaxGetDeclarationsResponseJurisdictionsItem(
                    jurisdiction: "jurisdiction",
                    documents: 1.1,
                    taxableSales: "taxableSales",
                    exemptSales: "exemptSales",
                    salesTax: "salesTax"
                )
            ],
            salesTax: "salesTax",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.usSalesTaxGet(
            request: .init(
                from: CalendarDate("2023-01-15")!,
                to: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeFranchiseTaxCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "authorizedShares": 1.1,
                  "authorizedSharesMethodTax": "authorizedSharesMethodTax",
                  "assumedPar": "assumedPar",
                  "assumedParValueCapital": "assumedParValueCapital",
                  "assumedNoParCapital": "assumedNoParCapital",
                  "assumedParValueCapitalMethodTax": "assumedParValueCapitalMethodTax",
                  "method": "authorized-shares",
                  "tax": "tax",
                  "annualReportFee": "annualReportFee"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeFranchiseTaxComputeDeclarationsResponse(
            authorizedShares: 1.1,
            authorizedSharesMethodTax: "authorizedSharesMethodTax",
            assumedPar: Nullable<String>.value("assumedPar"),
            assumedParValueCapital: Nullable<String>.value("assumedParValueCapital"),
            assumedNoParCapital: Nullable<String>.value("assumedNoParCapital"),
            assumedParValueCapitalMethodTax: Nullable<String>.value("assumedParValueCapitalMethodTax"),
            method: .authorizedShares,
            tax: "tax",
            annualReportFee: "annualReportFee"
        )
        let response = try await client.declarations.usDeFranchiseTaxCompute(
            request: .init(authorizedShares: [
                UsDeFranchiseTaxComputeDeclarationsRequestAuthorizedSharesItem(
                    shares: 1000000
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usDeFranchiseTaxCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "authorizedShares": 1.1,
                  "authorizedSharesMethodTax": "authorizedSharesMethodTax",
                  "assumedPar": "assumedPar",
                  "assumedParValueCapital": "assumedParValueCapital",
                  "assumedNoParCapital": "assumedNoParCapital",
                  "assumedParValueCapitalMethodTax": "assumedParValueCapitalMethodTax",
                  "method": "authorized-shares",
                  "tax": "tax",
                  "annualReportFee": "annualReportFee"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsDeFranchiseTaxComputeDeclarationsResponse(
            authorizedShares: 1.1,
            authorizedSharesMethodTax: "authorizedSharesMethodTax",
            assumedPar: Nullable<String>.value("assumedPar"),
            assumedParValueCapital: Nullable<String>.value("assumedParValueCapital"),
            assumedNoParCapital: Nullable<String>.value("assumedNoParCapital"),
            assumedParValueCapitalMethodTax: Nullable<String>.value("assumedParValueCapitalMethodTax"),
            method: .authorizedShares,
            tax: "tax",
            annualReportFee: "annualReportFee"
        )
        let response = try await client.declarations.usDeFranchiseTaxCompute(
            request: .init(authorizedShares: [
                UsDeFranchiseTaxComputeDeclarationsRequestAuthorizedSharesItem(
                    shares: 1000000
                ),
                UsDeFranchiseTaxComputeDeclarationsRequestAuthorizedSharesItem(
                    shares: 1000000
                )
            ]),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usWorkweeksList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "employees": [
                    {
                      "employeeId": "employeeId",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "workweekStart": "workweekStart",
                      "exempt": true,
                      "weeks": [
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2026-07-01",
                              "hours": "hours"
                            }
                          ]
                        }
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsWorkweeksListDeclarationsResponse(
            from: "from",
            to: "to",
            employees: [
                UsWorkweeksListDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    firstName: "firstName",
                    lastName: "lastName",
                    workweekStart: "workweekStart",
                    exempt: true,
                    weeks: [
                        UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2026-07-01")!,
                                    hours: "hours"
                                )
                            ]
                        )
                    ]
                )
            ],
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.usWorkweeksList(
            request: .init(
                from: CalendarDate("2026-07-01")!,
                to: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usWorkweeksList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "employees": [
                    {
                      "employeeId": "employeeId",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "workweekStart": "workweekStart",
                      "exempt": true,
                      "weeks": [
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            },
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            }
                          ]
                        },
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            },
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            }
                          ]
                        }
                      ]
                    },
                    {
                      "employeeId": "employeeId",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "workweekStart": "workweekStart",
                      "exempt": true,
                      "weeks": [
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            },
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            }
                          ]
                        },
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            },
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            }
                          ]
                        }
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsWorkweeksListDeclarationsResponse(
            from: "from",
            to: "to",
            employees: [
                UsWorkweeksListDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    firstName: "firstName",
                    lastName: "lastName",
                    workweekStart: "workweekStart",
                    exempt: true,
                    weeks: [
                        UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                ),
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                )
                            ]
                        ),
                        UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                ),
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                )
                            ]
                        )
                    ]
                ),
                UsWorkweeksListDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    firstName: "firstName",
                    lastName: "lastName",
                    workweekStart: "workweekStart",
                    exempt: true,
                    weeks: [
                        UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                ),
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                )
                            ]
                        ),
                        UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                ),
                                UsWorkweeksListDeclarationsResponseEmployeesItemWeeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                )
                            ]
                        )
                    ]
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.usWorkweeksList(
            request: .init(
                from: CalendarDate("2023-01-15")!,
                to: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usFlsaRecordsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "employees": [
                    {
                      "employeeId": "employeeId",
                      "code": "code",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "address": {
                        "street": null,
                        "city": null,
                        "subdivision": null,
                        "postalCode": null
                      },
                      "birthDate": "2026-07-01",
                      "sex": "M",
                      "occupation": "occupation",
                      "workweekStart": {
                        "day": "day",
                        "time": null
                      },
                      "exempt": true,
                      "workweeks": [
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2026-07-01",
                              "hours": "hours"
                            }
                          ],
                          "regularRate": null,
                          "straightTimeEarnings": null
                        }
                      ],
                      "payPeriods": [
                        {
                          "runId": "runId",
                          "periodStart": "periodStart",
                          "periodEnd": "periodEnd",
                          "payDate": "2026-07-01",
                          "basisOfPay": null,
                          "hoursWorked": null,
                          "regularPay": "regularPay",
                          "overtimePay": "overtimePay",
                          "overtimeHours": "overtimeHours",
                          "straightTimeEarnings": null,
                          "overtimePremium": null,
                          "additions": [
                            {
                              "name": "name",
                              "paymentType": null,
                              "amount": "amount",
                              "hours": null
                            }
                          ],
                          "deductions": [
                            {
                              "name": "name",
                              "amount": "amount"
                            }
                          ],
                          "totalWages": "totalWages"
                        }
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsFlsaRecordsListDeclarationsResponse(
            from: "from",
            to: "to",
            employees: [
                UsFlsaRecordsListDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    code: Nullable<String>.value("code"),
                    firstName: "firstName",
                    lastName: "lastName",
                    address: UsFlsaRecordsListDeclarationsResponseEmployeesItemAddress(
                        street: .null,
                        city: .null,
                        subdivision: .null,
                        postalCode: .null
                    ),
                    birthDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    sex: Nullable<UsFlsaRecordsListDeclarationsResponseEmployeesItemSex>.value(.m),
                    occupation: Nullable<String>.value("occupation"),
                    workweekStart: UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweekStart(
                        day: "day",
                        time: .null
                    ),
                    exempt: true,
                    workweeks: [
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2026-07-01")!,
                                    hours: "hours"
                                )
                            ],
                            regularRate: .null,
                            straightTimeEarnings: .null
                        )
                    ],
                    payPeriods: [
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItem(
                            runId: "runId",
                            periodStart: "periodStart",
                            periodEnd: "periodEnd",
                            payDate: CalendarDate("2026-07-01")!,
                            basisOfPay: .null,
                            hoursWorked: .null,
                            regularPay: "regularPay",
                            overtimePay: "overtimePay",
                            overtimeHours: "overtimeHours",
                            straightTimeEarnings: .null,
                            overtimePremium: .null,
                            additions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: .null,
                                    amount: "amount",
                                    hours: .null
                                )
                            ],
                            deductions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                )
                            ],
                            totalWages: "totalWages"
                        )
                    ]
                )
            ],
            warnings: [
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.usFlsaRecordsList(
            request: .init(
                from: CalendarDate("2026-07-01")!,
                to: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func usFlsaRecordsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "from": "from",
                  "to": "to",
                  "employees": [
                    {
                      "employeeId": "employeeId",
                      "code": "code",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "address": {
                        "street": "street",
                        "city": "city",
                        "subdivision": "subdivision",
                        "postalCode": "postalCode"
                      },
                      "birthDate": "2023-01-15",
                      "sex": "M",
                      "occupation": "occupation",
                      "workweekStart": {
                        "day": "day",
                        "time": "time"
                      },
                      "exempt": true,
                      "workweeks": [
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            },
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            }
                          ],
                          "regularRate": "regularRate",
                          "straightTimeEarnings": "straightTimeEarnings"
                        },
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            },
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            }
                          ],
                          "regularRate": "regularRate",
                          "straightTimeEarnings": "straightTimeEarnings"
                        }
                      ],
                      "payPeriods": [
                        {
                          "runId": "runId",
                          "periodStart": "periodStart",
                          "periodEnd": "periodEnd",
                          "payDate": "2023-01-15",
                          "basisOfPay": {
                            "salaryType": "salaryType",
                            "rate": "rate"
                          },
                          "hoursWorked": "hoursWorked",
                          "regularPay": "regularPay",
                          "overtimePay": "overtimePay",
                          "overtimeHours": "overtimeHours",
                          "straightTimeEarnings": "straightTimeEarnings",
                          "overtimePremium": "overtimePremium",
                          "additions": [
                            {
                              "name": "name",
                              "paymentType": "paymentType",
                              "amount": "amount",
                              "hours": "hours"
                            },
                            {
                              "name": "name",
                              "paymentType": "paymentType",
                              "amount": "amount",
                              "hours": "hours"
                            }
                          ],
                          "deductions": [
                            {
                              "name": "name",
                              "amount": "amount"
                            },
                            {
                              "name": "name",
                              "amount": "amount"
                            }
                          ],
                          "totalWages": "totalWages"
                        },
                        {
                          "runId": "runId",
                          "periodStart": "periodStart",
                          "periodEnd": "periodEnd",
                          "payDate": "2023-01-15",
                          "basisOfPay": {
                            "salaryType": "salaryType",
                            "rate": "rate"
                          },
                          "hoursWorked": "hoursWorked",
                          "regularPay": "regularPay",
                          "overtimePay": "overtimePay",
                          "overtimeHours": "overtimeHours",
                          "straightTimeEarnings": "straightTimeEarnings",
                          "overtimePremium": "overtimePremium",
                          "additions": [
                            {
                              "name": "name",
                              "paymentType": "paymentType",
                              "amount": "amount",
                              "hours": "hours"
                            },
                            {
                              "name": "name",
                              "paymentType": "paymentType",
                              "amount": "amount",
                              "hours": "hours"
                            }
                          ],
                          "deductions": [
                            {
                              "name": "name",
                              "amount": "amount"
                            },
                            {
                              "name": "name",
                              "amount": "amount"
                            }
                          ],
                          "totalWages": "totalWages"
                        }
                      ]
                    },
                    {
                      "employeeId": "employeeId",
                      "code": "code",
                      "firstName": "firstName",
                      "lastName": "lastName",
                      "address": {
                        "street": "street",
                        "city": "city",
                        "subdivision": "subdivision",
                        "postalCode": "postalCode"
                      },
                      "birthDate": "2023-01-15",
                      "sex": "M",
                      "occupation": "occupation",
                      "workweekStart": {
                        "day": "day",
                        "time": "time"
                      },
                      "exempt": true,
                      "workweeks": [
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            },
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            }
                          ],
                          "regularRate": "regularRate",
                          "straightTimeEarnings": "straightTimeEarnings"
                        },
                        {
                          "start": "start",
                          "end": "end",
                          "hours": "hours",
                          "overtimeHours": "overtimeHours",
                          "days": [
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            },
                            {
                              "date": "2023-01-15",
                              "hours": "hours"
                            }
                          ],
                          "regularRate": "regularRate",
                          "straightTimeEarnings": "straightTimeEarnings"
                        }
                      ],
                      "payPeriods": [
                        {
                          "runId": "runId",
                          "periodStart": "periodStart",
                          "periodEnd": "periodEnd",
                          "payDate": "2023-01-15",
                          "basisOfPay": {
                            "salaryType": "salaryType",
                            "rate": "rate"
                          },
                          "hoursWorked": "hoursWorked",
                          "regularPay": "regularPay",
                          "overtimePay": "overtimePay",
                          "overtimeHours": "overtimeHours",
                          "straightTimeEarnings": "straightTimeEarnings",
                          "overtimePremium": "overtimePremium",
                          "additions": [
                            {
                              "name": "name",
                              "paymentType": "paymentType",
                              "amount": "amount",
                              "hours": "hours"
                            },
                            {
                              "name": "name",
                              "paymentType": "paymentType",
                              "amount": "amount",
                              "hours": "hours"
                            }
                          ],
                          "deductions": [
                            {
                              "name": "name",
                              "amount": "amount"
                            },
                            {
                              "name": "name",
                              "amount": "amount"
                            }
                          ],
                          "totalWages": "totalWages"
                        },
                        {
                          "runId": "runId",
                          "periodStart": "periodStart",
                          "periodEnd": "periodEnd",
                          "payDate": "2023-01-15",
                          "basisOfPay": {
                            "salaryType": "salaryType",
                            "rate": "rate"
                          },
                          "hoursWorked": "hoursWorked",
                          "regularPay": "regularPay",
                          "overtimePay": "overtimePay",
                          "overtimeHours": "overtimeHours",
                          "straightTimeEarnings": "straightTimeEarnings",
                          "overtimePremium": "overtimePremium",
                          "additions": [
                            {
                              "name": "name",
                              "paymentType": "paymentType",
                              "amount": "amount",
                              "hours": "hours"
                            },
                            {
                              "name": "name",
                              "paymentType": "paymentType",
                              "amount": "amount",
                              "hours": "hours"
                            }
                          ],
                          "deductions": [
                            {
                              "name": "name",
                              "amount": "amount"
                            },
                            {
                              "name": "name",
                              "amount": "amount"
                            }
                          ],
                          "totalWages": "totalWages"
                        }
                      ]
                    }
                  ],
                  "warnings": [
                    "warnings",
                    "warnings"
                  ],
                  "source": "source"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = UsFlsaRecordsListDeclarationsResponse(
            from: "from",
            to: "to",
            employees: [
                UsFlsaRecordsListDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    code: Nullable<String>.value("code"),
                    firstName: "firstName",
                    lastName: "lastName",
                    address: UsFlsaRecordsListDeclarationsResponseEmployeesItemAddress(
                        street: Nullable<String>.value("street"),
                        city: Nullable<String>.value("city"),
                        subdivision: Nullable<String>.value("subdivision"),
                        postalCode: Nullable<String>.value("postalCode")
                    ),
                    birthDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    sex: Nullable<UsFlsaRecordsListDeclarationsResponseEmployeesItemSex>.value(.m),
                    occupation: Nullable<String>.value("occupation"),
                    workweekStart: UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweekStart(
                        day: "day",
                        time: Nullable<String>.value("time")
                    ),
                    exempt: true,
                    workweeks: [
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                )
                            ],
                            regularRate: Nullable<String>.value("regularRate"),
                            straightTimeEarnings: Nullable<String>.value("straightTimeEarnings")
                        ),
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                )
                            ],
                            regularRate: Nullable<String>.value("regularRate"),
                            straightTimeEarnings: Nullable<String>.value("straightTimeEarnings")
                        )
                    ],
                    payPeriods: [
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItem(
                            runId: "runId",
                            periodStart: "periodStart",
                            periodEnd: "periodEnd",
                            payDate: CalendarDate("2023-01-15")!,
                            basisOfPay: Nullable<UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay>.value(UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay(
                                salaryType: "salaryType",
                                rate: "rate"
                            )),
                            hoursWorked: Nullable<String>.value("hoursWorked"),
                            regularPay: "regularPay",
                            overtimePay: "overtimePay",
                            overtimeHours: "overtimeHours",
                            straightTimeEarnings: Nullable<String>.value("straightTimeEarnings"),
                            overtimePremium: Nullable<String>.value("overtimePremium"),
                            additions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: Nullable<String>.value("paymentType"),
                                    amount: "amount",
                                    hours: Nullable<String>.value("hours")
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: Nullable<String>.value("paymentType"),
                                    amount: "amount",
                                    hours: Nullable<String>.value("hours")
                                )
                            ],
                            deductions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                )
                            ],
                            totalWages: "totalWages"
                        ),
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItem(
                            runId: "runId",
                            periodStart: "periodStart",
                            periodEnd: "periodEnd",
                            payDate: CalendarDate("2023-01-15")!,
                            basisOfPay: Nullable<UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay>.value(UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay(
                                salaryType: "salaryType",
                                rate: "rate"
                            )),
                            hoursWorked: Nullable<String>.value("hoursWorked"),
                            regularPay: "regularPay",
                            overtimePay: "overtimePay",
                            overtimeHours: "overtimeHours",
                            straightTimeEarnings: Nullable<String>.value("straightTimeEarnings"),
                            overtimePremium: Nullable<String>.value("overtimePremium"),
                            additions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: Nullable<String>.value("paymentType"),
                                    amount: "amount",
                                    hours: Nullable<String>.value("hours")
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: Nullable<String>.value("paymentType"),
                                    amount: "amount",
                                    hours: Nullable<String>.value("hours")
                                )
                            ],
                            deductions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                )
                            ],
                            totalWages: "totalWages"
                        )
                    ]
                ),
                UsFlsaRecordsListDeclarationsResponseEmployeesItem(
                    employeeId: "employeeId",
                    code: Nullable<String>.value("code"),
                    firstName: "firstName",
                    lastName: "lastName",
                    address: UsFlsaRecordsListDeclarationsResponseEmployeesItemAddress(
                        street: Nullable<String>.value("street"),
                        city: Nullable<String>.value("city"),
                        subdivision: Nullable<String>.value("subdivision"),
                        postalCode: Nullable<String>.value("postalCode")
                    ),
                    birthDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    sex: Nullable<UsFlsaRecordsListDeclarationsResponseEmployeesItemSex>.value(.m),
                    occupation: Nullable<String>.value("occupation"),
                    workweekStart: UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweekStart(
                        day: "day",
                        time: Nullable<String>.value("time")
                    ),
                    exempt: true,
                    workweeks: [
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                )
                            ],
                            regularRate: Nullable<String>.value("regularRate"),
                            straightTimeEarnings: Nullable<String>.value("straightTimeEarnings")
                        ),
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItem(
                            start: "start",
                            end: "end",
                            hours: "hours",
                            overtimeHours: "overtimeHours",
                            days: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemWorkweeksItemDaysItem(
                                    date: CalendarDate("2023-01-15")!,
                                    hours: "hours"
                                )
                            ],
                            regularRate: Nullable<String>.value("regularRate"),
                            straightTimeEarnings: Nullable<String>.value("straightTimeEarnings")
                        )
                    ],
                    payPeriods: [
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItem(
                            runId: "runId",
                            periodStart: "periodStart",
                            periodEnd: "periodEnd",
                            payDate: CalendarDate("2023-01-15")!,
                            basisOfPay: Nullable<UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay>.value(UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay(
                                salaryType: "salaryType",
                                rate: "rate"
                            )),
                            hoursWorked: Nullable<String>.value("hoursWorked"),
                            regularPay: "regularPay",
                            overtimePay: "overtimePay",
                            overtimeHours: "overtimeHours",
                            straightTimeEarnings: Nullable<String>.value("straightTimeEarnings"),
                            overtimePremium: Nullable<String>.value("overtimePremium"),
                            additions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: Nullable<String>.value("paymentType"),
                                    amount: "amount",
                                    hours: Nullable<String>.value("hours")
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: Nullable<String>.value("paymentType"),
                                    amount: "amount",
                                    hours: Nullable<String>.value("hours")
                                )
                            ],
                            deductions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                )
                            ],
                            totalWages: "totalWages"
                        ),
                        UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItem(
                            runId: "runId",
                            periodStart: "periodStart",
                            periodEnd: "periodEnd",
                            payDate: CalendarDate("2023-01-15")!,
                            basisOfPay: Nullable<UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay>.value(UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemBasisOfPay(
                                salaryType: "salaryType",
                                rate: "rate"
                            )),
                            hoursWorked: Nullable<String>.value("hoursWorked"),
                            regularPay: "regularPay",
                            overtimePay: "overtimePay",
                            overtimeHours: "overtimeHours",
                            straightTimeEarnings: Nullable<String>.value("straightTimeEarnings"),
                            overtimePremium: Nullable<String>.value("overtimePremium"),
                            additions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: Nullable<String>.value("paymentType"),
                                    amount: "amount",
                                    hours: Nullable<String>.value("hours")
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemAdditionsItem(
                                    name: "name",
                                    paymentType: Nullable<String>.value("paymentType"),
                                    amount: "amount",
                                    hours: Nullable<String>.value("hours")
                                )
                            ],
                            deductions: [
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                ),
                                UsFlsaRecordsListDeclarationsResponseEmployeesItemPayPeriodsItemDeductionsItem(
                                    name: "name",
                                    amount: "amount"
                                )
                            ],
                            totalWages: "totalWages"
                        )
                    ]
                )
            ],
            warnings: [
                "warnings",
                "warnings"
            ],
            source: "source"
        )
        let response = try await client.declarations.usFlsaRecordsList(
            request: .init(
                from: CalendarDate("2023-01-15")!,
                to: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func configsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "companyCountry": "companyCountry",
                  "rows": [
                    {
                      "system": "system",
                      "country": "country",
                      "title": "title",
                      "fields": [
                        {
                          "key": "key",
                          "kind": "text"
                        }
                      ],
                      "endpoints": [
                        {
                          "name": "name"
                        }
                      ],
                      "values": {
                        "key": "value"
                      },
                      "acceptsCertificate": true
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ConfigsListDeclarationsResponse(
            companyCountry: "companyCountry",
            rows: [
                ConfigsListDeclarationsResponseRowsItem(
                    system: "system",
                    country: "country",
                    title: "title",
                    fields: [
                        ConfigsListDeclarationsResponseRowsItemFieldsItem(
                            key: "key",
                            kind: .text
                        )
                    ],
                    endpoints: Optional([
                        ConfigsListDeclarationsResponseRowsItemEndpointsItem(
                            name: "name"
                        )
                    ]),
                    values: [
                        "key": "value"
                    ],
                    acceptsCertificate: true
                )
            ]
        )
        let response = try await client.declarations.configsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func configsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "companyCountry": "companyCountry",
                  "rows": [
                    {
                      "system": "system",
                      "country": "country",
                      "title": "title",
                      "fields": [
                        {
                          "key": "key",
                          "label": "label",
                          "kind": "text",
                          "multiline": true,
                          "options": [
                            "options",
                            "options"
                          ],
                          "companyField": "companyField"
                        },
                        {
                          "key": "key",
                          "label": "label",
                          "kind": "text",
                          "multiline": true,
                          "options": [
                            "options",
                            "options"
                          ],
                          "companyField": "companyField"
                        }
                      ],
                      "endpoints": [
                        {
                          "name": "name",
                          "test": "test",
                          "production": "production"
                        },
                        {
                          "name": "name",
                          "test": "test",
                          "production": "production"
                        }
                      ],
                      "values": {
                        "values": "values"
                      },
                      "acceptsCertificate": true
                    },
                    {
                      "system": "system",
                      "country": "country",
                      "title": "title",
                      "fields": [
                        {
                          "key": "key",
                          "label": "label",
                          "kind": "text",
                          "multiline": true,
                          "options": [
                            "options",
                            "options"
                          ],
                          "companyField": "companyField"
                        },
                        {
                          "key": "key",
                          "label": "label",
                          "kind": "text",
                          "multiline": true,
                          "options": [
                            "options",
                            "options"
                          ],
                          "companyField": "companyField"
                        }
                      ],
                      "endpoints": [
                        {
                          "name": "name",
                          "test": "test",
                          "production": "production"
                        },
                        {
                          "name": "name",
                          "test": "test",
                          "production": "production"
                        }
                      ],
                      "values": {
                        "values": "values"
                      },
                      "acceptsCertificate": true
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ConfigsListDeclarationsResponse(
            companyCountry: "companyCountry",
            rows: [
                ConfigsListDeclarationsResponseRowsItem(
                    system: "system",
                    country: "country",
                    title: "title",
                    fields: [
                        ConfigsListDeclarationsResponseRowsItemFieldsItem(
                            key: "key",
                            label: Optional("label"),
                            kind: .text,
                            multiline: Optional(true),
                            options: Optional([
                                "options",
                                "options"
                            ]),
                            companyField: Optional("companyField")
                        ),
                        ConfigsListDeclarationsResponseRowsItemFieldsItem(
                            key: "key",
                            label: Optional("label"),
                            kind: .text,
                            multiline: Optional(true),
                            options: Optional([
                                "options",
                                "options"
                            ]),
                            companyField: Optional("companyField")
                        )
                    ],
                    endpoints: Optional([
                        ConfigsListDeclarationsResponseRowsItemEndpointsItem(
                            name: "name",
                            test: Optional("test"),
                            production: Optional("production")
                        ),
                        ConfigsListDeclarationsResponseRowsItemEndpointsItem(
                            name: "name",
                            test: Optional("test"),
                            production: Optional("production")
                        )
                    ]),
                    values: [
                        "values": "values"
                    ],
                    acceptsCertificate: true
                ),
                ConfigsListDeclarationsResponseRowsItem(
                    system: "system",
                    country: "country",
                    title: "title",
                    fields: [
                        ConfigsListDeclarationsResponseRowsItemFieldsItem(
                            key: "key",
                            label: Optional("label"),
                            kind: .text,
                            multiline: Optional(true),
                            options: Optional([
                                "options",
                                "options"
                            ]),
                            companyField: Optional("companyField")
                        ),
                        ConfigsListDeclarationsResponseRowsItemFieldsItem(
                            key: "key",
                            label: Optional("label"),
                            kind: .text,
                            multiline: Optional(true),
                            options: Optional([
                                "options",
                                "options"
                            ]),
                            companyField: Optional("companyField")
                        )
                    ],
                    endpoints: Optional([
                        ConfigsListDeclarationsResponseRowsItemEndpointsItem(
                            name: "name",
                            test: Optional("test"),
                            production: Optional("production")
                        ),
                        ConfigsListDeclarationsResponseRowsItemEndpointsItem(
                            name: "name",
                            test: Optional("test"),
                            production: Optional("production")
                        )
                    ]),
                    values: [
                        "values": "values"
                    ],
                    acceptsCertificate: true
                )
            ]
        )
        let response = try await client.declarations.configsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func configsUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "system": "system",
                  "country": "country",
                  "title": "title",
                  "fields": [
                    {
                      "key": "key",
                      "label": "label",
                      "kind": "text",
                      "multiline": true,
                      "options": [
                        "options"
                      ],
                      "companyField": "companyField"
                    }
                  ],
                  "endpoints": [
                    {
                      "name": "name",
                      "test": "test",
                      "production": "production"
                    }
                  ],
                  "values": {
                    "key": "value"
                  },
                  "acceptsCertificate": true
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ConfigsUpdateDeclarationsResponse(
            system: "system",
            country: "country",
            title: "title",
            fields: [
                ConfigsUpdateDeclarationsResponseFieldsItem(
                    key: "key",
                    label: Optional("label"),
                    kind: .text,
                    multiline: Optional(true),
                    options: Optional([
                        "options"
                    ]),
                    companyField: Optional("companyField")
                )
            ],
            endpoints: Optional([
                ConfigsUpdateDeclarationsResponseEndpointsItem(
                    name: "name",
                    test: Optional("test"),
                    production: Optional("production")
                )
            ]),
            values: [
                "key": "value"
            ],
            acceptsCertificate: true
        )
        let response = try await client.declarations.configsUpdate(
            request: .init(
                system: "system",
                config: [
                    "key": "value"
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func configsUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "system": "system",
                  "country": "country",
                  "title": "title",
                  "fields": [
                    {
                      "key": "key",
                      "label": "label",
                      "kind": "text",
                      "multiline": true,
                      "options": [
                        "options",
                        "options"
                      ],
                      "companyField": "companyField"
                    },
                    {
                      "key": "key",
                      "label": "label",
                      "kind": "text",
                      "multiline": true,
                      "options": [
                        "options",
                        "options"
                      ],
                      "companyField": "companyField"
                    }
                  ],
                  "endpoints": [
                    {
                      "name": "name",
                      "test": "test",
                      "production": "production"
                    },
                    {
                      "name": "name",
                      "test": "test",
                      "production": "production"
                    }
                  ],
                  "values": {
                    "values": "values"
                  },
                  "acceptsCertificate": true
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ConfigsUpdateDeclarationsResponse(
            system: "system",
            country: "country",
            title: "title",
            fields: [
                ConfigsUpdateDeclarationsResponseFieldsItem(
                    key: "key",
                    label: Optional("label"),
                    kind: .text,
                    multiline: Optional(true),
                    options: Optional([
                        "options",
                        "options"
                    ]),
                    companyField: Optional("companyField")
                ),
                ConfigsUpdateDeclarationsResponseFieldsItem(
                    key: "key",
                    label: Optional("label"),
                    kind: .text,
                    multiline: Optional(true),
                    options: Optional([
                        "options",
                        "options"
                    ]),
                    companyField: Optional("companyField")
                )
            ],
            endpoints: Optional([
                ConfigsUpdateDeclarationsResponseEndpointsItem(
                    name: "name",
                    test: Optional("test"),
                    production: Optional("production")
                ),
                ConfigsUpdateDeclarationsResponseEndpointsItem(
                    name: "name",
                    test: Optional("test"),
                    production: Optional("production")
                )
            ]),
            values: [
                "values": "values"
            ],
            acceptsCertificate: true
        )
        let response = try await client.declarations.configsUpdate(
            request: .init(
                system: "x",
                config: [
                    "config": "config"
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func certificatesUpload1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2026-07-01T09:30:00Z"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CertificatesUploadDeclarationsResponse(
            rows: [
                CertificatesUploadDeclarationsResponseRowsItem(
                    id: "id",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.declarations.certificatesUpload(
            request: .init(
                system: "system",
                fileName: "fileName",
                content: "content"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func certificatesUpload2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2024-01-15T09:30:00Z"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CertificatesUploadDeclarationsResponse(
            rows: [
                CertificatesUploadDeclarationsResponseRowsItem(
                    id: "x",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                CertificatesUploadDeclarationsResponseRowsItem(
                    id: "x",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.declarations.certificatesUpload(
            request: .init(
                system: "x",
                fileName: "x",
                content: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func certificatesList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2026-07-01T09:30:00Z"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CertificatesListDeclarationsResponse(
            rows: [
                CertificatesListDeclarationsResponseRowsItem(
                    id: "id",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.declarations.certificatesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func certificatesList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2024-01-15T09:30:00Z"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CertificatesListDeclarationsResponse(
            rows: [
                CertificatesListDeclarationsResponseRowsItem(
                    id: "x",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                CertificatesListDeclarationsResponseRowsItem(
                    id: "x",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.declarations.certificatesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func certificatesDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2026-07-01T09:30:00Z"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CertificatesDeleteDeclarationsResponse(
            rows: [
                CertificatesDeleteDeclarationsResponseRowsItem(
                    id: "id",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.declarations.certificatesDelete(
            request: .init(
                system: "system",
                fieldKey: .certificate
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func certificatesDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "system": "system",
                      "fieldKey": "fieldKey",
                      "fileName": "fileName",
                      "format": "pem",
                      "fingerprint": "fingerprint",
                      "subject": "subject",
                      "issuer": "issuer",
                      "notBefore": "notBefore",
                      "notAfter": "notAfter",
                      "sha256": "sha256",
                      "health": "ok",
                      "daysLeft": 1000000,
                      "uploadedAt": "2024-01-15T09:30:00Z"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = CertificatesDeleteDeclarationsResponse(
            rows: [
                CertificatesDeleteDeclarationsResponseRowsItem(
                    id: "x",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                CertificatesDeleteDeclarationsResponseRowsItem(
                    id: "x",
                    system: "system",
                    fieldKey: "fieldKey",
                    fileName: "fileName",
                    format: .pem,
                    fingerprint: Nullable<String>.value("fingerprint"),
                    subject: Nullable<String>.value("subject"),
                    issuer: Nullable<String>.value("issuer"),
                    notBefore: Nullable<String>.value("notBefore"),
                    notAfter: Nullable<String>.value("notAfter"),
                    sha256: "sha256",
                    health: .ok,
                    daysLeft: Nullable<Int64>.value(1000000),
                    uploadedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )
            ]
        )
        let response = try await client.declarations.certificatesDelete(
            request: .init(
                system: "x",
                fieldKey: .certificate
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func automationList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "ruleKey": "ruleKey",
                      "title": "title",
                      "country": "country",
                      "system": "system",
                      "enabled": true,
                      "applies": true,
                      "configured": true,
                      "certificate": "ok",
                      "environment": "test"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationListDeclarationsResponse(
            rows: [
                AutomationListDeclarationsResponseRowsItem(
                    ruleKey: "ruleKey",
                    title: "title",
                    country: "country",
                    system: "system",
                    enabled: true,
                    applies: true,
                    configured: true,
                    certificate: .ok,
                    environment: .test
                )
            ]
        )
        let response = try await client.declarations.automationList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func automationList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "ruleKey": "ruleKey",
                      "title": "title",
                      "country": "country",
                      "system": "system",
                      "enabled": true,
                      "applies": true,
                      "configured": true,
                      "certificate": "ok",
                      "environment": "test"
                    },
                    {
                      "ruleKey": "ruleKey",
                      "title": "title",
                      "country": "country",
                      "system": "system",
                      "enabled": true,
                      "applies": true,
                      "configured": true,
                      "certificate": "ok",
                      "environment": "test"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationListDeclarationsResponse(
            rows: [
                AutomationListDeclarationsResponseRowsItem(
                    ruleKey: "ruleKey",
                    title: "title",
                    country: "country",
                    system: "system",
                    enabled: true,
                    applies: true,
                    configured: true,
                    certificate: .ok,
                    environment: .test
                ),
                AutomationListDeclarationsResponseRowsItem(
                    ruleKey: "ruleKey",
                    title: "title",
                    country: "country",
                    system: "system",
                    enabled: true,
                    applies: true,
                    configured: true,
                    certificate: .ok,
                    environment: .test
                )
            ]
        )
        let response = try await client.declarations.automationList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func automationUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "ruleKey": "ruleKey",
                      "title": "title",
                      "country": "country",
                      "system": "system",
                      "enabled": true,
                      "applies": true,
                      "configured": true,
                      "certificate": "ok",
                      "environment": "test"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationUpdateDeclarationsResponse(
            rows: [
                AutomationUpdateDeclarationsResponseRowsItem(
                    ruleKey: "ruleKey",
                    title: "title",
                    country: "country",
                    system: "system",
                    enabled: true,
                    applies: true,
                    configured: true,
                    certificate: .ok,
                    environment: .test
                )
            ]
        )
        let response = try await client.declarations.automationUpdate(
            request: .init(
                ruleKey: "ruleKey",
                enabled: true
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func automationUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "ruleKey": "ruleKey",
                      "title": "title",
                      "country": "country",
                      "system": "system",
                      "enabled": true,
                      "applies": true,
                      "configured": true,
                      "certificate": "ok",
                      "environment": "test"
                    },
                    {
                      "ruleKey": "ruleKey",
                      "title": "title",
                      "country": "country",
                      "system": "system",
                      "enabled": true,
                      "applies": true,
                      "configured": true,
                      "certificate": "ok",
                      "environment": "test"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = AutomationUpdateDeclarationsResponse(
            rows: [
                AutomationUpdateDeclarationsResponseRowsItem(
                    ruleKey: "ruleKey",
                    title: "title",
                    country: "country",
                    system: "system",
                    enabled: true,
                    applies: true,
                    configured: true,
                    certificate: .ok,
                    environment: .test
                ),
                AutomationUpdateDeclarationsResponseRowsItem(
                    ruleKey: "ruleKey",
                    title: "title",
                    country: "country",
                    system: "system",
                    enabled: true,
                    applies: true,
                    configured: true,
                    certificate: .ok,
                    environment: .test
                )
            ]
        )
        let response = try await client.declarations.automationUpdate(
            request: .init(
                ruleKey: "x",
                enabled: true
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsRetry1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "obligation": "obligation",
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "variant": "variant",
                  "status": "generated",
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "externalRef": "externalRef",
                  "message": "message",
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "documentKey": "documentKey",
                  "amendment": 1000000,
                  "authorityRef": "authorityRef",
                  "correctionInput": {
                    "reason": "reason",
                    "reasonCode": "reasonCode",
                    "authorityReference": "authorityReference",
                    "discoveredOn": "discoveredOn"
                  },
                  "origin": "origin",
                  "transportSystem": "transportSystem",
                  "environment": "test",
                  "submittedAt": "2026-07-01T09:30:00Z",
                  "acceptedAt": "2026-07-01T09:30:00Z",
                  "rejectedAt": "2026-07-01T09:30:00Z",
                  "checkedAt": "2026-07-01T09:30:00Z",
                  "nextCheckAt": "2026-07-01T09:30:00Z",
                  "attempts": 1000000,
                  "deliveryError": "deliveryError",
                  "confirmationPending": true,
                  "sentSha256": "sentSha256",
                  "certificateFingerprint": "certificateFingerprint",
                  "submittedByActorType": "submittedByActorType",
                  "submittedByActorId": "submittedByActorId",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsRetryDeclarationsResponse(
            id: "id",
            obligation: "obligation",
            periodYear: 1000000,
            periodMonth: Nullable<Int64>.value(1000000),
            variant: Nullable<String>.value("variant"),
            status: .generated,
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            externalRef: Nullable<String>.value("externalRef"),
            message: Nullable<String>.value("message"),
            ruleKey: Nullable<String>.value("ruleKey"),
            period: Nullable<String>.value("period"),
            documentKey: Nullable<String>.value("documentKey"),
            amendment: 1000000,
            authorityRef: Nullable<String>.value("authorityRef"),
            correctionInput: Nullable<SubmissionsRetryDeclarationsResponseCorrectionInput>.value(SubmissionsRetryDeclarationsResponseCorrectionInput(
                reason: Optional("reason"),
                reasonCode: Optional("reasonCode"),
                authorityReference: Optional("authorityReference"),
                discoveredOn: Optional("discoveredOn")
            )),
            origin: "origin",
            transportSystem: Nullable<String>.value("transportSystem"),
            environment: Nullable<SubmissionsRetryDeclarationsResponseEnvironment>.value(.test),
            submittedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            acceptedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            rejectedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            checkedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            nextCheckAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            attempts: 1000000,
            deliveryError: Nullable<String>.value("deliveryError"),
            confirmationPending: true,
            sentSha256: Nullable<String>.value("sentSha256"),
            certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
            submittedByActorType: Nullable<String>.value("submittedByActorType"),
            submittedByActorId: Nullable<String>.value("submittedByActorId"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.declarations.submissionsRetry(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsRetry2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "obligation": "obligation",
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "variant": "variant",
                  "status": "generated",
                  "fileName": "fileName",
                  "fileId": "x",
                  "externalRef": "externalRef",
                  "message": "message",
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "documentKey": "documentKey",
                  "amendment": 1000000,
                  "authorityRef": "authorityRef",
                  "correctionInput": {
                    "reason": "reason",
                    "reasonCode": "reasonCode",
                    "authorityReference": "authorityReference",
                    "discoveredOn": "discoveredOn"
                  },
                  "origin": "origin",
                  "transportSystem": "transportSystem",
                  "environment": "test",
                  "submittedAt": "2024-01-15T09:30:00Z",
                  "acceptedAt": "2024-01-15T09:30:00Z",
                  "rejectedAt": "2024-01-15T09:30:00Z",
                  "checkedAt": "2024-01-15T09:30:00Z",
                  "nextCheckAt": "2024-01-15T09:30:00Z",
                  "attempts": 1000000,
                  "deliveryError": "deliveryError",
                  "confirmationPending": true,
                  "sentSha256": "sentSha256",
                  "certificateFingerprint": "certificateFingerprint",
                  "submittedByActorType": "submittedByActorType",
                  "submittedByActorId": "submittedByActorId",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsRetryDeclarationsResponse(
            id: "x",
            obligation: "obligation",
            periodYear: 1000000,
            periodMonth: Nullable<Int64>.value(1000000),
            variant: Nullable<String>.value("variant"),
            status: .generated,
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            externalRef: Nullable<String>.value("externalRef"),
            message: Nullable<String>.value("message"),
            ruleKey: Nullable<String>.value("ruleKey"),
            period: Nullable<String>.value("period"),
            documentKey: Nullable<String>.value("documentKey"),
            amendment: 1000000,
            authorityRef: Nullable<String>.value("authorityRef"),
            correctionInput: Nullable<SubmissionsRetryDeclarationsResponseCorrectionInput>.value(SubmissionsRetryDeclarationsResponseCorrectionInput(
                reason: Optional("reason"),
                reasonCode: Optional("reasonCode"),
                authorityReference: Optional("authorityReference"),
                discoveredOn: Optional("discoveredOn")
            )),
            origin: "origin",
            transportSystem: Nullable<String>.value("transportSystem"),
            environment: Nullable<SubmissionsRetryDeclarationsResponseEnvironment>.value(.test),
            submittedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            rejectedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            checkedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            nextCheckAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            attempts: 1000000,
            deliveryError: Nullable<String>.value("deliveryError"),
            confirmationPending: true,
            sentSha256: Nullable<String>.value("sentSha256"),
            certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
            submittedByActorType: Nullable<String>.value("submittedByActorType"),
            submittedByActorId: Nullable<String>.value("submittedByActorId"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.declarations.submissionsRetry(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsConfirm1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "obligation": "obligation",
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "variant": "variant",
                  "status": "generated",
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "externalRef": "externalRef",
                  "message": "message",
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "documentKey": "documentKey",
                  "amendment": 1000000,
                  "authorityRef": "authorityRef",
                  "correctionInput": {
                    "reason": "reason",
                    "reasonCode": "reasonCode",
                    "authorityReference": "authorityReference",
                    "discoveredOn": "discoveredOn"
                  },
                  "origin": "origin",
                  "transportSystem": "transportSystem",
                  "environment": "test",
                  "submittedAt": "2026-07-01T09:30:00Z",
                  "acceptedAt": "2026-07-01T09:30:00Z",
                  "rejectedAt": "2026-07-01T09:30:00Z",
                  "checkedAt": "2026-07-01T09:30:00Z",
                  "nextCheckAt": "2026-07-01T09:30:00Z",
                  "attempts": 1000000,
                  "deliveryError": "deliveryError",
                  "confirmationPending": true,
                  "sentSha256": "sentSha256",
                  "certificateFingerprint": "certificateFingerprint",
                  "submittedByActorType": "submittedByActorType",
                  "submittedByActorId": "submittedByActorId",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsConfirmDeclarationsResponse(
            id: "id",
            obligation: "obligation",
            periodYear: 1000000,
            periodMonth: Nullable<Int64>.value(1000000),
            variant: Nullable<String>.value("variant"),
            status: .generated,
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            externalRef: Nullable<String>.value("externalRef"),
            message: Nullable<String>.value("message"),
            ruleKey: Nullable<String>.value("ruleKey"),
            period: Nullable<String>.value("period"),
            documentKey: Nullable<String>.value("documentKey"),
            amendment: 1000000,
            authorityRef: Nullable<String>.value("authorityRef"),
            correctionInput: Nullable<SubmissionsConfirmDeclarationsResponseCorrectionInput>.value(SubmissionsConfirmDeclarationsResponseCorrectionInput(
                reason: Optional("reason"),
                reasonCode: Optional("reasonCode"),
                authorityReference: Optional("authorityReference"),
                discoveredOn: Optional("discoveredOn")
            )),
            origin: "origin",
            transportSystem: Nullable<String>.value("transportSystem"),
            environment: Nullable<SubmissionsConfirmDeclarationsResponseEnvironment>.value(.test),
            submittedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            acceptedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            rejectedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            checkedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            nextCheckAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            attempts: 1000000,
            deliveryError: Nullable<String>.value("deliveryError"),
            confirmationPending: true,
            sentSha256: Nullable<String>.value("sentSha256"),
            certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
            submittedByActorType: Nullable<String>.value("submittedByActorType"),
            submittedByActorId: Nullable<String>.value("submittedByActorId"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.declarations.submissionsConfirm(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsConfirm2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "obligation": "obligation",
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "variant": "variant",
                  "status": "generated",
                  "fileName": "fileName",
                  "fileId": "x",
                  "externalRef": "externalRef",
                  "message": "message",
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "documentKey": "documentKey",
                  "amendment": 1000000,
                  "authorityRef": "authorityRef",
                  "correctionInput": {
                    "reason": "reason",
                    "reasonCode": "reasonCode",
                    "authorityReference": "authorityReference",
                    "discoveredOn": "discoveredOn"
                  },
                  "origin": "origin",
                  "transportSystem": "transportSystem",
                  "environment": "test",
                  "submittedAt": "2024-01-15T09:30:00Z",
                  "acceptedAt": "2024-01-15T09:30:00Z",
                  "rejectedAt": "2024-01-15T09:30:00Z",
                  "checkedAt": "2024-01-15T09:30:00Z",
                  "nextCheckAt": "2024-01-15T09:30:00Z",
                  "attempts": 1000000,
                  "deliveryError": "deliveryError",
                  "confirmationPending": true,
                  "sentSha256": "sentSha256",
                  "certificateFingerprint": "certificateFingerprint",
                  "submittedByActorType": "submittedByActorType",
                  "submittedByActorId": "submittedByActorId",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsConfirmDeclarationsResponse(
            id: "x",
            obligation: "obligation",
            periodYear: 1000000,
            periodMonth: Nullable<Int64>.value(1000000),
            variant: Nullable<String>.value("variant"),
            status: .generated,
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            externalRef: Nullable<String>.value("externalRef"),
            message: Nullable<String>.value("message"),
            ruleKey: Nullable<String>.value("ruleKey"),
            period: Nullable<String>.value("period"),
            documentKey: Nullable<String>.value("documentKey"),
            amendment: 1000000,
            authorityRef: Nullable<String>.value("authorityRef"),
            correctionInput: Nullable<SubmissionsConfirmDeclarationsResponseCorrectionInput>.value(SubmissionsConfirmDeclarationsResponseCorrectionInput(
                reason: Optional("reason"),
                reasonCode: Optional("reasonCode"),
                authorityReference: Optional("authorityReference"),
                discoveredOn: Optional("discoveredOn")
            )),
            origin: "origin",
            transportSystem: Nullable<String>.value("transportSystem"),
            environment: Nullable<SubmissionsConfirmDeclarationsResponseEnvironment>.value(.test),
            submittedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            rejectedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            checkedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            nextCheckAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            attempts: 1000000,
            deliveryError: Nullable<String>.value("deliveryError"),
            confirmationPending: true,
            sentSha256: Nullable<String>.value("sentSha256"),
            certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
            submittedByActorType: Nullable<String>.value("submittedByActorType"),
            submittedByActorId: Nullable<String>.value("submittedByActorId"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.declarations.submissionsConfirm(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsCorrectionPreview1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "needed": true,
                  "changeCount": 1000000,
                  "changes": [
                    {
                      "field": "field",
                      "line": 1000000,
                      "filed": "filed",
                      "current": "current"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsCorrectionPreviewDeclarationsResponse(
            needed: true,
            changeCount: 1000000,
            changes: [
                SubmissionsCorrectionPreviewDeclarationsResponseChangesItem(
                    field: Nullable<String>.value("field"),
                    line: Nullable<Int64>.value(1000000),
                    filed: Nullable<String>.value("filed"),
                    current: Nullable<String>.value("current")
                )
            ]
        )
        let response = try await client.declarations.submissionsCorrectionPreview(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsCorrectionPreview2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "needed": true,
                  "changeCount": 1000000,
                  "changes": [
                    {
                      "field": "field",
                      "line": 1000000,
                      "filed": "filed",
                      "current": "current"
                    },
                    {
                      "field": "field",
                      "line": 1000000,
                      "filed": "filed",
                      "current": "current"
                    }
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsCorrectionPreviewDeclarationsResponse(
            needed: true,
            changeCount: 1000000,
            changes: [
                SubmissionsCorrectionPreviewDeclarationsResponseChangesItem(
                    field: Nullable<String>.value("field"),
                    line: Nullable<Int64>.value(1000000),
                    filed: Nullable<String>.value("filed"),
                    current: Nullable<String>.value("current")
                ),
                SubmissionsCorrectionPreviewDeclarationsResponseChangesItem(
                    field: Nullable<String>.value("field"),
                    line: Nullable<Int64>.value(1000000),
                    filed: Nullable<String>.value("filed"),
                    current: Nullable<String>.value("current")
                )
            ]
        )
        let response = try await client.declarations.submissionsCorrectionPreview(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "obligation": "obligation",
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "variant": "variant",
                  "status": "generated",
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "externalRef": "externalRef",
                  "message": "message",
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "documentKey": "documentKey",
                  "amendment": 1000000,
                  "authorityRef": "authorityRef",
                  "correctionInput": {
                    "reason": "reason",
                    "reasonCode": "reasonCode",
                    "authorityReference": "authorityReference",
                    "discoveredOn": "discoveredOn"
                  },
                  "origin": "origin",
                  "transportSystem": "transportSystem",
                  "environment": "test",
                  "submittedAt": "2026-07-01T09:30:00Z",
                  "acceptedAt": "2026-07-01T09:30:00Z",
                  "rejectedAt": "2026-07-01T09:30:00Z",
                  "checkedAt": "2026-07-01T09:30:00Z",
                  "nextCheckAt": "2026-07-01T09:30:00Z",
                  "attempts": 1000000,
                  "deliveryError": "deliveryError",
                  "confirmationPending": true,
                  "sentSha256": "sentSha256",
                  "certificateFingerprint": "certificateFingerprint",
                  "submittedByActorType": "submittedByActorType",
                  "submittedByActorId": "submittedByActorId",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "warnings": [
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsCreateDeclarationsResponse(
            id: "id",
            obligation: "obligation",
            periodYear: 1000000,
            periodMonth: Nullable<Int64>.value(1000000),
            variant: Nullable<String>.value("variant"),
            status: .generated,
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            externalRef: Nullable<String>.value("externalRef"),
            message: Nullable<String>.value("message"),
            ruleKey: Nullable<String>.value("ruleKey"),
            period: Nullable<String>.value("period"),
            documentKey: Nullable<String>.value("documentKey"),
            amendment: 1000000,
            authorityRef: Nullable<String>.value("authorityRef"),
            correctionInput: Nullable<SubmissionsCreateDeclarationsResponseCorrectionInput>.value(SubmissionsCreateDeclarationsResponseCorrectionInput(
                reason: Optional("reason"),
                reasonCode: Optional("reasonCode"),
                authorityReference: Optional("authorityReference"),
                discoveredOn: Optional("discoveredOn")
            )),
            origin: "origin",
            transportSystem: Nullable<String>.value("transportSystem"),
            environment: Nullable<SubmissionsCreateDeclarationsResponseEnvironment>.value(.test),
            submittedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            acceptedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            rejectedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            checkedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            nextCheckAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            attempts: 1000000,
            deliveryError: Nullable<String>.value("deliveryError"),
            confirmationPending: true,
            sentSha256: Nullable<String>.value("sentSha256"),
            certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
            submittedByActorType: Nullable<String>.value("submittedByActorType"),
            submittedByActorId: Nullable<String>.value("submittedByActorId"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.declarations.submissionsCreate(
            request: .init(
                obligation: .ltIsaf,
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "obligation": "obligation",
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "variant": "variant",
                  "status": "generated",
                  "fileName": "fileName",
                  "fileId": "x",
                  "externalRef": "externalRef",
                  "message": "message",
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "documentKey": "documentKey",
                  "amendment": 1000000,
                  "authorityRef": "authorityRef",
                  "correctionInput": {
                    "reason": "reason",
                    "reasonCode": "reasonCode",
                    "authorityReference": "authorityReference",
                    "discoveredOn": "discoveredOn"
                  },
                  "origin": "origin",
                  "transportSystem": "transportSystem",
                  "environment": "test",
                  "submittedAt": "2024-01-15T09:30:00Z",
                  "acceptedAt": "2024-01-15T09:30:00Z",
                  "rejectedAt": "2024-01-15T09:30:00Z",
                  "checkedAt": "2024-01-15T09:30:00Z",
                  "nextCheckAt": "2024-01-15T09:30:00Z",
                  "attempts": 1000000,
                  "deliveryError": "deliveryError",
                  "confirmationPending": true,
                  "sentSha256": "sentSha256",
                  "certificateFingerprint": "certificateFingerprint",
                  "submittedByActorType": "submittedByActorType",
                  "submittedByActorId": "submittedByActorId",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "warnings": [
                    "warnings",
                    "warnings"
                  ]
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsCreateDeclarationsResponse(
            id: "x",
            obligation: "obligation",
            periodYear: 1000000,
            periodMonth: Nullable<Int64>.value(1000000),
            variant: Nullable<String>.value("variant"),
            status: .generated,
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            externalRef: Nullable<String>.value("externalRef"),
            message: Nullable<String>.value("message"),
            ruleKey: Nullable<String>.value("ruleKey"),
            period: Nullable<String>.value("period"),
            documentKey: Nullable<String>.value("documentKey"),
            amendment: 1000000,
            authorityRef: Nullable<String>.value("authorityRef"),
            correctionInput: Nullable<SubmissionsCreateDeclarationsResponseCorrectionInput>.value(SubmissionsCreateDeclarationsResponseCorrectionInput(
                reason: Optional("reason"),
                reasonCode: Optional("reasonCode"),
                authorityReference: Optional("authorityReference"),
                discoveredOn: Optional("discoveredOn")
            )),
            origin: "origin",
            transportSystem: Nullable<String>.value("transportSystem"),
            environment: Nullable<SubmissionsCreateDeclarationsResponseEnvironment>.value(.test),
            submittedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            rejectedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            checkedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            nextCheckAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            attempts: 1000000,
            deliveryError: Nullable<String>.value("deliveryError"),
            confirmationPending: true,
            sentSha256: Nullable<String>.value("sentSha256"),
            certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
            submittedByActorType: Nullable<String>.value("submittedByActorType"),
            submittedByActorId: Nullable<String>.value("submittedByActorId"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.declarations.submissionsCreate(
            request: .init(
                obligation: .ltIsaf,
                year: 1000000,
                month: 1000000
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsMark1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "obligation": "obligation",
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "variant": "variant",
                  "status": "generated",
                  "fileName": "fileName",
                  "fileId": "fileId",
                  "externalRef": "externalRef",
                  "message": "message",
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "documentKey": "documentKey",
                  "amendment": 1000000,
                  "authorityRef": "authorityRef",
                  "correctionInput": {
                    "reason": "reason",
                    "reasonCode": "reasonCode",
                    "authorityReference": "authorityReference",
                    "discoveredOn": "discoveredOn"
                  },
                  "origin": "origin",
                  "transportSystem": "transportSystem",
                  "environment": "test",
                  "submittedAt": "2026-07-01T09:30:00Z",
                  "acceptedAt": "2026-07-01T09:30:00Z",
                  "rejectedAt": "2026-07-01T09:30:00Z",
                  "checkedAt": "2026-07-01T09:30:00Z",
                  "nextCheckAt": "2026-07-01T09:30:00Z",
                  "attempts": 1000000,
                  "deliveryError": "deliveryError",
                  "confirmationPending": true,
                  "sentSha256": "sentSha256",
                  "certificateFingerprint": "certificateFingerprint",
                  "submittedByActorType": "submittedByActorType",
                  "submittedByActorId": "submittedByActorId",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsMarkDeclarationsResponse(
            id: "id",
            obligation: "obligation",
            periodYear: 1000000,
            periodMonth: Nullable<Int64>.value(1000000),
            variant: Nullable<String>.value("variant"),
            status: .generated,
            fileName: "fileName",
            fileId: Nullable<String>.value("fileId"),
            externalRef: Nullable<String>.value("externalRef"),
            message: Nullable<String>.value("message"),
            ruleKey: Nullable<String>.value("ruleKey"),
            period: Nullable<String>.value("period"),
            documentKey: Nullable<String>.value("documentKey"),
            amendment: 1000000,
            authorityRef: Nullable<String>.value("authorityRef"),
            correctionInput: Nullable<SubmissionsMarkDeclarationsResponseCorrectionInput>.value(SubmissionsMarkDeclarationsResponseCorrectionInput(
                reason: Optional("reason"),
                reasonCode: Optional("reasonCode"),
                authorityReference: Optional("authorityReference"),
                discoveredOn: Optional("discoveredOn")
            )),
            origin: "origin",
            transportSystem: Nullable<String>.value("transportSystem"),
            environment: Nullable<SubmissionsMarkDeclarationsResponseEnvironment>.value(.test),
            submittedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            acceptedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            rejectedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            checkedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            nextCheckAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            attempts: 1000000,
            deliveryError: Nullable<String>.value("deliveryError"),
            confirmationPending: true,
            sentSha256: Nullable<String>.value("sentSha256"),
            certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
            submittedByActorType: Nullable<String>.value("submittedByActorType"),
            submittedByActorId: Nullable<String>.value("submittedByActorId"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.declarations.submissionsMark(
            request: .init(
                id: "id",
                status: .submitted
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsMark2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "obligation": "obligation",
                  "periodYear": 1000000,
                  "periodMonth": 1000000,
                  "variant": "variant",
                  "status": "generated",
                  "fileName": "fileName",
                  "fileId": "x",
                  "externalRef": "externalRef",
                  "message": "message",
                  "ruleKey": "ruleKey",
                  "period": "period",
                  "documentKey": "documentKey",
                  "amendment": 1000000,
                  "authorityRef": "authorityRef",
                  "correctionInput": {
                    "reason": "reason",
                    "reasonCode": "reasonCode",
                    "authorityReference": "authorityReference",
                    "discoveredOn": "discoveredOn"
                  },
                  "origin": "origin",
                  "transportSystem": "transportSystem",
                  "environment": "test",
                  "submittedAt": "2024-01-15T09:30:00Z",
                  "acceptedAt": "2024-01-15T09:30:00Z",
                  "rejectedAt": "2024-01-15T09:30:00Z",
                  "checkedAt": "2024-01-15T09:30:00Z",
                  "nextCheckAt": "2024-01-15T09:30:00Z",
                  "attempts": 1000000,
                  "deliveryError": "deliveryError",
                  "confirmationPending": true,
                  "sentSha256": "sentSha256",
                  "certificateFingerprint": "certificateFingerprint",
                  "submittedByActorType": "submittedByActorType",
                  "submittedByActorId": "submittedByActorId",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsMarkDeclarationsResponse(
            id: "x",
            obligation: "obligation",
            periodYear: 1000000,
            periodMonth: Nullable<Int64>.value(1000000),
            variant: Nullable<String>.value("variant"),
            status: .generated,
            fileName: "fileName",
            fileId: Nullable<String>.value("x"),
            externalRef: Nullable<String>.value("externalRef"),
            message: Nullable<String>.value("message"),
            ruleKey: Nullable<String>.value("ruleKey"),
            period: Nullable<String>.value("period"),
            documentKey: Nullable<String>.value("documentKey"),
            amendment: 1000000,
            authorityRef: Nullable<String>.value("authorityRef"),
            correctionInput: Nullable<SubmissionsMarkDeclarationsResponseCorrectionInput>.value(SubmissionsMarkDeclarationsResponseCorrectionInput(
                reason: Optional("reason"),
                reasonCode: Optional("reasonCode"),
                authorityReference: Optional("authorityReference"),
                discoveredOn: Optional("discoveredOn")
            )),
            origin: "origin",
            transportSystem: Nullable<String>.value("transportSystem"),
            environment: Nullable<SubmissionsMarkDeclarationsResponseEnvironment>.value(.test),
            submittedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            acceptedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            rejectedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            checkedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            nextCheckAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            attempts: 1000000,
            deliveryError: Nullable<String>.value("deliveryError"),
            confirmationPending: true,
            sentSha256: Nullable<String>.value("sentSha256"),
            certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
            submittedByActorType: Nullable<String>.value("submittedByActorType"),
            submittedByActorId: Nullable<String>.value("submittedByActorId"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.declarations.submissionsMark(
            request: .init(
                id: "x",
                status: .submitted
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "obligation": "obligation",
                      "periodYear": 1000000,
                      "periodMonth": 1000000,
                      "variant": "variant",
                      "status": "generated",
                      "fileName": "fileName",
                      "fileId": "fileId",
                      "externalRef": "externalRef",
                      "message": "message",
                      "ruleKey": "ruleKey",
                      "period": "period",
                      "documentKey": "documentKey",
                      "amendment": 1000000,
                      "authorityRef": "authorityRef",
                      "correctionInput": {},
                      "origin": "origin",
                      "transportSystem": "transportSystem",
                      "environment": "test",
                      "submittedAt": "2026-07-01T09:30:00Z",
                      "acceptedAt": "2026-07-01T09:30:00Z",
                      "rejectedAt": "2026-07-01T09:30:00Z",
                      "checkedAt": "2026-07-01T09:30:00Z",
                      "nextCheckAt": "2026-07-01T09:30:00Z",
                      "attempts": 1000000,
                      "deliveryError": "deliveryError",
                      "confirmationPending": true,
                      "sentSha256": "sentSha256",
                      "certificateFingerprint": "certificateFingerprint",
                      "submittedByActorType": "submittedByActorType",
                      "submittedByActorId": "submittedByActorId",
                      "createdAt": "2026-07-01T09:30:00Z",
                      "updatedAt": "2026-07-01T09:30:00Z",
                      "canAmend": true,
                      "correction": {
                        "required": [
                          "reason"
                        ],
                        "optional": [
                          "reason"
                        ],
                        "reasonCodes": [
                          {
                            "code": "code",
                            "label": "label"
                          }
                        ],
                        "carry": true
                      }
                    }
                  ],
                  "page": 1000000,
                  "pageSize": 1000000,
                  "total": 1000000,
                  "totals": {
                    "key": "value"
                  },
                  "totalsByCurrency": {
                    "key": {
                      "key": "value"
                    }
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsListDeclarationsResponse(
            rows: [
                SubmissionsListDeclarationsResponseRowsItem(
                    id: "id",
                    obligation: "obligation",
                    periodYear: 1000000,
                    periodMonth: Nullable<Int64>.value(1000000),
                    variant: Nullable<String>.value("variant"),
                    status: .generated,
                    fileName: "fileName",
                    fileId: Nullable<String>.value("fileId"),
                    externalRef: Nullable<String>.value("externalRef"),
                    message: Nullable<String>.value("message"),
                    ruleKey: Nullable<String>.value("ruleKey"),
                    period: Nullable<String>.value("period"),
                    documentKey: Nullable<String>.value("documentKey"),
                    amendment: 1000000,
                    authorityRef: Nullable<String>.value("authorityRef"),
                    correctionInput: Nullable<SubmissionsListDeclarationsResponseRowsItemCorrectionInput>.value(SubmissionsListDeclarationsResponseRowsItemCorrectionInput(

                    )),
                    origin: "origin",
                    transportSystem: Nullable<String>.value("transportSystem"),
                    environment: Nullable<SubmissionsListDeclarationsResponseRowsItemEnvironment>.value(.test),
                    submittedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    acceptedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    rejectedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    checkedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    nextCheckAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    attempts: 1000000,
                    deliveryError: Nullable<String>.value("deliveryError"),
                    confirmationPending: true,
                    sentSha256: Nullable<String>.value("sentSha256"),
                    certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
                    submittedByActorType: Nullable<String>.value("submittedByActorType"),
                    submittedByActorId: Nullable<String>.value("submittedByActorId"),
                    createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                    canAmend: true,
                    correction: Nullable<SubmissionsListDeclarationsResponseRowsItemCorrection>.value(SubmissionsListDeclarationsResponseRowsItemCorrection(
                        required: [
                            .reason
                        ],
                        optional: [
                            .reason
                        ],
                        reasonCodes: [
                            SubmissionsListDeclarationsResponseRowsItemCorrectionReasonCodesItem(
                                code: "code",
                                label: "label"
                            )
                        ],
                        carry: true
                    ))
                )
            ],
            page: 1000000,
            pageSize: 1000000,
            total: 1000000,
            totals: Optional([
                "key": "value"
            ]),
            totalsByCurrency: Optional([
                "key": [
                    "key": "value"
                ]
            ])
        )
        let response = try await client.declarations.submissionsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func submissionsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "obligation": "obligation",
                      "periodYear": 1000000,
                      "periodMonth": 1000000,
                      "variant": "variant",
                      "status": "generated",
                      "fileName": "fileName",
                      "fileId": "x",
                      "externalRef": "externalRef",
                      "message": "message",
                      "ruleKey": "ruleKey",
                      "period": "period",
                      "documentKey": "documentKey",
                      "amendment": 1000000,
                      "authorityRef": "authorityRef",
                      "correctionInput": {
                        "reason": "reason",
                        "reasonCode": "reasonCode",
                        "authorityReference": "authorityReference",
                        "discoveredOn": "discoveredOn"
                      },
                      "origin": "origin",
                      "transportSystem": "transportSystem",
                      "environment": "test",
                      "submittedAt": "2024-01-15T09:30:00Z",
                      "acceptedAt": "2024-01-15T09:30:00Z",
                      "rejectedAt": "2024-01-15T09:30:00Z",
                      "checkedAt": "2024-01-15T09:30:00Z",
                      "nextCheckAt": "2024-01-15T09:30:00Z",
                      "attempts": 1000000,
                      "deliveryError": "deliveryError",
                      "confirmationPending": true,
                      "sentSha256": "sentSha256",
                      "certificateFingerprint": "certificateFingerprint",
                      "submittedByActorType": "submittedByActorType",
                      "submittedByActorId": "submittedByActorId",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "canAmend": true,
                      "correction": {
                        "required": [
                          "reason",
                          "reason"
                        ],
                        "optional": [
                          "reason",
                          "reason"
                        ],
                        "reasonCodes": [
                          {
                            "code": "code",
                            "label": "label"
                          },
                          {
                            "code": "code",
                            "label": "label"
                          }
                        ],
                        "carry": true
                      }
                    },
                    {
                      "id": "x",
                      "obligation": "obligation",
                      "periodYear": 1000000,
                      "periodMonth": 1000000,
                      "variant": "variant",
                      "status": "generated",
                      "fileName": "fileName",
                      "fileId": "x",
                      "externalRef": "externalRef",
                      "message": "message",
                      "ruleKey": "ruleKey",
                      "period": "period",
                      "documentKey": "documentKey",
                      "amendment": 1000000,
                      "authorityRef": "authorityRef",
                      "correctionInput": {
                        "reason": "reason",
                        "reasonCode": "reasonCode",
                        "authorityReference": "authorityReference",
                        "discoveredOn": "discoveredOn"
                      },
                      "origin": "origin",
                      "transportSystem": "transportSystem",
                      "environment": "test",
                      "submittedAt": "2024-01-15T09:30:00Z",
                      "acceptedAt": "2024-01-15T09:30:00Z",
                      "rejectedAt": "2024-01-15T09:30:00Z",
                      "checkedAt": "2024-01-15T09:30:00Z",
                      "nextCheckAt": "2024-01-15T09:30:00Z",
                      "attempts": 1000000,
                      "deliveryError": "deliveryError",
                      "confirmationPending": true,
                      "sentSha256": "sentSha256",
                      "certificateFingerprint": "certificateFingerprint",
                      "submittedByActorType": "submittedByActorType",
                      "submittedByActorId": "submittedByActorId",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "canAmend": true,
                      "correction": {
                        "required": [
                          "reason",
                          "reason"
                        ],
                        "optional": [
                          "reason",
                          "reason"
                        ],
                        "reasonCodes": [
                          {
                            "code": "code",
                            "label": "label"
                          },
                          {
                            "code": "code",
                            "label": "label"
                          }
                        ],
                        "carry": true
                      }
                    }
                  ],
                  "page": 1000000,
                  "pageSize": 1000000,
                  "total": 1000000,
                  "totals": {
                    "totals": "totals"
                  },
                  "totalsByCurrency": {
                    "totalsByCurrency": {
                      "totalsByCurrency": "totalsByCurrency"
                    }
                  }
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = SubmissionsListDeclarationsResponse(
            rows: [
                SubmissionsListDeclarationsResponseRowsItem(
                    id: "x",
                    obligation: "obligation",
                    periodYear: 1000000,
                    periodMonth: Nullable<Int64>.value(1000000),
                    variant: Nullable<String>.value("variant"),
                    status: .generated,
                    fileName: "fileName",
                    fileId: Nullable<String>.value("x"),
                    externalRef: Nullable<String>.value("externalRef"),
                    message: Nullable<String>.value("message"),
                    ruleKey: Nullable<String>.value("ruleKey"),
                    period: Nullable<String>.value("period"),
                    documentKey: Nullable<String>.value("documentKey"),
                    amendment: 1000000,
                    authorityRef: Nullable<String>.value("authorityRef"),
                    correctionInput: Nullable<SubmissionsListDeclarationsResponseRowsItemCorrectionInput>.value(SubmissionsListDeclarationsResponseRowsItemCorrectionInput(
                        reason: Optional("reason"),
                        reasonCode: Optional("reasonCode"),
                        authorityReference: Optional("authorityReference"),
                        discoveredOn: Optional("discoveredOn")
                    )),
                    origin: "origin",
                    transportSystem: Nullable<String>.value("transportSystem"),
                    environment: Nullable<SubmissionsListDeclarationsResponseRowsItemEnvironment>.value(.test),
                    submittedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    acceptedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    rejectedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    checkedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    nextCheckAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    attempts: 1000000,
                    deliveryError: Nullable<String>.value("deliveryError"),
                    confirmationPending: true,
                    sentSha256: Nullable<String>.value("sentSha256"),
                    certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
                    submittedByActorType: Nullable<String>.value("submittedByActorType"),
                    submittedByActorId: Nullable<String>.value("submittedByActorId"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    canAmend: true,
                    correction: Nullable<SubmissionsListDeclarationsResponseRowsItemCorrection>.value(SubmissionsListDeclarationsResponseRowsItemCorrection(
                        required: [
                            .reason,
                            .reason
                        ],
                        optional: [
                            .reason,
                            .reason
                        ],
                        reasonCodes: [
                            SubmissionsListDeclarationsResponseRowsItemCorrectionReasonCodesItem(
                                code: "code",
                                label: "label"
                            ),
                            SubmissionsListDeclarationsResponseRowsItemCorrectionReasonCodesItem(
                                code: "code",
                                label: "label"
                            )
                        ],
                        carry: true
                    ))
                ),
                SubmissionsListDeclarationsResponseRowsItem(
                    id: "x",
                    obligation: "obligation",
                    periodYear: 1000000,
                    periodMonth: Nullable<Int64>.value(1000000),
                    variant: Nullable<String>.value("variant"),
                    status: .generated,
                    fileName: "fileName",
                    fileId: Nullable<String>.value("x"),
                    externalRef: Nullable<String>.value("externalRef"),
                    message: Nullable<String>.value("message"),
                    ruleKey: Nullable<String>.value("ruleKey"),
                    period: Nullable<String>.value("period"),
                    documentKey: Nullable<String>.value("documentKey"),
                    amendment: 1000000,
                    authorityRef: Nullable<String>.value("authorityRef"),
                    correctionInput: Nullable<SubmissionsListDeclarationsResponseRowsItemCorrectionInput>.value(SubmissionsListDeclarationsResponseRowsItemCorrectionInput(
                        reason: Optional("reason"),
                        reasonCode: Optional("reasonCode"),
                        authorityReference: Optional("authorityReference"),
                        discoveredOn: Optional("discoveredOn")
                    )),
                    origin: "origin",
                    transportSystem: Nullable<String>.value("transportSystem"),
                    environment: Nullable<SubmissionsListDeclarationsResponseRowsItemEnvironment>.value(.test),
                    submittedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    acceptedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    rejectedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    checkedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    nextCheckAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    attempts: 1000000,
                    deliveryError: Nullable<String>.value("deliveryError"),
                    confirmationPending: true,
                    sentSha256: Nullable<String>.value("sentSha256"),
                    certificateFingerprint: Nullable<String>.value("certificateFingerprint"),
                    submittedByActorType: Nullable<String>.value("submittedByActorType"),
                    submittedByActorId: Nullable<String>.value("submittedByActorId"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    canAmend: true,
                    correction: Nullable<SubmissionsListDeclarationsResponseRowsItemCorrection>.value(SubmissionsListDeclarationsResponseRowsItemCorrection(
                        required: [
                            .reason,
                            .reason
                        ],
                        optional: [
                            .reason,
                            .reason
                        ],
                        reasonCodes: [
                            SubmissionsListDeclarationsResponseRowsItemCorrectionReasonCodesItem(
                                code: "code",
                                label: "label"
                            ),
                            SubmissionsListDeclarationsResponseRowsItemCorrectionReasonCodesItem(
                                code: "code",
                                label: "label"
                            )
                        ],
                        carry: true
                    ))
                )
            ],
            page: 1000000,
            pageSize: 1000000,
            total: 1000000,
            totals: Optional([
                "totals": "totals"
            ]),
            totalsByCurrency: Optional([
                "totalsByCurrency": [
                    "totalsByCurrency": "totalsByCurrency"
                ]
            ])
        )
        let response = try await client.declarations.submissionsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}