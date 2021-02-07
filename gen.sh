#!/bin/bash

set -eu

ffmpeg -i video.mp4 \
  -filter_complex "[0:v] crop=in_w:1440:0:0,fps=10,scale=w=400:h=-1,split [a][b];[a] palettegen [p];[b][p] paletteuse" \
  -f gif demo.gif
