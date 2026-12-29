# Modellinformáció lekérése – Model Info

A ProTrail segítségével a Creo alkatrész- és összeállításmodelljeiből kötegelten kérhetők le modellinformációk. A Creo natív INF-riportjai például az anyagot, a mértékegységrendszert és a modell feature-adatait tartalmazhatják. Az információk a modell típusától és a Creo verziójától függően eltérők lehetnek.

## CLI parancs

```cmd
ProTrail.exe -v creo4 -models -workdir -minfo
```

A parancs a munkakönyvtárban található modelleket dolgozza fel.

**Kapcsolók**

| Kapcsoló | Leírás |
| --- | --- |
| `-v creo4` | A Creo 4-hez tartozó trail-parancsváltozatot választja. Ez nem a telepített Creo verzióját adja meg; a megfelelő érték a környezettől függ. |
| `-models` | Alkatrészek (`.prt`) és összeállítások (`.asm`) kiválasztása. |
| `-workdir` | A fájlok megnyitása a munkakönyvtárból. Nem kimenetkönyvtár-kapcsoló. |
| `-minfo` | A Creo Model Info műveletének végrehajtása. |
| `-prt` / `-parts` | Csak alkatrészek kiválasztása. |
| `-asm` / `-assemblies` | Csak összeállítások kiválasztása. |

**Példák**

1. Minden alkatrész és összeállítás a munkakönyvtárban:

   ```cmd
   ProTrail.exe -v creo4 -models -workdir -minfo
   ```

2. Csak a `plate` szöveget tartalmazó alkatrésznevek (helyettesítő karakterekkel):

   ```cmd
   ProTrail.exe -v creo4 -prt -workdir -minfo *plate*
   ```

3. Csak az összeállítások:

   ```cmd
   ProTrail.exe -v creo4 -asm -workdir -minfo
   ```

## Batch fájl

`BatchModelInfo.bat`

```bat
@echo off
setlocal

set "CreoCmd=C:\Program Files\PTC\Creo 7.0.0.0\Parametric\bin\parametric.bat"

"%ProTrailDirectory%\ProTrail.exe" -cmd "%CreoCmd%" -v creo4 -models -workdir -minfo

pause
```

A BAT-fájl a munkakönyvtár modelljeiről INF-riportokat készít.

**Letöltés:** [BatchModelInfo.bat](BatchModelInfo.bat)

## Mapkey

```text
mapkey bmi @MAPKEY_NAMEBatch Model Info Request by ProTRail;\
mapkey(continued) @MAPKEY_LABELBatchModelInfo;\
mapkey(continued) @SYSTEMcall "\%ProTrailDirectory\%\\BatchModelInfo.bat";
```

A `bmi` mapkey a `BatchModelInfo.bat` fájlt indítja el.

**Letöltés:** [BatchModelInfo.pro](BatchModelInfo.pro)

## Eredmény

A natív modellinformációs riportok például `crank.inf.1` vagy `spurgear.inf.1` néven jönnek létre. Szövegszerkesztővel közvetlenül megnyithatók. Nincs külön CSV-átalakítás.

A lekérdezés Creo 7 és ProTrail 7.63 környezetben a `creo4` trail-változattal alkatrészeken igazolt; a fenti önálló BAT- és mapkey-példa, valamint a további szűrési kombinációk külön futtatása még nincs igazolva.

**Hivatkozások:** [ProTrail Help](https://creosite.com/index.php/protrail-help/) · [PTC Community – Mapkey OS Script](https://community.ptc.com/system-administration-175/mapkey-writing-editing-tips-55204/index2.html)
