import Foundation

public final class SalesClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Create a draft sale document - an invoice, credit note, proforma or advance invoice (`type`) - with its lines; the totals are computed from the lines and `discountPercent`, and the number is assigned by `sales/invoices/issue`. `advanceOrder` (advance invoices only, 400 on another type) holds the order or contract the advance is paid for, as lines with their net and VAT amounts; the KSeF file of a Polish advance invoice needs it. Answers 422 when a credit note credits a proforma, another credit note or a document that is not issued, when the credited document has another partner or currency, when an OSS or IOSS document has no EU `vatCountryCode`, when the lines carry VAT but the company is not a VAT payer or the VAT scheme charges none, or when the operation type or document series is for another document type. `warnings` lists what does not refuse the document but needs a look, each with a `fix` naming the call or field that resolves it: `partner_vat_invalid` (the VAT number of the partner failed its VIES check), `vat_type_not_valid_on_date` (a line VAT type is not valid on the issue date, else today), `vat_type_domestic_for_eu_partner` (a domestic VAT type for a partner VAT-registered in another EU country), `vat_type_intra_eu_for_domestic_partner` (an intra-EU VAT type for a partner in the company country) and `vat_type_intra_eu_without_vat_number` (an intra-EU VAT type for a partner without a VAT number).
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesCreate(request: Requests.InvoicesCreateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesCreateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/create",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesCreateSalesResponse.self
        )
    }

    /// Return one sale document with its lines, its VAT evidence and, on an advance invoice, the gross amount already applied to final invoices.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesGet(request: Requests.InvoicesGetSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesGetSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/get",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesGetSalesResponse.self
        )
    }

    /// Render a sale document, draft or issued, as a PDF returned base64-encoded. The document's own `locale` wins over the requested one. When the company has a payment link template and the document is issued and not paid, the PDF carries the payment link. An invoice of a Polish company that was sent to KSeF carries the KSeF verification QR code with its KSeF number, or with the word OFFLINE while it has none, and an invoice issued in an offline mode also the certificate QR code when the KSeF settings hold a certificate of type Offline.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesPdf(request: Requests.InvoicesPdfSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesPdfSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/pdf",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesPdfSalesResponse.self
        )
    }

    /// Return a sale document as its customer sees it: the seller as printed on it (the snapshot taken at issue, else the company), the buyer with address and e-mail, the lines, the totals, `paidOn` (the date of the latest payment once the document is paid), `payUrl` (as in `sales/invoices/payment-link`; null while `cardPaymentReceived`), `cardPaymentReceived` (a completed card payment was received and the invoice waits for the payout settlement), `sentWith` (the name the public invoice page prints in its "Sent with" line: Nordlet, or the brand name of the white-label partner who pays for the company, null when that partner has set no name) and `token`, the document's customer token for `public/invoices/get` and `public/invoices/pdf`, created on first use; `token` is null on a draft.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesView(request: Requests.InvoicesViewSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesViewSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/view",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesViewSalesResponse.self
        )
    }

    /// E-mail an issued sale document as a PDF attachment to `to`, else to the partner's e-mail address, and emit `sale_invoice.sent`. The PDF is the one of `sales/invoices/pdf`. With `quote: true` the document must be a draft: it is e-mailed as a quote (PDF titled quote, no payment link), stays a draft, and `sale_invoice.quote_sent` is emitted instead. Answers 422 when e-mail sending is not configured, when the document is not issued (or, with `quote`, not a draft), or when neither `to` nor the partner's e-mail is set.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesSend(request: Requests.InvoicesSendSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesSendSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/send",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesSendSalesResponse.self
        )
    }

    /// Render an issued invoice or credit note as a Peppol BIS Billing 3.0 UBL file, returned base64-encoded with its SHA-256 (`sha256`) and the sender and receiver participant identifiers, without sending it; `sales/invoices/peppol-send` sends the same file. The seller details are those stored on the invoice when it was issued; the customer details are read from the partner when the file is built. Answers 422 for a draft, a proforma or an advance invoice.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesPeppolXml(request: Requests.InvoicesPeppolXmlSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesPeppolXmlSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/peppol-xml",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesPeppolXmlSalesResponse.self
        )
    }

    /// Send an issued invoice or credit note to the customer over Peppol through the company's own access point (declarations/configs/update (system peppol); Nordlet supports Recommand, Storecove and e-invoice.be). Without one the call is refused with 422 and the document can only be downloaded with `sales/invoices/peppol-xml`. `status` is `pending` until the receiving access point confirms, then `delivered`; `failed` and `rejected` come with `detail`, and the invoice can then be sent again. Later changes arrive through the access point's webhook and are announced as `sale_invoice.peppol_delivered`, `sale_invoice.peppol_rejected` and `sale_invoice.peppol_failed`. With `expectedSha256`, the file is sent only when the file built for sending has that SHA-256; otherwise the call answers 409 and nothing is sent.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesPeppolSend(request: Requests.InvoicesPeppolSendSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesPeppolSendSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/peppol-send",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesPeppolSendSalesResponse.self
        )
    }

    /// Ask the company's Peppol access point what happened to an invoice sent with `sales/invoices/peppol-send`, and store the answer: `pending`, `delivered` (the receiving access point confirmed it), `rejected` (the receiver refused it, see `detail`) or `failed` (it could not be delivered, see `detail`). The access point's webhook updates the same fields without this call. Storecove has no call for the status of a sent document, so for a Storecove access point this answers 422 and the status comes only from its webhook.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesPeppolStatus(request: Requests.InvoicesPeppolStatusSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesPeppolStatusSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/peppol-status",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesPeppolStatusSalesResponse.self
        )
    }

    /// Render an issued invoice as the national e-invoicing payload for the company country: XRechnung UBL (DE), SII or Veri*Factu (ES), Factur-X (FR), myDATA (GR), Fiskalizacija (HR), NAV Online Számla (HU), FatturaPA (IT), KSeF FA(3) (PL), AT comunicação de faturas (PT) or UBL CIUS-RO (RO). Review the warnings - data the invoice does not carry is flagged, never invented. For XRechnung, answers 422 naming what the BR-DE rules need and the company or invoice lacks; a customer whose Peppol ID has scheme 0204 gets its Leitweg-ID as the buyer reference. For KSeF an advance invoice is rendered as ZAL with its `advanceOrder`, an invoice with applied advances as ROZ with the totals left after them and the KSeF numbers of the advance invoices, and a credit note as KOR with the KSeF number of the corrected invoice when it has one; answers 422 for an advance invoice without `advanceOrder`, the correction of an advance invoice or of an invoice settled with advances, an IOSS sale, an exempt line without `vatExemptionBasis`, and a seller without an address.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesEinvoiceXml(request: Requests.InvoicesEinvoiceXmlSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesEinvoiceXmlSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/einvoice-xml",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesEinvoiceXmlSalesResponse.self
        )
    }

    /// Render an issued invoice or credit note of a German company as a ZUGFeRD 2.5.2 (Factur-X 1.09.2) hybrid e-invoice in the EN 16931 profile, returned base64-encoded: the PDF of `sales/invoices/pdf` as PDF/A-3 with the invoice data embedded as `factur-x.xml` (UN/CEFACT Cross Industry Invoice). The embedded XML is the leading part of the invoice. The seller is the one printed on the document, with the Steuernummer of the `de-elster` compliance settings (scheme FC) and the USt-IdNr. (scheme VA). The date of supply written is the issue date. Answers 422 for a company outside Germany, a draft, a document other than an invoice or credit note, a document with sales tax, and a seller with neither a Steuernummer nor a USt-IdNr.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesZugferdPdf(request: Requests.InvoicesZugferdPdfSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesZugferdPdfSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/zugferd-pdf",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesZugferdPdfSalesResponse.self
        )
    }

    /// Build the national e-invoicing payload and deliver it over the transport configured for the country gateway in compliance settings. With transport=direct the request talks to the tax authority itself - SdICoop over 2-way TLS for Italy, a KSeF session for Poland, ANAF SPV OAuth for Romania - and returns the national number as soon as the channel assigns one. With transport=bridge the payload goes to the configured bridge endpoint (an accredited intermediary or connector) instead. With `sendOnIssue` `yes` in the KSeF settings this call is not needed: the invoice is sent when it is issued (`einvoiceStatus` `queued` until then), several waiting invoices of a company as one KSeF batch session. A KSeF file that could not be delivered, or that KSeF answers it did not process, is kept (`einvoiceStatus` `failed`) and the same file is sent again on a later scheduled run as an invoice issued in an offline mode; a rejected offline invoice is sent again as a technical correction; a duplicate counts as accepted only when KSeF holds the same file. Emits `sale_invoice.einvoice_sent`, and `sale_invoice.einvoice_accepted`, `sale_invoice.einvoice_rejected` or `sale_invoice.einvoice_failed` when the outcome is known.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesEinvoiceSend(request: Requests.InvoicesEinvoiceSendSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesEinvoiceSendSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/einvoice-send",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesEinvoiceSendSalesResponse.self
        )
    }

    /// Ask the national e-invoicing channel what happened to an invoice that was already sent, and store the answer. Italy, Poland and Romania return the outcome only on request - none of them calls back - so this is the way the national number and any rejection reason reach the invoice. The same check runs on a schedule for every sent document; a changed outcome emits `sale_invoice.einvoice_accepted`, `sale_invoice.einvoice_rejected` or `sale_invoice.einvoice_failed`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesEinvoiceStatus(request: Requests.InvoicesEinvoiceStatusSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesEinvoiceStatusSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/einvoice-status",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesEinvoiceStatusSalesResponse.self
        )
    }

    /// Change a draft sale document. Fields left out keep their value, `lines` replaces every line, a changed `discountPercent` recomputes the existing lines, and `salesTaxPercent` (US companies, invoices and credit notes only, null removes it) recomputes the sales tax and the total; `salesTaxJurisdiction` is resolved again as in `sales/invoices/create` when the partner, the delivery address, the percent or the jurisdiction changes; `deliveryAddress` null removes it; `advanceOrder` (advance invoices only, 422 on another type) null removes it. Answers 409 when the document is issued or locked, and 422 under the checks of `sales/invoices/create` (the credited document's partner and currency, the OSS and IOSS country, VAT on the lines, the operation type and document series).
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesUpdate(request: Requests.InvoicesUpdateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesUpdateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/update",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesUpdateSalesResponse.self
        )
    }

    /// Delete a draft sale document and release the time entries billed on it. Answers 409 when the document is issued (credit it instead) or locked.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesDelete(request: Requests.InvoicesDeleteSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesDeleteSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/delete",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesDeleteSalesResponse.self
        )
    }

    /// Issue a draft sale document: assigns the next number (from its document series, else from `series` or the type's default prefix and the year), or keeps `number`, the number a document issued in another program (a webshop, a till) already carries, without moving the series counter (409 when the company already has a document with that number, 422 in a country whose sale documents get national marks at issue, Portugal), the issue date (`issueDate`, else the draft's, else today) and a missing due date from the partner's payment term, and for an invoice, credit note or advance invoice posts the journal entry and stores the VAT evidence. `warehouseId` (or the series' warehouse) takes the sold goods of an invoice out of stock, the first-expiring lot first (lots without an expiry date after those with one, then the oldest layers first), leaving out expired lots, with a cost of goods sold entry; `returnToStock` puts them back for a credit note that credits an invoice. A credit note is set against the unpaid balance of the credited document. In a company whose KSeF settings have `sendOnIssue` `yes`, an invoice, credit note or advance invoice is queued for KSeF (`einvoiceStatus` `queued`) and sent once the issue is stored; an invoice for a customer with paid advance invoices that are not applied is not queued, and `warnings` carries `einvoice_held_for_advances`. An advance invoice whose VAT is due when it is paid (`advanceVatOnPayment`: the VAT country is AT, BG, CZ, DE, EE, ES, FI, FR, HR, HU, LT, LV, PL, SE, SI or SK, or BE, IE, LU or NL with a customer who is not a business) posts no VAT at issue: each payment posts and declares the VAT of the part paid, and a credit note takes back only VAT already declared. Emits `sale_invoice.issued`, `sale_invoice.paid` when a credit note settles the credited invoice in full, and `intercompany.invoice_mirrored` when the partner is linked to another company of the group (a draft purchase invoice is created there). Answers 409 when the document is already issued or locked, the accounting period is locked or the credited invoice is reversed, 422 when the lines carry VAT under a scheme that charges none, when credit notes would exceed the credited total, or when `returnToStock` is used on anything but a credit note of an invoice. `warnings` carries the VAT type warnings of `sales/invoices/create` and `document_date_before_last_number` when the document is dated before the last number issued in its series.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesIssue(request: Requests.InvoicesIssueSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesIssueSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/issue",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesIssueSalesResponse.self
        )
    }

    /// Undoes an issued invoice or advance invoice: posts a journal entry dated the issue date that mirrors the invoice's entry (debits and credits swapped), cancels its pending revenue recognition and sets the status to `reversed` with the reason. The invoice keeps its number, which stays used, and leaves the VAT returns, the national lists, the reports, partner balances and debt aging. Emits `sale_invoice.reversed`. Answers 409 pointing to a credit note when the document is not issued, is a credit note, is locked, was e-mailed, was sent over Peppol or to an e-invoicing or tax authority system (or carries national marks registered at issue), has payments matched to it, is credited by a credit note, has an advance applied, moved goods in or out of stock, has revenue recognised or a refund liability, is the sale invoice of an asset disposal (naming the asset), was mirrored to another company of the group, or when the accounting period of its issue date is locked (naming the period).
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesReverse(request: Requests.InvoicesReverseSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesReverseSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/reverse",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesReverseSalesResponse.self
        )
    }

    /// Lock a sale document. A locked document is refused with 409 by `sales/invoices/update`, `sales/invoices/delete`, `sales/invoices/issue` and `sales/invoices/apply-advance` until `sales/invoices/unlock`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesLock(request: Requests.InvoicesLockSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesLockSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/lock",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesLockSalesResponse.self
        )
    }

    /// Unlock a sale document locked with `sales/invoices/lock`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesUnlock(request: Requests.InvoicesUnlockSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesUnlockSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/unlock",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesUnlockSalesResponse.self
        )
    }

    /// Return the customer payment link of a sale document: the Stripe card payment page (`source` `stripe`) when the company's Stripe account is connected and can take charges (`sales/invoices/card-payments/get`), else the link rendered from the company's payment link template (`sales/invoices/payment-settings/update`, `source` `template`); `url` is null when the company has neither, the document is a credit note, is not issued or its `payLinkEnabled` is false. The document's payment token is created on first use. Answers 409 when the document is already paid.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesPaymentLink(request: Requests.InvoicesPaymentLinkSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesPaymentLinkSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/payment-link",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesPaymentLinkSalesResponse.self
        )
    }

    /// Return the company's payment link template, the https URL that `sales/invoices/payment-link`, the invoice PDF and the invoice e-mail fill in for an issued, unpaid document.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesPaymentSettingsGet(request: Requests.InvoicesPaymentSettingsGetSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesPaymentSettingsGetSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/payment-settings/get",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesPaymentSettingsGetSalesResponse.self
        )
    }

    /// Set or clear (null) the company's payment link template: an https URL in which `{{number}}`, `{{amount}}` (the unpaid balance), `{{currency}}`, `{{token}}`, `{{invoiceId}}` and `{{partnerName}}` are replaced, URL-encoded, when a link is rendered.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesPaymentSettingsUpdate(request: Requests.InvoicesPaymentSettingsUpdateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesPaymentSettingsUpdateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/payment-settings/update",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesPaymentSettingsUpdateSalesResponse.self
        )
    }

    /// List the revenue recognition schedules: the tranches of deferred income of issued invoices whose lines are recognised ratably, by milestone or by percent complete, each with its status and the journal transaction that recognised it. Filterable by invoiceId, invoiceLineId, status, method and scheduleDate; sortable by scheduleDate and createdAt.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recognitionSchedulesList(request: Requests.RecognitionSchedulesListSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecognitionSchedulesListSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recognition-schedules/list",
            body: request,
            requestOptions: requestOptions,
            responseType: RecognitionSchedulesListSalesResponse.self
        )
    }

    /// Apply a fully paid advance invoice to an issued invoice of the same partner: posts the settlement journal entry dated `date` (default today), with the applied amount's share of the advance VAT, and records the amount as a payment of the invoice. `amount` defaults to the smaller of the unapplied advance and the invoice's unpaid balance. Emits `sale_invoice.paid` when the invoice becomes fully paid. An invoice that was held back from KSeF for its unapplied advances is queued for sending. Answers 409 when the advance is not fully paid, is already applied or credited, when the invoice has nothing left to pay, or when `amount` exceeds the unapplied advance or the unpaid balance; 422 when the advance is not in the company's base currency or the two documents differ in currency.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesApplyAdvance(request: Requests.InvoicesApplyAdvanceSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesApplyAdvanceSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/apply-advance",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesApplyAdvanceSalesResponse.self
        )
    }

    /// List the sale documents of the company with the partner name. An advance invoice also carries `advanceUnappliedAmount`: its gross total less the amounts applied with `sales/invoices/apply-advance` and the issued credit notes on it (null on other documents). Filterable by partnerId, type, status, paymentStatus, fullNumber, issueDate, currency, agreementId, creditedInvoiceId, operationTypeId, documentSeriesId, lockedAt, grossTotal, netTotal, vatTotal, dueDate, orderNumber, seriesLabel, locale and recurringInvoiceId; sortable by createdAt, issueDate, fullNumber, grossTotal, netTotal, vatTotal, status, paymentStatus, seriesLabel, partnerName (the name of the partner) and creditedInvoiceReference (the reference of the credited invoice).
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesList(request: Requests.InvoicesListSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesListSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/list",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesListSalesResponse.self
        )
    }

    /// Create a draft delivery act of goods or services (`type`) for a partner, dated `documentDate` (default today). Lines come from `lines`, else from the sale invoice in `saleInvoiceId`, else the act has none; the number is assigned by `sales/acts/issue`. Answers 422 when the sale invoice belongs to another partner or, when its lines are copied, has none.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func actsCreate(request: Requests.ActsCreateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> ActsCreateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/acts/create",
            body: request,
            requestOptions: requestOptions,
            responseType: ActsCreateSalesResponse.self
        )
    }

    /// Change a draft delivery act; fields left out keep their value and `lines` replaces every line. Answers 409 when the act is issued or cancelled, 422 when the linked sale invoice belongs to another partner.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func actsUpdate(request: Requests.ActsUpdateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> ActsUpdateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/acts/update",
            body: request,
            requestOptions: requestOptions,
            responseType: ActsUpdateSalesResponse.self
        )
    }

    /// Issue a draft delivery act: assigns the next number of its series for the year of the document date. When the act is linked to a sale invoice with pending milestone recognition schedules, they are all recognised on the act's document date, which posts the recognition journal entry and emits `revenue_recognition.posted`. Answers 409 when the act is not a draft, 422 when it has no lines.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func actsIssue(request: Requests.ActsIssueSalesRequest, requestOptions: RequestOptions? = nil) async throws -> ActsIssueSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/acts/issue",
            body: request,
            requestOptions: requestOptions,
            responseType: ActsIssueSalesResponse.self
        )
    }

    /// Cancel a draft or issued delivery act. When issuing the act recognised milestone revenue, the recognition journal entry is reversed on the company's current date (or on the recognition date when that is later) and those milestone schedules return to `pending`. Answers 409 when it is already cancelled or when the recognition it posted has changed since.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func actsCancel(request: Requests.ActsCancelSalesRequest, requestOptions: RequestOptions? = nil) async throws -> ActsCancelSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/acts/cancel",
            body: request,
            requestOptions: requestOptions,
            responseType: ActsCancelSalesResponse.self
        )
    }

    /// Return one delivery act with its lines.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func actsGet(request: Requests.ActsGetSalesRequest, requestOptions: RequestOptions? = nil) async throws -> ActsGetSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/acts/get",
            body: request,
            requestOptions: requestOptions,
            responseType: ActsGetSalesResponse.self
        )
    }

    /// List delivery acts. Filterable by status, type, partnerId and documentDate; sortable by createdAt, documentDate and fullNumber.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func actsList(request: Requests.ActsListSalesRequest, requestOptions: RequestOptions? = nil) async throws -> ActsListSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/acts/list",
            body: request,
            requestOptions: requestOptions,
            responseType: ActsListSalesResponse.self
        )
    }

    /// Render a delivery act as a PDF in `locale`, returned base64-encoded, with the number of the linked sale invoice when there is one.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func actsPdf(request: Requests.ActsPdfSalesRequest, requestOptions: RequestOptions? = nil) async throws -> ActsPdfSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/acts/pdf",
            body: request,
            requestOptions: requestOptions,
            responseType: ActsPdfSalesResponse.self
        )
    }

    /// Create a named template for invoices or credit notes (`documentType`): the header defaults and the lines that `sales/recurring-invoices/generate` turns into invoices. Answers 422 when a referenced partner, agreement, operation type, document series, catalog item or project does not exist or the series is for another document type; 409 when a template with that name exists.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoiceTemplatesCreate(request: Requests.InvoiceTemplatesCreateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoiceTemplatesCreateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoice-templates/create",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoiceTemplatesCreateSalesResponse.self
        )
    }

    /// Change a template; fields left out keep their value and `lines` replaces every line. The 422 reference checks of `sales/invoice-templates/create` apply; 409 when the new name is taken.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoiceTemplatesUpdate(request: Requests.InvoiceTemplatesUpdateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoiceTemplatesUpdateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoice-templates/update",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoiceTemplatesUpdateSalesResponse.self
        )
    }

    /// Return one invoice template.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoiceTemplatesGet(request: Requests.InvoiceTemplatesGetSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoiceTemplatesGetSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoice-templates/get",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoiceTemplatesGetSalesResponse.self
        )
    }

    /// Delete an invoice template.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoiceTemplatesDelete(request: Requests.InvoiceTemplatesDeleteSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoiceTemplatesDeleteSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoice-templates/delete",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoiceTemplatesDeleteSalesResponse.self
        )
    }

    /// List invoice templates. Filterable by name, documentType and partnerId; sortable by name, documentType, createdAt, currency, paymentTermDays and lines (the number of lines).
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoiceTemplatesList(request: Requests.InvoiceTemplatesListSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoiceTemplatesListSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoice-templates/list",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoiceTemplatesListSalesResponse.self
        )
    }

    /// Create a schedule that generates invoices from an invoice template every `interval` periods of `frequency` from `startDate` (the first run) until `endDate`, for `partnerId` or else the template's partner. `autoIssue` issues each generated invoice and `autoSend` e-mails it to `sendTo`, else to the partner. Invoices are generated by `sales/recurring-invoices/run`, `sales/recurring-invoices/generate` and the scheduled job `recurring-invoices`. Answers 422 when the template is a credit note template, when neither the schedule nor the template names a partner, when `endDate` is before `startDate`, or when `autoSend` is set without `autoIssue`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recurringInvoicesCreate(request: Requests.RecurringInvoicesCreateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecurringInvoicesCreateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recurring-invoices/create",
            body: request,
            requestOptions: requestOptions,
            responseType: RecurringInvoicesCreateSalesResponse.self
        )
    }

    /// Change a schedule; fields left out keep their value. A change of `startDate`, `frequency` or `interval` moves `nextRunDate` to the first occurrence of the new grid on or after the current next run (or the new start date, if later); an explicit `nextRunDate` wins. `status` switches between `active` and `paused`; a next run past `endDate` makes the schedule `finished`. The 422 checks of `sales/recurring-invoices/create` apply.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recurringInvoicesUpdate(request: Requests.RecurringInvoicesUpdateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecurringInvoicesUpdateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recurring-invoices/update",
            body: request,
            requestOptions: requestOptions,
            responseType: RecurringInvoicesUpdateSalesResponse.self
        )
    }

    /// Return one recurring invoice schedule with the names of its template and partner.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recurringInvoicesGet(request: Requests.RecurringInvoicesGetSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecurringInvoicesGetSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recurring-invoices/get",
            body: request,
            requestOptions: requestOptions,
            responseType: RecurringInvoicesGetSalesResponse.self
        )
    }

    /// Delete a recurring invoice schedule. The invoices it generated stay.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recurringInvoicesDelete(request: Requests.RecurringInvoicesDeleteSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecurringInvoicesDeleteSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recurring-invoices/delete",
            body: request,
            requestOptions: requestOptions,
            responseType: RecurringInvoicesDeleteSalesResponse.self
        )
    }

    /// Generate the next invoice of a schedule now, dated its `nextRunDate`: creates a draft from the template (due date from the template's payment term, VAT scheme from the template or else resolved for the partner and supply type), issues it when `autoIssue` is set and e-mails it when `autoSend` is set, then moves the schedule to its next occurrence (or to `finished` after the last one) and emits `recurring_invoice.generated`. A failure to issue or send comes back in `error` and is stored as `lastError`; the draft stays. Answers 409 when the schedule is finished or its `nextRunDate` is after the company's current date, 422 when the template is a credit note template or has no lines.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recurringInvoicesGenerate(request: Requests.RecurringInvoicesGenerateSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecurringInvoicesGenerateSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recurring-invoices/generate",
            body: request,
            requestOptions: requestOptions,
            responseType: RecurringInvoicesGenerateSalesResponse.self
        )
    }

    /// Generate every invoice due up to `asOfDate` (default today) from the active schedules of the company, catching up to 60 missed occurrences per schedule, as `sales/recurring-invoices/generate` does for one (409 when `asOfDate` is after the company's current date); each generated invoice emits `recurring_invoice.generated`. The answer lists what was generated and the schedules that failed; a failure is also stored as the schedule's `lastError`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recurringInvoicesRun(request: Requests.RecurringInvoicesRunSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecurringInvoicesRunSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recurring-invoices/run",
            body: request,
            requestOptions: requestOptions,
            responseType: RecurringInvoicesRunSalesResponse.self
        )
    }

    /// List recurring invoice schedules with the names of their template and partner. Filterable by status, partnerId, templateId, frequency, nextRunDate and autoIssue; sortable by nextRunDate, startDate, status, frequency, createdAt, templateName (the name of the template), partnerName (the name of the partner), interval and occurrences.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recurringInvoicesList(request: Requests.RecurringInvoicesListSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecurringInvoicesListSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recurring-invoices/list",
            body: request,
            requestOptions: requestOptions,
            responseType: RecurringInvoicesListSalesResponse.self
        )
    }

    /// Preview the pending ratable revenue schedules due on or before `asOfDate` (default the company's current date) with their total; nothing is posted. `sales/recognition/run` posts them.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recognitionCompute(request: Requests.RecognitionComputeSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecognitionComputeSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recognition/compute",
            body: request,
            requestOptions: requestOptions,
            responseType: RecognitionComputeSalesResponse.self
        )
    }

    /// Recognise deferred revenue: posts one journal entry dated `postingDate` (default `asOfDate`, default the company's current date) that debits the deferred income account and credits each line's revenue account, for the pending ratable schedules due on or before `asOfDate` or for exactly the `scheduleIds` given, marks them recognised, records a run with trigger `manual` and emits `revenue_recognition.posted`. Answers 422 when nothing is due or a given schedule is missing or no longer pending, and 409 when the posting period is locked. Due ratable schedules are also posted by the scheduler once their date has passed (trigger `schedule_due`).
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recognitionRun(request: Requests.RecognitionRunSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecognitionRunSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recognition/run",
            body: request,
            requestOptions: requestOptions,
            responseType: RecognitionRunSalesResponse.self
        )
    }

    /// Report the percentage of completion of a `percent_complete` invoice line and recognise the revenue up to it: a schedule for the difference between the revenue due at that percentage and the amount already recognised is created and posted at once, dated `date` (default the company's current date), as a run with trigger `progress` that emits `revenue_recognition.posted`. Refused with 422 when the line is not `percent_complete`, the invoice is not an issued standard invoice, the percentage is 0 or above 100, or nothing new is to be recognised; 409 when the period is locked.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recognitionProgress(request: Requests.RecognitionProgressSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecognitionProgressSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recognition/progress",
            body: request,
            requestOptions: requestOptions,
            responseType: RecognitionProgressSalesResponse.self
        )
    }

    /// Apply an IFRS 15 contract modification to a deferred invoice line. Prospective: cancel the pending schedule and respread the unrecognized remainder over the new terms. Cumulative catch-up (ratable only): recompute revenue as if the new terms applied from the start and post the difference immediately.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recognitionModify(request: Requests.RecognitionModifySalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecognitionModifySalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recognition/modify",
            body: request,
            requestOptions: requestOptions,
            responseType: RecognitionModifySalesResponse.self
        )
    }

    /// List the revenue recognition runs, newest first; filterable by `runDate` and `trigger`, sortable by `runDate` and `createdAt`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recognitionRunsList(request: Requests.RecognitionRunsListSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecognitionRunsListSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recognition/runs/list",
            body: request,
            requestOptions: requestOptions,
            responseType: RecognitionRunsListSalesResponse.self
        )
    }

    /// Deferred revenue per line of the issued standard invoices whose recognition method is not `point_in_time`: the deferred total, the amount recognised so far, the remainder, the number of pending schedules and the next schedule date, with totals; `invoiceId` limits it to one invoice. For a `percent_complete` line the deferred total is the line's base amount, for the other methods the sum of its schedules.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func recognitionSummary(request: Requests.RecognitionSummarySalesRequest, requestOptions: RequestOptions? = nil) async throws -> RecognitionSummarySalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/recognition/summary",
            body: request,
            requestOptions: requestOptions,
            responseType: RecognitionSummarySalesResponse.self
        )
    }

    /// List the refund liabilities of issued invoices (created at issue from the lines' `refundEstimatePercent` or by `sales/refund-liability/true-up`): the estimate, the part consumed by credit notes, the settlement refunds and the remaining amount (estimate less consumed), with the invoice number. Filterable by invoiceId; sortable by createdAt and updatedAt.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func refundLiabilityList(request: Requests.RefundLiabilityListSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RefundLiabilityListSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/refund-liability/list",
            body: request,
            requestOptions: requestOptions,
            responseType: RefundLiabilityListSalesResponse.self
        )
    }

    /// Re-estimate the refund liability of an issued standard invoice to `estimatedTotal` and post the difference on `date` (default today) between the refund liability account and the invoice's revenue accounts, in proportion to the lines' allocated or net amounts; creates the liability when the invoice has none. Emits `refund_liability.trued_up`. Answers 422 when the invoice is not an issued standard invoice, when the estimate is below the amount already consumed or unchanged, or when the invoice has no revenue to allocate against; 409 when the accounting period is locked.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func refundLiabilityTrueUp(request: Requests.RefundLiabilityTrueUpSalesRequest, requestOptions: RequestOptions? = nil) async throws -> RefundLiabilityTrueUpSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/refund-liability/true-up",
            body: request,
            requestOptions: requestOptions,
            responseType: RefundLiabilityTrueUpSalesResponse.self
        )
    }

    /// List the money received on sale documents between `from` and `to` (inclusive), oldest first: bank payments matched to the document, card settlements of a payment provider and cash receipt orders. A reversed bank match is a row with a negative amount on the date it was reversed. Refunds paid on credit notes, credit notes, advances applied to a final invoice and balances carried over by a migration are not money received and are left out. `amount` is in the document currency; `method` is `card` for a settlement or a payment into a Stripe bank account, `cash` for a cash order and `bank_transfer` otherwise.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func paymentsList(request: Requests.PaymentsListSalesRequest, requestOptions: RequestOptions? = nil) async throws -> PaymentsListSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/payments/list",
            body: request,
            requestOptions: requestOptions,
            responseType: PaymentsListSalesResponse.self
        )
    }

    /// Export one calendar month for the accountant as a single file: every invoice and credit note issued in the month (number, dates, client, currency, net, VAT, total and the amount paid so far) and every payment received in the month as listed by `sales/payments/list`. `format` is `csv` (comma separated, UTF-8, one section per table) or `pdf`. `format` `nordlet` instead returns a JSON package that `migration/books/validate` and `migration/books/import` accept: every posted journal transaction dated in the month with its debit and credit lines, the accounts those lines use (with their parent accounts) and the partners of those transactions; its cutoverDate is the day after the month ends. The file comes back base64-encoded in `data`.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func exportsMonth(request: Requests.ExportsMonthSalesRequest, requestOptions: RequestOptions? = nil) async throws -> ExportsMonthSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/exports/month",
            body: request,
            requestOptions: requestOptions,
            responseType: ExportsMonthSalesResponse.self
        )
    }

    /// Return whether the company's Stripe account is connected for card payments and whether Stripe lets it take charges yet. While the account is connected but cannot take charges, Stripe is asked again on each call. When `chargesEnabled` is true, payment links of issued invoices open a Stripe Checkout page on that account.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesCardPaymentsGet(request: Requests.InvoicesCardPaymentsGetSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesCardPaymentsGetSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/card-payments/get",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesCardPaymentsGetSalesResponse.self
        )
    }

    /// Start or continue connecting the company's own Stripe account for card payments: creates the Stripe account on first use and returns the Stripe-hosted onboarding `url`. Stripe sends the user back to `returnUrl` when onboarding ends and to `refreshUrl` when the link has expired. Answers 503 when Stripe is not configured.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesCardPaymentsConnect(request: Requests.InvoicesCardPaymentsConnectSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesCardPaymentsConnectSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/card-payments/connect",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesCardPaymentsConnectSalesResponse.self
        )
    }

    /// Disconnect the company's Stripe account: payment links fall back to the payment link template. The Stripe account itself is left as it is.
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func invoicesCardPaymentsDisconnect(request: Requests.InvoicesCardPaymentsDisconnectSalesRequest, requestOptions: RequestOptions? = nil) async throws -> InvoicesCardPaymentsDisconnectSalesResponse {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/sales/invoices/card-payments/disconnect",
            body: request,
            requestOptions: requestOptions,
            responseType: InvoicesCardPaymentsDisconnectSalesResponse.self
        )
    }
}