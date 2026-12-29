# Paraméterek exportálása – Parameter Export

A ProTrail segítségével a Creo alkatrész- és összeállításmodelljeinek paraméterei kötegelten exportálhatók. A natív paraméterriportok többek között a paraméter nevét, típusát, értékét és hozzáférési tulajdonságait tartalmazhatják.

## CLI parancs

```cmd
ProTrail.exe -v creo4 -models -workdir -parexp
```

A parancs a munkakönyvtárban található modellek paramétereinek exportálását végzi.

**Kapcsolók**

| Kapcsoló | Leírás |
| --- | --- |
| `-v creo4` | A Creo 4-hez tartozó trail-parancsváltozatot választja. |
| `-models` | Alkatrészek (`.prt`) és összeállítások (`.asm`) kiválasztása. |
| `-workdir` | A fájlok megnyitása a munkakönyvtárból. Nem kimenetkönyvtár-kapcsoló. |
| `-parexp` | A Creo paraméterinformációinak exportálása. |
| `-prt` / `-parts` | Csak alkatrészek kiválasztása. |
| `-asm` / `-assemblies` | Csak összeállítások kiválasztása. |
| `-o <fájlnév>` | A megadott objektum megnyitása a helyi fájlverziók keresése nélkül. |

**Példák**

1. Minden alkatrész és összeállítás a munkakönyvtárban:

   ```cmd
   ProTrail.exe -v creo4 -models -workdir -parexp
   ```

2. Csak a `plate` szöveget tartalmazó alkatrésznevek (helyettesítő karakterekkel):

   ```cmd
   ProTrail.exe -v creo4 -prt -workdir -parexp *plate*
   ```

3. Egy konkrét alkatrész adott könyvtárból:

   ```cmd
   cd /d "C:\CAD\Project" && ProTrail.exe -v creo4 -workdir -parexp -o crank.prt.1
   ```

## Batch fájl

`BatchParameterExport.bat`

```bat
@echo off
setlocal

set "CreoCmd=C:\Program Files\PTC\Creo 7.0.0.0\Parametric\bin\parametric.bat"

"%ProTrailDirectory%\ProTrail.exe" -cmd "%CreoCmd%" -v creo4 -models -workdir -parexp

pause
```

A BAT-fájl a munkakönyvtár modelljeinek paramétereit exportálja.

**Letöltés:** [BatchParameterExport.bat](BatchParameterExport.bat)

## Mapkey

```text
mapkey bpe @MAPKEY_NAMEBatch Parameter Export by ProTrail;\
mapkey(continued) @MAPKEY_LABELBatchParameterExport;\
mapkey(continued) @SYSTEMcall "\%ProTrailDirectory\%\\BatchParameterExport.bat";
```

A `bpe` mapkey a `BatchParameterExport.bat` fájlt indítja el.

**Letöltés:** [BatchParameterExport.pro](BatchParameterExport.pro)

## Eredmény

A Creo 7 és ProTrail 7.63 környezetben az export során például a `crank_par.txt` és a `param_table.csv` fájl jött létre.

A CSV natív oszlopai:

```csv
Name,Type,Value,Designate,Access,Source,Description,Restricted,Unit Quantity,Unit
```

**Megjegyzés:** a vizsgált Creo-verzió minden modellhez `param_table.csv` néven készítette a CSV-fájlt. Több modell közös könyvtárban történő exportálásakor ezért névütközés vagy felülírás fordulhat elő. Ha minden modell saját CSV-fájljára szükség van, az exportokat egyenként kell futtatni, és az eredményfájlokat a következő export előtt meg kell őrizni. A példa nem nevez át és nem egyesít fájlokat.

A natív TXT- és CSV-export Creo 7 és ProTrail 7.63 környezetben, a `creo4` trail-változattal, egyenként feldolgozott alkatrészeken igazolt. A fenti önálló BAT-, mapkey- és többmodelles példák futtatása még nincs igazolva.

**Hivatkozások:** [ProTrail Help](https://creosite.com/index.php/protrail-help/) · [PTC Community – Mapkey OS Script](https://community.ptc.com/system-administration-175/mapkey-writing-editing-tips-55204/index2.html)
