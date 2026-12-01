// realsteel - on-screen touch controls (2026-10-11).
#pragma once
#include <cstdint>
struct ImDrawList;
struct ImFont;
namespace realsteel::keyboard { struct PadState; }
namespace realsteel::touch {
enum Sprite : int {
  kSpriteA, kSpriteALit, kSpriteB, kSpriteBLit, kSpriteBack, kSpriteBackLit,
  kSpriteLB, kSpriteLBLit, kSpriteLT, kSpriteLTLit, kSpriteRB, kSpriteRBLit,
  kSpriteRT, kSpriteRTLit, kSpriteStart, kSpriteStartLit, kSpriteX, kSpriteXLit,
  kSpriteY, kSpriteYLit, kSpriteEast, kSpriteEastLit, kSpriteNorth, kSpriteNorthLit,
  kSpriteSouth, kSpriteSouthLit, kSpriteWest, kSpriteWestLit, kSpriteMenu,
  kSpriteMenuLit, kSpriteNub, kSpriteNubLit, kSpritePad, kSpritePadLit,
  kSpriteTaunt, kSpriteTauntLit, kSpriteCount
};
void SetSpriteTexture(Sprite sprite, void* texture);
void Tick(float width, float height, bool page_open);
void Draw(ImDrawList* draw_list, ImFont* font, float width, float height);
bool Visible();
bool HasTouch();
bool TakeSettingsTap();
void Merge(keyboard::PadState* state);
void BeginArrange();
bool Arranging();
bool TakeLayoutSaved();
}
