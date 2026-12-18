import Foundation
import Testing
import Api

@Suite("SalesClient Wire Tests") struct SalesClientWireTests {
    @Test func invoicesCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "salesTaxExemptionId",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "countryCode",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "journalTransactionId",
                  "reversedAt": "2026-07-01T09:30:00Z",
                  "reversalJournalTransactionId": "reversalJournalTransactionId",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "appliedToInvoiceId",
                  "creditedInvoiceId": "creditedInvoiceId",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2026-07-01",
                  "agreementId": "agreementId",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "description",
                        "quantity": "121.0000",
                        "unitPriceExclVat": "121.0000",
                        "netAmount": "121.00",
                        "vatAmount": "121.00",
                        "vatRatePercent": "121.00"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "recurringInvoiceId",
                  "lockedAt": "2026-07-01T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2026-07-01T09:30:00Z",
                  "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2026-07-01T09:30:00Z",
                  "peppolCheckedAt": "2026-07-01T09:30:00Z",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "assetId",
                      "costCenterId": "costCenterId",
                      "projectId": "projectId",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2026-07-01",
                      "recognitionEndDate": "2026-07-01",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2026-07-01",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2026-07-01T09:30:00Z",
                    "issueDate": "2026-07-01",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "id",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2026-07-01T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2026-07-01T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "importId",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2026-07-01T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": null
                      }
                    ]
                  },
                  "warnings": [
                    {
                      "code": "code",
                      "message": "message",
                      "fix": "fix"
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
        let expectedResponse = InvoicesCreateSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
            deliveryAddress: Nullable<InvoicesCreateSalesResponseDeliveryAddress>.value(InvoicesCreateSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("countryCode"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
            creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            agreementId: Nullable<String>.value("agreementId"),
            vatScheme: Nullable<InvoicesCreateSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesCreateSalesResponseAdvanceOrder>.value(InvoicesCreateSalesResponseAdvanceOrder(
                lines: [
                    InvoicesCreateSalesResponseAdvanceOrderLinesItem(
                        description: "description",
                        quantity: Optional("121.0000"),
                        unitPriceExclVat: Optional("121.0000"),
                        netAmount: "121.00",
                        vatAmount: "121.00",
                        vatRatePercent: Optional("121.00")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
            lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesCreateSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("assetId"),
                    costCenterId: Nullable<String>.value("costCenterId"),
                    projectId: Nullable<String>.value("projectId"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionMilestones: Nullable<[InvoicesCreateSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesCreateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesCreateSalesResponseVatEvidence>.value(InvoicesCreateSalesResponseVatEvidence(
                capturedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2026-07-01")!,
                scheme: InvoicesCreateSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesCreateSalesResponseVatEvidencePartner(
                    id: "id",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesCreateSalesResponseVatEvidenceVies>.value(InvoicesCreateSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesCreateSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesCreateSalesResponseVatEvidenceRateTable>.value(InvoicesCreateSalesResponseVatEvidenceRateTable(
                    importId: "importId",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesCreateSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: .null
                    )
                ]
            )),
            warnings: [
                InvoicesCreateSalesResponseWarningsItem(
                    code: "code",
                    message: "message",
                    fix: "fix"
                )
            ]
        )
        let response = try await client.sales.invoicesCreate(
            request: .init(
                partnerId: "partnerId",
                lines: [
                    InvoicesCreateSalesRequestLinesItem(

                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "x",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "xy",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "x",
                  "reversedAt": "2024-01-15T09:30:00Z",
                  "reversalJournalTransactionId": "x",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "x",
                  "creditedInvoiceId": "x",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2023-01-15",
                  "agreementId": "x",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      },
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "x",
                  "lockedAt": "2024-01-15T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2024-01-15T09:30:00Z",
                  "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2024-01-15T09:30:00Z",
                  "peppolCheckedAt": "2024-01-15T09:30:00Z",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2024-01-15T09:30:00Z",
                    "issueDate": "2023-01-15",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "x",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2024-01-15T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2024-01-15T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "x",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2024-01-15T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      },
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      }
                    ]
                  },
                  "warnings": [
                    {
                      "code": "code",
                      "message": "message",
                      "fix": "x"
                    },
                    {
                      "code": "code",
                      "message": "message",
                      "fix": "x"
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
        let expectedResponse = InvoicesCreateSalesResponse(
            id: "x",
            partnerId: "x",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("x"),
            deliveryAddress: Nullable<InvoicesCreateSalesResponseDeliveryAddress>.value(InvoicesCreateSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("xy"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("x"),
            reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("x"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            agreementId: Nullable<String>.value("x"),
            vatScheme: Nullable<InvoicesCreateSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesCreateSalesResponseAdvanceOrder>.value(InvoicesCreateSalesResponseAdvanceOrder(
                lines: [
                    InvoicesCreateSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    ),
                    InvoicesCreateSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("x"),
            lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesCreateSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesCreateSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesCreateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesCreateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                ),
                InvoicesCreateSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesCreateSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesCreateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesCreateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesCreateSalesResponseVatEvidence>.value(InvoicesCreateSalesResponseVatEvidence(
                capturedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2023-01-15")!,
                scheme: InvoicesCreateSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesCreateSalesResponseVatEvidencePartner(
                    id: "x",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesCreateSalesResponseVatEvidenceVies>.value(InvoicesCreateSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesCreateSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesCreateSalesResponseVatEvidenceRateTable>.value(InvoicesCreateSalesResponseVatEvidenceRateTable(
                    importId: "x",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesCreateSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    ),
                    InvoicesCreateSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    )
                ]
            )),
            warnings: [
                InvoicesCreateSalesResponseWarningsItem(
                    code: "code",
                    message: "message",
                    fix: "x"
                ),
                InvoicesCreateSalesResponseWarningsItem(
                    code: "code",
                    message: "message",
                    fix: "x"
                )
            ]
        )
        let response = try await client.sales.invoicesCreate(
            request: .init(
                partnerId: "x",
                lines: [
                    InvoicesCreateSalesRequestLinesItem(

                    ),
                    InvoicesCreateSalesRequestLinesItem(

                    )
                ]
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "salesTaxExemptionId",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "countryCode",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "journalTransactionId",
                  "reversedAt": "2026-07-01T09:30:00Z",
                  "reversalJournalTransactionId": "reversalJournalTransactionId",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "appliedToInvoiceId",
                  "creditedInvoiceId": "creditedInvoiceId",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2026-07-01",
                  "agreementId": "agreementId",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "description",
                        "quantity": "121.0000",
                        "unitPriceExclVat": "121.0000",
                        "netAmount": "121.00",
                        "vatAmount": "121.00",
                        "vatRatePercent": "121.00"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "recurringInvoiceId",
                  "lockedAt": "2026-07-01T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2026-07-01T09:30:00Z",
                  "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2026-07-01T09:30:00Z",
                  "peppolCheckedAt": "2026-07-01T09:30:00Z",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "assetId",
                      "costCenterId": "costCenterId",
                      "projectId": "projectId",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2026-07-01",
                      "recognitionEndDate": "2026-07-01",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2026-07-01",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2026-07-01T09:30:00Z",
                    "issueDate": "2026-07-01",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "id",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2026-07-01T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2026-07-01T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "importId",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2026-07-01T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": null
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
        let expectedResponse = InvoicesGetSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
            deliveryAddress: Nullable<InvoicesGetSalesResponseDeliveryAddress>.value(InvoicesGetSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("countryCode"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
            creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            agreementId: Nullable<String>.value("agreementId"),
            vatScheme: Nullable<InvoicesGetSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesGetSalesResponseAdvanceOrder>.value(InvoicesGetSalesResponseAdvanceOrder(
                lines: [
                    InvoicesGetSalesResponseAdvanceOrderLinesItem(
                        description: "description",
                        quantity: Optional("121.0000"),
                        unitPriceExclVat: Optional("121.0000"),
                        netAmount: "121.00",
                        vatAmount: "121.00",
                        vatRatePercent: Optional("121.00")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
            lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesGetSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("assetId"),
                    costCenterId: Nullable<String>.value("costCenterId"),
                    projectId: Nullable<String>.value("projectId"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionMilestones: Nullable<[InvoicesGetSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesGetSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesGetSalesResponseVatEvidence>.value(InvoicesGetSalesResponseVatEvidence(
                capturedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2026-07-01")!,
                scheme: InvoicesGetSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesGetSalesResponseVatEvidencePartner(
                    id: "id",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesGetSalesResponseVatEvidenceVies>.value(InvoicesGetSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesGetSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesGetSalesResponseVatEvidenceRateTable>.value(InvoicesGetSalesResponseVatEvidenceRateTable(
                    importId: "importId",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesGetSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: .null
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesGet(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "x",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "xy",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "x",
                  "reversedAt": "2024-01-15T09:30:00Z",
                  "reversalJournalTransactionId": "x",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "x",
                  "creditedInvoiceId": "x",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2023-01-15",
                  "agreementId": "x",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      },
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "x",
                  "lockedAt": "2024-01-15T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2024-01-15T09:30:00Z",
                  "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2024-01-15T09:30:00Z",
                  "peppolCheckedAt": "2024-01-15T09:30:00Z",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2024-01-15T09:30:00Z",
                    "issueDate": "2023-01-15",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "x",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2024-01-15T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2024-01-15T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "x",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2024-01-15T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      },
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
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
        let expectedResponse = InvoicesGetSalesResponse(
            id: "x",
            partnerId: "x",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("x"),
            deliveryAddress: Nullable<InvoicesGetSalesResponseDeliveryAddress>.value(InvoicesGetSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("xy"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("x"),
            reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("x"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            agreementId: Nullable<String>.value("x"),
            vatScheme: Nullable<InvoicesGetSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesGetSalesResponseAdvanceOrder>.value(InvoicesGetSalesResponseAdvanceOrder(
                lines: [
                    InvoicesGetSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    ),
                    InvoicesGetSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("x"),
            lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesGetSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesGetSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesGetSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesGetSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                ),
                InvoicesGetSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesGetSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesGetSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesGetSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesGetSalesResponseVatEvidence>.value(InvoicesGetSalesResponseVatEvidence(
                capturedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2023-01-15")!,
                scheme: InvoicesGetSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesGetSalesResponseVatEvidencePartner(
                    id: "x",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesGetSalesResponseVatEvidenceVies>.value(InvoicesGetSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesGetSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesGetSalesResponseVatEvidenceRateTable>.value(InvoicesGetSalesResponseVatEvidenceRateTable(
                    importId: "x",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesGetSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    ),
                    InvoicesGetSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesGet(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPdf1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPdfSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data"
        )
        let response = try await client.sales.invoicesPdf(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPdf2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPdfSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data"
        )
        let response = try await client.sales.invoicesPdf(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesView1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "number": "number",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "grossTotal": "grossTotal",
                  "paidAmount": "paidAmount",
                  "paidOn": "paidOn",
                  "notes": "notes",
                  "payUrl": "payUrl",
                  "cardPaymentReceived": true,
                  "sentWith": "sentWith",
                  "seller": {
                    "name": "name",
                    "vatCode": "vatCode",
                    "countryCode": "countryCode",
                    "address": {
                      "street": "street",
                      "city": "city",
                      "postalCode": "postalCode",
                      "countryCode": "countryCode"
                    },
                    "email": "email",
                    "iban": "iban",
                    "bankName": "bankName",
                    "bankBic": "bankBic",
                    "bankCode": "bankCode",
                    "bankBranchCode": "bankBranchCode",
                    "bankAccountNumber": "bankAccountNumber"
                  },
                  "buyer": {
                    "name": "name",
                    "vatCode": "vatCode",
                    "address": {
                      "street": "street",
                      "city": "city",
                      "postalCode": "postalCode",
                      "countryCode": "countryCode"
                    },
                    "email": "email"
                  },
                  "lines": [
                    {
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitPrice": "unitPrice",
                      "vatRatePercent": "vatRatePercent",
                      "lineNet": "lineNet"
                    }
                  ],
                  "token": "token"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesViewSalesResponse(
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            number: Nullable<String>.value("number"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            grossTotal: "grossTotal",
            paidAmount: "paidAmount",
            paidOn: Nullable<String>.value("paidOn"),
            notes: Nullable<String>.value("notes"),
            payUrl: Nullable<String>.value("payUrl"),
            cardPaymentReceived: true,
            sentWith: Nullable<String>.value("sentWith"),
            seller: InvoicesViewSalesResponseSeller(
                name: "name",
                vatCode: Nullable<String>.value("vatCode"),
                countryCode: Nullable<String>.value("countryCode"),
                address: InvoicesViewSalesResponseSellerAddress(
                    street: Nullable<String>.value("street"),
                    city: Nullable<String>.value("city"),
                    postalCode: Nullable<String>.value("postalCode"),
                    countryCode: Nullable<String>.value("countryCode")
                ),
                email: Nullable<String>.value("email"),
                iban: Nullable<String>.value("iban"),
                bankName: Nullable<String>.value("bankName"),
                bankBic: Nullable<String>.value("bankBic"),
                bankCode: Nullable<String>.value("bankCode"),
                bankBranchCode: Nullable<String>.value("bankBranchCode"),
                bankAccountNumber: Nullable<String>.value("bankAccountNumber")
            ),
            buyer: InvoicesViewSalesResponseBuyer(
                name: "name",
                vatCode: Nullable<String>.value("vatCode"),
                address: InvoicesViewSalesResponseBuyerAddress(
                    street: Nullable<String>.value("street"),
                    city: Nullable<String>.value("city"),
                    postalCode: Nullable<String>.value("postalCode"),
                    countryCode: Nullable<String>.value("countryCode")
                ),
                email: Nullable<String>.value("email")
            ),
            lines: [
                InvoicesViewSalesResponseLinesItem(
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitPrice: Nullable<String>.value("unitPrice"),
                    vatRatePercent: "vatRatePercent",
                    lineNet: "lineNet"
                )
            ],
            token: Nullable<String>.value("token")
        )
        let response = try await client.sales.invoicesView(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesView2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "number": "number",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "grossTotal": "grossTotal",
                  "paidAmount": "paidAmount",
                  "paidOn": "paidOn",
                  "notes": "notes",
                  "payUrl": "payUrl",
                  "cardPaymentReceived": true,
                  "sentWith": "sentWith",
                  "seller": {
                    "name": "name",
                    "vatCode": "vatCode",
                    "countryCode": "countryCode",
                    "address": {
                      "street": "street",
                      "city": "city",
                      "postalCode": "postalCode",
                      "countryCode": "countryCode"
                    },
                    "email": "email",
                    "iban": "iban",
                    "bankName": "bankName",
                    "bankBic": "bankBic",
                    "bankCode": "bankCode",
                    "bankBranchCode": "bankBranchCode",
                    "bankAccountNumber": "bankAccountNumber"
                  },
                  "buyer": {
                    "name": "name",
                    "vatCode": "vatCode",
                    "address": {
                      "street": "street",
                      "city": "city",
                      "postalCode": "postalCode",
                      "countryCode": "countryCode"
                    },
                    "email": "email"
                  },
                  "lines": [
                    {
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitPrice": "unitPrice",
                      "vatRatePercent": "vatRatePercent",
                      "lineNet": "lineNet"
                    },
                    {
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitPrice": "unitPrice",
                      "vatRatePercent": "vatRatePercent",
                      "lineNet": "lineNet"
                    }
                  ],
                  "token": "token"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesViewSalesResponse(
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            number: Nullable<String>.value("number"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            grossTotal: "grossTotal",
            paidAmount: "paidAmount",
            paidOn: Nullable<String>.value("paidOn"),
            notes: Nullable<String>.value("notes"),
            payUrl: Nullable<String>.value("payUrl"),
            cardPaymentReceived: true,
            sentWith: Nullable<String>.value("sentWith"),
            seller: InvoicesViewSalesResponseSeller(
                name: "name",
                vatCode: Nullable<String>.value("vatCode"),
                countryCode: Nullable<String>.value("countryCode"),
                address: InvoicesViewSalesResponseSellerAddress(
                    street: Nullable<String>.value("street"),
                    city: Nullable<String>.value("city"),
                    postalCode: Nullable<String>.value("postalCode"),
                    countryCode: Nullable<String>.value("countryCode")
                ),
                email: Nullable<String>.value("email"),
                iban: Nullable<String>.value("iban"),
                bankName: Nullable<String>.value("bankName"),
                bankBic: Nullable<String>.value("bankBic"),
                bankCode: Nullable<String>.value("bankCode"),
                bankBranchCode: Nullable<String>.value("bankBranchCode"),
                bankAccountNumber: Nullable<String>.value("bankAccountNumber")
            ),
            buyer: InvoicesViewSalesResponseBuyer(
                name: "name",
                vatCode: Nullable<String>.value("vatCode"),
                address: InvoicesViewSalesResponseBuyerAddress(
                    street: Nullable<String>.value("street"),
                    city: Nullable<String>.value("city"),
                    postalCode: Nullable<String>.value("postalCode"),
                    countryCode: Nullable<String>.value("countryCode")
                ),
                email: Nullable<String>.value("email")
            ),
            lines: [
                InvoicesViewSalesResponseLinesItem(
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitPrice: Nullable<String>.value("unitPrice"),
                    vatRatePercent: "vatRatePercent",
                    lineNet: "lineNet"
                ),
                InvoicesViewSalesResponseLinesItem(
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitPrice: Nullable<String>.value("unitPrice"),
                    vatRatePercent: "vatRatePercent",
                    lineNet: "lineNet"
                )
            ],
            token: Nullable<String>.value("token")
        )
        let response = try await client.sales.invoicesView(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesSend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "sent": true,
                  "to": "to"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesSendSalesResponse(
            sent: true,
            to: "to"
        )
        let response = try await client.sales.invoicesSend(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesSend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "sent": true,
                  "to": "to"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesSendSalesResponse(
            sent: true,
            to: "to"
        )
        let response = try await client.sales.invoicesSend(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPeppolXml1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "sha256": "sha256",
                  "senderId": "senderId",
                  "receiverId": "receiverId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPeppolXmlSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            sha256: "sha256",
            senderId: "senderId",
            receiverId: "receiverId"
        )
        let response = try await client.sales.invoicesPeppolXml(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPeppolXml2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data",
                  "sha256": "sha256",
                  "senderId": "senderId",
                  "receiverId": "receiverId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPeppolXmlSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            sha256: "sha256",
            senderId: "senderId",
            receiverId: "receiverId"
        )
        let response = try await client.sales.invoicesPeppolXml(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPeppolSend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "sent": true,
                  "messageId": "messageId",
                  "receiverId": "receiverId",
                  "status": "pending",
                  "detail": "detail",
                  "fileId": "fileId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPeppolSendSalesResponse(
            sent: true,
            messageId: "messageId",
            receiverId: "receiverId",
            status: .pending,
            detail: Nullable<String>.value("detail"),
            fileId: Nullable<String>.value("fileId")
        )
        let response = try await client.sales.invoicesPeppolSend(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPeppolSend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "sent": true,
                  "messageId": "messageId",
                  "receiverId": "receiverId",
                  "status": "pending",
                  "detail": "detail",
                  "fileId": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPeppolSendSalesResponse(
            sent: true,
            messageId: "messageId",
            receiverId: "receiverId",
            status: .pending,
            detail: Nullable<String>.value("detail"),
            fileId: Nullable<String>.value("x")
        )
        let response = try await client.sales.invoicesPeppolSend(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPeppolStatus1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "messageId": "messageId",
                  "status": "pending",
                  "detail": "detail",
                  "checkedAt": "2026-07-01T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPeppolStatusSalesResponse(
            messageId: "messageId",
            status: .pending,
            detail: Nullable<String>.value("detail"),
            checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.invoicesPeppolStatus(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPeppolStatus2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "messageId": "messageId",
                  "status": "pending",
                  "detail": "detail",
                  "checkedAt": "2024-01-15T09:30:00Z"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPeppolStatusSalesResponse(
            messageId: "messageId",
            status: .pending,
            detail: Nullable<String>.value("detail"),
            checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.invoicesPeppolStatus(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesEinvoiceXml1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "format": "format",
                  "system": "system",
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
        let expectedResponse = InvoicesEinvoiceXmlSalesResponse(
            format: "format",
            system: "system",
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.sales.invoicesEinvoiceXml(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesEinvoiceXml2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "format": "format",
                  "system": "system",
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
        let expectedResponse = InvoicesEinvoiceXmlSalesResponse(
            format: "format",
            system: "system",
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.sales.invoicesEinvoiceXml(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesZugferdPdf1() async throws -> Void {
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
        let expectedResponse = InvoicesZugferdPdfSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.sales.invoicesZugferdPdf(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesZugferdPdf2() async throws -> Void {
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
        let expectedResponse = InvoicesZugferdPdfSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data",
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.sales.invoicesZugferdPdf(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesEinvoiceSend1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "sent": true,
                  "system": "system",
                  "format": "format",
                  "transport": "bridge",
                  "messageId": "messageId",
                  "nationalNumber": "nationalNumber",
                  "status": "sent",
                  "detail": "detail",
                  "fileId": "fileId",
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
        let expectedResponse = InvoicesEinvoiceSendSalesResponse(
            sent: true,
            system: "system",
            format: "format",
            transport: .bridge,
            messageId: "messageId",
            nationalNumber: Nullable<String>.value("nationalNumber"),
            status: .sent,
            detail: Nullable<String>.value("detail"),
            fileId: Nullable<String>.value("fileId"),
            warnings: [
                "warnings"
            ]
        )
        let response = try await client.sales.invoicesEinvoiceSend(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesEinvoiceSend2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "sent": true,
                  "system": "system",
                  "format": "format",
                  "transport": "bridge",
                  "messageId": "messageId",
                  "nationalNumber": "nationalNumber",
                  "status": "sent",
                  "detail": "detail",
                  "fileId": "x",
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
        let expectedResponse = InvoicesEinvoiceSendSalesResponse(
            sent: true,
            system: "system",
            format: "format",
            transport: .bridge,
            messageId: "messageId",
            nationalNumber: Nullable<String>.value("nationalNumber"),
            status: .sent,
            detail: Nullable<String>.value("detail"),
            fileId: Nullable<String>.value("x"),
            warnings: [
                "warnings",
                "warnings"
            ]
        )
        let response = try await client.sales.invoicesEinvoiceSend(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesEinvoiceStatus1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "system": "system",
                  "transport": "bridge",
                  "messageId": "messageId",
                  "nationalNumber": "nationalNumber",
                  "status": "sent",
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
        let expectedResponse = InvoicesEinvoiceStatusSalesResponse(
            system: "system",
            transport: .bridge,
            messageId: "messageId",
            nationalNumber: Nullable<String>.value("nationalNumber"),
            status: .sent,
            detail: Nullable<String>.value("detail")
        )
        let response = try await client.sales.invoicesEinvoiceStatus(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesEinvoiceStatus2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "system": "system",
                  "transport": "bridge",
                  "messageId": "messageId",
                  "nationalNumber": "nationalNumber",
                  "status": "sent",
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
        let expectedResponse = InvoicesEinvoiceStatusSalesResponse(
            system: "system",
            transport: .bridge,
            messageId: "messageId",
            nationalNumber: Nullable<String>.value("nationalNumber"),
            status: .sent,
            detail: Nullable<String>.value("detail")
        )
        let response = try await client.sales.invoicesEinvoiceStatus(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "salesTaxExemptionId",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "countryCode",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "journalTransactionId",
                  "reversedAt": "2026-07-01T09:30:00Z",
                  "reversalJournalTransactionId": "reversalJournalTransactionId",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "appliedToInvoiceId",
                  "creditedInvoiceId": "creditedInvoiceId",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2026-07-01",
                  "agreementId": "agreementId",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "description",
                        "quantity": "121.0000",
                        "unitPriceExclVat": "121.0000",
                        "netAmount": "121.00",
                        "vatAmount": "121.00",
                        "vatRatePercent": "121.00"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "recurringInvoiceId",
                  "lockedAt": "2026-07-01T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2026-07-01T09:30:00Z",
                  "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2026-07-01T09:30:00Z",
                  "peppolCheckedAt": "2026-07-01T09:30:00Z",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "assetId",
                      "costCenterId": "costCenterId",
                      "projectId": "projectId",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2026-07-01",
                      "recognitionEndDate": "2026-07-01",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2026-07-01",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2026-07-01T09:30:00Z",
                    "issueDate": "2026-07-01",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "id",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2026-07-01T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2026-07-01T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "importId",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2026-07-01T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": null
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
        let expectedResponse = InvoicesUpdateSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
            deliveryAddress: Nullable<InvoicesUpdateSalesResponseDeliveryAddress>.value(InvoicesUpdateSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("countryCode"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
            creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            agreementId: Nullable<String>.value("agreementId"),
            vatScheme: Nullable<InvoicesUpdateSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesUpdateSalesResponseAdvanceOrder>.value(InvoicesUpdateSalesResponseAdvanceOrder(
                lines: [
                    InvoicesUpdateSalesResponseAdvanceOrderLinesItem(
                        description: "description",
                        quantity: Optional("121.0000"),
                        unitPriceExclVat: Optional("121.0000"),
                        netAmount: "121.00",
                        vatAmount: "121.00",
                        vatRatePercent: Optional("121.00")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
            lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesUpdateSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("assetId"),
                    costCenterId: Nullable<String>.value("costCenterId"),
                    projectId: Nullable<String>.value("projectId"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionMilestones: Nullable<[InvoicesUpdateSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesUpdateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesUpdateSalesResponseVatEvidence>.value(InvoicesUpdateSalesResponseVatEvidence(
                capturedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2026-07-01")!,
                scheme: InvoicesUpdateSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesUpdateSalesResponseVatEvidencePartner(
                    id: "id",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesUpdateSalesResponseVatEvidenceVies>.value(InvoicesUpdateSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesUpdateSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesUpdateSalesResponseVatEvidenceRateTable>.value(InvoicesUpdateSalesResponseVatEvidenceRateTable(
                    importId: "importId",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesUpdateSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: .null
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesUpdate(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "x",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "xy",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "x",
                  "reversedAt": "2024-01-15T09:30:00Z",
                  "reversalJournalTransactionId": "x",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "x",
                  "creditedInvoiceId": "x",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2023-01-15",
                  "agreementId": "x",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      },
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "x",
                  "lockedAt": "2024-01-15T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2024-01-15T09:30:00Z",
                  "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2024-01-15T09:30:00Z",
                  "peppolCheckedAt": "2024-01-15T09:30:00Z",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2024-01-15T09:30:00Z",
                    "issueDate": "2023-01-15",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "x",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2024-01-15T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2024-01-15T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "x",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2024-01-15T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      },
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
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
        let expectedResponse = InvoicesUpdateSalesResponse(
            id: "x",
            partnerId: "x",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("x"),
            deliveryAddress: Nullable<InvoicesUpdateSalesResponseDeliveryAddress>.value(InvoicesUpdateSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("xy"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("x"),
            reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("x"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            agreementId: Nullable<String>.value("x"),
            vatScheme: Nullable<InvoicesUpdateSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesUpdateSalesResponseAdvanceOrder>.value(InvoicesUpdateSalesResponseAdvanceOrder(
                lines: [
                    InvoicesUpdateSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    ),
                    InvoicesUpdateSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("x"),
            lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesUpdateSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesUpdateSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesUpdateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesUpdateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                ),
                InvoicesUpdateSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesUpdateSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesUpdateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesUpdateSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesUpdateSalesResponseVatEvidence>.value(InvoicesUpdateSalesResponseVatEvidence(
                capturedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2023-01-15")!,
                scheme: InvoicesUpdateSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesUpdateSalesResponseVatEvidencePartner(
                    id: "x",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesUpdateSalesResponseVatEvidenceVies>.value(InvoicesUpdateSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesUpdateSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesUpdateSalesResponseVatEvidenceRateTable>.value(InvoicesUpdateSalesResponseVatEvidenceRateTable(
                    importId: "x",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesUpdateSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    ),
                    InvoicesUpdateSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesUpdate(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesDelete1() async throws -> Void {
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
        let expectedResponse = InvoicesDeleteSalesResponse(
            id: "id"
        )
        let response = try await client.sales.invoicesDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesDelete2() async throws -> Void {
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
        let expectedResponse = InvoicesDeleteSalesResponse(
            id: "x"
        )
        let response = try await client.sales.invoicesDelete(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesIssue1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "salesTaxExemptionId",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "countryCode",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "journalTransactionId",
                  "reversedAt": "2026-07-01T09:30:00Z",
                  "reversalJournalTransactionId": "reversalJournalTransactionId",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "appliedToInvoiceId",
                  "creditedInvoiceId": "creditedInvoiceId",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2026-07-01",
                  "agreementId": "agreementId",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "description",
                        "quantity": "121.0000",
                        "unitPriceExclVat": "121.0000",
                        "netAmount": "121.00",
                        "vatAmount": "121.00",
                        "vatRatePercent": "121.00"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "recurringInvoiceId",
                  "lockedAt": "2026-07-01T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2026-07-01T09:30:00Z",
                  "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2026-07-01T09:30:00Z",
                  "peppolCheckedAt": "2026-07-01T09:30:00Z",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "assetId",
                      "costCenterId": "costCenterId",
                      "projectId": "projectId",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2026-07-01",
                      "recognitionEndDate": "2026-07-01",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2026-07-01",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2026-07-01T09:30:00Z",
                    "issueDate": "2026-07-01",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "id",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2026-07-01T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2026-07-01T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "importId",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2026-07-01T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": null
                      }
                    ]
                  },
                  "warnings": [
                    {
                      "code": "code",
                      "message": "message",
                      "fix": "fix"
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
        let expectedResponse = InvoicesIssueSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
            deliveryAddress: Nullable<InvoicesIssueSalesResponseDeliveryAddress>.value(InvoicesIssueSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("countryCode"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
            creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            agreementId: Nullable<String>.value("agreementId"),
            vatScheme: Nullable<InvoicesIssueSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesIssueSalesResponseAdvanceOrder>.value(InvoicesIssueSalesResponseAdvanceOrder(
                lines: [
                    InvoicesIssueSalesResponseAdvanceOrderLinesItem(
                        description: "description",
                        quantity: Optional("121.0000"),
                        unitPriceExclVat: Optional("121.0000"),
                        netAmount: "121.00",
                        vatAmount: "121.00",
                        vatRatePercent: Optional("121.00")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
            lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesIssueSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("assetId"),
                    costCenterId: Nullable<String>.value("costCenterId"),
                    projectId: Nullable<String>.value("projectId"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionMilestones: Nullable<[InvoicesIssueSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesIssueSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesIssueSalesResponseVatEvidence>.value(InvoicesIssueSalesResponseVatEvidence(
                capturedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2026-07-01")!,
                scheme: InvoicesIssueSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesIssueSalesResponseVatEvidencePartner(
                    id: "id",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesIssueSalesResponseVatEvidenceVies>.value(InvoicesIssueSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesIssueSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesIssueSalesResponseVatEvidenceRateTable>.value(InvoicesIssueSalesResponseVatEvidenceRateTable(
                    importId: "importId",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesIssueSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: .null
                    )
                ]
            )),
            warnings: [
                InvoicesIssueSalesResponseWarningsItem(
                    code: "code",
                    message: "message",
                    fix: "fix"
                )
            ]
        )
        let response = try await client.sales.invoicesIssue(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesIssue2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "x",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "xy",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "x",
                  "reversedAt": "2024-01-15T09:30:00Z",
                  "reversalJournalTransactionId": "x",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "x",
                  "creditedInvoiceId": "x",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2023-01-15",
                  "agreementId": "x",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      },
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "x",
                  "lockedAt": "2024-01-15T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2024-01-15T09:30:00Z",
                  "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2024-01-15T09:30:00Z",
                  "peppolCheckedAt": "2024-01-15T09:30:00Z",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2024-01-15T09:30:00Z",
                    "issueDate": "2023-01-15",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "x",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2024-01-15T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2024-01-15T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "x",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2024-01-15T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      },
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      }
                    ]
                  },
                  "warnings": [
                    {
                      "code": "code",
                      "message": "message",
                      "fix": "x"
                    },
                    {
                      "code": "code",
                      "message": "message",
                      "fix": "x"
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
        let expectedResponse = InvoicesIssueSalesResponse(
            id: "x",
            partnerId: "x",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("x"),
            deliveryAddress: Nullable<InvoicesIssueSalesResponseDeliveryAddress>.value(InvoicesIssueSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("xy"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("x"),
            reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("x"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            agreementId: Nullable<String>.value("x"),
            vatScheme: Nullable<InvoicesIssueSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesIssueSalesResponseAdvanceOrder>.value(InvoicesIssueSalesResponseAdvanceOrder(
                lines: [
                    InvoicesIssueSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    ),
                    InvoicesIssueSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("x"),
            lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesIssueSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesIssueSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesIssueSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesIssueSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                ),
                InvoicesIssueSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesIssueSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesIssueSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesIssueSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesIssueSalesResponseVatEvidence>.value(InvoicesIssueSalesResponseVatEvidence(
                capturedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2023-01-15")!,
                scheme: InvoicesIssueSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesIssueSalesResponseVatEvidencePartner(
                    id: "x",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesIssueSalesResponseVatEvidenceVies>.value(InvoicesIssueSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesIssueSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesIssueSalesResponseVatEvidenceRateTable>.value(InvoicesIssueSalesResponseVatEvidenceRateTable(
                    importId: "x",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesIssueSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    ),
                    InvoicesIssueSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    )
                ]
            )),
            warnings: [
                InvoicesIssueSalesResponseWarningsItem(
                    code: "code",
                    message: "message",
                    fix: "x"
                ),
                InvoicesIssueSalesResponseWarningsItem(
                    code: "code",
                    message: "message",
                    fix: "x"
                )
            ]
        )
        let response = try await client.sales.invoicesIssue(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesReverse1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "salesTaxExemptionId",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "countryCode",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "journalTransactionId",
                  "reversedAt": "2026-07-01T09:30:00Z",
                  "reversalJournalTransactionId": "reversalJournalTransactionId",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "appliedToInvoiceId",
                  "creditedInvoiceId": "creditedInvoiceId",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2026-07-01",
                  "agreementId": "agreementId",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "description",
                        "quantity": "121.0000",
                        "unitPriceExclVat": "121.0000",
                        "netAmount": "121.00",
                        "vatAmount": "121.00",
                        "vatRatePercent": "121.00"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "recurringInvoiceId",
                  "lockedAt": "2026-07-01T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2026-07-01T09:30:00Z",
                  "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2026-07-01T09:30:00Z",
                  "peppolCheckedAt": "2026-07-01T09:30:00Z",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "assetId",
                      "costCenterId": "costCenterId",
                      "projectId": "projectId",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2026-07-01",
                      "recognitionEndDate": "2026-07-01",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2026-07-01",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2026-07-01T09:30:00Z",
                    "issueDate": "2026-07-01",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "id",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2026-07-01T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2026-07-01T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "importId",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2026-07-01T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": null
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
        let expectedResponse = InvoicesReverseSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
            deliveryAddress: Nullable<InvoicesReverseSalesResponseDeliveryAddress>.value(InvoicesReverseSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("countryCode"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
            creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            agreementId: Nullable<String>.value("agreementId"),
            vatScheme: Nullable<InvoicesReverseSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesReverseSalesResponseAdvanceOrder>.value(InvoicesReverseSalesResponseAdvanceOrder(
                lines: [
                    InvoicesReverseSalesResponseAdvanceOrderLinesItem(
                        description: "description",
                        quantity: Optional("121.0000"),
                        unitPriceExclVat: Optional("121.0000"),
                        netAmount: "121.00",
                        vatAmount: "121.00",
                        vatRatePercent: Optional("121.00")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
            lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesReverseSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("assetId"),
                    costCenterId: Nullable<String>.value("costCenterId"),
                    projectId: Nullable<String>.value("projectId"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionMilestones: Nullable<[InvoicesReverseSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesReverseSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesReverseSalesResponseVatEvidence>.value(InvoicesReverseSalesResponseVatEvidence(
                capturedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2026-07-01")!,
                scheme: InvoicesReverseSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesReverseSalesResponseVatEvidencePartner(
                    id: "id",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesReverseSalesResponseVatEvidenceVies>.value(InvoicesReverseSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesReverseSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesReverseSalesResponseVatEvidenceRateTable>.value(InvoicesReverseSalesResponseVatEvidenceRateTable(
                    importId: "importId",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesReverseSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: .null
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesReverse(
            request: .init(
                id: "id",
                reason: "reason"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesReverse2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "x",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "xy",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "x",
                  "reversedAt": "2024-01-15T09:30:00Z",
                  "reversalJournalTransactionId": "x",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "x",
                  "creditedInvoiceId": "x",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2023-01-15",
                  "agreementId": "x",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      },
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "x",
                  "lockedAt": "2024-01-15T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2024-01-15T09:30:00Z",
                  "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2024-01-15T09:30:00Z",
                  "peppolCheckedAt": "2024-01-15T09:30:00Z",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2024-01-15T09:30:00Z",
                    "issueDate": "2023-01-15",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "x",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2024-01-15T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2024-01-15T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "x",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2024-01-15T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      },
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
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
        let expectedResponse = InvoicesReverseSalesResponse(
            id: "x",
            partnerId: "x",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("x"),
            deliveryAddress: Nullable<InvoicesReverseSalesResponseDeliveryAddress>.value(InvoicesReverseSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("xy"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("x"),
            reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("x"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            agreementId: Nullable<String>.value("x"),
            vatScheme: Nullable<InvoicesReverseSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesReverseSalesResponseAdvanceOrder>.value(InvoicesReverseSalesResponseAdvanceOrder(
                lines: [
                    InvoicesReverseSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    ),
                    InvoicesReverseSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("x"),
            lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesReverseSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesReverseSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesReverseSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesReverseSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                ),
                InvoicesReverseSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesReverseSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesReverseSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesReverseSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesReverseSalesResponseVatEvidence>.value(InvoicesReverseSalesResponseVatEvidence(
                capturedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2023-01-15")!,
                scheme: InvoicesReverseSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesReverseSalesResponseVatEvidencePartner(
                    id: "x",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesReverseSalesResponseVatEvidenceVies>.value(InvoicesReverseSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesReverseSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesReverseSalesResponseVatEvidenceRateTable>.value(InvoicesReverseSalesResponseVatEvidenceRateTable(
                    importId: "x",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesReverseSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    ),
                    InvoicesReverseSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesReverse(
            request: .init(
                id: "x",
                reason: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesLock1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "salesTaxExemptionId",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "countryCode",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "journalTransactionId",
                  "reversedAt": "2026-07-01T09:30:00Z",
                  "reversalJournalTransactionId": "reversalJournalTransactionId",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "appliedToInvoiceId",
                  "creditedInvoiceId": "creditedInvoiceId",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2026-07-01",
                  "agreementId": "agreementId",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "description",
                        "quantity": "121.0000",
                        "unitPriceExclVat": "121.0000",
                        "netAmount": "121.00",
                        "vatAmount": "121.00",
                        "vatRatePercent": "121.00"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "recurringInvoiceId",
                  "lockedAt": "2026-07-01T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2026-07-01T09:30:00Z",
                  "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2026-07-01T09:30:00Z",
                  "peppolCheckedAt": "2026-07-01T09:30:00Z",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "assetId",
                      "costCenterId": "costCenterId",
                      "projectId": "projectId",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2026-07-01",
                      "recognitionEndDate": "2026-07-01",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2026-07-01",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2026-07-01T09:30:00Z",
                    "issueDate": "2026-07-01",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "id",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2026-07-01T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2026-07-01T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "importId",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2026-07-01T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": null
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
        let expectedResponse = InvoicesLockSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
            deliveryAddress: Nullable<InvoicesLockSalesResponseDeliveryAddress>.value(InvoicesLockSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("countryCode"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
            creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            agreementId: Nullable<String>.value("agreementId"),
            vatScheme: Nullable<InvoicesLockSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesLockSalesResponseAdvanceOrder>.value(InvoicesLockSalesResponseAdvanceOrder(
                lines: [
                    InvoicesLockSalesResponseAdvanceOrderLinesItem(
                        description: "description",
                        quantity: Optional("121.0000"),
                        unitPriceExclVat: Optional("121.0000"),
                        netAmount: "121.00",
                        vatAmount: "121.00",
                        vatRatePercent: Optional("121.00")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
            lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesLockSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("assetId"),
                    costCenterId: Nullable<String>.value("costCenterId"),
                    projectId: Nullable<String>.value("projectId"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionMilestones: Nullable<[InvoicesLockSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesLockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesLockSalesResponseVatEvidence>.value(InvoicesLockSalesResponseVatEvidence(
                capturedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2026-07-01")!,
                scheme: InvoicesLockSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesLockSalesResponseVatEvidencePartner(
                    id: "id",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesLockSalesResponseVatEvidenceVies>.value(InvoicesLockSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesLockSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesLockSalesResponseVatEvidenceRateTable>.value(InvoicesLockSalesResponseVatEvidenceRateTable(
                    importId: "importId",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesLockSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: .null
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesLock(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesLock2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "x",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "xy",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "x",
                  "reversedAt": "2024-01-15T09:30:00Z",
                  "reversalJournalTransactionId": "x",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "x",
                  "creditedInvoiceId": "x",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2023-01-15",
                  "agreementId": "x",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      },
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "x",
                  "lockedAt": "2024-01-15T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2024-01-15T09:30:00Z",
                  "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2024-01-15T09:30:00Z",
                  "peppolCheckedAt": "2024-01-15T09:30:00Z",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2024-01-15T09:30:00Z",
                    "issueDate": "2023-01-15",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "x",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2024-01-15T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2024-01-15T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "x",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2024-01-15T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      },
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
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
        let expectedResponse = InvoicesLockSalesResponse(
            id: "x",
            partnerId: "x",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("x"),
            deliveryAddress: Nullable<InvoicesLockSalesResponseDeliveryAddress>.value(InvoicesLockSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("xy"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("x"),
            reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("x"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            agreementId: Nullable<String>.value("x"),
            vatScheme: Nullable<InvoicesLockSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesLockSalesResponseAdvanceOrder>.value(InvoicesLockSalesResponseAdvanceOrder(
                lines: [
                    InvoicesLockSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    ),
                    InvoicesLockSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("x"),
            lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesLockSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesLockSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesLockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesLockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                ),
                InvoicesLockSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesLockSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesLockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesLockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesLockSalesResponseVatEvidence>.value(InvoicesLockSalesResponseVatEvidence(
                capturedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2023-01-15")!,
                scheme: InvoicesLockSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesLockSalesResponseVatEvidencePartner(
                    id: "x",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesLockSalesResponseVatEvidenceVies>.value(InvoicesLockSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesLockSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesLockSalesResponseVatEvidenceRateTable>.value(InvoicesLockSalesResponseVatEvidenceRateTable(
                    importId: "x",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesLockSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    ),
                    InvoicesLockSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesLock(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesUnlock1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "salesTaxExemptionId",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "countryCode",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "journalTransactionId",
                  "reversedAt": "2026-07-01T09:30:00Z",
                  "reversalJournalTransactionId": "reversalJournalTransactionId",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "appliedToInvoiceId",
                  "creditedInvoiceId": "creditedInvoiceId",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2026-07-01",
                  "agreementId": "agreementId",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "description",
                        "quantity": "121.0000",
                        "unitPriceExclVat": "121.0000",
                        "netAmount": "121.00",
                        "vatAmount": "121.00",
                        "vatRatePercent": "121.00"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "recurringInvoiceId",
                  "lockedAt": "2026-07-01T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2026-07-01T09:30:00Z",
                  "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2026-07-01T09:30:00Z",
                  "peppolCheckedAt": "2026-07-01T09:30:00Z",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "assetId",
                      "costCenterId": "costCenterId",
                      "projectId": "projectId",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2026-07-01",
                      "recognitionEndDate": "2026-07-01",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2026-07-01",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2026-07-01T09:30:00Z",
                    "issueDate": "2026-07-01",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "id",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2026-07-01T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2026-07-01T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "importId",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2026-07-01T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": null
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
        let expectedResponse = InvoicesUnlockSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
            deliveryAddress: Nullable<InvoicesUnlockSalesResponseDeliveryAddress>.value(InvoicesUnlockSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("countryCode"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
            creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            agreementId: Nullable<String>.value("agreementId"),
            vatScheme: Nullable<InvoicesUnlockSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesUnlockSalesResponseAdvanceOrder>.value(InvoicesUnlockSalesResponseAdvanceOrder(
                lines: [
                    InvoicesUnlockSalesResponseAdvanceOrderLinesItem(
                        description: "description",
                        quantity: Optional("121.0000"),
                        unitPriceExclVat: Optional("121.0000"),
                        netAmount: "121.00",
                        vatAmount: "121.00",
                        vatRatePercent: Optional("121.00")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
            lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesUnlockSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("assetId"),
                    costCenterId: Nullable<String>.value("costCenterId"),
                    projectId: Nullable<String>.value("projectId"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionMilestones: Nullable<[InvoicesUnlockSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesUnlockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesUnlockSalesResponseVatEvidence>.value(InvoicesUnlockSalesResponseVatEvidence(
                capturedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2026-07-01")!,
                scheme: InvoicesUnlockSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesUnlockSalesResponseVatEvidencePartner(
                    id: "id",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesUnlockSalesResponseVatEvidenceVies>.value(InvoicesUnlockSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesUnlockSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesUnlockSalesResponseVatEvidenceRateTable>.value(InvoicesUnlockSalesResponseVatEvidenceRateTable(
                    importId: "importId",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesUnlockSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: .null
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesUnlock(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesUnlock2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "x",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "xy",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "x",
                  "reversedAt": "2024-01-15T09:30:00Z",
                  "reversalJournalTransactionId": "x",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "x",
                  "creditedInvoiceId": "x",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2023-01-15",
                  "agreementId": "x",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      },
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "x",
                  "lockedAt": "2024-01-15T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2024-01-15T09:30:00Z",
                  "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2024-01-15T09:30:00Z",
                  "peppolCheckedAt": "2024-01-15T09:30:00Z",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2024-01-15T09:30:00Z",
                    "issueDate": "2023-01-15",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "x",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2024-01-15T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2024-01-15T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "x",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2024-01-15T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      },
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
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
        let expectedResponse = InvoicesUnlockSalesResponse(
            id: "x",
            partnerId: "x",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("x"),
            deliveryAddress: Nullable<InvoicesUnlockSalesResponseDeliveryAddress>.value(InvoicesUnlockSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("xy"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("x"),
            reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("x"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            agreementId: Nullable<String>.value("x"),
            vatScheme: Nullable<InvoicesUnlockSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesUnlockSalesResponseAdvanceOrder>.value(InvoicesUnlockSalesResponseAdvanceOrder(
                lines: [
                    InvoicesUnlockSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    ),
                    InvoicesUnlockSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("x"),
            lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesUnlockSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesUnlockSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesUnlockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesUnlockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                ),
                InvoicesUnlockSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesUnlockSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesUnlockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesUnlockSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesUnlockSalesResponseVatEvidence>.value(InvoicesUnlockSalesResponseVatEvidence(
                capturedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2023-01-15")!,
                scheme: InvoicesUnlockSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesUnlockSalesResponseVatEvidencePartner(
                    id: "x",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesUnlockSalesResponseVatEvidenceVies>.value(InvoicesUnlockSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesUnlockSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesUnlockSalesResponseVatEvidenceRateTable>.value(InvoicesUnlockSalesResponseVatEvidenceRateTable(
                    importId: "x",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesUnlockSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    ),
                    InvoicesUnlockSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesUnlock(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPaymentLink1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "url": "url",
                  "source": "stripe"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPaymentLinkSalesResponse(
            url: Nullable<String>.value("url"),
            source: Nullable<InvoicesPaymentLinkSalesResponseSource>.value(.stripe)
        )
        let response = try await client.sales.invoicesPaymentLink(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPaymentLink2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "url": "url",
                  "source": "stripe"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPaymentLinkSalesResponse(
            url: Nullable<String>.value("url"),
            source: Nullable<InvoicesPaymentLinkSalesResponseSource>.value(.stripe)
        )
        let response = try await client.sales.invoicesPaymentLink(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPaymentSettingsGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "paymentLinkTemplate": "paymentLinkTemplate"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPaymentSettingsGetSalesResponse(
            paymentLinkTemplate: Nullable<String>.value("paymentLinkTemplate")
        )
        let response = try await client.sales.invoicesPaymentSettingsGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPaymentSettingsGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "paymentLinkTemplate": "paymentLinkTemplate"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPaymentSettingsGetSalesResponse(
            paymentLinkTemplate: Nullable<String>.value("paymentLinkTemplate")
        )
        let response = try await client.sales.invoicesPaymentSettingsGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPaymentSettingsUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "paymentLinkTemplate": "paymentLinkTemplate"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPaymentSettingsUpdateSalesResponse(
            paymentLinkTemplate: Nullable<String>.value("paymentLinkTemplate")
        )
        let response = try await client.sales.invoicesPaymentSettingsUpdate(
            request: .init(paymentLinkTemplate: .null),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesPaymentSettingsUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "paymentLinkTemplate": "paymentLinkTemplate"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesPaymentSettingsUpdateSalesResponse(
            paymentLinkTemplate: Nullable<String>.value("paymentLinkTemplate")
        )
        let response = try await client.sales.invoicesPaymentSettingsUpdate(
            request: .init(paymentLinkTemplate: .null),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionSchedulesList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "invoiceId": "invoiceId",
                      "invoiceLineId": "invoiceLineId",
                      "method": "point_in_time",
                      "status": "pending",
                      "scheduleDate": "2026-07-01",
                      "description": "description",
                      "amount": "amount",
                      "journalTransactionId": "journalTransactionId",
                      "recognizedAt": "2026-07-01T09:30:00Z",
                      "sortOrder": 1000000,
                      "createdAt": "2026-07-01T09:30:00Z"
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
        let expectedResponse = RecognitionSchedulesListSalesResponse(
            rows: [
                RecognitionSchedulesListSalesResponseRowsItem(
                    id: "id",
                    invoiceId: "invoiceId",
                    invoiceLineId: "invoiceLineId",
                    method: .pointInTime,
                    status: .pending,
                    scheduleDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    description: Nullable<String>.value("description"),
                    amount: "amount",
                    journalTransactionId: Nullable<String>.value("journalTransactionId"),
                    recognizedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    sortOrder: 1000000,
                    createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.recognitionSchedulesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionSchedulesList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "invoiceId": "x",
                      "invoiceLineId": "x",
                      "method": "point_in_time",
                      "status": "pending",
                      "scheduleDate": "2023-01-15",
                      "description": "description",
                      "amount": "amount",
                      "journalTransactionId": "x",
                      "recognizedAt": "2024-01-15T09:30:00Z",
                      "sortOrder": 1000000,
                      "createdAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "invoiceId": "x",
                      "invoiceLineId": "x",
                      "method": "point_in_time",
                      "status": "pending",
                      "scheduleDate": "2023-01-15",
                      "description": "description",
                      "amount": "amount",
                      "journalTransactionId": "x",
                      "recognizedAt": "2024-01-15T09:30:00Z",
                      "sortOrder": 1000000,
                      "createdAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = RecognitionSchedulesListSalesResponse(
            rows: [
                RecognitionSchedulesListSalesResponseRowsItem(
                    id: "x",
                    invoiceId: "x",
                    invoiceLineId: "x",
                    method: .pointInTime,
                    status: .pending,
                    scheduleDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    description: Nullable<String>.value("description"),
                    amount: "amount",
                    journalTransactionId: Nullable<String>.value("x"),
                    recognizedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    sortOrder: 1000000,
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                RecognitionSchedulesListSalesResponseRowsItem(
                    id: "x",
                    invoiceId: "x",
                    invoiceLineId: "x",
                    method: .pointInTime,
                    status: .pending,
                    scheduleDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    description: Nullable<String>.value("description"),
                    amount: "amount",
                    journalTransactionId: Nullable<String>.value("x"),
                    recognizedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    sortOrder: 1000000,
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.recognitionSchedulesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesApplyAdvance1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2026-07-01",
                  "dueDate": "2026-07-01",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "salesTaxExemptionId",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "countryCode",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "journalTransactionId",
                  "reversedAt": "2026-07-01T09:30:00Z",
                  "reversalJournalTransactionId": "reversalJournalTransactionId",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "appliedToInvoiceId",
                  "creditedInvoiceId": "creditedInvoiceId",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2026-07-01",
                  "agreementId": "agreementId",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "description",
                        "quantity": "121.0000",
                        "unitPriceExclVat": "121.0000",
                        "netAmount": "121.00",
                        "vatAmount": "121.00",
                        "vatRatePercent": "121.00"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "recurringInvoiceId",
                  "lockedAt": "2026-07-01T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2026-07-01T09:30:00Z",
                  "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2026-07-01T09:30:00Z",
                  "peppolCheckedAt": "2026-07-01T09:30:00Z",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "assetId",
                      "costCenterId": "costCenterId",
                      "projectId": "projectId",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2026-07-01",
                      "recognitionEndDate": "2026-07-01",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2026-07-01",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2026-07-01T09:30:00Z",
                    "issueDate": "2026-07-01",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "id",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2026-07-01T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2026-07-01T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "importId",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2026-07-01T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": null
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
        let expectedResponse = InvoicesApplyAdvanceSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
            deliveryAddress: Nullable<InvoicesApplyAdvanceSalesResponseDeliveryAddress>.value(InvoicesApplyAdvanceSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("countryCode"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
            creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            agreementId: Nullable<String>.value("agreementId"),
            vatScheme: Nullable<InvoicesApplyAdvanceSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesApplyAdvanceSalesResponseAdvanceOrder>.value(InvoicesApplyAdvanceSalesResponseAdvanceOrder(
                lines: [
                    InvoicesApplyAdvanceSalesResponseAdvanceOrderLinesItem(
                        description: "description",
                        quantity: Optional("121.0000"),
                        unitPriceExclVat: Optional("121.0000"),
                        netAmount: "121.00",
                        vatAmount: "121.00",
                        vatRatePercent: Optional("121.00")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
            lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesApplyAdvanceSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("assetId"),
                    costCenterId: Nullable<String>.value("costCenterId"),
                    projectId: Nullable<String>.value("projectId"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    recognitionMilestones: Nullable<[InvoicesApplyAdvanceSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesApplyAdvanceSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesApplyAdvanceSalesResponseVatEvidence>.value(InvoicesApplyAdvanceSalesResponseVatEvidence(
                capturedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2026-07-01")!,
                scheme: InvoicesApplyAdvanceSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesApplyAdvanceSalesResponseVatEvidencePartner(
                    id: "id",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesApplyAdvanceSalesResponseVatEvidenceVies>.value(InvoicesApplyAdvanceSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesApplyAdvanceSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesApplyAdvanceSalesResponseVatEvidenceRateTable>.value(InvoicesApplyAdvanceSalesResponseVatEvidenceRateTable(
                    importId: "importId",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesApplyAdvanceSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: .null
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesApplyAdvance(
            request: .init(
                advanceId: "advanceId",
                invoiceId: "invoiceId"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesApplyAdvance2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "invoice",
                  "status": "draft",
                  "paymentStatus": "unpaid",
                  "series": "series",
                  "number": 1000000,
                  "fullNumber": "fullNumber",
                  "issueDate": "2023-01-15",
                  "dueDate": "2023-01-15",
                  "currency": "currency",
                  "fxRate": "fxRate",
                  "netTotal": "netTotal",
                  "vatTotal": "vatTotal",
                  "grossTotal": "grossTotal",
                  "salesTaxPercent": "salesTaxPercent",
                  "salesTaxTotal": "salesTaxTotal",
                  "salesTaxJurisdiction": "salesTaxJurisdiction",
                  "salesTaxExemptionId": "x",
                  "deliveryAddress": {
                    "street": "street",
                    "city": "city",
                    "postalCode": "postalCode",
                    "countryCode": "xy",
                    "subdivision": "subdivision"
                  },
                  "paidAmount": "paidAmount",
                  "advanceVatOnPayment": true,
                  "journalTransactionId": "x",
                  "reversedAt": "2024-01-15T09:30:00Z",
                  "reversalJournalTransactionId": "x",
                  "reversalReason": "reversalReason",
                  "appliedToInvoiceId": "x",
                  "creditedInvoiceId": "x",
                  "creditedInvoiceReference": "creditedInvoiceReference",
                  "creditedInvoiceDate": "2023-01-15",
                  "agreementId": "x",
                  "vatScheme": "domestic",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "vatCountryCode": "vatCountryCode",
                  "deemedSupplier": true,
                  "notes": "notes",
                  "documentRef": "documentRef",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "seriesLabel": "seriesLabel",
                  "discountPercent": "discountPercent",
                  "orderNumber": "orderNumber",
                  "advanceOrder": {
                    "lines": [
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      },
                      {
                        "description": "x",
                        "unit": "x",
                        "quantity": "quantity",
                        "unitPriceExclVat": "unitPriceExclVat",
                        "netAmount": "netAmount",
                        "vatAmount": "vatAmount",
                        "vatClassifierCode": "x",
                        "vatRatePercent": "vatRatePercent"
                      }
                    ]
                  },
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "locale": "locale",
                  "recurringInvoiceId": "x",
                  "lockedAt": "2024-01-15T09:30:00Z",
                  "lockedBy": "lockedBy",
                  "payToken": "payToken",
                  "payLinkEnabled": true,
                  "debtRemindersEnabled": true,
                  "einvoiceSystem": "einvoiceSystem",
                  "einvoiceTransport": "einvoiceTransport",
                  "einvoiceMessageId": "einvoiceMessageId",
                  "einvoiceNumber": "einvoiceNumber",
                  "einvoiceStatus": "einvoiceStatus",
                  "einvoiceDetail": "einvoiceDetail",
                  "einvoiceSentAt": "2024-01-15T09:30:00Z",
                  "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                  "peppolMessageId": "peppolMessageId",
                  "peppolStatus": "peppolStatus",
                  "peppolDetail": "peppolDetail",
                  "peppolSentAt": "2024-01-15T09:30:00Z",
                  "peppolCheckedAt": "2024-01-15T09:30:00Z",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "advanceAppliedAmount": "advanceAppliedAmount",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "unitPriceInclVat": "unitPriceInclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "accountCode": "accountCode",
                      "assetId": "x",
                      "costCenterId": "x",
                      "projectId": "x",
                      "lineNet": "lineNet",
                      "lineVat": "lineVat",
                      "lineGross": "lineGross",
                      "sortOrder": 1000000,
                      "recognitionMethod": "point_in_time",
                      "recognitionStartDate": "2023-01-15",
                      "recognitionEndDate": "2023-01-15",
                      "recognitionMilestones": [
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        },
                        {
                          "description": "description",
                          "expectedDate": "2023-01-15",
                          "percent": "percent"
                        }
                      ],
                      "standaloneSellingPrice": "standaloneSellingPrice",
                      "allocatedNet": "allocatedNet",
                      "refundEstimatePercent": "refundEstimatePercent"
                    }
                  ],
                  "vatEvidence": {
                    "capturedAt": "2024-01-15T09:30:00Z",
                    "issueDate": "2023-01-15",
                    "scheme": {
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true
                    },
                    "partner": {
                      "id": "x",
                      "vatCode": "vatCode",
                      "vatValid": true,
                      "vatValidatedAt": "2024-01-15T09:30:00Z"
                    },
                    "vies": {
                      "valid": true,
                      "countryCode": "countryCode",
                      "vatNumber": "vatNumber",
                      "name": "name",
                      "address": "address",
                      "requestIdentifier": "requestIdentifier",
                      "checkedAt": "2024-01-15T09:30:00Z"
                    },
                    "location": {
                      "billingCountryCode": "billingCountryCode",
                      "source": "source"
                    },
                    "rateTable": {
                      "importId": "x",
                      "situationOn": "situationOn",
                      "trigger": "trigger",
                      "startedAt": "2024-01-15T09:30:00Z"
                    },
                    "rates": [
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
                      },
                      {
                        "ratePercent": "ratePercent",
                        "country": "country",
                        "category": "category"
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
        let expectedResponse = InvoicesApplyAdvanceSalesResponse(
            id: "x",
            partnerId: "x",
            type: .invoice,
            status: .draft,
            paymentStatus: .unpaid,
            series: Nullable<String>.value("series"),
            number: Nullable<Int64>.value(1000000),
            fullNumber: Nullable<String>.value("fullNumber"),
            issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            currency: "currency",
            fxRate: Nullable<String>.value("fxRate"),
            netTotal: "netTotal",
            vatTotal: "vatTotal",
            grossTotal: "grossTotal",
            salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
            salesTaxTotal: "salesTaxTotal",
            salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
            salesTaxExemptionId: Nullable<String>.value("x"),
            deliveryAddress: Nullable<InvoicesApplyAdvanceSalesResponseDeliveryAddress>.value(InvoicesApplyAdvanceSalesResponseDeliveryAddress(
                street: Optional("street"),
                city: Optional("city"),
                postalCode: Optional("postalCode"),
                countryCode: Optional("xy"),
                subdivision: Optional("subdivision")
            )),
            paidAmount: "paidAmount",
            advanceVatOnPayment: true,
            journalTransactionId: Nullable<String>.value("x"),
            reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            reversalJournalTransactionId: Nullable<String>.value("x"),
            reversalReason: Nullable<String>.value("reversalReason"),
            appliedToInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceId: Nullable<String>.value("x"),
            creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
            creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            agreementId: Nullable<String>.value("x"),
            vatScheme: Nullable<InvoicesApplyAdvanceSalesResponseVatScheme>.value(.domestic),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            deemedSupplier: true,
            notes: Nullable<String>.value("notes"),
            documentRef: Nullable<String>.value("documentRef"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            discountPercent: "discountPercent",
            orderNumber: Nullable<String>.value("orderNumber"),
            advanceOrder: Nullable<InvoicesApplyAdvanceSalesResponseAdvanceOrder>.value(InvoicesApplyAdvanceSalesResponseAdvanceOrder(
                lines: [
                    InvoicesApplyAdvanceSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    ),
                    InvoicesApplyAdvanceSalesResponseAdvanceOrderLinesItem(
                        description: "x",
                        unit: Optional("x"),
                        quantity: Optional("quantity"),
                        unitPriceExclVat: Optional("unitPriceExclVat"),
                        netAmount: "netAmount",
                        vatAmount: "vatAmount",
                        vatClassifierCode: Optional("x"),
                        vatRatePercent: Optional("vatRatePercent")
                    )
                ]
            )),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            locale: Nullable<String>.value("locale"),
            recurringInvoiceId: Nullable<String>.value("x"),
            lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lockedBy: Nullable<String>.value("lockedBy"),
            payToken: Nullable<String>.value("payToken"),
            payLinkEnabled: true,
            debtRemindersEnabled: true,
            einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
            einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
            einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
            einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
            einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
            einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
            einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolMessageId: Nullable<String>.value("peppolMessageId"),
            peppolStatus: Nullable<String>.value("peppolStatus"),
            peppolDetail: Nullable<String>.value("peppolDetail"),
            peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            advanceAppliedAmount: Nullable<String>.value("advanceAppliedAmount"),
            lines: [
                InvoicesApplyAdvanceSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesApplyAdvanceSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesApplyAdvanceSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesApplyAdvanceSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                ),
                InvoicesApplyAdvanceSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    unitPriceInclVat: Nullable<String>.value("unitPriceInclVat"),
                    vatRatePercent: "vatRatePercent",
                    vatClassifierCode: Nullable<String>.value("vatClassifierCode"),
                    vatExemptionBasis: Nullable<String>.value("vatExemptionBasis"),
                    accountCode: Nullable<String>.value("accountCode"),
                    assetId: Nullable<String>.value("x"),
                    costCenterId: Nullable<String>.value("x"),
                    projectId: Nullable<String>.value("x"),
                    lineNet: "lineNet",
                    lineVat: "lineVat",
                    lineGross: "lineGross",
                    sortOrder: 1000000,
                    recognitionMethod: .pointInTime,
                    recognitionStartDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    recognitionMilestones: Nullable<[InvoicesApplyAdvanceSalesResponseLinesItemRecognitionMilestonesItem]>.value([
                        InvoicesApplyAdvanceSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        ),
                        InvoicesApplyAdvanceSalesResponseLinesItemRecognitionMilestonesItem(
                            description: "description",
                            expectedDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                            percent: "percent"
                        )
                    ]),
                    standaloneSellingPrice: Nullable<String>.value("standaloneSellingPrice"),
                    allocatedNet: Nullable<String>.value("allocatedNet"),
                    refundEstimatePercent: Nullable<String>.value("refundEstimatePercent")
                )
            ],
            vatEvidence: Nullable<InvoicesApplyAdvanceSalesResponseVatEvidence>.value(InvoicesApplyAdvanceSalesResponseVatEvidence(
                capturedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                issueDate: CalendarDate("2023-01-15")!,
                scheme: InvoicesApplyAdvanceSalesResponseVatEvidenceScheme(
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true
                ),
                partner: InvoicesApplyAdvanceSalesResponseVatEvidencePartner(
                    id: "x",
                    vatCode: Nullable<String>.value("vatCode"),
                    vatValid: Nullable<Bool>.value(true),
                    vatValidatedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601))
                ),
                vies: Nullable<InvoicesApplyAdvanceSalesResponseVatEvidenceVies>.value(InvoicesApplyAdvanceSalesResponseVatEvidenceVies(
                    valid: true,
                    countryCode: "countryCode",
                    vatNumber: "vatNumber",
                    name: Nullable<String>.value("name"),
                    address: Nullable<String>.value("address"),
                    requestIdentifier: Nullable<String>.value("requestIdentifier"),
                    checkedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                location: InvoicesApplyAdvanceSalesResponseVatEvidenceLocation(
                    billingCountryCode: Nullable<String>.value("billingCountryCode"),
                    source: Nullable<String>.value("source")
                ),
                rateTable: Nullable<InvoicesApplyAdvanceSalesResponseVatEvidenceRateTable>.value(InvoicesApplyAdvanceSalesResponseVatEvidenceRateTable(
                    importId: "x",
                    situationOn: "situationOn",
                    trigger: "trigger",
                    startedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                )),
                rates: [
                    InvoicesApplyAdvanceSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    ),
                    InvoicesApplyAdvanceSalesResponseVatEvidenceRatesItem(
                        ratePercent: "ratePercent",
                        country: "country",
                        category: Nullable<String>.value("category")
                    )
                ]
            ))
        )
        let response = try await client.sales.invoicesApplyAdvance(
            request: .init(
                advanceId: "x",
                invoiceId: "x"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "partnerId": "partnerId",
                      "type": "invoice",
                      "status": "draft",
                      "paymentStatus": "unpaid",
                      "series": "series",
                      "number": 1000000,
                      "fullNumber": "fullNumber",
                      "issueDate": "2026-07-01",
                      "dueDate": "2026-07-01",
                      "currency": "currency",
                      "fxRate": "fxRate",
                      "netTotal": "netTotal",
                      "vatTotal": "vatTotal",
                      "grossTotal": "grossTotal",
                      "salesTaxPercent": "salesTaxPercent",
                      "salesTaxTotal": "salesTaxTotal",
                      "salesTaxJurisdiction": "salesTaxJurisdiction",
                      "salesTaxExemptionId": "salesTaxExemptionId",
                      "deliveryAddress": {},
                      "paidAmount": "paidAmount",
                      "advanceVatOnPayment": true,
                      "journalTransactionId": "journalTransactionId",
                      "reversedAt": "2026-07-01T09:30:00Z",
                      "reversalJournalTransactionId": "reversalJournalTransactionId",
                      "reversalReason": "reversalReason",
                      "appliedToInvoiceId": "appliedToInvoiceId",
                      "creditedInvoiceId": "creditedInvoiceId",
                      "creditedInvoiceReference": "creditedInvoiceReference",
                      "creditedInvoiceDate": "2026-07-01",
                      "agreementId": "agreementId",
                      "vatScheme": "domestic",
                      "intrastatTransportMode": "intrastatTransportMode",
                      "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                      "intrastatRegion": "intrastatRegion",
                      "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true,
                      "notes": "notes",
                      "documentRef": "documentRef",
                      "operationTypeId": "operationTypeId",
                      "documentSeriesId": "documentSeriesId",
                      "seriesLabel": "seriesLabel",
                      "discountPercent": "discountPercent",
                      "orderNumber": "orderNumber",
                      "advanceOrder": {
                        "lines": [
                          {
                            "description": "description",
                            "quantity": "121.0000",
                            "unitPriceExclVat": "121.0000",
                            "netAmount": "121.00",
                            "vatAmount": "121.00",
                            "vatRatePercent": "121.00"
                          }
                        ]
                      },
                      "issuedByName": "issuedByName",
                      "issuedByTitle": "issuedByTitle",
                      "receivedByName": "receivedByName",
                      "receivedByTitle": "receivedByTitle",
                      "locale": "locale",
                      "recurringInvoiceId": "recurringInvoiceId",
                      "lockedAt": "2026-07-01T09:30:00Z",
                      "lockedBy": "lockedBy",
                      "payToken": "payToken",
                      "payLinkEnabled": true,
                      "debtRemindersEnabled": true,
                      "einvoiceSystem": "einvoiceSystem",
                      "einvoiceTransport": "einvoiceTransport",
                      "einvoiceMessageId": "einvoiceMessageId",
                      "einvoiceNumber": "einvoiceNumber",
                      "einvoiceStatus": "einvoiceStatus",
                      "einvoiceDetail": "einvoiceDetail",
                      "einvoiceSentAt": "2026-07-01T09:30:00Z",
                      "einvoiceCheckedAt": "2026-07-01T09:30:00Z",
                      "peppolMessageId": "peppolMessageId",
                      "peppolStatus": "peppolStatus",
                      "peppolDetail": "peppolDetail",
                      "peppolSentAt": "2026-07-01T09:30:00Z",
                      "peppolCheckedAt": "2026-07-01T09:30:00Z",
                      "createdAt": "2026-07-01T09:30:00Z",
                      "updatedAt": "2026-07-01T09:30:00Z",
                      "partnerName": "partnerName",
                      "advanceUnappliedAmount": "advanceUnappliedAmount"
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
        let expectedResponse = InvoicesListSalesResponse(
            rows: [
                InvoicesListSalesResponseRowsItem(
                    id: "id",
                    partnerId: "partnerId",
                    type: .invoice,
                    status: .draft,
                    paymentStatus: .unpaid,
                    series: Nullable<String>.value("series"),
                    number: Nullable<Int64>.value(1000000),
                    fullNumber: Nullable<String>.value("fullNumber"),
                    issueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    dueDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    currency: "currency",
                    fxRate: Nullable<String>.value("fxRate"),
                    netTotal: "netTotal",
                    vatTotal: "vatTotal",
                    grossTotal: "grossTotal",
                    salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
                    salesTaxTotal: "salesTaxTotal",
                    salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
                    salesTaxExemptionId: Nullable<String>.value("salesTaxExemptionId"),
                    deliveryAddress: Nullable<InvoicesListSalesResponseRowsItemDeliveryAddress>.value(InvoicesListSalesResponseRowsItemDeliveryAddress(

                    )),
                    paidAmount: "paidAmount",
                    advanceVatOnPayment: true,
                    journalTransactionId: Nullable<String>.value("journalTransactionId"),
                    reversedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    reversalJournalTransactionId: Nullable<String>.value("reversalJournalTransactionId"),
                    reversalReason: Nullable<String>.value("reversalReason"),
                    appliedToInvoiceId: Nullable<String>.value("appliedToInvoiceId"),
                    creditedInvoiceId: Nullable<String>.value("creditedInvoiceId"),
                    creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
                    creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    agreementId: Nullable<String>.value("agreementId"),
                    vatScheme: Nullable<InvoicesListSalesResponseRowsItemVatScheme>.value(.domestic),
                    intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
                    intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
                    intrastatRegion: Nullable<String>.value("intrastatRegion"),
                    intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true,
                    notes: Nullable<String>.value("notes"),
                    documentRef: Nullable<String>.value("documentRef"),
                    operationTypeId: Nullable<String>.value("operationTypeId"),
                    documentSeriesId: Nullable<String>.value("documentSeriesId"),
                    seriesLabel: Nullable<String>.value("seriesLabel"),
                    discountPercent: "discountPercent",
                    orderNumber: Nullable<String>.value("orderNumber"),
                    advanceOrder: Nullable<InvoicesListSalesResponseRowsItemAdvanceOrder>.value(InvoicesListSalesResponseRowsItemAdvanceOrder(
                        lines: [
                            InvoicesListSalesResponseRowsItemAdvanceOrderLinesItem(
                                description: "description",
                                quantity: Optional("121.0000"),
                                unitPriceExclVat: Optional("121.0000"),
                                netAmount: "121.00",
                                vatAmount: "121.00",
                                vatRatePercent: Optional("121.00")
                            )
                        ]
                    )),
                    issuedByName: Nullable<String>.value("issuedByName"),
                    issuedByTitle: Nullable<String>.value("issuedByTitle"),
                    receivedByName: Nullable<String>.value("receivedByName"),
                    receivedByTitle: Nullable<String>.value("receivedByTitle"),
                    locale: Nullable<String>.value("locale"),
                    recurringInvoiceId: Nullable<String>.value("recurringInvoiceId"),
                    lockedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    lockedBy: Nullable<String>.value("lockedBy"),
                    payToken: Nullable<String>.value("payToken"),
                    payLinkEnabled: true,
                    debtRemindersEnabled: true,
                    einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
                    einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
                    einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
                    einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
                    einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
                    einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
                    einvoiceSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    einvoiceCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    peppolMessageId: Nullable<String>.value("peppolMessageId"),
                    peppolStatus: Nullable<String>.value("peppolStatus"),
                    peppolDetail: Nullable<String>.value("peppolDetail"),
                    peppolSentAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    peppolCheckedAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                    partnerName: Nullable<String>.value("partnerName"),
                    advanceUnappliedAmount: Nullable<String>.value("advanceUnappliedAmount")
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
        let response = try await client.sales.invoicesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "partnerId": "x",
                      "type": "invoice",
                      "status": "draft",
                      "paymentStatus": "unpaid",
                      "series": "series",
                      "number": 1000000,
                      "fullNumber": "fullNumber",
                      "issueDate": "2023-01-15",
                      "dueDate": "2023-01-15",
                      "currency": "currency",
                      "fxRate": "fxRate",
                      "netTotal": "netTotal",
                      "vatTotal": "vatTotal",
                      "grossTotal": "grossTotal",
                      "salesTaxPercent": "salesTaxPercent",
                      "salesTaxTotal": "salesTaxTotal",
                      "salesTaxJurisdiction": "salesTaxJurisdiction",
                      "salesTaxExemptionId": "x",
                      "deliveryAddress": {
                        "street": "street",
                        "city": "city",
                        "postalCode": "postalCode",
                        "countryCode": "xy",
                        "subdivision": "subdivision"
                      },
                      "paidAmount": "paidAmount",
                      "advanceVatOnPayment": true,
                      "journalTransactionId": "x",
                      "reversedAt": "2024-01-15T09:30:00Z",
                      "reversalJournalTransactionId": "x",
                      "reversalReason": "reversalReason",
                      "appliedToInvoiceId": "x",
                      "creditedInvoiceId": "x",
                      "creditedInvoiceReference": "creditedInvoiceReference",
                      "creditedInvoiceDate": "2023-01-15",
                      "agreementId": "x",
                      "vatScheme": "domestic",
                      "intrastatTransportMode": "intrastatTransportMode",
                      "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                      "intrastatRegion": "intrastatRegion",
                      "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true,
                      "notes": "notes",
                      "documentRef": "documentRef",
                      "operationTypeId": "x",
                      "documentSeriesId": "x",
                      "seriesLabel": "seriesLabel",
                      "discountPercent": "discountPercent",
                      "orderNumber": "orderNumber",
                      "advanceOrder": {
                        "lines": [
                          {
                            "description": "x",
                            "unit": "x",
                            "quantity": "quantity",
                            "unitPriceExclVat": "unitPriceExclVat",
                            "netAmount": "netAmount",
                            "vatAmount": "vatAmount",
                            "vatClassifierCode": "x",
                            "vatRatePercent": "vatRatePercent"
                          },
                          {
                            "description": "x",
                            "unit": "x",
                            "quantity": "quantity",
                            "unitPriceExclVat": "unitPriceExclVat",
                            "netAmount": "netAmount",
                            "vatAmount": "vatAmount",
                            "vatClassifierCode": "x",
                            "vatRatePercent": "vatRatePercent"
                          }
                        ]
                      },
                      "issuedByName": "issuedByName",
                      "issuedByTitle": "issuedByTitle",
                      "receivedByName": "receivedByName",
                      "receivedByTitle": "receivedByTitle",
                      "locale": "locale",
                      "recurringInvoiceId": "x",
                      "lockedAt": "2024-01-15T09:30:00Z",
                      "lockedBy": "lockedBy",
                      "payToken": "payToken",
                      "payLinkEnabled": true,
                      "debtRemindersEnabled": true,
                      "einvoiceSystem": "einvoiceSystem",
                      "einvoiceTransport": "einvoiceTransport",
                      "einvoiceMessageId": "einvoiceMessageId",
                      "einvoiceNumber": "einvoiceNumber",
                      "einvoiceStatus": "einvoiceStatus",
                      "einvoiceDetail": "einvoiceDetail",
                      "einvoiceSentAt": "2024-01-15T09:30:00Z",
                      "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                      "peppolMessageId": "peppolMessageId",
                      "peppolStatus": "peppolStatus",
                      "peppolDetail": "peppolDetail",
                      "peppolSentAt": "2024-01-15T09:30:00Z",
                      "peppolCheckedAt": "2024-01-15T09:30:00Z",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "partnerName": "partnerName",
                      "advanceUnappliedAmount": "advanceUnappliedAmount"
                    },
                    {
                      "id": "x",
                      "partnerId": "x",
                      "type": "invoice",
                      "status": "draft",
                      "paymentStatus": "unpaid",
                      "series": "series",
                      "number": 1000000,
                      "fullNumber": "fullNumber",
                      "issueDate": "2023-01-15",
                      "dueDate": "2023-01-15",
                      "currency": "currency",
                      "fxRate": "fxRate",
                      "netTotal": "netTotal",
                      "vatTotal": "vatTotal",
                      "grossTotal": "grossTotal",
                      "salesTaxPercent": "salesTaxPercent",
                      "salesTaxTotal": "salesTaxTotal",
                      "salesTaxJurisdiction": "salesTaxJurisdiction",
                      "salesTaxExemptionId": "x",
                      "deliveryAddress": {
                        "street": "street",
                        "city": "city",
                        "postalCode": "postalCode",
                        "countryCode": "xy",
                        "subdivision": "subdivision"
                      },
                      "paidAmount": "paidAmount",
                      "advanceVatOnPayment": true,
                      "journalTransactionId": "x",
                      "reversedAt": "2024-01-15T09:30:00Z",
                      "reversalJournalTransactionId": "x",
                      "reversalReason": "reversalReason",
                      "appliedToInvoiceId": "x",
                      "creditedInvoiceId": "x",
                      "creditedInvoiceReference": "creditedInvoiceReference",
                      "creditedInvoiceDate": "2023-01-15",
                      "agreementId": "x",
                      "vatScheme": "domestic",
                      "intrastatTransportMode": "intrastatTransportMode",
                      "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                      "intrastatRegion": "intrastatRegion",
                      "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                      "vatCountryCode": "vatCountryCode",
                      "deemedSupplier": true,
                      "notes": "notes",
                      "documentRef": "documentRef",
                      "operationTypeId": "x",
                      "documentSeriesId": "x",
                      "seriesLabel": "seriesLabel",
                      "discountPercent": "discountPercent",
                      "orderNumber": "orderNumber",
                      "advanceOrder": {
                        "lines": [
                          {
                            "description": "x",
                            "unit": "x",
                            "quantity": "quantity",
                            "unitPriceExclVat": "unitPriceExclVat",
                            "netAmount": "netAmount",
                            "vatAmount": "vatAmount",
                            "vatClassifierCode": "x",
                            "vatRatePercent": "vatRatePercent"
                          },
                          {
                            "description": "x",
                            "unit": "x",
                            "quantity": "quantity",
                            "unitPriceExclVat": "unitPriceExclVat",
                            "netAmount": "netAmount",
                            "vatAmount": "vatAmount",
                            "vatClassifierCode": "x",
                            "vatRatePercent": "vatRatePercent"
                          }
                        ]
                      },
                      "issuedByName": "issuedByName",
                      "issuedByTitle": "issuedByTitle",
                      "receivedByName": "receivedByName",
                      "receivedByTitle": "receivedByTitle",
                      "locale": "locale",
                      "recurringInvoiceId": "x",
                      "lockedAt": "2024-01-15T09:30:00Z",
                      "lockedBy": "lockedBy",
                      "payToken": "payToken",
                      "payLinkEnabled": true,
                      "debtRemindersEnabled": true,
                      "einvoiceSystem": "einvoiceSystem",
                      "einvoiceTransport": "einvoiceTransport",
                      "einvoiceMessageId": "einvoiceMessageId",
                      "einvoiceNumber": "einvoiceNumber",
                      "einvoiceStatus": "einvoiceStatus",
                      "einvoiceDetail": "einvoiceDetail",
                      "einvoiceSentAt": "2024-01-15T09:30:00Z",
                      "einvoiceCheckedAt": "2024-01-15T09:30:00Z",
                      "peppolMessageId": "peppolMessageId",
                      "peppolStatus": "peppolStatus",
                      "peppolDetail": "peppolDetail",
                      "peppolSentAt": "2024-01-15T09:30:00Z",
                      "peppolCheckedAt": "2024-01-15T09:30:00Z",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z",
                      "partnerName": "partnerName",
                      "advanceUnappliedAmount": "advanceUnappliedAmount"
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
        let expectedResponse = InvoicesListSalesResponse(
            rows: [
                InvoicesListSalesResponseRowsItem(
                    id: "x",
                    partnerId: "x",
                    type: .invoice,
                    status: .draft,
                    paymentStatus: .unpaid,
                    series: Nullable<String>.value("series"),
                    number: Nullable<Int64>.value(1000000),
                    fullNumber: Nullable<String>.value("fullNumber"),
                    issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    currency: "currency",
                    fxRate: Nullable<String>.value("fxRate"),
                    netTotal: "netTotal",
                    vatTotal: "vatTotal",
                    grossTotal: "grossTotal",
                    salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
                    salesTaxTotal: "salesTaxTotal",
                    salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
                    salesTaxExemptionId: Nullable<String>.value("x"),
                    deliveryAddress: Nullable<InvoicesListSalesResponseRowsItemDeliveryAddress>.value(InvoicesListSalesResponseRowsItemDeliveryAddress(
                        street: Optional("street"),
                        city: Optional("city"),
                        postalCode: Optional("postalCode"),
                        countryCode: Optional("xy"),
                        subdivision: Optional("subdivision")
                    )),
                    paidAmount: "paidAmount",
                    advanceVatOnPayment: true,
                    journalTransactionId: Nullable<String>.value("x"),
                    reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    reversalJournalTransactionId: Nullable<String>.value("x"),
                    reversalReason: Nullable<String>.value("reversalReason"),
                    appliedToInvoiceId: Nullable<String>.value("x"),
                    creditedInvoiceId: Nullable<String>.value("x"),
                    creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
                    creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    agreementId: Nullable<String>.value("x"),
                    vatScheme: Nullable<InvoicesListSalesResponseRowsItemVatScheme>.value(.domestic),
                    intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
                    intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
                    intrastatRegion: Nullable<String>.value("intrastatRegion"),
                    intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true,
                    notes: Nullable<String>.value("notes"),
                    documentRef: Nullable<String>.value("documentRef"),
                    operationTypeId: Nullable<String>.value("x"),
                    documentSeriesId: Nullable<String>.value("x"),
                    seriesLabel: Nullable<String>.value("seriesLabel"),
                    discountPercent: "discountPercent",
                    orderNumber: Nullable<String>.value("orderNumber"),
                    advanceOrder: Nullable<InvoicesListSalesResponseRowsItemAdvanceOrder>.value(InvoicesListSalesResponseRowsItemAdvanceOrder(
                        lines: [
                            InvoicesListSalesResponseRowsItemAdvanceOrderLinesItem(
                                description: "x",
                                unit: Optional("x"),
                                quantity: Optional("quantity"),
                                unitPriceExclVat: Optional("unitPriceExclVat"),
                                netAmount: "netAmount",
                                vatAmount: "vatAmount",
                                vatClassifierCode: Optional("x"),
                                vatRatePercent: Optional("vatRatePercent")
                            ),
                            InvoicesListSalesResponseRowsItemAdvanceOrderLinesItem(
                                description: "x",
                                unit: Optional("x"),
                                quantity: Optional("quantity"),
                                unitPriceExclVat: Optional("unitPriceExclVat"),
                                netAmount: "netAmount",
                                vatAmount: "vatAmount",
                                vatClassifierCode: Optional("x"),
                                vatRatePercent: Optional("vatRatePercent")
                            )
                        ]
                    )),
                    issuedByName: Nullable<String>.value("issuedByName"),
                    issuedByTitle: Nullable<String>.value("issuedByTitle"),
                    receivedByName: Nullable<String>.value("receivedByName"),
                    receivedByTitle: Nullable<String>.value("receivedByTitle"),
                    locale: Nullable<String>.value("locale"),
                    recurringInvoiceId: Nullable<String>.value("x"),
                    lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lockedBy: Nullable<String>.value("lockedBy"),
                    payToken: Nullable<String>.value("payToken"),
                    payLinkEnabled: true,
                    debtRemindersEnabled: true,
                    einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
                    einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
                    einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
                    einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
                    einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
                    einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
                    einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    peppolMessageId: Nullable<String>.value("peppolMessageId"),
                    peppolStatus: Nullable<String>.value("peppolStatus"),
                    peppolDetail: Nullable<String>.value("peppolDetail"),
                    peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    partnerName: Nullable<String>.value("partnerName"),
                    advanceUnappliedAmount: Nullable<String>.value("advanceUnappliedAmount")
                ),
                InvoicesListSalesResponseRowsItem(
                    id: "x",
                    partnerId: "x",
                    type: .invoice,
                    status: .draft,
                    paymentStatus: .unpaid,
                    series: Nullable<String>.value("series"),
                    number: Nullable<Int64>.value(1000000),
                    fullNumber: Nullable<String>.value("fullNumber"),
                    issueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    dueDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    currency: "currency",
                    fxRate: Nullable<String>.value("fxRate"),
                    netTotal: "netTotal",
                    vatTotal: "vatTotal",
                    grossTotal: "grossTotal",
                    salesTaxPercent: Nullable<String>.value("salesTaxPercent"),
                    salesTaxTotal: "salesTaxTotal",
                    salesTaxJurisdiction: Nullable<String>.value("salesTaxJurisdiction"),
                    salesTaxExemptionId: Nullable<String>.value("x"),
                    deliveryAddress: Nullable<InvoicesListSalesResponseRowsItemDeliveryAddress>.value(InvoicesListSalesResponseRowsItemDeliveryAddress(
                        street: Optional("street"),
                        city: Optional("city"),
                        postalCode: Optional("postalCode"),
                        countryCode: Optional("xy"),
                        subdivision: Optional("subdivision")
                    )),
                    paidAmount: "paidAmount",
                    advanceVatOnPayment: true,
                    journalTransactionId: Nullable<String>.value("x"),
                    reversedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    reversalJournalTransactionId: Nullable<String>.value("x"),
                    reversalReason: Nullable<String>.value("reversalReason"),
                    appliedToInvoiceId: Nullable<String>.value("x"),
                    creditedInvoiceId: Nullable<String>.value("x"),
                    creditedInvoiceReference: Nullable<String>.value("creditedInvoiceReference"),
                    creditedInvoiceDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    agreementId: Nullable<String>.value("x"),
                    vatScheme: Nullable<InvoicesListSalesResponseRowsItemVatScheme>.value(.domestic),
                    intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
                    intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
                    intrastatRegion: Nullable<String>.value("intrastatRegion"),
                    intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    deemedSupplier: true,
                    notes: Nullable<String>.value("notes"),
                    documentRef: Nullable<String>.value("documentRef"),
                    operationTypeId: Nullable<String>.value("x"),
                    documentSeriesId: Nullable<String>.value("x"),
                    seriesLabel: Nullable<String>.value("seriesLabel"),
                    discountPercent: "discountPercent",
                    orderNumber: Nullable<String>.value("orderNumber"),
                    advanceOrder: Nullable<InvoicesListSalesResponseRowsItemAdvanceOrder>.value(InvoicesListSalesResponseRowsItemAdvanceOrder(
                        lines: [
                            InvoicesListSalesResponseRowsItemAdvanceOrderLinesItem(
                                description: "x",
                                unit: Optional("x"),
                                quantity: Optional("quantity"),
                                unitPriceExclVat: Optional("unitPriceExclVat"),
                                netAmount: "netAmount",
                                vatAmount: "vatAmount",
                                vatClassifierCode: Optional("x"),
                                vatRatePercent: Optional("vatRatePercent")
                            ),
                            InvoicesListSalesResponseRowsItemAdvanceOrderLinesItem(
                                description: "x",
                                unit: Optional("x"),
                                quantity: Optional("quantity"),
                                unitPriceExclVat: Optional("unitPriceExclVat"),
                                netAmount: "netAmount",
                                vatAmount: "vatAmount",
                                vatClassifierCode: Optional("x"),
                                vatRatePercent: Optional("vatRatePercent")
                            )
                        ]
                    )),
                    issuedByName: Nullable<String>.value("issuedByName"),
                    issuedByTitle: Nullable<String>.value("issuedByTitle"),
                    receivedByName: Nullable<String>.value("receivedByName"),
                    receivedByTitle: Nullable<String>.value("receivedByTitle"),
                    locale: Nullable<String>.value("locale"),
                    recurringInvoiceId: Nullable<String>.value("x"),
                    lockedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lockedBy: Nullable<String>.value("lockedBy"),
                    payToken: Nullable<String>.value("payToken"),
                    payLinkEnabled: true,
                    debtRemindersEnabled: true,
                    einvoiceSystem: Nullable<String>.value("einvoiceSystem"),
                    einvoiceTransport: Nullable<String>.value("einvoiceTransport"),
                    einvoiceMessageId: Nullable<String>.value("einvoiceMessageId"),
                    einvoiceNumber: Nullable<String>.value("einvoiceNumber"),
                    einvoiceStatus: Nullable<String>.value("einvoiceStatus"),
                    einvoiceDetail: Nullable<String>.value("einvoiceDetail"),
                    einvoiceSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    einvoiceCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    peppolMessageId: Nullable<String>.value("peppolMessageId"),
                    peppolStatus: Nullable<String>.value("peppolStatus"),
                    peppolDetail: Nullable<String>.value("peppolDetail"),
                    peppolSentAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    peppolCheckedAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    partnerName: Nullable<String>.value("partnerName"),
                    advanceUnappliedAmount: Nullable<String>.value("advanceUnappliedAmount")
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
        let response = try await client.sales.invoicesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2026-07-01",
                  "saleInvoiceId": "saleInvoiceId",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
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
        let expectedResponse = ActsCreateSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2026-07-01")!,
            saleInvoiceId: Nullable<String>.value("saleInvoiceId"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            lines: [
                ActsCreateSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                )
            ]
        )
        let response = try await client.sales.actsCreate(
            request: .init(partnerId: "partnerId"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2023-01-15",
                  "saleInvoiceId": "x",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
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
        let expectedResponse = ActsCreateSalesResponse(
            id: "x",
            partnerId: "x",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2023-01-15")!,
            saleInvoiceId: Nullable<String>.value("x"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lines: [
                ActsCreateSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                ),
                ActsCreateSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                )
            ]
        )
        let response = try await client.sales.actsCreate(
            request: .init(partnerId: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2026-07-01",
                  "saleInvoiceId": "saleInvoiceId",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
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
        let expectedResponse = ActsUpdateSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2026-07-01")!,
            saleInvoiceId: Nullable<String>.value("saleInvoiceId"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            lines: [
                ActsUpdateSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                )
            ]
        )
        let response = try await client.sales.actsUpdate(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2023-01-15",
                  "saleInvoiceId": "x",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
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
        let expectedResponse = ActsUpdateSalesResponse(
            id: "x",
            partnerId: "x",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2023-01-15")!,
            saleInvoiceId: Nullable<String>.value("x"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lines: [
                ActsUpdateSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                ),
                ActsUpdateSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                )
            ]
        )
        let response = try await client.sales.actsUpdate(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsIssue1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2026-07-01",
                  "saleInvoiceId": "saleInvoiceId",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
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
        let expectedResponse = ActsIssueSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2026-07-01")!,
            saleInvoiceId: Nullable<String>.value("saleInvoiceId"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            lines: [
                ActsIssueSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                )
            ]
        )
        let response = try await client.sales.actsIssue(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsIssue2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2023-01-15",
                  "saleInvoiceId": "x",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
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
        let expectedResponse = ActsIssueSalesResponse(
            id: "x",
            partnerId: "x",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2023-01-15")!,
            saleInvoiceId: Nullable<String>.value("x"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lines: [
                ActsIssueSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                ),
                ActsIssueSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                )
            ]
        )
        let response = try await client.sales.actsIssue(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsCancel1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2026-07-01",
                  "saleInvoiceId": "saleInvoiceId",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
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
        let expectedResponse = ActsCancelSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2026-07-01")!,
            saleInvoiceId: Nullable<String>.value("saleInvoiceId"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.actsCancel(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsCancel2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2023-01-15",
                  "saleInvoiceId": "x",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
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
        let expectedResponse = ActsCancelSalesResponse(
            id: "x",
            partnerId: "x",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2023-01-15")!,
            saleInvoiceId: Nullable<String>.value("x"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.actsCancel(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "partnerId": "partnerId",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2026-07-01",
                  "saleInvoiceId": "saleInvoiceId",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
                  "createdAt": "2026-07-01T09:30:00Z",
                  "updatedAt": "2026-07-01T09:30:00Z",
                  "lines": [
                    {
                      "id": "id",
                      "itemId": "itemId",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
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
        let expectedResponse = ActsGetSalesResponse(
            id: "id",
            partnerId: "partnerId",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2026-07-01")!,
            saleInvoiceId: Nullable<String>.value("saleInvoiceId"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            lines: [
                ActsGetSalesResponseLinesItem(
                    id: "id",
                    itemId: Nullable<String>.value("itemId"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                )
            ]
        )
        let response = try await client.sales.actsGet(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "partnerId": "x",
                  "type": "goods",
                  "status": "draft",
                  "series": "series",
                  "fullNumber": "fullNumber",
                  "documentDate": "2023-01-15",
                  "saleInvoiceId": "x",
                  "transferredByName": "transferredByName",
                  "transferredByTitle": "transferredByTitle",
                  "acceptedByName": "acceptedByName",
                  "acceptedByTitle": "acceptedByTitle",
                  "notes": "notes",
                  "createdAt": "2024-01-15T09:30:00Z",
                  "updatedAt": "2024-01-15T09:30:00Z",
                  "lines": [
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
                    },
                    {
                      "id": "x",
                      "itemId": "x",
                      "description": "description",
                      "unit": "unit",
                      "quantity": "quantity",
                      "unitFactor": "unitFactor",
                      "baseQuantity": "baseQuantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "lineNet": "lineNet",
                      "sortOrder": 1000000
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
        let expectedResponse = ActsGetSalesResponse(
            id: "x",
            partnerId: "x",
            type: .goods,
            status: .draft,
            series: "series",
            fullNumber: Nullable<String>.value("fullNumber"),
            documentDate: CalendarDate("2023-01-15")!,
            saleInvoiceId: Nullable<String>.value("x"),
            transferredByName: Nullable<String>.value("transferredByName"),
            transferredByTitle: Nullable<String>.value("transferredByTitle"),
            acceptedByName: Nullable<String>.value("acceptedByName"),
            acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
            notes: Nullable<String>.value("notes"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            lines: [
                ActsGetSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                ),
                ActsGetSalesResponseLinesItem(
                    id: "x",
                    itemId: Nullable<String>.value("x"),
                    description: "description",
                    unit: "unit",
                    quantity: "quantity",
                    unitFactor: "unitFactor",
                    baseQuantity: "baseQuantity",
                    unitPriceExclVat: Nullable<String>.value("unitPriceExclVat"),
                    lineNet: Nullable<String>.value("lineNet"),
                    sortOrder: 1000000
                )
            ]
        )
        let response = try await client.sales.actsGet(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "partnerId": "partnerId",
                      "type": "goods",
                      "status": "draft",
                      "series": "series",
                      "fullNumber": "fullNumber",
                      "documentDate": "2026-07-01",
                      "saleInvoiceId": "saleInvoiceId",
                      "transferredByName": "transferredByName",
                      "transferredByTitle": "transferredByTitle",
                      "acceptedByName": "acceptedByName",
                      "acceptedByTitle": "acceptedByTitle",
                      "notes": "notes",
                      "createdAt": "2026-07-01T09:30:00Z",
                      "updatedAt": "2026-07-01T09:30:00Z"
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
        let expectedResponse = ActsListSalesResponse(
            rows: [
                ActsListSalesResponseRowsItem(
                    id: "id",
                    partnerId: "partnerId",
                    type: .goods,
                    status: .draft,
                    series: "series",
                    fullNumber: Nullable<String>.value("fullNumber"),
                    documentDate: CalendarDate("2026-07-01")!,
                    saleInvoiceId: Nullable<String>.value("saleInvoiceId"),
                    transferredByName: Nullable<String>.value("transferredByName"),
                    transferredByTitle: Nullable<String>.value("transferredByTitle"),
                    acceptedByName: Nullable<String>.value("acceptedByName"),
                    acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
                    notes: Nullable<String>.value("notes"),
                    createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.actsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "partnerId": "x",
                      "type": "goods",
                      "status": "draft",
                      "series": "series",
                      "fullNumber": "fullNumber",
                      "documentDate": "2023-01-15",
                      "saleInvoiceId": "x",
                      "transferredByName": "transferredByName",
                      "transferredByTitle": "transferredByTitle",
                      "acceptedByName": "acceptedByName",
                      "acceptedByTitle": "acceptedByTitle",
                      "notes": "notes",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "partnerId": "x",
                      "type": "goods",
                      "status": "draft",
                      "series": "series",
                      "fullNumber": "fullNumber",
                      "documentDate": "2023-01-15",
                      "saleInvoiceId": "x",
                      "transferredByName": "transferredByName",
                      "transferredByTitle": "transferredByTitle",
                      "acceptedByName": "acceptedByName",
                      "acceptedByTitle": "acceptedByTitle",
                      "notes": "notes",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = ActsListSalesResponse(
            rows: [
                ActsListSalesResponseRowsItem(
                    id: "x",
                    partnerId: "x",
                    type: .goods,
                    status: .draft,
                    series: "series",
                    fullNumber: Nullable<String>.value("fullNumber"),
                    documentDate: CalendarDate("2023-01-15")!,
                    saleInvoiceId: Nullable<String>.value("x"),
                    transferredByName: Nullable<String>.value("transferredByName"),
                    transferredByTitle: Nullable<String>.value("transferredByTitle"),
                    acceptedByName: Nullable<String>.value("acceptedByName"),
                    acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
                    notes: Nullable<String>.value("notes"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                ActsListSalesResponseRowsItem(
                    id: "x",
                    partnerId: "x",
                    type: .goods,
                    status: .draft,
                    series: "series",
                    fullNumber: Nullable<String>.value("fullNumber"),
                    documentDate: CalendarDate("2023-01-15")!,
                    saleInvoiceId: Nullable<String>.value("x"),
                    transferredByName: Nullable<String>.value("transferredByName"),
                    transferredByTitle: Nullable<String>.value("transferredByTitle"),
                    acceptedByName: Nullable<String>.value("acceptedByName"),
                    acceptedByTitle: Nullable<String>.value("acceptedByTitle"),
                    notes: Nullable<String>.value("notes"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.actsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsPdf1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ActsPdfSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data"
        )
        let response = try await client.sales.actsPdf(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func actsPdf2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ActsPdfSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data"
        )
        let response = try await client.sales.actsPdf(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "name": "name",
                  "documentType": "invoice",
                  "partnerId": "partnerId",
                  "currency": "currency",
                  "paymentTermDays": 1000000,
                  "vatScheme": "vatScheme",
                  "vatCountryCode": "vatCountryCode",
                  "agreementId": "agreementId",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "discountPercent": "discountPercent",
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "notes": "notes",
                  "supplyType": "goods",
                  "seriesLabel": "seriesLabel",
                  "orderNumber": "orderNumber",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "lines": [
                    {
                      "itemId": "itemId",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "projectId",
                      "unit": "unit"
                    }
                  ],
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
        let expectedResponse = InvoiceTemplatesCreateSalesResponse(
            id: "id",
            name: "name",
            documentType: .invoice,
            partnerId: Nullable<String>.value("partnerId"),
            currency: Nullable<String>.value("currency"),
            paymentTermDays: Nullable<Int64>.value(1000000),
            vatScheme: Nullable<String>.value("vatScheme"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            agreementId: Nullable<String>.value("agreementId"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            discountPercent: Nullable<String>.value("discountPercent"),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            notes: Nullable<String>.value("notes"),
            supplyType: Nullable<InvoiceTemplatesCreateSalesResponseSupplyType>.value(.goods),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            orderNumber: Nullable<String>.value("orderNumber"),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            lines: [
                InvoiceTemplatesCreateSalesResponseLinesItem(
                    itemId: Optional("itemId"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("projectId"),
                    unit: Optional("unit")
                )
            ],
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.invoiceTemplatesCreate(
            request: .init(name: "name"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "name": "name",
                  "documentType": "invoice",
                  "partnerId": "x",
                  "currency": "currency",
                  "paymentTermDays": 1000000,
                  "vatScheme": "vatScheme",
                  "vatCountryCode": "vatCountryCode",
                  "agreementId": "x",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "discountPercent": "discountPercent",
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "notes": "notes",
                  "supplyType": "goods",
                  "seriesLabel": "seriesLabel",
                  "orderNumber": "orderNumber",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "lines": [
                    {
                      "itemId": "x",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "x",
                      "unit": "unit"
                    },
                    {
                      "itemId": "x",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "x",
                      "unit": "unit"
                    }
                  ],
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
        let expectedResponse = InvoiceTemplatesCreateSalesResponse(
            id: "x",
            name: "name",
            documentType: .invoice,
            partnerId: Nullable<String>.value("x"),
            currency: Nullable<String>.value("currency"),
            paymentTermDays: Nullable<Int64>.value(1000000),
            vatScheme: Nullable<String>.value("vatScheme"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            agreementId: Nullable<String>.value("x"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            discountPercent: Nullable<String>.value("discountPercent"),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            notes: Nullable<String>.value("notes"),
            supplyType: Nullable<InvoiceTemplatesCreateSalesResponseSupplyType>.value(.goods),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            orderNumber: Nullable<String>.value("orderNumber"),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            lines: [
                InvoiceTemplatesCreateSalesResponseLinesItem(
                    itemId: Optional("x"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("x"),
                    unit: Optional("unit")
                ),
                InvoiceTemplatesCreateSalesResponseLinesItem(
                    itemId: Optional("x"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("x"),
                    unit: Optional("unit")
                )
            ],
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.invoiceTemplatesCreate(
            request: .init(name: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "name": "name",
                  "documentType": "invoice",
                  "partnerId": "partnerId",
                  "currency": "currency",
                  "paymentTermDays": 1000000,
                  "vatScheme": "vatScheme",
                  "vatCountryCode": "vatCountryCode",
                  "agreementId": "agreementId",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "discountPercent": "discountPercent",
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "notes": "notes",
                  "supplyType": "goods",
                  "seriesLabel": "seriesLabel",
                  "orderNumber": "orderNumber",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "lines": [
                    {
                      "itemId": "itemId",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "projectId",
                      "unit": "unit"
                    }
                  ],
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
        let expectedResponse = InvoiceTemplatesUpdateSalesResponse(
            id: "id",
            name: "name",
            documentType: .invoice,
            partnerId: Nullable<String>.value("partnerId"),
            currency: Nullable<String>.value("currency"),
            paymentTermDays: Nullable<Int64>.value(1000000),
            vatScheme: Nullable<String>.value("vatScheme"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            agreementId: Nullable<String>.value("agreementId"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            discountPercent: Nullable<String>.value("discountPercent"),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            notes: Nullable<String>.value("notes"),
            supplyType: Nullable<InvoiceTemplatesUpdateSalesResponseSupplyType>.value(.goods),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            orderNumber: Nullable<String>.value("orderNumber"),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            lines: [
                InvoiceTemplatesUpdateSalesResponseLinesItem(
                    itemId: Optional("itemId"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("projectId"),
                    unit: Optional("unit")
                )
            ],
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.invoiceTemplatesUpdate(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "name": "name",
                  "documentType": "invoice",
                  "partnerId": "x",
                  "currency": "currency",
                  "paymentTermDays": 1000000,
                  "vatScheme": "vatScheme",
                  "vatCountryCode": "vatCountryCode",
                  "agreementId": "x",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "discountPercent": "discountPercent",
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "notes": "notes",
                  "supplyType": "goods",
                  "seriesLabel": "seriesLabel",
                  "orderNumber": "orderNumber",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "lines": [
                    {
                      "itemId": "x",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "x",
                      "unit": "unit"
                    },
                    {
                      "itemId": "x",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "x",
                      "unit": "unit"
                    }
                  ],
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
        let expectedResponse = InvoiceTemplatesUpdateSalesResponse(
            id: "x",
            name: "name",
            documentType: .invoice,
            partnerId: Nullable<String>.value("x"),
            currency: Nullable<String>.value("currency"),
            paymentTermDays: Nullable<Int64>.value(1000000),
            vatScheme: Nullable<String>.value("vatScheme"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            agreementId: Nullable<String>.value("x"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            discountPercent: Nullable<String>.value("discountPercent"),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            notes: Nullable<String>.value("notes"),
            supplyType: Nullable<InvoiceTemplatesUpdateSalesResponseSupplyType>.value(.goods),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            orderNumber: Nullable<String>.value("orderNumber"),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            lines: [
                InvoiceTemplatesUpdateSalesResponseLinesItem(
                    itemId: Optional("x"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("x"),
                    unit: Optional("unit")
                ),
                InvoiceTemplatesUpdateSalesResponseLinesItem(
                    itemId: Optional("x"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("x"),
                    unit: Optional("unit")
                )
            ],
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.invoiceTemplatesUpdate(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "name": "name",
                  "documentType": "invoice",
                  "partnerId": "partnerId",
                  "currency": "currency",
                  "paymentTermDays": 1000000,
                  "vatScheme": "vatScheme",
                  "vatCountryCode": "vatCountryCode",
                  "agreementId": "agreementId",
                  "operationTypeId": "operationTypeId",
                  "documentSeriesId": "documentSeriesId",
                  "discountPercent": "discountPercent",
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "notes": "notes",
                  "supplyType": "goods",
                  "seriesLabel": "seriesLabel",
                  "orderNumber": "orderNumber",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "lines": [
                    {
                      "itemId": "itemId",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "projectId",
                      "unit": "unit"
                    }
                  ],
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
        let expectedResponse = InvoiceTemplatesGetSalesResponse(
            id: "id",
            name: "name",
            documentType: .invoice,
            partnerId: Nullable<String>.value("partnerId"),
            currency: Nullable<String>.value("currency"),
            paymentTermDays: Nullable<Int64>.value(1000000),
            vatScheme: Nullable<String>.value("vatScheme"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            agreementId: Nullable<String>.value("agreementId"),
            operationTypeId: Nullable<String>.value("operationTypeId"),
            documentSeriesId: Nullable<String>.value("documentSeriesId"),
            discountPercent: Nullable<String>.value("discountPercent"),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            notes: Nullable<String>.value("notes"),
            supplyType: Nullable<InvoiceTemplatesGetSalesResponseSupplyType>.value(.goods),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            orderNumber: Nullable<String>.value("orderNumber"),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            lines: [
                InvoiceTemplatesGetSalesResponseLinesItem(
                    itemId: Optional("itemId"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("projectId"),
                    unit: Optional("unit")
                )
            ],
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.invoiceTemplatesGet(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "name": "name",
                  "documentType": "invoice",
                  "partnerId": "x",
                  "currency": "currency",
                  "paymentTermDays": 1000000,
                  "vatScheme": "vatScheme",
                  "vatCountryCode": "vatCountryCode",
                  "agreementId": "x",
                  "operationTypeId": "x",
                  "documentSeriesId": "x",
                  "discountPercent": "discountPercent",
                  "issuedByName": "issuedByName",
                  "issuedByTitle": "issuedByTitle",
                  "receivedByName": "receivedByName",
                  "receivedByTitle": "receivedByTitle",
                  "notes": "notes",
                  "supplyType": "goods",
                  "seriesLabel": "seriesLabel",
                  "orderNumber": "orderNumber",
                  "intrastatTransportMode": "intrastatTransportMode",
                  "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                  "intrastatRegion": "intrastatRegion",
                  "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                  "lines": [
                    {
                      "itemId": "x",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "x",
                      "unit": "unit"
                    },
                    {
                      "itemId": "x",
                      "description": "description",
                      "quantity": "quantity",
                      "unitPriceExclVat": "unitPriceExclVat",
                      "vatRatePercent": "vatRatePercent",
                      "vatClassifierCode": "vatClassifierCode",
                      "vatExemptionBasis": "vatExemptionBasis",
                      "projectId": "x",
                      "unit": "unit"
                    }
                  ],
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
        let expectedResponse = InvoiceTemplatesGetSalesResponse(
            id: "x",
            name: "name",
            documentType: .invoice,
            partnerId: Nullable<String>.value("x"),
            currency: Nullable<String>.value("currency"),
            paymentTermDays: Nullable<Int64>.value(1000000),
            vatScheme: Nullable<String>.value("vatScheme"),
            vatCountryCode: Nullable<String>.value("vatCountryCode"),
            agreementId: Nullable<String>.value("x"),
            operationTypeId: Nullable<String>.value("x"),
            documentSeriesId: Nullable<String>.value("x"),
            discountPercent: Nullable<String>.value("discountPercent"),
            issuedByName: Nullable<String>.value("issuedByName"),
            issuedByTitle: Nullable<String>.value("issuedByTitle"),
            receivedByName: Nullable<String>.value("receivedByName"),
            receivedByTitle: Nullable<String>.value("receivedByTitle"),
            notes: Nullable<String>.value("notes"),
            supplyType: Nullable<InvoiceTemplatesGetSalesResponseSupplyType>.value(.goods),
            seriesLabel: Nullable<String>.value("seriesLabel"),
            orderNumber: Nullable<String>.value("orderNumber"),
            intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
            intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
            intrastatRegion: Nullable<String>.value("intrastatRegion"),
            intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
            lines: [
                InvoiceTemplatesGetSalesResponseLinesItem(
                    itemId: Optional("x"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("x"),
                    unit: Optional("unit")
                ),
                InvoiceTemplatesGetSalesResponseLinesItem(
                    itemId: Optional("x"),
                    description: Optional("description"),
                    quantity: Optional("quantity"),
                    unitPriceExclVat: Optional("unitPriceExclVat"),
                    vatRatePercent: Optional("vatRatePercent"),
                    vatClassifierCode: Optional("vatClassifierCode"),
                    vatExemptionBasis: Optional("vatExemptionBasis"),
                    projectId: Optional("x"),
                    unit: Optional("unit")
                )
            ],
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.invoiceTemplatesGet(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoiceTemplatesDeleteSalesResponse(
            deleted: true
        )
        let response = try await client.sales.invoiceTemplatesDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoiceTemplatesDeleteSalesResponse(
            deleted: true
        )
        let response = try await client.sales.invoiceTemplatesDelete(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "name": "name",
                      "documentType": "invoice",
                      "partnerId": "partnerId",
                      "currency": "currency",
                      "paymentTermDays": 1000000,
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "agreementId": "agreementId",
                      "operationTypeId": "operationTypeId",
                      "documentSeriesId": "documentSeriesId",
                      "discountPercent": "discountPercent",
                      "issuedByName": "issuedByName",
                      "issuedByTitle": "issuedByTitle",
                      "receivedByName": "receivedByName",
                      "receivedByTitle": "receivedByTitle",
                      "notes": "notes",
                      "supplyType": "goods",
                      "seriesLabel": "seriesLabel",
                      "orderNumber": "orderNumber",
                      "intrastatTransportMode": "intrastatTransportMode",
                      "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                      "intrastatRegion": "intrastatRegion",
                      "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                      "lines": [
                        {}
                      ],
                      "createdAt": "2026-07-01T09:30:00Z",
                      "updatedAt": "2026-07-01T09:30:00Z"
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
        let expectedResponse = InvoiceTemplatesListSalesResponse(
            rows: [
                InvoiceTemplatesListSalesResponseRowsItem(
                    id: "id",
                    name: "name",
                    documentType: .invoice,
                    partnerId: Nullable<String>.value("partnerId"),
                    currency: Nullable<String>.value("currency"),
                    paymentTermDays: Nullable<Int64>.value(1000000),
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    agreementId: Nullable<String>.value("agreementId"),
                    operationTypeId: Nullable<String>.value("operationTypeId"),
                    documentSeriesId: Nullable<String>.value("documentSeriesId"),
                    discountPercent: Nullable<String>.value("discountPercent"),
                    issuedByName: Nullable<String>.value("issuedByName"),
                    issuedByTitle: Nullable<String>.value("issuedByTitle"),
                    receivedByName: Nullable<String>.value("receivedByName"),
                    receivedByTitle: Nullable<String>.value("receivedByTitle"),
                    notes: Nullable<String>.value("notes"),
                    supplyType: Nullable<InvoiceTemplatesListSalesResponseRowsItemSupplyType>.value(.goods),
                    seriesLabel: Nullable<String>.value("seriesLabel"),
                    orderNumber: Nullable<String>.value("orderNumber"),
                    intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
                    intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
                    intrastatRegion: Nullable<String>.value("intrastatRegion"),
                    intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
                    lines: [
                        InvoiceTemplatesListSalesResponseRowsItemLinesItem(

                        )
                    ],
                    createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.invoiceTemplatesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoiceTemplatesList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "name": "name",
                      "documentType": "invoice",
                      "partnerId": "x",
                      "currency": "currency",
                      "paymentTermDays": 1000000,
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "agreementId": "x",
                      "operationTypeId": "x",
                      "documentSeriesId": "x",
                      "discountPercent": "discountPercent",
                      "issuedByName": "issuedByName",
                      "issuedByTitle": "issuedByTitle",
                      "receivedByName": "receivedByName",
                      "receivedByTitle": "receivedByTitle",
                      "notes": "notes",
                      "supplyType": "goods",
                      "seriesLabel": "seriesLabel",
                      "orderNumber": "orderNumber",
                      "intrastatTransportMode": "intrastatTransportMode",
                      "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                      "intrastatRegion": "intrastatRegion",
                      "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                      "lines": [
                        {
                          "itemId": "x",
                          "description": "description",
                          "quantity": "quantity",
                          "unitPriceExclVat": "unitPriceExclVat",
                          "vatRatePercent": "vatRatePercent",
                          "vatClassifierCode": "vatClassifierCode",
                          "vatExemptionBasis": "vatExemptionBasis",
                          "projectId": "x",
                          "unit": "unit"
                        },
                        {
                          "itemId": "x",
                          "description": "description",
                          "quantity": "quantity",
                          "unitPriceExclVat": "unitPriceExclVat",
                          "vatRatePercent": "vatRatePercent",
                          "vatClassifierCode": "vatClassifierCode",
                          "vatExemptionBasis": "vatExemptionBasis",
                          "projectId": "x",
                          "unit": "unit"
                        }
                      ],
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "name": "name",
                      "documentType": "invoice",
                      "partnerId": "x",
                      "currency": "currency",
                      "paymentTermDays": 1000000,
                      "vatScheme": "vatScheme",
                      "vatCountryCode": "vatCountryCode",
                      "agreementId": "x",
                      "operationTypeId": "x",
                      "documentSeriesId": "x",
                      "discountPercent": "discountPercent",
                      "issuedByName": "issuedByName",
                      "issuedByTitle": "issuedByTitle",
                      "receivedByName": "receivedByName",
                      "receivedByTitle": "receivedByTitle",
                      "notes": "notes",
                      "supplyType": "goods",
                      "seriesLabel": "seriesLabel",
                      "orderNumber": "orderNumber",
                      "intrastatTransportMode": "intrastatTransportMode",
                      "intrastatDeliveryTerms": "intrastatDeliveryTerms",
                      "intrastatRegion": "intrastatRegion",
                      "intrastatNatureOfTransaction": "intrastatNatureOfTransaction",
                      "lines": [
                        {
                          "itemId": "x",
                          "description": "description",
                          "quantity": "quantity",
                          "unitPriceExclVat": "unitPriceExclVat",
                          "vatRatePercent": "vatRatePercent",
                          "vatClassifierCode": "vatClassifierCode",
                          "vatExemptionBasis": "vatExemptionBasis",
                          "projectId": "x",
                          "unit": "unit"
                        },
                        {
                          "itemId": "x",
                          "description": "description",
                          "quantity": "quantity",
                          "unitPriceExclVat": "unitPriceExclVat",
                          "vatRatePercent": "vatRatePercent",
                          "vatClassifierCode": "vatClassifierCode",
                          "vatExemptionBasis": "vatExemptionBasis",
                          "projectId": "x",
                          "unit": "unit"
                        }
                      ],
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = InvoiceTemplatesListSalesResponse(
            rows: [
                InvoiceTemplatesListSalesResponseRowsItem(
                    id: "x",
                    name: "name",
                    documentType: .invoice,
                    partnerId: Nullable<String>.value("x"),
                    currency: Nullable<String>.value("currency"),
                    paymentTermDays: Nullable<Int64>.value(1000000),
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    agreementId: Nullable<String>.value("x"),
                    operationTypeId: Nullable<String>.value("x"),
                    documentSeriesId: Nullable<String>.value("x"),
                    discountPercent: Nullable<String>.value("discountPercent"),
                    issuedByName: Nullable<String>.value("issuedByName"),
                    issuedByTitle: Nullable<String>.value("issuedByTitle"),
                    receivedByName: Nullable<String>.value("receivedByName"),
                    receivedByTitle: Nullable<String>.value("receivedByTitle"),
                    notes: Nullable<String>.value("notes"),
                    supplyType: Nullable<InvoiceTemplatesListSalesResponseRowsItemSupplyType>.value(.goods),
                    seriesLabel: Nullable<String>.value("seriesLabel"),
                    orderNumber: Nullable<String>.value("orderNumber"),
                    intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
                    intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
                    intrastatRegion: Nullable<String>.value("intrastatRegion"),
                    intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
                    lines: [
                        InvoiceTemplatesListSalesResponseRowsItemLinesItem(
                            itemId: Optional("x"),
                            description: Optional("description"),
                            quantity: Optional("quantity"),
                            unitPriceExclVat: Optional("unitPriceExclVat"),
                            vatRatePercent: Optional("vatRatePercent"),
                            vatClassifierCode: Optional("vatClassifierCode"),
                            vatExemptionBasis: Optional("vatExemptionBasis"),
                            projectId: Optional("x"),
                            unit: Optional("unit")
                        ),
                        InvoiceTemplatesListSalesResponseRowsItemLinesItem(
                            itemId: Optional("x"),
                            description: Optional("description"),
                            quantity: Optional("quantity"),
                            unitPriceExclVat: Optional("unitPriceExclVat"),
                            vatRatePercent: Optional("vatRatePercent"),
                            vatClassifierCode: Optional("vatClassifierCode"),
                            vatExemptionBasis: Optional("vatExemptionBasis"),
                            projectId: Optional("x"),
                            unit: Optional("unit")
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                InvoiceTemplatesListSalesResponseRowsItem(
                    id: "x",
                    name: "name",
                    documentType: .invoice,
                    partnerId: Nullable<String>.value("x"),
                    currency: Nullable<String>.value("currency"),
                    paymentTermDays: Nullable<Int64>.value(1000000),
                    vatScheme: Nullable<String>.value("vatScheme"),
                    vatCountryCode: Nullable<String>.value("vatCountryCode"),
                    agreementId: Nullable<String>.value("x"),
                    operationTypeId: Nullable<String>.value("x"),
                    documentSeriesId: Nullable<String>.value("x"),
                    discountPercent: Nullable<String>.value("discountPercent"),
                    issuedByName: Nullable<String>.value("issuedByName"),
                    issuedByTitle: Nullable<String>.value("issuedByTitle"),
                    receivedByName: Nullable<String>.value("receivedByName"),
                    receivedByTitle: Nullable<String>.value("receivedByTitle"),
                    notes: Nullable<String>.value("notes"),
                    supplyType: Nullable<InvoiceTemplatesListSalesResponseRowsItemSupplyType>.value(.goods),
                    seriesLabel: Nullable<String>.value("seriesLabel"),
                    orderNumber: Nullable<String>.value("orderNumber"),
                    intrastatTransportMode: Nullable<String>.value("intrastatTransportMode"),
                    intrastatDeliveryTerms: Nullable<String>.value("intrastatDeliveryTerms"),
                    intrastatRegion: Nullable<String>.value("intrastatRegion"),
                    intrastatNatureOfTransaction: Nullable<String>.value("intrastatNatureOfTransaction"),
                    lines: [
                        InvoiceTemplatesListSalesResponseRowsItemLinesItem(
                            itemId: Optional("x"),
                            description: Optional("description"),
                            quantity: Optional("quantity"),
                            unitPriceExclVat: Optional("unitPriceExclVat"),
                            vatRatePercent: Optional("vatRatePercent"),
                            vatClassifierCode: Optional("vatClassifierCode"),
                            vatExemptionBasis: Optional("vatExemptionBasis"),
                            projectId: Optional("x"),
                            unit: Optional("unit")
                        ),
                        InvoiceTemplatesListSalesResponseRowsItemLinesItem(
                            itemId: Optional("x"),
                            description: Optional("description"),
                            quantity: Optional("quantity"),
                            unitPriceExclVat: Optional("unitPriceExclVat"),
                            vatRatePercent: Optional("vatRatePercent"),
                            vatClassifierCode: Optional("vatClassifierCode"),
                            vatExemptionBasis: Optional("vatExemptionBasis"),
                            projectId: Optional("x"),
                            unit: Optional("unit")
                        )
                    ],
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.invoiceTemplatesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesCreate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "templateId": "templateId",
                  "templateName": "templateName",
                  "partnerId": "partnerId",
                  "partnerName": "partnerName",
                  "frequency": "weekly",
                  "interval": 1000000,
                  "startDate": "2026-07-01",
                  "endDate": "2026-07-01",
                  "nextRunDate": "2026-07-01",
                  "status": "active",
                  "locale": "locale",
                  "autoIssue": true,
                  "autoSend": true,
                  "sendTo": "sendTo",
                  "occurrences": 1000000,
                  "lastRunAt": "2026-07-01T09:30:00Z",
                  "lastInvoiceId": "lastInvoiceId",
                  "lastError": "lastError",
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
        let expectedResponse = RecurringInvoicesCreateSalesResponse(
            id: "id",
            templateId: "templateId",
            templateName: Nullable<String>.value("templateName"),
            partnerId: "partnerId",
            partnerName: Nullable<String>.value("partnerName"),
            frequency: .weekly,
            interval: 1000000,
            startDate: CalendarDate("2026-07-01")!,
            endDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            nextRunDate: CalendarDate("2026-07-01")!,
            status: .active,
            locale: Nullable<String>.value("locale"),
            autoIssue: true,
            autoSend: true,
            sendTo: Nullable<String>.value("sendTo"),
            occurrences: 1000000,
            lastRunAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lastInvoiceId: Nullable<String>.value("lastInvoiceId"),
            lastError: Nullable<String>.value("lastError"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.recurringInvoicesCreate(
            request: .init(
                templateId: "templateId",
                startDate: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesCreate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "templateId": "x",
                  "templateName": "templateName",
                  "partnerId": "x",
                  "partnerName": "partnerName",
                  "frequency": "weekly",
                  "interval": 1000000,
                  "startDate": "2023-01-15",
                  "endDate": "2023-01-15",
                  "nextRunDate": "2023-01-15",
                  "status": "active",
                  "locale": "locale",
                  "autoIssue": true,
                  "autoSend": true,
                  "sendTo": "sendTo",
                  "occurrences": 1000000,
                  "lastRunAt": "2024-01-15T09:30:00Z",
                  "lastInvoiceId": "x",
                  "lastError": "lastError",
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
        let expectedResponse = RecurringInvoicesCreateSalesResponse(
            id: "x",
            templateId: "x",
            templateName: Nullable<String>.value("templateName"),
            partnerId: "x",
            partnerName: Nullable<String>.value("partnerName"),
            frequency: .weekly,
            interval: 1000000,
            startDate: CalendarDate("2023-01-15")!,
            endDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            nextRunDate: CalendarDate("2023-01-15")!,
            status: .active,
            locale: Nullable<String>.value("locale"),
            autoIssue: true,
            autoSend: true,
            sendTo: Nullable<String>.value("sendTo"),
            occurrences: 1000000,
            lastRunAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lastInvoiceId: Nullable<String>.value("x"),
            lastError: Nullable<String>.value("lastError"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.recurringInvoicesCreate(
            request: .init(
                templateId: "x",
                startDate: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesUpdate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "templateId": "templateId",
                  "templateName": "templateName",
                  "partnerId": "partnerId",
                  "partnerName": "partnerName",
                  "frequency": "weekly",
                  "interval": 1000000,
                  "startDate": "2026-07-01",
                  "endDate": "2026-07-01",
                  "nextRunDate": "2026-07-01",
                  "status": "active",
                  "locale": "locale",
                  "autoIssue": true,
                  "autoSend": true,
                  "sendTo": "sendTo",
                  "occurrences": 1000000,
                  "lastRunAt": "2026-07-01T09:30:00Z",
                  "lastInvoiceId": "lastInvoiceId",
                  "lastError": "lastError",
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
        let expectedResponse = RecurringInvoicesUpdateSalesResponse(
            id: "id",
            templateId: "templateId",
            templateName: Nullable<String>.value("templateName"),
            partnerId: "partnerId",
            partnerName: Nullable<String>.value("partnerName"),
            frequency: .weekly,
            interval: 1000000,
            startDate: CalendarDate("2026-07-01")!,
            endDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            nextRunDate: CalendarDate("2026-07-01")!,
            status: .active,
            locale: Nullable<String>.value("locale"),
            autoIssue: true,
            autoSend: true,
            sendTo: Nullable<String>.value("sendTo"),
            occurrences: 1000000,
            lastRunAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lastInvoiceId: Nullable<String>.value("lastInvoiceId"),
            lastError: Nullable<String>.value("lastError"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.recurringInvoicesUpdate(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesUpdate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "templateId": "x",
                  "templateName": "templateName",
                  "partnerId": "x",
                  "partnerName": "partnerName",
                  "frequency": "weekly",
                  "interval": 1000000,
                  "startDate": "2023-01-15",
                  "endDate": "2023-01-15",
                  "nextRunDate": "2023-01-15",
                  "status": "active",
                  "locale": "locale",
                  "autoIssue": true,
                  "autoSend": true,
                  "sendTo": "sendTo",
                  "occurrences": 1000000,
                  "lastRunAt": "2024-01-15T09:30:00Z",
                  "lastInvoiceId": "x",
                  "lastError": "lastError",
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
        let expectedResponse = RecurringInvoicesUpdateSalesResponse(
            id: "x",
            templateId: "x",
            templateName: Nullable<String>.value("templateName"),
            partnerId: "x",
            partnerName: Nullable<String>.value("partnerName"),
            frequency: .weekly,
            interval: 1000000,
            startDate: CalendarDate("2023-01-15")!,
            endDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            nextRunDate: CalendarDate("2023-01-15")!,
            status: .active,
            locale: Nullable<String>.value("locale"),
            autoIssue: true,
            autoSend: true,
            sendTo: Nullable<String>.value("sendTo"),
            occurrences: 1000000,
            lastRunAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lastInvoiceId: Nullable<String>.value("x"),
            lastError: Nullable<String>.value("lastError"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.recurringInvoicesUpdate(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "id",
                  "templateId": "templateId",
                  "templateName": "templateName",
                  "partnerId": "partnerId",
                  "partnerName": "partnerName",
                  "frequency": "weekly",
                  "interval": 1000000,
                  "startDate": "2026-07-01",
                  "endDate": "2026-07-01",
                  "nextRunDate": "2026-07-01",
                  "status": "active",
                  "locale": "locale",
                  "autoIssue": true,
                  "autoSend": true,
                  "sendTo": "sendTo",
                  "occurrences": 1000000,
                  "lastRunAt": "2026-07-01T09:30:00Z",
                  "lastInvoiceId": "lastInvoiceId",
                  "lastError": "lastError",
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
        let expectedResponse = RecurringInvoicesGetSalesResponse(
            id: "id",
            templateId: "templateId",
            templateName: Nullable<String>.value("templateName"),
            partnerId: "partnerId",
            partnerName: Nullable<String>.value("partnerName"),
            frequency: .weekly,
            interval: 1000000,
            startDate: CalendarDate("2026-07-01")!,
            endDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
            nextRunDate: CalendarDate("2026-07-01")!,
            status: .active,
            locale: Nullable<String>.value("locale"),
            autoIssue: true,
            autoSend: true,
            sendTo: Nullable<String>.value("sendTo"),
            occurrences: 1000000,
            lastRunAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
            lastInvoiceId: Nullable<String>.value("lastInvoiceId"),
            lastError: Nullable<String>.value("lastError"),
            createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.recurringInvoicesGet(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "id": "x",
                  "templateId": "x",
                  "templateName": "templateName",
                  "partnerId": "x",
                  "partnerName": "partnerName",
                  "frequency": "weekly",
                  "interval": 1000000,
                  "startDate": "2023-01-15",
                  "endDate": "2023-01-15",
                  "nextRunDate": "2023-01-15",
                  "status": "active",
                  "locale": "locale",
                  "autoIssue": true,
                  "autoSend": true,
                  "sendTo": "sendTo",
                  "occurrences": 1000000,
                  "lastRunAt": "2024-01-15T09:30:00Z",
                  "lastInvoiceId": "x",
                  "lastError": "lastError",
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
        let expectedResponse = RecurringInvoicesGetSalesResponse(
            id: "x",
            templateId: "x",
            templateName: Nullable<String>.value("templateName"),
            partnerId: "x",
            partnerName: Nullable<String>.value("partnerName"),
            frequency: .weekly,
            interval: 1000000,
            startDate: CalendarDate("2023-01-15")!,
            endDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
            nextRunDate: CalendarDate("2023-01-15")!,
            status: .active,
            locale: Nullable<String>.value("locale"),
            autoIssue: true,
            autoSend: true,
            sendTo: Nullable<String>.value("sendTo"),
            occurrences: 1000000,
            lastRunAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
            lastInvoiceId: Nullable<String>.value("x"),
            lastError: Nullable<String>.value("lastError"),
            createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
            updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
        )
        let response = try await client.sales.recurringInvoicesGet(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesDelete1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RecurringInvoicesDeleteSalesResponse(
            deleted: true
        )
        let response = try await client.sales.recurringInvoicesDelete(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesDelete2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "deleted": true
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RecurringInvoicesDeleteSalesResponse(
            deleted: true
        )
        let response = try await client.sales.recurringInvoicesDelete(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesGenerate1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invoiceId": "invoiceId",
                  "issueDate": "2026-07-01",
                  "issued": true,
                  "sent": true,
                  "error": "error",
                  "recurringInvoice": {
                    "id": "id",
                    "templateId": "templateId",
                    "templateName": "templateName",
                    "partnerId": "partnerId",
                    "partnerName": "partnerName",
                    "frequency": "weekly",
                    "interval": 1000000,
                    "startDate": "2026-07-01",
                    "endDate": "2026-07-01",
                    "nextRunDate": "2026-07-01",
                    "status": "active",
                    "locale": "locale",
                    "autoIssue": true,
                    "autoSend": true,
                    "sendTo": "sendTo",
                    "occurrences": 1000000,
                    "lastRunAt": "2026-07-01T09:30:00Z",
                    "lastInvoiceId": "lastInvoiceId",
                    "lastError": "lastError",
                    "createdAt": "2026-07-01T09:30:00Z",
                    "updatedAt": "2026-07-01T09:30:00Z"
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
        let expectedResponse = RecurringInvoicesGenerateSalesResponse(
            invoiceId: "invoiceId",
            issueDate: CalendarDate("2026-07-01")!,
            issued: true,
            sent: true,
            error: Nullable<String>.value("error"),
            recurringInvoice: RecurringInvoicesGenerateSalesResponseRecurringInvoice(
                id: "id",
                templateId: "templateId",
                templateName: Nullable<String>.value("templateName"),
                partnerId: "partnerId",
                partnerName: Nullable<String>.value("partnerName"),
                frequency: .weekly,
                interval: 1000000,
                startDate: CalendarDate("2026-07-01")!,
                endDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                nextRunDate: CalendarDate("2026-07-01")!,
                status: .active,
                locale: Nullable<String>.value("locale"),
                autoIssue: true,
                autoSend: true,
                sendTo: Nullable<String>.value("sendTo"),
                occurrences: 1000000,
                lastRunAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                lastInvoiceId: Nullable<String>.value("lastInvoiceId"),
                lastError: Nullable<String>.value("lastError"),
                createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.sales.recurringInvoicesGenerate(
            request: .init(id: "id"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesGenerate2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invoiceId": "x",
                  "issueDate": "2023-01-15",
                  "issued": true,
                  "sent": true,
                  "error": "error",
                  "recurringInvoice": {
                    "id": "x",
                    "templateId": "x",
                    "templateName": "templateName",
                    "partnerId": "x",
                    "partnerName": "partnerName",
                    "frequency": "weekly",
                    "interval": 1000000,
                    "startDate": "2023-01-15",
                    "endDate": "2023-01-15",
                    "nextRunDate": "2023-01-15",
                    "status": "active",
                    "locale": "locale",
                    "autoIssue": true,
                    "autoSend": true,
                    "sendTo": "sendTo",
                    "occurrences": 1000000,
                    "lastRunAt": "2024-01-15T09:30:00Z",
                    "lastInvoiceId": "x",
                    "lastError": "lastError",
                    "createdAt": "2024-01-15T09:30:00Z",
                    "updatedAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = RecurringInvoicesGenerateSalesResponse(
            invoiceId: "x",
            issueDate: CalendarDate("2023-01-15")!,
            issued: true,
            sent: true,
            error: Nullable<String>.value("error"),
            recurringInvoice: RecurringInvoicesGenerateSalesResponseRecurringInvoice(
                id: "x",
                templateId: "x",
                templateName: Nullable<String>.value("templateName"),
                partnerId: "x",
                partnerName: Nullable<String>.value("partnerName"),
                frequency: .weekly,
                interval: 1000000,
                startDate: CalendarDate("2023-01-15")!,
                endDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                nextRunDate: CalendarDate("2023-01-15")!,
                status: .active,
                locale: Nullable<String>.value("locale"),
                autoIssue: true,
                autoSend: true,
                sendTo: Nullable<String>.value("sendTo"),
                occurrences: 1000000,
                lastRunAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                lastInvoiceId: Nullable<String>.value("x"),
                lastError: Nullable<String>.value("lastError"),
                createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
            )
        )
        let response = try await client.sales.recurringInvoicesGenerate(
            request: .init(id: "x"),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesRun1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "generated": [
                    {
                      "recurringInvoiceId": "recurringInvoiceId",
                      "invoiceId": "invoiceId",
                      "issueDate": "2026-07-01",
                      "issued": true,
                      "sent": true
                    }
                  ],
                  "errors": [
                    {
                      "recurringInvoiceId": "recurringInvoiceId",
                      "message": "message"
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
        let expectedResponse = RecurringInvoicesRunSalesResponse(
            generated: [
                RecurringInvoicesRunSalesResponseGeneratedItem(
                    recurringInvoiceId: "recurringInvoiceId",
                    invoiceId: "invoiceId",
                    issueDate: CalendarDate("2026-07-01")!,
                    issued: true,
                    sent: true
                )
            ],
            errors: [
                RecurringInvoicesRunSalesResponseErrorsItem(
                    recurringInvoiceId: "recurringInvoiceId",
                    message: "message"
                )
            ]
        )
        let response = try await client.sales.recurringInvoicesRun(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesRun2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "generated": [
                    {
                      "recurringInvoiceId": "x",
                      "invoiceId": "x",
                      "issueDate": "2023-01-15",
                      "issued": true,
                      "sent": true
                    },
                    {
                      "recurringInvoiceId": "x",
                      "invoiceId": "x",
                      "issueDate": "2023-01-15",
                      "issued": true,
                      "sent": true
                    }
                  ],
                  "errors": [
                    {
                      "recurringInvoiceId": "x",
                      "message": "message"
                    },
                    {
                      "recurringInvoiceId": "x",
                      "message": "message"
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
        let expectedResponse = RecurringInvoicesRunSalesResponse(
            generated: [
                RecurringInvoicesRunSalesResponseGeneratedItem(
                    recurringInvoiceId: "x",
                    invoiceId: "x",
                    issueDate: CalendarDate("2023-01-15")!,
                    issued: true,
                    sent: true
                ),
                RecurringInvoicesRunSalesResponseGeneratedItem(
                    recurringInvoiceId: "x",
                    invoiceId: "x",
                    issueDate: CalendarDate("2023-01-15")!,
                    issued: true,
                    sent: true
                )
            ],
            errors: [
                RecurringInvoicesRunSalesResponseErrorsItem(
                    recurringInvoiceId: "x",
                    message: "message"
                ),
                RecurringInvoicesRunSalesResponseErrorsItem(
                    recurringInvoiceId: "x",
                    message: "message"
                )
            ]
        )
        let response = try await client.sales.recurringInvoicesRun(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "templateId": "templateId",
                      "templateName": "templateName",
                      "partnerId": "partnerId",
                      "partnerName": "partnerName",
                      "frequency": "weekly",
                      "interval": 1000000,
                      "startDate": "2026-07-01",
                      "endDate": "2026-07-01",
                      "nextRunDate": "2026-07-01",
                      "status": "active",
                      "locale": "locale",
                      "autoIssue": true,
                      "autoSend": true,
                      "sendTo": "sendTo",
                      "occurrences": 1000000,
                      "lastRunAt": "2026-07-01T09:30:00Z",
                      "lastInvoiceId": "lastInvoiceId",
                      "lastError": "lastError",
                      "createdAt": "2026-07-01T09:30:00Z",
                      "updatedAt": "2026-07-01T09:30:00Z"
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
        let expectedResponse = RecurringInvoicesListSalesResponse(
            rows: [
                RecurringInvoicesListSalesResponseRowsItem(
                    id: "id",
                    templateId: "templateId",
                    templateName: Nullable<String>.value("templateName"),
                    partnerId: "partnerId",
                    partnerName: Nullable<String>.value("partnerName"),
                    frequency: .weekly,
                    interval: 1000000,
                    startDate: CalendarDate("2026-07-01")!,
                    endDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    nextRunDate: CalendarDate("2026-07-01")!,
                    status: .active,
                    locale: Nullable<String>.value("locale"),
                    autoIssue: true,
                    autoSend: true,
                    sendTo: Nullable<String>.value("sendTo"),
                    occurrences: 1000000,
                    lastRunAt: Nullable<Date>.value(try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)),
                    lastInvoiceId: Nullable<String>.value("lastInvoiceId"),
                    lastError: Nullable<String>.value("lastError"),
                    createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.recurringInvoicesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recurringInvoicesList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "templateId": "x",
                      "templateName": "templateName",
                      "partnerId": "x",
                      "partnerName": "partnerName",
                      "frequency": "weekly",
                      "interval": 1000000,
                      "startDate": "2023-01-15",
                      "endDate": "2023-01-15",
                      "nextRunDate": "2023-01-15",
                      "status": "active",
                      "locale": "locale",
                      "autoIssue": true,
                      "autoSend": true,
                      "sendTo": "sendTo",
                      "occurrences": 1000000,
                      "lastRunAt": "2024-01-15T09:30:00Z",
                      "lastInvoiceId": "x",
                      "lastError": "lastError",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "templateId": "x",
                      "templateName": "templateName",
                      "partnerId": "x",
                      "partnerName": "partnerName",
                      "frequency": "weekly",
                      "interval": 1000000,
                      "startDate": "2023-01-15",
                      "endDate": "2023-01-15",
                      "nextRunDate": "2023-01-15",
                      "status": "active",
                      "locale": "locale",
                      "autoIssue": true,
                      "autoSend": true,
                      "sendTo": "sendTo",
                      "occurrences": 1000000,
                      "lastRunAt": "2024-01-15T09:30:00Z",
                      "lastInvoiceId": "x",
                      "lastError": "lastError",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = RecurringInvoicesListSalesResponse(
            rows: [
                RecurringInvoicesListSalesResponseRowsItem(
                    id: "x",
                    templateId: "x",
                    templateName: Nullable<String>.value("templateName"),
                    partnerId: "x",
                    partnerName: Nullable<String>.value("partnerName"),
                    frequency: .weekly,
                    interval: 1000000,
                    startDate: CalendarDate("2023-01-15")!,
                    endDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    nextRunDate: CalendarDate("2023-01-15")!,
                    status: .active,
                    locale: Nullable<String>.value("locale"),
                    autoIssue: true,
                    autoSend: true,
                    sendTo: Nullable<String>.value("sendTo"),
                    occurrences: 1000000,
                    lastRunAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastInvoiceId: Nullable<String>.value("x"),
                    lastError: Nullable<String>.value("lastError"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                RecurringInvoicesListSalesResponseRowsItem(
                    id: "x",
                    templateId: "x",
                    templateName: Nullable<String>.value("templateName"),
                    partnerId: "x",
                    partnerName: Nullable<String>.value("partnerName"),
                    frequency: .weekly,
                    interval: 1000000,
                    startDate: CalendarDate("2023-01-15")!,
                    endDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    nextRunDate: CalendarDate("2023-01-15")!,
                    status: .active,
                    locale: Nullable<String>.value("locale"),
                    autoIssue: true,
                    autoSend: true,
                    sendTo: Nullable<String>.value("sendTo"),
                    occurrences: 1000000,
                    lastRunAt: Nullable<Date>.value(try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)),
                    lastInvoiceId: Nullable<String>.value("x"),
                    lastError: Nullable<String>.value("lastError"),
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.recurringInvoicesList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionCompute1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "asOfDate": "2026-07-01",
                  "totalAmount": "totalAmount",
                  "rows": [
                    {
                      "scheduleId": "scheduleId",
                      "invoiceId": "invoiceId",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "invoiceLineId": "invoiceLineId",
                      "lineDescription": "lineDescription",
                      "scheduleDate": "2026-07-01",
                      "description": "description",
                      "amount": "amount"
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
        let expectedResponse = RecognitionComputeSalesResponse(
            asOfDate: CalendarDate("2026-07-01")!,
            totalAmount: "totalAmount",
            rows: [
                RecognitionComputeSalesResponseRowsItem(
                    scheduleId: "scheduleId",
                    invoiceId: "invoiceId",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    invoiceLineId: "invoiceLineId",
                    lineDescription: "lineDescription",
                    scheduleDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!),
                    description: Nullable<String>.value("description"),
                    amount: "amount"
                )
            ]
        )
        let response = try await client.sales.recognitionCompute(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionCompute2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "asOfDate": "2023-01-15",
                  "totalAmount": "totalAmount",
                  "rows": [
                    {
                      "scheduleId": "x",
                      "invoiceId": "x",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "invoiceLineId": "x",
                      "lineDescription": "lineDescription",
                      "scheduleDate": "2023-01-15",
                      "description": "description",
                      "amount": "amount"
                    },
                    {
                      "scheduleId": "x",
                      "invoiceId": "x",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "invoiceLineId": "x",
                      "lineDescription": "lineDescription",
                      "scheduleDate": "2023-01-15",
                      "description": "description",
                      "amount": "amount"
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
        let expectedResponse = RecognitionComputeSalesResponse(
            asOfDate: CalendarDate("2023-01-15")!,
            totalAmount: "totalAmount",
            rows: [
                RecognitionComputeSalesResponseRowsItem(
                    scheduleId: "x",
                    invoiceId: "x",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    invoiceLineId: "x",
                    lineDescription: "lineDescription",
                    scheduleDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    description: Nullable<String>.value("description"),
                    amount: "amount"
                ),
                RecognitionComputeSalesResponseRowsItem(
                    scheduleId: "x",
                    invoiceId: "x",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    invoiceLineId: "x",
                    lineDescription: "lineDescription",
                    scheduleDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!),
                    description: Nullable<String>.value("description"),
                    amount: "amount"
                )
            ]
        )
        let response = try await client.sales.recognitionCompute(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionRun1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "runId": "runId",
                  "runDate": "2026-07-01",
                  "trigger": "manual",
                  "scheduleCount": 1000000,
                  "totalAmount": "totalAmount",
                  "journalTransactionId": "journalTransactionId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RecognitionRunSalesResponse(
            runId: "runId",
            runDate: CalendarDate("2026-07-01")!,
            trigger: .manual,
            scheduleCount: 1000000,
            totalAmount: "totalAmount",
            journalTransactionId: "journalTransactionId"
        )
        let response = try await client.sales.recognitionRun(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionRun2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "runId": "x",
                  "runDate": "2023-01-15",
                  "trigger": "manual",
                  "scheduleCount": 1000000,
                  "totalAmount": "totalAmount",
                  "journalTransactionId": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RecognitionRunSalesResponse(
            runId: "x",
            runDate: CalendarDate("2023-01-15")!,
            trigger: .manual,
            scheduleCount: 1000000,
            totalAmount: "totalAmount",
            journalTransactionId: "x"
        )
        let response = try await client.sales.recognitionRun(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionProgress1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "runId": "runId",
                  "runDate": "2026-07-01",
                  "scheduleCount": 1000000,
                  "totalAmount": "totalAmount",
                  "journalTransactionId": "journalTransactionId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RecognitionProgressSalesResponse(
            runId: "runId",
            runDate: CalendarDate("2026-07-01")!,
            scheduleCount: 1000000,
            totalAmount: "totalAmount",
            journalTransactionId: "journalTransactionId"
        )
        let response = try await client.sales.recognitionProgress(
            request: .init(
                invoiceLineId: "invoiceLineId",
                percentComplete: "121.00"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionProgress2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "runId": "x",
                  "runDate": "2023-01-15",
                  "scheduleCount": 1000000,
                  "totalAmount": "totalAmount",
                  "journalTransactionId": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RecognitionProgressSalesResponse(
            runId: "x",
            runDate: CalendarDate("2023-01-15")!,
            scheduleCount: 1000000,
            totalAmount: "totalAmount",
            journalTransactionId: "x"
        )
        let response = try await client.sales.recognitionProgress(
            request: .init(
                invoiceLineId: "x",
                percentComplete: "percentComplete"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionModify1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invoiceLineId": "invoiceLineId",
                  "approach": "prospective",
                  "cancelledCount": 1000000,
                  "newPendingCount": 1000000,
                  "catchUpAmount": "catchUpAmount",
                  "journalTransactionId": "journalTransactionId",
                  "newEndDate": "2026-07-01"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RecognitionModifySalesResponse(
            invoiceLineId: "invoiceLineId",
            approach: .prospective,
            cancelledCount: 1000000,
            newPendingCount: 1000000,
            catchUpAmount: "catchUpAmount",
            journalTransactionId: Nullable<String>.value("journalTransactionId"),
            newEndDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!)
        )
        let response = try await client.sales.recognitionModify(
            request: .init(
                invoiceLineId: "invoiceLineId",
                approach: .prospective
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionModify2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invoiceLineId": "x",
                  "approach": "prospective",
                  "cancelledCount": 1000000,
                  "newPendingCount": 1000000,
                  "catchUpAmount": "catchUpAmount",
                  "journalTransactionId": "x",
                  "newEndDate": "2023-01-15"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RecognitionModifySalesResponse(
            invoiceLineId: "x",
            approach: .prospective,
            cancelledCount: 1000000,
            newPendingCount: 1000000,
            catchUpAmount: "catchUpAmount",
            journalTransactionId: Nullable<String>.value("x"),
            newEndDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)
        )
        let response = try await client.sales.recognitionModify(
            request: .init(
                invoiceLineId: "x",
                approach: .prospective
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionRunsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "runDate": "2026-07-01",
                      "trigger": "manual",
                      "scheduleCount": 1000000,
                      "totalAmount": "totalAmount",
                      "journalTransactionId": "journalTransactionId",
                      "createdAt": "2026-07-01T09:30:00Z"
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
        let expectedResponse = RecognitionRunsListSalesResponse(
            rows: [
                RecognitionRunsListSalesResponseRowsItem(
                    id: "id",
                    runDate: CalendarDate("2026-07-01")!,
                    trigger: .manual,
                    scheduleCount: 1000000,
                    totalAmount: "totalAmount",
                    journalTransactionId: "journalTransactionId",
                    createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.recognitionRunsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionRunsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "runDate": "2023-01-15",
                      "trigger": "manual",
                      "scheduleCount": 1000000,
                      "totalAmount": "totalAmount",
                      "journalTransactionId": "x",
                      "createdAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "runDate": "2023-01-15",
                      "trigger": "manual",
                      "scheduleCount": 1000000,
                      "totalAmount": "totalAmount",
                      "journalTransactionId": "x",
                      "createdAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = RecognitionRunsListSalesResponse(
            rows: [
                RecognitionRunsListSalesResponseRowsItem(
                    id: "x",
                    runDate: CalendarDate("2023-01-15")!,
                    trigger: .manual,
                    scheduleCount: 1000000,
                    totalAmount: "totalAmount",
                    journalTransactionId: "x",
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                RecognitionRunsListSalesResponseRowsItem(
                    id: "x",
                    runDate: CalendarDate("2023-01-15")!,
                    trigger: .manual,
                    scheduleCount: 1000000,
                    totalAmount: "totalAmount",
                    journalTransactionId: "x",
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.recognitionRunsList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionSummary1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "invoiceId": "invoiceId",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "invoiceLineId": "invoiceLineId",
                      "lineDescription": "lineDescription",
                      "method": "point_in_time",
                      "deferredTotal": "deferredTotal",
                      "recognizedToDate": "2026-07-01",
                      "remaining": "remaining",
                      "pendingCount": 1000000,
                      "nextScheduleDate": "2026-07-01"
                    }
                  ],
                  "totals": {
                    "deferredTotal": "deferredTotal",
                    "recognizedToDate": "2026-07-01",
                    "remaining": "remaining"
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
        let expectedResponse = RecognitionSummarySalesResponse(
            rows: [
                RecognitionSummarySalesResponseRowsItem(
                    invoiceId: "invoiceId",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    invoiceLineId: "invoiceLineId",
                    lineDescription: "lineDescription",
                    method: .pointInTime,
                    deferredTotal: "deferredTotal",
                    recognizedToDate: CalendarDate("2026-07-01")!,
                    remaining: "remaining",
                    pendingCount: 1000000,
                    nextScheduleDate: Nullable<CalendarDate>.value(CalendarDate("2026-07-01")!)
                )
            ],
            totals: RecognitionSummarySalesResponseTotals(
                deferredTotal: "deferredTotal",
                recognizedToDate: CalendarDate("2026-07-01")!,
                remaining: "remaining"
            )
        )
        let response = try await client.sales.recognitionSummary(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func recognitionSummary2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "invoiceId": "x",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "invoiceLineId": "x",
                      "lineDescription": "lineDescription",
                      "method": "point_in_time",
                      "deferredTotal": "deferredTotal",
                      "recognizedToDate": "2023-01-15",
                      "remaining": "remaining",
                      "pendingCount": 1000000,
                      "nextScheduleDate": "2023-01-15"
                    },
                    {
                      "invoiceId": "x",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "invoiceLineId": "x",
                      "lineDescription": "lineDescription",
                      "method": "point_in_time",
                      "deferredTotal": "deferredTotal",
                      "recognizedToDate": "2023-01-15",
                      "remaining": "remaining",
                      "pendingCount": 1000000,
                      "nextScheduleDate": "2023-01-15"
                    }
                  ],
                  "totals": {
                    "deferredTotal": "deferredTotal",
                    "recognizedToDate": "2023-01-15",
                    "remaining": "remaining"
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
        let expectedResponse = RecognitionSummarySalesResponse(
            rows: [
                RecognitionSummarySalesResponseRowsItem(
                    invoiceId: "x",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    invoiceLineId: "x",
                    lineDescription: "lineDescription",
                    method: .pointInTime,
                    deferredTotal: "deferredTotal",
                    recognizedToDate: CalendarDate("2023-01-15")!,
                    remaining: "remaining",
                    pendingCount: 1000000,
                    nextScheduleDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)
                ),
                RecognitionSummarySalesResponseRowsItem(
                    invoiceId: "x",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    invoiceLineId: "x",
                    lineDescription: "lineDescription",
                    method: .pointInTime,
                    deferredTotal: "deferredTotal",
                    recognizedToDate: CalendarDate("2023-01-15")!,
                    remaining: "remaining",
                    pendingCount: 1000000,
                    nextScheduleDate: Nullable<CalendarDate>.value(CalendarDate("2023-01-15")!)
                )
            ],
            totals: RecognitionSummarySalesResponseTotals(
                deferredTotal: "deferredTotal",
                recognizedToDate: CalendarDate("2023-01-15")!,
                remaining: "remaining"
            )
        )
        let response = try await client.sales.recognitionSummary(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func refundLiabilityList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "invoiceId": "invoiceId",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "estimated": "estimated",
                      "consumed": "consumed",
                      "settlementRefunds": "settlementRefunds",
                      "remaining": "remaining",
                      "createdAt": "2026-07-01T09:30:00Z",
                      "updatedAt": "2026-07-01T09:30:00Z"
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
        let expectedResponse = RefundLiabilityListSalesResponse(
            rows: [
                RefundLiabilityListSalesResponseRowsItem(
                    id: "id",
                    invoiceId: "invoiceId",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    estimated: "estimated",
                    consumed: "consumed",
                    settlementRefunds: "settlementRefunds",
                    remaining: "remaining",
                    createdAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2026-07-01T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.refundLiabilityList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func refundLiabilityList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "invoiceId": "x",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "estimated": "estimated",
                      "consumed": "consumed",
                      "settlementRefunds": "settlementRefunds",
                      "remaining": "remaining",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
                    },
                    {
                      "id": "x",
                      "invoiceId": "x",
                      "invoiceFullNumber": "invoiceFullNumber",
                      "estimated": "estimated",
                      "consumed": "consumed",
                      "settlementRefunds": "settlementRefunds",
                      "remaining": "remaining",
                      "createdAt": "2024-01-15T09:30:00Z",
                      "updatedAt": "2024-01-15T09:30:00Z"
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
        let expectedResponse = RefundLiabilityListSalesResponse(
            rows: [
                RefundLiabilityListSalesResponseRowsItem(
                    id: "x",
                    invoiceId: "x",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    estimated: "estimated",
                    consumed: "consumed",
                    settlementRefunds: "settlementRefunds",
                    remaining: "remaining",
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
                ),
                RefundLiabilityListSalesResponseRowsItem(
                    id: "x",
                    invoiceId: "x",
                    invoiceFullNumber: Nullable<String>.value("invoiceFullNumber"),
                    estimated: "estimated",
                    consumed: "consumed",
                    settlementRefunds: "settlementRefunds",
                    remaining: "remaining",
                    createdAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601),
                    updatedAt: try! Date("2024-01-15T09:30:00Z", strategy: .iso8601)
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
        let response = try await client.sales.refundLiabilityList(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func refundLiabilityTrueUp1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invoiceId": "invoiceId",
                  "estimated": "estimated",
                  "consumed": "consumed",
                  "remaining": "remaining",
                  "delta": "delta",
                  "journalTransactionId": "journalTransactionId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RefundLiabilityTrueUpSalesResponse(
            invoiceId: "invoiceId",
            estimated: "estimated",
            consumed: "consumed",
            remaining: "remaining",
            delta: "delta",
            journalTransactionId: "journalTransactionId"
        )
        let response = try await client.sales.refundLiabilityTrueUp(
            request: .init(
                invoiceId: "invoiceId",
                estimatedTotal: "121.0000"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func refundLiabilityTrueUp2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "invoiceId": "x",
                  "estimated": "estimated",
                  "consumed": "consumed",
                  "remaining": "remaining",
                  "delta": "delta",
                  "journalTransactionId": "x"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = RefundLiabilityTrueUpSalesResponse(
            invoiceId: "x",
            estimated: "estimated",
            consumed: "consumed",
            remaining: "remaining",
            delta: "delta",
            journalTransactionId: "x"
        )
        let response = try await client.sales.refundLiabilityTrueUp(
            request: .init(
                invoiceId: "x",
                estimatedTotal: "estimatedTotal"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func paymentsList1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "id",
                      "date": "2026-07-01",
                      "invoiceId": "invoiceId",
                      "fullNumber": "fullNumber",
                      "partnerId": "partnerId",
                      "partnerName": "partnerName",
                      "amount": "amount",
                      "currency": "currency",
                      "method": "bank_transfer"
                    }
                  ],
                  "page": 1000000,
                  "pageSize": 1000000,
                  "total": 1000000,
                  "totalsByCurrency": {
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
        let expectedResponse = PaymentsListSalesResponse(
            rows: [
                PaymentsListSalesResponseRowsItem(
                    id: "id",
                    date: CalendarDate("2026-07-01")!,
                    invoiceId: "invoiceId",
                    fullNumber: Nullable<String>.value("fullNumber"),
                    partnerId: "partnerId",
                    partnerName: "partnerName",
                    amount: "amount",
                    currency: "currency",
                    method: .bankTransfer
                )
            ],
            page: 1000000,
            pageSize: 1000000,
            total: 1000000,
            totalsByCurrency: [
                "key": "value"
            ]
        )
        let response = try await client.sales.paymentsList(
            request: .init(
                from: CalendarDate("2026-07-01")!,
                to: CalendarDate("2026-07-01")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func paymentsList2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "rows": [
                    {
                      "id": "x",
                      "date": "2023-01-15",
                      "invoiceId": "x",
                      "fullNumber": "fullNumber",
                      "partnerId": "x",
                      "partnerName": "partnerName",
                      "amount": "amount",
                      "currency": "currency",
                      "method": "bank_transfer"
                    },
                    {
                      "id": "x",
                      "date": "2023-01-15",
                      "invoiceId": "x",
                      "fullNumber": "fullNumber",
                      "partnerId": "x",
                      "partnerName": "partnerName",
                      "amount": "amount",
                      "currency": "currency",
                      "method": "bank_transfer"
                    }
                  ],
                  "page": 1000000,
                  "pageSize": 1000000,
                  "total": 1000000,
                  "totalsByCurrency": {
                    "totalsByCurrency": "totalsByCurrency"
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
        let expectedResponse = PaymentsListSalesResponse(
            rows: [
                PaymentsListSalesResponseRowsItem(
                    id: "x",
                    date: CalendarDate("2023-01-15")!,
                    invoiceId: "x",
                    fullNumber: Nullable<String>.value("fullNumber"),
                    partnerId: "x",
                    partnerName: "partnerName",
                    amount: "amount",
                    currency: "currency",
                    method: .bankTransfer
                ),
                PaymentsListSalesResponseRowsItem(
                    id: "x",
                    date: CalendarDate("2023-01-15")!,
                    invoiceId: "x",
                    fullNumber: Nullable<String>.value("fullNumber"),
                    partnerId: "x",
                    partnerName: "partnerName",
                    amount: "amount",
                    currency: "currency",
                    method: .bankTransfer
                )
            ],
            page: 1000000,
            pageSize: 1000000,
            total: 1000000,
            totalsByCurrency: [
                "totalsByCurrency": "totalsByCurrency"
            ]
        )
        let response = try await client.sales.paymentsList(
            request: .init(
                from: CalendarDate("2023-01-15")!,
                to: CalendarDate("2023-01-15")!
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func exportsMonth1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ExportsMonthSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data"
        )
        let response = try await client.sales.exportsMonth(
            request: .init(
                month: "month",
                format: .csv
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func exportsMonth2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "fileName": "fileName",
                  "contentType": "contentType",
                  "data": "data"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = ExportsMonthSalesResponse(
            fileName: "fileName",
            contentType: "contentType",
            data: "data"
        )
        let response = try await client.sales.exportsMonth(
            request: .init(
                month: "month",
                format: .csv
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesCardPaymentsGet1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "connected": true,
                  "chargesEnabled": true,
                  "accountId": "accountId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesCardPaymentsGetSalesResponse(
            connected: true,
            chargesEnabled: true,
            accountId: Nullable<String>.value("accountId")
        )
        let response = try await client.sales.invoicesCardPaymentsGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesCardPaymentsGet2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "connected": true,
                  "chargesEnabled": true,
                  "accountId": "accountId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesCardPaymentsGetSalesResponse(
            connected: true,
            chargesEnabled: true,
            accountId: Nullable<String>.value("accountId")
        )
        let response = try await client.sales.invoicesCardPaymentsGet(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesCardPaymentsConnect1() async throws -> Void {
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
        let expectedResponse = InvoicesCardPaymentsConnectSalesResponse(
            url: "url"
        )
        let response = try await client.sales.invoicesCardPaymentsConnect(
            request: .init(
                returnUrl: "returnUrl",
                refreshUrl: "refreshUrl"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesCardPaymentsConnect2() async throws -> Void {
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
        let expectedResponse = InvoicesCardPaymentsConnectSalesResponse(
            url: "url"
        )
        let response = try await client.sales.invoicesCardPaymentsConnect(
            request: .init(
                returnUrl: "returnUrl",
                refreshUrl: "refreshUrl"
            ),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesCardPaymentsDisconnect1() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "connected": true,
                  "chargesEnabled": true,
                  "accountId": "accountId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesCardPaymentsDisconnectSalesResponse(
            connected: true,
            chargesEnabled: true,
            accountId: Nullable<String>.value("accountId")
        )
        let response = try await client.sales.invoicesCardPaymentsDisconnect(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }

    @Test func invoicesCardPaymentsDisconnect2() async throws -> Void {
        let stub = HTTPStub()
        stub.setResponse(
            body: Foundation.Data(
                #"""
                {
                  "connected": true,
                  "chargesEnabled": true,
                  "accountId": "accountId"
                }
                """#.utf8
            )
        )
        let client = ApiClient(
            baseURL: "https://api.fern.com",
            token: "<token>",
            urlSession: stub.urlSession
        )
        let expectedResponse = InvoicesCardPaymentsDisconnectSalesResponse(
            connected: true,
            chargesEnabled: true,
            accountId: Nullable<String>.value("accountId")
        )
        let response = try await client.sales.invoicesCardPaymentsDisconnect(
            request: .init(),
            requestOptions: RequestOptions(additionalHeaders: stub.headers)
        )
        try #require(response == expectedResponse)
    }
}