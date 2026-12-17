# ProTrails

PowerShell-alapú kötegelt CAD-automatizálás és mérnöki ellenőrzés PTC Creo Parametric környezetben.

**Állapot: kutatás és fejlesztés – még nincs nyilvános programkiadás.**  
Jelenlegi tesztkörnyezet: Creo Parametric 7.0.0.0, ProTrail 7.63 és Windows PowerShell 5.1.

## A projekt célja

A projekt azt vizsgálja, hogyan kombinálható a meglévő ProTrail segédprogram a PowerShell-lel és a Creo-specifikus trail műveletekkel az ismétlődő CAD-feladatok automatizálása, a gyártási dokumentáció előállítása és a mérnöki jóváhagyást megelőző ellenőrzések támogatása érdekében.

A cél olyan újrafelhasználható munkafolyamatok kialakítása, amelyek helyi CAD-fájlokon végezhetők el anélkül, hogy minden egyes modellt vagy rajzot külön, kézzel kellene feldolgozni.

## Igazolt teszteredmények

Az alábbi eredmények a Creo 7 környezetben végzett gyakorlati teszteken alapulnak, beleértve a felhasználói beavatkozás nélküli trail-végrehajtást is.

| Művelet | Objektumtípus | Eredmény |
| --- | --- | --- |
| Objektumok kiválasztása és szűrése | Alkatrészek, összeállítások, rajzok | Tesztelve |
| Modellinformációk lekérdezése és regenerálás | Alkatrészek | Tesztelve |
| Tömegtulajdonságok lekérdezése | Alkatrészek | Tesztelve |
| Paraméterexport | Alkatrészek | TXT- és CSV-fájl előállítása |
| Normál modellmentés (Save) | Alkatrészek | Egyedi trail művelettel tesztelve |
| Mértékegységrendszer módosítása | Alkatrészek | Egyedi trail művelettel tesztelve; a regenerálás eredményét ellenőrizni kell |
| STEP, IGES, STL, DXF export | Alkatrészek | Export tesztelve |
| PDF, DXF, DWG export | Rajzok | Export tesztelve; a kimenet konfigurációfüggő |
| ProductView (PVZ) export | Rajzok | Tesztelve |
| HP-GL/2 plotadatok kinyerése | Rajzok | A PVZ tartalmának kinyerésével és kitömörítésével tesztelve |
| STEP export | Összeállítások | Inventorba visszaolvasható, a komponensstruktúra megmarad |
| IGES export | Összeállítások | Megfelelő importbeállításokkal többtestű alkatrészként olvasható be az Inventorba |
| STL export | Összeállítások | A háromszöghálós modell visszaolvasása Creo és Inventor környezetben tesztelve |
| ProductView (PVZ) export | Összeállítások | A modellfa és a komponensnevek megmaradnak a Creo View Expressben |
| Globális ütközésvizsgálat (Global Interference) | Összeállítások | A számítás tesztelve; az eredmény automatikus kinyerése még hátravan |

A tesztek a műszaki megvalósíthatóságot igazolják, nem jelentenek teljes körű üzemi validálást. Az exportprofilok, rajzformátumok és rajzkeretek, tolltáblázatok (pen table), verziókompatibilitás és többlapos rajzok kezelése további vizsgálatot igényel. A kinyert HP-GL/2 adatok fizikai plotterekkel való kompatibilitása még nincs igazolva.

## Az automatizálás felépítése

- **PowerShell:** bemeneti fájlok kiválasztása, kötegelt műveletek vezérlése, konfigurációkezelés és eredményellenőrzés.
- **ProTrail:** modellek betöltésének előkészítése, trail-fájlok generálása és a Creo futtatása.
- **Egyedi trail műveletek:** az elavult parancsok kiváltása, ahol azt a jelenlegi Creo kezelőfelülete szükségessé teszi.
- **J-Link:** lehetséges továbbfejlesztési irány a modelladatokhoz megbízhatóbb hozzáférést igénylő műveleteknél.

A tervezett mérnöki jóváhagyási ellenőrzés riportot készít az egymással átfedésben lévő alkatrészpárokról, és megakadályozza az automatikus jóváhagyást vagy exportálást, ha átfedést talál, illetve ha az ellenőrzés eredménye nem igazolható.

## Hátralévő feladatok

- A paraméterek létrehozásának és módosításának adaptálása a jelenlegi Creo paraméterkezelő felülethez.
- Az ütközésvizsgálati riport automatikus kinyerése és a PASS/FAIL eredmények kezelése.
- Az összeállítások tömegtulajdonságainak, az anyagkezelésnek, a Family Table funkcióknak és a további import- és exportműveleteknek a tesztelése.
- Az exportprofilok, plotter-konfigurációs fájlok (PCF), tolltáblázatok (PNT) és rajzformátumok (FRM) feltérképezése.
- Újrafelhasználható PowerShell-szkriptek, telepítési és konfigurációs megoldások, valamint regressziós tesztek elkészítése.

## Verziókezelési stratégia

A fejlesztés jelenleg a Creo 7 platformra összpontosít. Egy későbbi, újabb Creo-verzióra történő átálláskor az aktív megvalósítás adaptálásra kerül, a korábbi platformhoz tartozó fájlok pedig archiválva lesznek.

## Elérhetőség és licencelés

Jelenleg még nincs közzétéve letölthető ProTrails programcsomag. Ez az oldal a fejlesztés előrehaladását és az igazolt teszteredményeket dokumentálja.

A ProTrail 7.63 Olaf Corten által készített, már létező külső segédprogram. A jelen projekt nem hivatalos PTC-termék, és nem terjeszti tovább a ProTrail futtatható állományát. A később közzétett szkriptek és azok licencfeltételei külön dokumentálásra kerülnek.

Az automatizált műveleteket mindig a CAD-fájlok tesztmásolatain célszerű kipróbálni, és az eredményeket az éles alkalmazás előtt ellenőrizni kell.

Fejlesztő és karbantartó: Guba Lajos.
