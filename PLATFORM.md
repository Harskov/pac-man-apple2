# Platform boundary

What the game asks of the Apple II: the soft switches and page-3 locations its code reaches, the Monitor
ROM's and DOS's routines it calls, and the page-3 vectors it points at its own code. A port or an emulator provides these.
A soft switch acts on the access itself: a read and a write do the same.

## Soft switches and page-3 locations

| Name | Address | What it is | Reads | Writes | Functions |
|---|---|---|---|---|---|
| SOFTEVEC | $03F2 | address of the RESET handler | 0 | 1 | 1 |
| SOFTEVEC+1 | $03F3 | a byte of the location above it | 0 | 1 | 1 |
| PWREDUP | $03F4 | power-up byte: the high byte of SOFTEVEC exclusive-or $A5, or RESET starts the disk | 0 | 1 | 1 |
| NMIVEC | $03FB | a JMP to the NMI handler | 0 | 1 | 1 |
| NMIVEC+1 | $03FC | a byte of the location above it | 0 | 1 | 1 |
| NMIVEC+2 | $03FD | a byte of the location above it | 0 | 1 | 1 |
| IRQADDR | $03FE | address of the IRQ handler | 0 | 1 | 1 |
| IRQADDR+1 | $03FF | a byte of the location above it | 0 | 1 | 1 |
| KBD | $C000 | last key pressed (bit 7 set while a key waits) | 4 | 0 | 3 |
| KBDSTRB | $C010 | keyboard strobe | 0 | 3 | 2 |
| SPKR | $C030 | toggle speaker | 2 | 0 | 2 |
| TXTCLR | $C050 | display graphics | 2 | 0 | 2 |
| TXTSET | $C051 | display text | 1 | 0 | 1 |
| MIXCLR | $C052 | display full screen | 3 | 0 | 3 |
| TXTPAGE1 | $C054 | display page 1 | 1 | 0 | 1 |
| TXTPAGE2 | $C055 | display page 2 (or read/write aux mem) | 2 | 0 | 2 |
| LORES | $C056 | display lo-res graphics | 1 | 0 | 1 |
| HIRES | $C057 | display hi-res graphics | 1 | 0 | 1 |
| SETAN0 | $C058 | annunciator 0 off | 2 | 0 | 1 |
| CLRAN0 | $C059 | annunciator 0 on | 1 | 0 | 1 |
| SETAN1 | $C05A | annunciator 1 off | 1 | 0 | 1 |
| CLRAN1 | $C05B | annunciator 1 on | 1 | 0 | 1 |
| SETAN2 | $C05C | annunciator 2 off | 1 | 0 | 1 |
| BUTN0 | $C061 | switch input 0 (bit 7) | 4 | 0 | 1 |
| PADDL0 | $C064 | analog input 0 (bit 7) | 1 | 0 | 1 |
| PADDL1 | $C065 | analog input 1 (bit 7) | 1 | 0 | 1 |
| PTRIG | $C070 | analog input reset | 1 | 0 | 1 |

## ROM and DOS routines

| Name | Address | What it does | Calls and jumps | Functions |
|---|---|---|---|---|
| VTAB | $FC22 | tab to row specified in CV | 1 | 1 |
| VTABZ | $FC24 | tab to row specified in Acc | 1 | 1 |
| RDKEY | $FD0C | read key from input device via $38-39 | 10 | 4 |
| GETLN1 | $FD6F | GETLN with no prompt char | 3 | 1 |
| COUT1 | $FDF0 | print Acc to screen | 1 | 1 |
| SETKBD | $FE89 | reset char input handler to ROM | 1 | 1 |
| SETVID | $FE93 | reset char output handler to ROM | 1 | 1 |

## Page-3 vectors the game sets

| Vector | Handler |
|---|---|
| SOFTEVEC | ResetHandler |
| NMIVEC | ResetHandler |
| IRQADDR | ResetHandler |

## Zero page the Monitor's routines use

The game addresses these bytes and calls the ROM; where one is meant for a ROM routine, this is the Monitor's name of it:
$24 CH, $25 CV, $29 BASH.
