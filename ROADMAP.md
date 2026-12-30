# Plan repozytorium z shaderami HLSL

Numery to stałe identyfikatory, a nie kolejność pracy. O kolejności decydują etapy.

Zasada: efekt jest gotowy dopiero wtedy, gdy ma shader, materiał, scenę demo, GIF i krótki opis. Lepiej mieć 6 skończonych niż 23 zaczęte.

## 1. Rzeczy potrzebne

### Narzędzia

- [ ] Unity 6.7 LTS z URP
- [ ] Git i konto GitHub
- [ ] Rider, Visual Studio lub VS Code z obsługą HLSL
- [ ] Unity Recorder (Package Manager), do nagrywania
- [ ] FFmpeg, do zamiany MP4 na GIF
- [ ] RenderDoc, do podglądu klatki (od etapu 3)

### Projekt Unity

- [ ] Pusty projekt URP, trzymany poza repo
- [ ] Repo sklonowane do folderu `Packages/` tego projektu
- [ ] Linear color space, HDR włączone, Depth Texture i Opaque Texture włączone w URP Asset
- [ ] Volume z Bloom i tonemappingiem

### Wspólna scena demo (robisz raz, używasz wszędzie)

- [ ] Neutralne tło i podłoga
- [ ] Jedno światło kierunkowe i Reflection Probe
- [ ] Zestaw modeli: kula, sześcian, torus, jeden bardziej złożony model
- [ ] Gęsta płaszczyzna (ok. 100 x 100 wierzchołków) do fal
- [ ] Stała kamera i skrypt obracający obiekt
- [ ] Skrypt animujący parametr materiału w pętli

### Zasoby

- [ ] Szum bezszwowy (value/Perlin i Voronoi)
- [ ] Tekstury i normal mapy na licencji CC0
- [ ] Rampa kolorów do toon
- [ ] Lista źródeł i licencji. Płatnych assetów z Asset Store nie wolno wrzucać do publicznego repo

### Repo

- [ ] `README.md` z galerią
- [ ] `LICENSE` (np. MIT dla kodu)
- [ ] `package.json`, żeby dało się zainstalować repo jako paczkę
- [ ] Pliki `.meta` obok każdego zasobu. Bez nich materiały gubią shadery

## 2. Struktura folderów

```text
repo/
├── README.md
├── ROADMAP.md
├── LICENSE
├── package.json
├── Runtime/
│   ├── Common/                 Noise.hlsl, SDF.hlsl
│   ├── Effects/
│   │   ├── 01_Dissolve/        .shader, .mat, .cs, README.md
│   │   └── 02_Hologram/
│   └── Demo/                   wspólne modele, tekstury i skrypty
├── Samples~/                   sceny demo do zaimportowania
└── Media~/                     GIF-y, Unity ich nie importuje
```

## 3. Lista shaderów

Pierwsza publikacja: efekty 01, 02, 03, 05, 07 i 08.

### Etap 1: powierzchnia

- [ ] **01 Dissolve**
  - Uczy: szum, `clip`, maska krawędzi, przebieg cienia
  - Potrzebne: szum, kolor HDR, Bloom
  - Gotowe, gdy: cień rozpada się razem z obiektem
  - GIF: obiekt znika i wraca
- [ ] **02 Hologram**
  - Uczy: Fresnel, przezroczystość, paski z `frac`, czas
  - Potrzebne: normalna i kierunek do kamery, blending
  - Gotowe, gdy: nie widać przez niego własnego wnętrza
  - GIF: obrót modelu z migotaniem
- [ ] **03 Toon**
  - Uczy: N·L, progi lub rampa, rim light, odbieranie cieni
  - Potrzebne: rampa, główne światło URP
  - Gotowe, gdy: przejścia są ostre, ale bez ząbków (`fwidth`)
  - GIF: światło krąży wokół modelu
- [ ] **04 Śnieg i triplanar**
  - Uczy: normalna w world space, projekcja bez UV, mieszanie materiałów
  - Potrzebne: dwa zestawy tekstur, szum
  - Gotowe, gdy: śnieg zostaje na górze po obróceniu skały
  - GIF: suwak ilości śniegu i obrót skały

### Etap 2: wierzchołki

- [ ] **05 Trawa na wietrze**
  - Uczy: przesunięcie w world space, maska wysokości, dane z C#
  - Potrzebne: siatka źdźbła lub kępki, pozycja gracza
  - Gotowe, gdy: korzeń stoi, cień się rusza, trawa ugina się przy graczu
  - GIF: kula przejeżdża przez trawę
- [ ] **06 Fale z normalnymi**
  - Uczy: fale Gerstnera, liczenie normalnych, granice obiektu
  - Potrzebne: gęsta płaszczyzna, Reflection Probe
  - Gotowe, gdy: światło zgadza się z kształtem fali
  - GIF: porównanie bez nowych normalnych i z nimi

### Etap 3: głębia i kolor sceny

- [ ] **07 Gorące powietrze**
  - Uczy: kopia koloru sceny, przesuwanie UV ekranu
  - Potrzebne: Opaque Texture, szum, prostokąt nad źródłem ciepła
  - Gotowe, gdy: falowanie zanika ku górze i nie ma krawędzi prostokąta
  - GIF: tło z wyraźnym wzorem faluje nad ogniskiem
- [ ] **08 Kopuła energetyczna**
  - Uczy: różnica głębi, łączenie Fresnela, zniekształcenia, dissolve i trafień
  - Potrzebne: Depth Texture, Opaque Texture, punkty i czasy trafień z C#
  - Gotowe, gdy: świeci na styku z ziemią, a fala wychodzi z miejsca trafienia
  - GIF: trafienie, fala, rozpad
- [ ] **09 Stylizowana woda**
  - Uczy: pochłanianie, piana, refrakcja, odbicie
  - Potrzebne: obie tekstury sceny, szum, brzeg i kamienie
  - Gotowe, gdy: kamień przed wodą nie rozmazuje się w refrakcji
  - GIF: brzeg z ruchomą pianą
- [ ] **19 Rzeka z flow mapą**
  - Uczy: ruch dwufazowy, kierunek nurtu, piana za przeszkodami, mokry brzeg
  - Potrzebne: efekt 09, flow mapa (malowana lub z krzywej), kamienie, Reflection Probe
  - Gotowe, gdy: nurt zwalnia przy brzegu, opływa kamienie i nie widać resetu tekstury
  - Mokry brzeg: ciemniejszy kolor i mniejsza szorstkość w pasie nad wodą
  - GIF: porównanie zwykłego przewijania i flow mapy
- [ ] **10 Magiczna lupa**
  - Uczy: stencil i kolejność rysowania
  - Potrzebne: dwa shadery (szkło i ukryte obiekty)
  - Gotowe, gdy: ukryte symbole widać tylko przez szkło
  - GIF: lupa przesuwa się po ścianie

### Etap 4: pełny ekran

- [ ] **11 Obrys sceny**
  - Uczy: wykrywanie krawędzi z głębi i normalnych
  - Potrzebne: Full Screen Pass Renderer Feature, Depth Normals
  - Gotowe, gdy: widać też krawędzie wewnątrz sześcianu
  - GIF: włączanie efektu w scenie
- [ ] **12 Pixel art**
  - Uczy: pikselizacja, paleta, dithering
  - Potrzebne: Full Screen Pass Renderer Feature, tekstura palety
  - Gotowe, gdy: rozmiar piksela i paletę zmienia się w materiale
  - GIF: płynna zmiana rozmiaru piksela
- [ ] **13 Skan otoczenia**
  - Uczy: odtwarzanie pozycji świata z głębi
  - Potrzebne: Depth Texture, punkt i czas startu z C#
  - Gotowe, gdy: fala jest kulą w świecie, a nie kołem na ekranie
  - GIF: skan przechodzi przez scenę

- [ ] **21 Ambient occlusion**
  - Uczy: próbkowanie półkuli, odtwarzanie pozycji z głębi, rozmycie z zachowaniem krawędzi
  - Potrzebne: głębia i normalne, własny przebieg w Render Graph
  - Kolejność: najpierw SSAO, potem GTAO
  - Gotowe, gdy: przyciemnia tylko światło otoczenia i nie robi obwódek wokół obiektów
  - Punkt odniesienia: SSAO wbudowane w URP
  - GIF: bez AO, z AO, sama maska
- [ ] **22 Odbicia SSR**
  - Uczy: marsz promienia po buforze głębi, zapasowe źródło odbicia, zanikanie przy krawędzi ekranu
  - Potrzebne: głębia, normalne, kolor sceny, Reflection Probe
  - Gotowe, gdy: przy braku trafienia płynnie przechodzi w sondę
  - Użycie: rzeka 19 i mokra podłoga
  - GIF: sama sonda i SSR z sondą, z pokazanym miejscem, w którym SSR zawodzi

### Etap 5: stan i compute

- [ ] **14 Skażenie terenu**
  - Uczy: compute, zapis do tekstury, mapowanie świata na UV
  - Potrzebne: RenderTexture z zapisem losowym, skrypt C#, teren
  - Gotowe, gdy: skażenie zostaje i da się je oczyścić
  - GIF: malowanie i czyszczenie
- [ ] **15 Rój cząstek**
  - Uczy: bufory, Dispatch, rysowanie pośrednie
  - Potrzebne: GraphicsBuffer, compute, shader czytający bufor
  - Gotowe, gdy: działa bez odczytu danych do C#; zapisz liczbę cząstek i czas klatki
  - GIF: rój podąża za celem
- [ ] **16 Trawa na GPU**
  - Uczy: odrzucanie niewidocznych, stan każdego źdźbła
  - Potrzebne: efekt 05, bufory, compute, rysowanie pośrednie
  - Gotowe, gdy: ugięte źdźbła powoli wstają
  - GIF: ścieżka wydeptana w dużym polu

### Etap 6: projekty końcowe

- [ ] **17 Oko w niebie**
  - Uczy: skybox, SDF, sterowanie całym światem
  - Potrzebne: raycast, globalne wartości, mgła, Volume
  - Gotowe, gdy: oko śledzi gracza i płynnie traci zainteresowanie
  - GIF: wykrycie i przemiana świata
- [ ] **20 Nalewanie do kubka**
  - Uczy: łączenie kilku tanich trików w jeden przekonujący efekt
  - Potrzebne: siatka strugi wzdłuż paraboli, poziom cieczy z C#, fale na tafli, cząstki rozprysku, dźwięk
  - Składniki: zwężająca się struga, tafla z opóźnionym przechyłem, kręgi i pęcherzyki, Fresnel z odbiciem
  - Gotowe, gdy: poziom rośnie dopiero po dotarciu strugi, a ostatni fragment spada po odstawieniu dzbanka
  - Zacznij od herbaty, potem zrób przezroczystą wodę
  - GIF: całe nalewanie w pętli
- [ ] **18 Odbicia na promieniach**
  - Uczy: ray query w compute, hybryda z rasteryzacją
  - Potrzebne: karta z ray tracingiem, DirectX 12, struktura przyspieszająca, odszumianie
  - Zastosowanie: tam, gdzie SSR z efektu 22 nie trafia, np. spód mostu nad rzeką
  - Gotowe, gdy: jest porównanie sondy, SSR i promieni oraz pomiar czasu
  - GIF: przełączanie między metodami
- [ ] **23 Mały path tracer**
  - Uczy: losowe ścieżki, próbkowanie światła, uśrednianie klatek
  - Potrzebne: compute, ray query lub proste kształty liczone wzorem, tekstura akumulacji
  - Rola: obraz wzorcowy do oceny 18, 21 i 22, a nie efekt do gry
  - Gotowe, gdy: obraz się oczyszcza, gdy kamera stoi, a ruch zeruje akumulację
  - GIF: od 1 próbki do czystego obrazu

## 4. Praca nad jednym efektem

- [ ] Zapisz, co efekt czyta: własną powierzchnię, głębię, kolor sceny, C# czy stan
- [ ] Zbuduj najprostszą wersję i dodawaj po jednym składniku
- [ ] Sprawdź cień, głębię i działanie SRP Batchera
- [ ] Nagraj 3-6 sekund, najlepiej w pętli
- [ ] Zapisz GIF w `Media~/`
- [ ] Wypełnij opis według `EFFECT_TEMPLATE.md`
- [ ] Dodaj miniaturę do galerii w `README.md`
- [ ] Podaj źródła, z których korzystałeś
