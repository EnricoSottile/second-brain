
- test abilita invoice on fail rau-5 (xk è gia attivo)
- ~~investiga se si può aggiungere una mail specifica quando si paga con rechnung~~
- ~~poi test per questione amazon~~
	- poi setup locale di coldfusion e fai vari test li




- ~~roba amzon~~
- ~~email template~~
- ~~poi subito roba giftcard~~
- setup rausch DB locally



chiama https://apps.ecommercify.ch/apps/rausch/functions/orders.cfm?orderID=11820366365046&reinit=true

oppure con fake=1 invece di orderID

// functions/orders.cfm

line: 117 add

<!--- Safely try to fetch metafields and extract custom_delivery_date --->  
<cftry>  
    <cfoutput>🔍 Fetching metafields...<br></cfoutput>  
  
    <cfhttp url="https://#APPLICATION.shopify.developerShop#/admin/orders/#stOrder.id#/metafields.json" method="GET" timeout="10">       <cfhttpparam name="Content-Type" value="application/json" type="header">       <cfhttpparam name="X-Shopify-Access-Token" value="#APPLICATION.shopify.XSHOPIFYACCESSTOKEN#" type="header">    </cfhttp>  
    <cfoutput>📥 Got response, checking fileContent...<br></cfoutput>  
  
    <cfif StructKeyExists(cfhttp, "fileContent") AND isJSON(cfhttp.fileContent)>       <cfset stMetafields = DeserializeJSON(cfhttp.filecontent)>       <cfoutput>🧠 Parsed JSON, looking for custom_delivery_date...<br></cfoutput>  
  
       <cfif StructKeyExists(stMetafields, "metafields") AND isArray(stMetafields.metafields)>          <cfloop array="#stMetafields.metafields#" index="mf">             <cfif mf.namespace EQ "checkoutblocks" AND mf.key EQ "custom_delivery_date" AND len(trim(mf.value))>                <cfset stOrder["custom_delivery_date"] = mf.value>  
                <cfoutput>✅ Set custom_delivery_date: #mf.value#<br></cfoutput>  
  
                <cfoutput>Custom delivery date before serialization: #stOrder.custom_delivery_date#</cfoutput>             </cfif>          </cfloop>       <cfelse>          <cfoutput>⚠️ metafields key missing or not array.<br></cfoutput>  
       </cfif>    <cfelse>       <cfoutput>❌ fileContent missing or not valid JSON.<br></cfoutput>  
    </cfif>  
<cfcatch>  
    <cfoutput>🔥 Error: #cfcatch.message#<br></cfoutput>  
</cfcatch>  
</cftry>





--- per env staging ho fatto solo config base + blocco "orders"
--- tutto il resto da fare



