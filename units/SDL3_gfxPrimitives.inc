{
  This file is part of:

    SDL3 for Pascal
    (https://github.com/PascalGameDevelopment/SDL3-for-Pascal)
    SPDX-License-Identifier: Zlib
}

const
  SDL3_GFXPRIMITIVES_MAJOR = 1;
  SDL3_GFXPRIMITIVES_MINOR = 0;
  SDL3_GFXPRIMITIVES_MICRO = 0;

{* Note: all ___Color routines expect the color to be in format 0xRRGGBBAA *}

{* Pixel *}

function pixelColor(renderer: PSDL_Renderer; x, y: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_pixelColor' {$ENDIF};
function pixelRGBA(renderer: PSDL_Renderer; x, y: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_pixelRGBA' {$ENDIF};

{* Horizontal line *}

function hlineColor(renderer: PSDL_Renderer; x1, x2, y: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_hlineColor' {$ENDIF};
function hlineRGBA(renderer: PSDL_Renderer; x1, x2, y: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_hlineRGBA' {$ENDIF};

{* Vertical line *}

function vlineColor(renderer: PSDL_Renderer; x, y1, y2: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_vlineColor' {$ENDIF};
function vlineRGBA(renderer: PSDL_Renderer; x, y1, y2: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_vlineRGBA' {$ENDIF};

{* Rectangle *}

function rectangleColor(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_rectangleColor' {$ENDIF};
function rectangleRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_rectangleRGBA' {$ENDIF};

{* Rounded-Corner Rectangle *}

function roundedRectangleColor(renderer: PSDL_Renderer; x1, y1, x2, y2, rad: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_roundedRectangleColor' {$ENDIF};
function roundedRectangleRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2, rad: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_roundedRectangleRGBA' {$ENDIF};

{* Filled rectangle (Box) *}

function boxColor(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_boxColor' {$ENDIF};
function boxRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_boxRGBA' {$ENDIF};

{* Rounded-Corner Filled rectangle (Box) *}

function roundedBoxColor(renderer: PSDL_Renderer; x1, y1, x2, y2, rad: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_roundedBoxColor' {$ENDIF};
function roundedBoxRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2, rad: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_roundedBoxRGBA' {$ENDIF};

{* Line *}

function lineColor(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_lineColor' {$ENDIF};
function lineRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_lineRGBA' {$ENDIF};

{* AA Line *}

function aalineColor(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aalineColor' {$ENDIF};
function aalineRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aalineRGBA' {$ENDIF};

{* Thick Line *}

function thickLineColor(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; width: cuint8; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_thickLineColor' {$ENDIF};
function thickLineRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2: cint16; width, r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_thickLineRGBA' {$ENDIF};

{* Circle *}

function circleColor(renderer: PSDL_Renderer; x, y, rad: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_circleColor' {$ENDIF};
function circleRGBA(renderer: PSDL_Renderer; x, y, rad: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_circleRGBA' {$ENDIF};

{* Arc *}

function arcColor(renderer: PSDL_Renderer; x, y, rad, start, end_: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_arcColor' {$ENDIF};
function arcRGBA(renderer: PSDL_Renderer; x, y, rad, start, end_: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_arcRGBA' {$ENDIF};

{* AA Circle *}

function aacircleColor(renderer: PSDL_Renderer; x, y, rad: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aacircleColor' {$ENDIF};
function aacircleRGBA(renderer: PSDL_Renderer; x, y, rad: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aacircleRGBA' {$ENDIF};

{* Filled Circle *}

function filledCircleColor(renderer: PSDL_Renderer; x, y, r: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledCircleColor' {$ENDIF};
function filledCircleRGBA(renderer: PSDL_Renderer; x, y, rad: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledCircleRGBA' {$ENDIF};

{* Ellipse *}

function ellipseColor(renderer: PSDL_Renderer; x, y, rx, ry: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_ellipseColor' {$ENDIF};
function ellipseRGBA(renderer: PSDL_Renderer; x, y, rx, ry: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_ellipseRGBA' {$ENDIF};

{* AA Ellipse *}

function aaellipseColor(renderer: PSDL_Renderer; x, y, rx, ry: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aaellipseColor' {$ENDIF};
function aaellipseRGBA(renderer: PSDL_Renderer; x, y, rx, ry: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aaellipseRGBA' {$ENDIF};

{* Filled Ellipse *}

function filledEllipseColor(renderer: PSDL_Renderer; x, y, rx, ry: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledEllipseColor' {$ENDIF};
function filledEllipseRGBA(renderer: PSDL_Renderer; x, y, rx, ry: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledEllipseRGBA' {$ENDIF};

{* Pie *}

function pieColor(renderer: PSDL_Renderer; x, y, rad, start, end_: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_pieColor' {$ENDIF};
function pieRGBA(renderer: PSDL_Renderer; x, y, rad, start, end_: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_pieRGBA' {$ENDIF};

{* Filled Pie *}

function filledPieColor(renderer: PSDL_Renderer; x, y, rad, start, end_: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledPieColor' {$ENDIF};
function filledPieRGBA(renderer: PSDL_Renderer; x, y, rad, start, end_: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledPieRGBA' {$ENDIF};

{* Trigon *}

function trigonColor(renderer: PSDL_Renderer; x1, y1, x2, y2, x3, y3: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_trigonColor' {$ENDIF};
function trigonRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2, x3, y3: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_trigonRGBA' {$ENDIF};

{* AA-Trigon *}

function aatrigonColor(renderer: PSDL_Renderer; x1, y1, x2, y2, x3, y3: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aatrigonColor' {$ENDIF};
function aatrigonRGBA(renderer: PSDL_Renderer;  x1, y1, x2, y2, x3, y3: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aatrigonRGBA' {$ENDIF};

{* Filled Trigon *}

function filledTrigonColor(renderer: PSDL_Renderer; x1, y1, x2, y2, x3, y3: cint16; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledTrigonColor' {$ENDIF};
function filledTrigonRGBA(renderer: PSDL_Renderer; x1, y1, x2, y2, x3, y3: cint16; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledTrigonRGBA' {$ENDIF};

{* Polygon *}

function polygonColor(renderer: PSDL_Renderer; const vx, vy: pcint16; n: cint; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_polygonColor' {$ENDIF};
function polygonRGBA(renderer: PSDL_Renderer; const vx, vy: pcint16; n: cint; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_polygonRGBA' {$ENDIF};

{* AA-Polygon *}

function aapolygonColor(renderer: PSDL_Renderer; const vx, vy: pcint16; n: cint; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aapolygonColor' {$ENDIF};
function aapolygonRGBA(renderer: PSDL_Renderer; const vx, vy: pcint16; n: cint; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_aapolygonRGBA' {$ENDIF};

{* Filled Polygon *}

function filledPolygonColor(renderer: PSDL_Renderer; const vx, vy: pcint16; n: cint; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledPolygonColor' {$ENDIF};
function filledPolygonRGBA(renderer: PSDL_Renderer; const vx, vy: pcint16; n: cint; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_filledPolygonRGBA' {$ENDIF};

{* Textured Polygon *}

function texturedPolygon(renderer: PSDL_Renderer; const vx, vy: pcint16; n: cint; texture: PSDL_Surface; texture_dx: cint; texture_dy: cint): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_texturedPolygon' {$ENDIF};

{* Bezier *}

function bezierColor(renderer: PSDL_Renderer; const vx, vy: pcint16; n, s: cint; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_bezierColor' {$ENDIF};
function bezierRGBA(renderer: PSDL_Renderer; const vx, vy: pcint16; n, s: cint; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_bezierRGBA' {$ENDIF};

{* Characters/Strings *}

procedure gfxPrimitivesSetFont(const fontdata: Pointer; cw, ch: cuint32); cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_gfxPrimitivesSetFont' {$ENDIF};
procedure gfxPrimitivesSetFontRotation(rotation: cuint32); cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_gfxPrimitivesSetFontRotation' {$ENDIF};
function characterColor(renderer: PSDL_Renderer; x, y: cint16; c: AnsiChar; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_characterColor' {$ENDIF};
function characterRGBA(renderer: PSDL_Renderer; x, y: cint16; c: AnsiChar; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_characterRGBA' {$ENDIF};
function stringColor(renderer: PSDL_Renderer; x, y: cint16; const s: PAnsiChar; color: cuint32): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_stringColor' {$ENDIF};
function stringRGBA(renderer: PSDL_Renderer; x, y: cint16; const s: PAnsiChar; r, g, b, a: cuint8): Boolean; cdecl;
  external GFX_LibName {$IFDEF SDL_EXPLICIT_IMPORT_PREFIX} name '_stringRGBA' {$ENDIF};
