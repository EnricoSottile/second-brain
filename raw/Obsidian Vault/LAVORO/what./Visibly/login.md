
GET /?embedded=1&hmac=2360ac6124f47c3c35d6952ae07a97c4a7d032795ce93c247dd2eb38ccac8874&host=YWRtaW4uc2hvcGlmeS5jb20vc3RvcmUvZWNvbS1jaGVja291dC1kZXY&id_token=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczpcL1wvZWNvbS1jaGVja291dC1kZXYubXlzaG9waWZ5LmNvbVwvYWRtaW4iLCJkZXN0IjoiaHR0cHM6XC9cL2Vjb20tY2hlY2tvdXQtZGV2Lm15c2hvcGlmeS5jb20iLCJhdWQiOiIyN2Q2YjFhMjYzMzZhYThiMTgyZDdhNzcwYzE4NWY3ZiIsInN1YiI6IjExOTA1ODIwMjkwMCIsImV4cCI6MTc2MzIyMzc0MywibmJmIjoxNzYzMjIzNjgzLCJpYXQiOjE3NjMyMjM2ODMsImp0aSI6ImQyOGFhZTZjLWUyOGEtNGEzNS1iNjU3LTMyNzU3NGFlMzgxOSIsInNpZCI6IjNkNDg2MWIyLWRlOGMtNDExMy05OGNmLWFhMjY4NGRlYjljZSIsInNpZyI6IjE5YzJkMDdkNjJmZWJmMTdhODUxMGNlYWM4YjQ3ZDdhMmQ4OTA4YTRiZThlNzNmMThhZmUzODc1NjAxZjQyZWIifQ.4l7_VX8ErGdAFq6Z-tzjdOWNDmuNmhbKM3Ucfna6lbI&locale=en&session=62d07faa499723bfcd088b59940daa377f085bfb02e020cf43c61d1c809c3ebe&shop=ecom-checkout-dev.myshopify.com&timestamp=1763223683 HTTP/1.1
Host: test1234.requestcatcher.com
Accept: text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8
Accept-Encoding: gzip, deflate, br
Accept-Language: it-IT,it;q=0.9
Connection: keep-alive
Priority: u=0, i
Referer: https://admin.shopify.com/
Sec-Fetch-Dest: iframe
Sec-Fetch-Mode: navigate
Sec-Fetch-Site: cross-site
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.6 Safari/605.1.15


```php
// app/Http/Middleware/VerifyShopifySessionToken.php
namespace App\Http\Middleware;

use Closure;
use Firebase\JWT\JWT;
use Firebase\JWT\Key;

class VerifyShopifySessionToken
{
    public function handle($request, Closure $next)
    {
        // App Bridge sends token in Authorization header
        $authHeader = $request->header('Authorization');
        
        if (!$authHeader || !str_starts_with($authHeader, 'Bearer ')) {
            return response()->json(['error' => 'No token provided'], 401);
        }
        
        $token = substr($authHeader, 7); // Remove "Bearer "

        try {
            $decoded = JWT::decode(
                $token,
                new Key(config('shopify.api_secret'), 'HS256')
            );
            
            // Verify timing
            $now = time();
            if ($decoded->nbf > $now || $decoded->exp < $now) {
                return response()->json(['error' => 'Token expired'], 401);
            }
            
            // Extract shop info
            $shop = str_replace('https://', '', $decoded->dest);
            
            // Attach to request
            $request->merge([
                'shop' => $shop,
                'shopify_user_id' => $decoded->sub ?? null,
            ]);
            
            return $next($request);
            
        } catch (\Exception $e) {
            return response()->json(['error' => 'Invalid token'], 401);
        }
    }
}
```



## 4. **Configure CORS in Laravel**

php

```php
// config/cors.php
return [
    'paths' => ['api/*'],
    
    'allowed_methods' => ['*'],
    
    'allowed_origins_patterns' => [
        '/^https:\/\/[a-zA-Z0-9\-]+\.myshopify\.com$/',
        '/^https:\/\/admin\.shopify\.com$/',
        '/^https:\/\/.*\.trycloudflare\.com$/', // For development
    ],
    
    'allowed_headers' => ['*'],
    
    'exposed_headers' => [],
    
    'max_age' => 0,
    
    'supports_credentials' => true,
];
```



## 5. **Apply Middleware**

php

```php
// routes/api.php
Route::middleware(['shopify.session'])->group(function () {
    Route::get('/user', function (Request $request) {
        return response()->json([
            'shop' => $request->shop,
            'user_id' => $request->shopify_user_id,
        ]);
    });
});
```

