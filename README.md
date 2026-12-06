# Trabajo final

## Compilación

Dependencias para Ubuntu 24.04:

```bash
sudo apt-get update
sudo apt-get install --no-install-recommends \
  latexmk texlive-latex-extra texlive-science \
  texlive-plain-generic texlive-fonts-recommended texlive-lang-spanish \
  xindy python3-pygments graphviz
```

Compilar el documento:

```bash
latexmk main.tex
```

Limpiar los archivos auxiliares conservando `main.pdf`:

```bash
latexmk -c main.tex
```

