# <img align="center" src="https://play-lh.googleusercontent.com/lnIkFLm4EP8ryce1gQt_b_i4pvS5C9QG5Jw9T6txWnhaT8kJ8SYQePXYaHeb-YC3IA=s180-rw" data-canonical-src="https://play-lh.googleusercontent.com/lnIkFLm4EP8ryce1gQt_b_i4pvS5C9QG5Jw9T6txWnhaT8kJ8SYQePXYaHeb-YC3IA=s180-rw" height="40" /> AnimeSauce
Find anime informations from pictures, screenshot and web link.

[![GooglePlay](https://img.shields.io/endpoint?color=green&logo=google-play&logoColor=green&url=https%3A%2F%2Fplayshields.herokuapp.com%2Fplay%3Fi%3Dcom.manjaro.anime_sauce%26l%3DAnimeSauce%26m%3D%24installs)](https://play.google.com/store/apps/details?id=com.manjaro.anime_sauce)  [![Rating](https://img.shields.io/endpoint?color=green&logo=google-play&logoColor=green&url=https%3A%2F%2Fplayshields.herokuapp.com%2Fplay%3Fi%3Dcom.manjaro.anime_sauce%26l%3DAnimeSauce%26m%3D%24rating/5)](https://play.google.com/store/apps/details?id=com.manjaro.anime_sauce) [![CI](https://github.com/KikiManjaro/AnimeSauce/actions/workflows/ci.yml/badge.svg)](https://github.com/KikiManjaro/AnimeSauce/actions/workflows/ci.yml)

<p align='center'>
<img src="https://play-lh.googleusercontent.com/kOtxgVHsl-3edGXS9QnVZrlaRoQ8ha6WVwn4f-D_zCNwA-4GqxXYLR8xpQ62LxAXF-HM=w1004-h998-rw" data-canonical-src="https://play-lh.googleusercontent.com/kOtxgVHsl-3edGXS9QnVZrlaRoQ8ha6WVwn4f-D_zCNwA-4GqxXYLR8xpQ62LxAXF-HM=w1004-h998-rw" height="400" /> <img src="https://play-lh.googleusercontent.com/AssLZiLskWC_nEd6cvSPoMNOLDAUzzKiSOqW8KNLum4VY_U_4BG3XeVAddquQRfz2g=w1004-h998-rw" data-canonical-src="https://play-lh.googleusercontent.com/AssLZiLskWC_nEd6cvSPoMNOLDAUzzKiSOqW8KNLum4VY_U_4BG3XeVAddquQRfz2g=w1004-h998-rw" height="400" /> <img src="https://play-lh.googleusercontent.com/wmnYRmMyhIJY0X7Ea0CIcmh74UDuwSzY9dA0pOaXo92SPO9fUHLoBuuHyvVq3ElXAa8q=w1004-h998-rw" data-canonical-src="https://play-lh.googleusercontent.com/wmnYRmMyhIJY0X7Ea0CIcmh74UDuwSzY9dA0pOaXo92SPO9fUHLoBuuHyvVq3ElXAa8q=w1004-h998-rw" height="400" />
</p>

## Informations

Anime Sauce is an application to help you finding anime informations from screenshot and web link :
- Anime name
- Episode the picture is from
- Timecode from episode
- AniLink page

## Tech Stack

- **Flutter** (Dart) - cross-platform mobile (last compatible stable line: Flutter 2.2.3 / Dart 2.13)
- **trace.moe** API - anime scene search
- **saucenao.com** API - fallback image search
- **sqflite** - local history

## Development

The dependency set targets the pre-null-safety Dart 2.7 language version, so CI pins Flutter 2.2.3.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```

See [CHANGELOG.md](CHANGELOG.md) for recent changes.

### Project Structure

```
lib/
  main.dart            # routes
  searchpage.dart      # image/URL input + trace.moe query
  resultpage.dart      # trace.moe result + video preview
  saucenaoresultpage.dart / saucenao.dart  # fallback search
  history.dart         # sqflite-backed history
  database.dart        # DBProvider
  anime.dart           # model
```

## Contributing

Contributions are very welcome on this project! Please see our [contributing guidelines](CONTRIBUTING.md) and [code of conduct](CODE_OF_CONDUCT.md) to get started.

## Acknowledgements

This application is made using [trace.moe](https://www.trace.moe/) and [saucenao.moe](https://www.saucenao.moe/)

[![Buy Me a Coffee](https://img.buymeacoffee.com/api/?url=aHR0cHM6Ly9pbWcuYnV5bWVhY29mZmVlLmNvbS9hcGkvP3VybD1hSFIwY0hNNkx5OWpaRzR1WW5WNWJXVmhZMjltWm1WbExtTnZiUzkxY0d4dllXUnpMM0J5YjJacGJHVmZjR2xqZEhWeVpYTXZNakF5TVM4d015ODBZekkwT0RnNE1XWmxOVE5pWmprM1lUa3pOV1EyTWk1d2JtYz0mc2l6ZT0zMDAmbmFtZT1raWtpbWFuamFybw==&creator=kikimanjaro&is_creating=creating%20mobile%20apps%20and%20plugins&design_code=1&design_color=%23ff813f&slug=kikimanjaro)](https://www.buymeacoffee.com/kikimanjaro)
