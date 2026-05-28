
The scope of the PoC SSO is to identify a lean, robust solution, keeping an eye on the best financial outcome. It might be that internal development is cheaper than using a third party provider.

**Activities:**
1. develop an internal PoC
2. use a third party provider
3. report the findings, outline pros and cons, and your opinion overall


**Third party providers:**
There are many, most of which come with Laravel plugins. They also offer a wide spectrum of products, sso, workforce identify, customer identity etc. We're interested only in SSO.
Examples: okta, pingidentity, onelogin, etc

The wide offer of products, and the not always transparent pricing (often you have to contact sales), makes it difficult to understand if the product satisfies our needs.

Take Okta as example:
- they go from 2$ per user per month (which is a lot), imagine: 2500 users = 60k
- they also offer free plans https://www.okta.com/pricing/#customer-identity-pricing 

We can be totally sure third party providers like Okta are valid and robust, we just need to be sure the free plans is right for us. On this matter maybe Leandra or Anna could contact them to ensure the pricing model


**Internal solution**
Basically we need to ensure users log once and stay logged across all ASA platforms. The login could happen on a subdomain, such as login.swissarbitration.org and could be implemented in multiple ways:
- we could migrate a DB to a new app SSO and use that as a central API to log in users (returning tokens) 
- we could also use the cookie sharing across domains / subdomains to keep users logged in

