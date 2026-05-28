
gift card

  You need to migrate:
  - 3 API methods (GetBalance, Authorize, Refund)
  - 3 business logic methods (ValidateCard, ProcessPayment, RefundPayment)
  - 1 error mapping method (18 response codes → 9 user messages)
  - 2 validators (card number format, CVC format)
  - 6 configuration settings
  - XML messaging infrastructure (serialization, HTTP client)
  - Supporting models (Response, FinancialConversation, ResponseCode enum)



