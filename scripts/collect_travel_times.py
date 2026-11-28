"""Kerangka pengambilan estimasi perjalanan; pemilik: Azhar."""

import argparse


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--kb", default="data/kb-nyata.json")
    parser.parse_args()
    # TODO: verifikasi koordinat pintu masuk; kirim longitude,latitude ke OSRM.
    # TODO: simpan estimasi berarah, moda, sumber, dan tanggal pengambilan.
    # TODO: bedakan rute tidak tersedia dari informasi perjalanan belum diketahui.
    raise SystemExit("Pengambilan OSRM belum diimplementasikan; gunakan matriks simulasi untuk integrasi awal.")


if __name__ == "__main__":
    main()
