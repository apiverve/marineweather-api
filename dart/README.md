# Marine Weather API - Dart/Flutter Client

Marine Weather fetches offshore weather conditions for any marine coordinates by latitude and longitude. Each response details significant wave height, swell, water temperature and gusts alongside high and low temperatures, maximum wind speeds, precipitation totals, humidity, UV index, and sunrise and sunset times.

[![pub package](https://img.shields.io/pub/v/apiverve_marineweather.svg)](https://pub.dev/packages/apiverve_marineweather)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Marine Weather API](https://apiverve.com/marketplace/marineweather?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_marineweather: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_marineweather/apiverve_marineweather.dart';

void main() async {
  final client = MarineweatherClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'lat': 29.48003,
      'lon': -37.62424
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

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

## API Reference

- **API Home:** [Marine Weather API](https://apiverve.com/marketplace/marineweather?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/marineweather](https://docs.apiverve.com/ref/marineweather?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
