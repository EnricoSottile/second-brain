

- we will need to ask some questions
- deadline for presentation 12 september - to be pitched first week of october
- work on Q4, launch in Q1 2026 (beginning or end)
- b2b stores
- they have an erp
- a PIM (Akeneo)
- A document store
- a CRM
- understand the old tech and how to implement the new
- they also have a learning platform, and would like to somehow implement in Shopify?





from the doc

1.1.2

Special requirements for the future platform
DOBI's business model requires a platform that can map complex pricing, conditions, and product range logic. This includes:
• Different authorizations and pricing structures for each customer segment
• Management of exclusive brands and cabin merchandise with specific purchase restrictions
• Mapping of promotional and bonus programs
• Integration of the DOBI Academy with fully automated booking and administration processes
• Support for multiple languages ​​(German, French, Italian, optionally English).


3.1
• Shopping cart calculation: A final price calculation takes place in the shopping cart via a query in the ERP system.
-> **do we need to keep this? Shopify checkout external API (we validated it before, but only briefly)**
-> Registrations: These are transferred directly to the ERP system. A credit check is performed during the new customer registration process. **(same as above)**
- bonus program point (also a query from Shopify itself to ERP)

management of visibility depending on the stock
• Items that are always displayed in the web shop, regardless of stock.
• Items that are only displayed in the web shop when stock is available.
• Items that are never displayed in the web shop.  


payments:
- Therefore, payment data is not recorded in the webshop but on the Datatrans payment page.
- **Do we need to keep a clear separation like this?** I would go with Shopify's default

The CRM system does not currently communicate with the webshop.
**-> ok can we keep like this or not?**



3.2
The new platform will be based on a modular and fully integrated architecture. Core systems such as ERP and CRM retain control over master data, pricing logic, and customer information. The platform merely ensures the presentation and user guidance.
Examples of interfaces and data flows:
• Real-time pricing and availability from ERP
• Segment and visibility management via CRM
• Product data maintenance in PIM, visual content in DAM
• Training bookings transferred directly to CRP/ERP
• Trigger-based communication (reminders, reorders, etc.)


> the new web shop system will be connected to MS Datalake for event exchange, allowing both ERP data to be imported and data relevant to other systems to be exported

A PIM system will also be integrated as part of this relaunch project. Furthermore, a DAM will be required to manage the numerous images, graphics, and assets, especially if ShopifyPlus cannot meet DOBI's product data and asset requirements. DOBI's implementation partner will provide recommendations for both the PIM solution and the DAM, suggesting the best possible system architecture. DOBI also evaluated potential PIM solutions and identified the PIMs from akeneo and Plytix as current favorites. Note: The integration of all mentioned systems is a mandatory part of the project and must be fully considered in the quotation calculation. The specific technical design (e.g., direct API connection or middleware solution) will be defined together with DOBI during the concept phase.