# Marine Weather API - PHP Package

Marine Weather fetches offshore weather conditions for any marine coordinates by latitude and longitude. Each response details significant wave height, swell, water temperature and gusts alongside high and low temperatures, maximum wind speeds, precipitation totals, humidity, UV index, and sunrise and sunset times.

## Installation

Install via Composer:

```bash
composer require apiverve/marineweather
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Marineweather\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'lat' => 29.48003,
    'lon' => -37.62424
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Marineweather\Client;
use APIVerve\Marineweather\Exceptions\APIException;
use APIVerve\Marineweather\Exceptions\ValidationException;

try {
    $response = $client->execute(['lat' => 29.48003, 'lon' => -37.62424]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "location": {
      "lat": 29.48003,
      "lon": -37.62424,
      "timezone": "Etc/GMT+2"
    },
    "weather": {
      "date": "2026-12-09",
      "avghumidity": 77,
      "condition": "Light drizzle",
      "uv": 5,
      "sunrise": "07:13 AM",
      "sunset": "05:31 PM",
      "moonrise": "08:00 AM",
      "moonset": "06:04 PM",
      "maxtempc": 21.8,
      "maxtempf": 71.2,
      "mintempc": 20.4,
      "mintempf": 68.7,
      "avgtempc": 21.2,
      "avgtempf": 70.2,
      "maxwindmph": 9.8,
      "maxwindkph": 15.8,
      "totalprecipmm": 1.16,
      "totalprecipin": 0.05,
      "totalsnowcm": 0,
      "avgviskm": 9.7,
      "avgvismiles": 6,
      "moonphase": "New Moon",
      "moonillumination": 1,
      "marine": null,
      "tides": null
    },
    "hourly": [],
    "days": [
      {
        "date": "2026-12-09",
        "maxtempc": 21.8,
        "mintempc": 20.4,
        "maxtempf": 71.2,
        "mintempf": 68.7,
        "maxwindkph": 15.8,
        "maxwindmph": 9.8,
        "totalprecipmm": 1.16,
        "totalprecipin": 0.05,
        "condition": "Light drizzle",
        "marine": null,
        "tides": null
      }
    ]
  }
}
```

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/marineweather?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/marineweather?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/marineweather?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
