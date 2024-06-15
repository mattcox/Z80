This table details the mapping of Zilog Z80 microprocessor instructions to their respective byte codes. This table includes primary instructions, extended instructions (ED), bit instructions (CB), and IX/IY prefixed instructions.

| Byte | Mnemonic          | Description                                           |
|------|-------------------|-------------------------------------------------------|
| 00   | NOP               | No Operation                                          |
| 01   | LD BC,nn          | Load 16-bit immediate into BC                         |
| 02   | LD (BC),A         | Store A in memory at address in BC                    |
| 03   | INC BC            | Increment BC                                          |
| 04   | INC B             | Increment B                                           |
| 05   | DEC B             | Decrement B                                           |
| 06   | LD B,n            | Load 8-bit immediate into B                           |
| 07   | RLCA              | Rotate A left with carry                              |
| 08   | EX AF,AF'         | Exchange AF with AF'                                  |
| 09   | ADD HL,BC         | Add BC to HL                                          |
| 0A   | LD A,(BC)         | Load A from memory at address in BC                   |
| 0B   | DEC BC            | Decrement BC                                          |
| 0C   | INC C             | Increment C                                           |
| 0D   | DEC C             | Decrement C                                           |
| 0E   | LD C,n            | Load 8-bit immediate into C                           |
| 0F   | RRCA              | Rotate A right with carry                             |
| 10   | DJNZ e            | Decrement B and jump if not zero                      |
| 11   | LD DE,nn          | Load 16-bit immediate into DE                         |
| 12   | LD (DE),A         | Store A in memory at address in DE                    |
| 13   | INC DE            | Increment DE                                          |
| 14   | INC D             | Increment D                                           |
| 15   | DEC D             | Decrement D                                           |
| 16   | LD D,n            | Load 8-bit immediate into D                           |
| 17   | RLA               | Rotate A left                                         |
| 18   | JR e              | Jump relative                                         |
| 19   | ADD HL,DE         | Add DE to HL                                          |
| 1A   | LD A,(DE)         | Load A from memory at address in DE                   |
| 1B   | DEC DE            | Decrement DE                                          |
| 1C   | INC E             | Increment E                                           |
| 1D   | DEC E             | Decrement E                                           |
| 1E   | LD E,n            | Load 8-bit immediate into E                           |
| 1F   | RRA               | Rotate A right                                        |
| 20   | JR NZ,e           | Jump relative if not zero                             |
| 21   | LD HL,nn          | Load 16-bit immediate into HL                         |
| 22   | LD (nn),HL        | Store HL in memory at address nn                      |
| 23   | INC HL            | Increment HL                                          |
| 24   | INC H             | Increment H                                           |
| 25   | DEC H             | Decrement H                                           |
| 26   | LD H,n            | Load 8-bit immediate into H                           |
| 27   | DAA               | Decimal adjust accumulator                            |
| 28   | JR Z,e            | Jump relative if zero                                 |
| 29   | ADD HL,HL         | Add HL to HL                                          |
| 2A   | LD HL,(nn)        | Load HL from memory at address nn                     |
| 2B   | DEC HL            | Decrement HL                                          |
| 2C   | INC L             | Increment L                                           |
| 2D   | DEC L             | Decrement L                                           |
| 2E   | LD L,n            | Load 8-bit immediate into L                           |
| 2F   | CPL               | Complement accumulator                                |
| 30   | JR NC,e           | Jump relative if not carry                            |
| 31   | LD SP,nn          | Load 16-bit immediate into SP                         |
| 32   | LD (nn),A         | Store A in memory at address nn                       |
| 33   | INC SP            | Increment SP                                          |
| 34   | INC (HL)          | Increment value in memory at HL                       |
| 35   | DEC (HL)          | Decrement value in memory at HL                       |
| 36   | LD (HL),n         | Load 8-bit immediate into memory at HL                |
| 37   | SCF               | Set carry flag                                        |
| 38   | JR C,e            | Jump relative if carry                                |
| 39   | ADD HL,SP         | Add SP to HL                                          |
| 3A   | LD A,(nn)         | Load A from memory at address nn                      |
| 3B   | DEC SP            | Decrement SP                                          |
| 3C   | INC A             | Increment A                                           |
| 3D   | DEC A             | Decrement A                                           |
| 3E   | LD A,n            | Load 8-bit immediate into A                           |
| 3F   | CCF               | Complement carry flag                                 |
| 40   | LD B,B            | Load B into B                                         |
| 41   | LD B,C            | Load C into B                                         |
| 42   | LD B,D            | Load D into B                                         |
| 43   | LD B,E            | Load E into B                                         |
| 44   | LD B,H            | Load H into B                                         |
| 45   | LD B,L            | Load L into B                                         |
| 46   | LD B,(HL)         | Load value from memory at HL into B                   |
| 47   | LD B,A            | Load A into B                                         |
| 48   | LD C,B            | Load B into C                                         |
| 49   | LD C,C            | Load C into C                                         |
| 4A   | LD C,D            | Load D into C                                         |
| 4B   | LD C,E            | Load E into C                                         |
| 4C   | LD C,H            | Load H into C                                         |
| 4D   | LD C,L            | Load L into C                                         |
| 4E   | LD C,(HL)         | Load value from memory at HL into C                   |
| 4F   | LD C,A            | Load A into C                                         |
| 50   | LD D,B            | Load B into D                                         |
| 51   | LD D,C            | Load C into D                                         |
| 52   | LD D,D            | Load D into D                                         |
| 53   | LD D,E            | Load E into D                                         |
| 54   | LD D,H            | Load H into D                                         |
| 55   | LD D,L            | Load L into D                                         |
| 56   | LD D,(HL)         | Load value from memory at HL into D                   |
| 57   | LD D,A            | Load A into D                                         |
| 58   | LD E,B            | Load B into E                                         |
| 59   | LD E,C            | Load C into E                                         |
| 5A   | LD E,D            | Load D into E                                         |
| 5B   | LD E,E            | Load E into E                                         |
| 5C   | LD E,H            | Load H into E                                         |
| 5D   | LD E,L            | Load L into E                                         |
| 5E   | LD E,(HL)         | Load value from memory at HL into E                   |
| 5F   | LD E,A            | Load A into E                                         |
| 60   | LD H,B            | Load B into H                                         |
| 61   | LD H,C            | Load C into H                                         |
| 62   | LD H,D            | Load D into H                                         |
| 63   | LD H,E            | Load E into H                                         |
| 64   | LD H,H            | Load H into H                                         |
| 65   | LD H,L            | Load L into H                                         |
| 66   | LD H,(HL)         | Load value from memory at HL into H                   |
| 67   | LD H,A            | Load A into H                                         |
| 68   | LD L,B            | Load B into L                                         |
| 69   | LD L,C            | Load C into L                                         |
| 6A   | LD L,D            | Load D into L                                         |
| 6B   | LD L,E            | Load E into L                                         |
| 6C   | LD L,H            | Load H into L                                         |
| 6D   | LD L,L            | Load L into L                                         |
| 6E   | LD L,(HL)         | Load value from memory at HL into L                   |
| 6F   | LD L,A            | Load A into L                                         |
| 70   | LD (HL),B         | Store B in memory at address HL                       |
| 71   | LD (HL),C         | Store C in memory at address HL                       |
| 72   | LD (HL),D         | Store D in memory at address HL                       |
| 73   | LD (HL),E         | Store E in memory at address HL                       |
| 74   | LD (HL),H         | Store H in memory at address HL                       |
| 75   | LD (HL),L         | Store L in memory at address HL                       |
| 76   | HALT              | Halt                                                  |
| 77   | LD (HL),A         | Store A in memory at address HL                       |
| 78   | LD A,B            | Load B into A                                         |
| 79   | LD A,C            | Load C into A                                         |
| 7A   | LD A,D            | Load D into A                                         |
| 7B   | LD A,E            | Load E into A                                         |
| 7C   | LD A,H            | Load H into A                                         |
| 7D   | LD A,L            | Load L into A                                         |
| 7E   | LD A,(HL)         | Load value from memory at HL into A                   |
| 7F   | LD A,A            | Load A into A                                         |
| 80   | ADD A,B           | Add B to A                                            |
| 81   | ADD A,C           | Add C to A                                            |
| 82   | ADD A,D           | Add D to A                                            |
| 83   | ADD A,E           | Add E to A                                            |
| 84   | ADD A,H           | Add H to A                                            |
| 85   | ADD A,L           | Add L to A                                            |
| 86   | ADD A,(HL)        | Add value from memory at HL to A                      |
| 87   | ADD A,A           | Add A to A                                            |
| 88   | ADC A,B           | Add B to A with carry                                 |
| 89   | ADC A,C           | Add C to A with carry                                 |
| 8A   | ADC A,D           | Add D to A with carry                                 |
| 8B   | ADC A,E           | Add E to A with carry                                 |
| 8C   | ADC A,H           | Add H to A with carry                                 |
| 8D   | ADC A,L           | Add L to A with carry                                 |
| 8E   | ADC A,(HL)        | Add value from memory at HL to A with carry           |
| 8F   | ADC A,A           | Add A to A with carry                                 |
| 90   | SUB B             | Subtract B from A                                     |
| 91   | SUB C             | Subtract C from A                                     |
| 92   | SUB D             | Subtract D from A                                     |
| 93   | SUB E             | Subtract E from A                                     |
| 94   | SUB H             | Subtract H from A                                     |
| 95   | SUB L             | Subtract L from A                                     |
| 96   | SUB (HL)          | Subtract value from memory at HL from A               |
| 97   | SUB A             | Subtract A from A                                     |
| 98   | SBC A,B           | Subtract B from A with borrow                         |
| 99   | SBC A,C           | Subtract C from A with borrow                         |
| 9A   | SBC A,D           | Subtract D from A with borrow                         |
| 9B   | SBC A,E           | Subtract E from A with borrow                         |
| 9C   | SBC A,H           | Subtract H from A with borrow                         |
| 9D   | SBC A,L           | Subtract L from A with borrow                         |
| 9E   | SBC A,(HL)        | Subtract value from memory at HL from A with borrow   |
| 9F   | SBC A,A           | Subtract A from A with borrow                         |
| A0   | AND B             | Logical AND B with A                                  |
| A1   | AND C             | Logical AND C with A                                  |
| A2   | AND D             | Logical AND D with A                                  |
| A3   | AND E             | Logical AND E with A                                  |
| A4   | AND H             | Logical AND H with A                                  |
| A5   | AND L             | Logical AND L with A                                  |
| A6   | AND (HL)          | Logical AND value from memory at HL with A            |
| A7   | AND A             | Logical AND A with A                                  |
| A8   | XOR B             | Logical XOR B with A                                  |
| A9   | XOR C             | Logical XOR C with A                                  |
| AA   | XOR D             | Logical XOR D with A                                  |
| AB   | XOR E             | Logical XOR E with A                                  |
| AC   | XOR H             | Logical XOR H with A                                  |
| AD   | XOR L             | Logical XOR L with A                                  |
| AE   | XOR (HL)          | Logical XOR value from memory at HL with A            |
| AF   | XOR A             | Logical XOR A with A                                  |
| B0   | OR B              | Logical OR B with A                                   |
| B1   | OR C              | Logical OR C with A                                   |
| B2   | OR D              | Logical OR D with A                                   |
| B3   | OR E              | Logical OR E with A                                   |
| B4   | OR H              | Logical OR H with A                                   |
| B5   | OR L              | Logical OR L with A                                   |
| B6   | OR (HL)           | Logical OR value from memory at HL with A             |
| B7   | OR A              | Logical OR A with A                                   |
| B8   | CP B              | Compare B with A                                      |
| B9   | CP C              | Compare C with A                                      |
| BA   | CP D              | Compare D with A                                      |
| BB   | CP E              | Compare E with A                                      |
| BC   | CP H              | Compare H with A                                      |
| BD   | CP L              | Compare L with A                                      |
| BE   | CP (HL)           | Compare value from memory at HL with A                |
| BF   | CP A              | Compare A with A                                      |
| C0   | RET NZ            | Return if not zero                                    |
| C1   | POP BC            | Pop BC from stack                                     |
| C2   | JP NZ,nn          | Jump if not zero                                      |
| C3   | JP nn             | Jump to nn                                            |
| C4   | CALL NZ,nn        | Call if not zero                                      |
| C5   | PUSH BC           | Push BC onto stack                                    |
| C6   | ADD A,n           | Add immediate value to A                              |
| C7   | RST 0             | Restart (call to 0x00)                                |
| C8   | RET Z             | Return if zero                                        |
| C9   | RET               | Return                                                |
| CA   | JP Z,nn           | Jump if zero                                          |
| CB   | CB Prefix         | CB Prefix for bit instructions                        |
| CC   | CALL Z,nn         | Call if zero                                          |
| CD   | CALL nn           | Call nn                                               |
| CE   | ADC A,n           | Add immediate value with carry to A                   |
| CF   | RST 8             | Restart (call to 0x08)                                |
| D0   | RET NC            | Return if not carry                                   |
| D1   | POP DE            | Pop DE from stack                                     |
| D2   | JP NC,nn          | Jump if not carry                                     |
| D3   | OUT (n),A         | Output A to port n                                    |
| D4   | CALL NC,nn        | Call if not carry                                     |
| D5   | PUSH DE           | Push DE onto stack                                    |
| D6   | SUB n             | Subtract immediate value from A                       |
| D7   | RST 10            | Restart (call to 0x10)                                |
| D8   | RET C             | Return if carry                                       |
| D9   | EXX               | Exchange register sets                                |
| DA   | JP C,nn           | Jump if carry                                         |
| DB   | IN A,(n)          | Input from port n into A                              |
| DC   | CALL C,nn         | Call if carry                                         |
| DD   | DD Prefix         | DD Prefix for IX instructions                         |
| DE   | SBC A,n           | Subtract immediate value with borrow from A           |
| DF   | RST 18            | Restart (call to 0x18)                                |
| E0   | RET PO            | Return if parity odd                                  |
| E1   | POP HL            | Pop HL from stack                                     |
| E2   | JP PO,nn          | Jump if parity odd                                    |
| E3   | EX (SP),HL        | Exchange HL with value at address in SP               |
| E4   | CALL PO,nn        | Call if parity odd                                    |
| E5   | PUSH HL           | Push HL onto stack                                    |
| E6   | AND n             | Logical AND immediate value with A                    |
| E7   | RST 20            | Restart (call to 0x20)                                |
| E8   | RET PE            | Return if parity even                                 |
| E9   | JP (HL)           | Jump to address in HL                                 |
| EA   | JP PE,nn          | Jump if parity even                                   |
| EB   | EX DE,HL          | Exchange DE with HL                                   |
| EC   | CALL PE,nn        | Call if parity even                                   |
| ED   | ED Prefix         | ED Prefix for extended instructions                   |
| EE   | XOR n             | Logical XOR immediate value with A                    |
| EF   | RST 28            | Restart (call to 0x28)                                |
| F0   | RET P             | Return if positive                                    |
| F1   | POP AF            | Pop AF from stack                                     |
| F2   | JP P,nn           | Jump if positive                                      |
| F3   | DI                | Disable interrupts                                    |
| F4   | CALL P,nn         | Call if positive                                      |
| F5   | PUSH AF           | Push AF onto stack                                    |
| F6   | OR n              | Logical OR immediate value with A                     |
| F7   | RST 30            | Restart (call to 0x30)                                |
| F8   | RET M             | Return if minus                                       |
| F9   | LD SP,HL          | Load HL into SP                                       |
| FA   | JP M,nn           | Jump if minus                                         |
| FB   | EI                | Enable interrupts                                     |
| FC   | CALL M,nn         | Call if minus                                         |
| FD   | FD Prefix         | FD Prefix for IY instructions                         |
| FE   | CP n              | Compare immediate value with A                        |
| FF   | RST 38            | Restart (call to 0x38)                                |

### CB Prefix (Bit Manipulation Instructions)
| Byte   | Mnemonic       | Description                                   |
|--------|----------------|-----------------------------------------------|
| CB 00  | RLC B          | Rotate B left                                  |
| CB 01  | RLC C          | Rotate C left                                  |
| CB 02  | RLC D          | Rotate D left                                  |
| CB 03  | RLC E          | Rotate E left                                  |
| CB 04  | RLC H          | Rotate H left                                  |
| CB 05  | RLC L          | Rotate L left                                  |
| CB 06  | RLC (HL)       | Rotate value at memory HL left                 |
| CB 07  | RLC A          | Rotate A left                                  |
| CB 08  | RRC B          | Rotate B right                                 |
| CB 09  | RRC C          | Rotate C right                                 |
| CB 0A  | RRC D          | Rotate D right                                 |
| CB 0B  | RRC E          | Rotate E right                                 |
| CB 0C  | RRC H          | Rotate H right                                 |
| CB 0D  | RRC L          | Rotate L right                                 |
| CB 0E  | RRC (HL)       | Rotate value at memory HL right                |
| CB 0F  | RRC A          | Rotate A right                                 |
| CB 10  | RL B           | Rotate B left through carry                    |
| CB 11  | RL C           | Rotate C left through carry                    |
| CB 12  | RL D           | Rotate D left through carry                    |
| CB 13  | RL E           | Rotate E left through carry                    |
| CB 14  | RL H           | Rotate H left through carry                    |
| CB 15  | RL L           | Rotate L left through carry                    |
| CB 16  | RL (HL)        | Rotate value at memory HL left through carry   |
| CB 17  | RL A           | Rotate A left through carry                    |
| CB 18  | RR B           | Rotate B right through carry                   |
| CB 19  | RR C           | Rotate C right through carry                   |
| CB 1A  | RR D           | Rotate D right through carry                   |
| CB 1B  | RR E           | Rotate E right through carry                   |
| CB 1C  | RR H           | Rotate H right through carry                   |
| CB 1D  | RR L           | Rotate L right through carry                   |
| CB 1E  | RR (HL)        | Rotate value at memory HL right through carry  |
| CB 1F  | RR A           | Rotate A right through carry                   |
| CB 20  | SLA B          | Shift B left arithmetic                        |
| CB 21  | SLA C          | Shift C left arithmetic                        |
| CB 22  | SLA D          | Shift D left arithmetic                        |
| CB 23  | SLA E          | Shift E left arithmetic                        |
| CB 24  | SLA H          | Shift H left arithmetic                        |
| CB 25  | SLA L          | Shift L left arithmetic                        |
| CB 26  | SLA (HL)       | Shift value at memory HL left arithmetic       |
| CB 27  | SLA A          | Shift A left arithmetic                        |
| CB 28  | SRA B          | Shift B right arithmetic                       |
| CB 29  | SRA C          | Shift C right arithmetic                       |
| CB 2A  | SRA D          | Shift D right arithmetic                       |
| CB 2B  | SRA E          | Shift E right arithmetic                       |
| CB 2C  | SRA H          | Shift H right arithmetic                       |
| CB 2D  | SRA L          | Shift L right arithmetic                       |
| CB 2E  | SRA (HL)       | Shift value at memory HL right arithmetic      |
| CB 2F  | SRA A          | Shift A right arithmetic                       |
| CB 30  | SLL B          | Shift B left logical                           |
| CB 31  | SLL C          | Shift C left logical                           |
| CB 32  | SLL D          | Shift D left logical                           |
| CB 33  | SLL E          | Shift E left logical                           |
| CB 34  | SLL H          | Shift H left logical                           |
| CB 35  | SLL L          | Shift L left logical                           |
| CB 36  | SLL (HL)       | Shift value at memory HL left logical          |
| CB 37  | SLL A          | Shift A left logical                           |
| CB 38  | SRL B          | Shift B right logical                          |
| CB 39  | SRL C          | Shift C right logical                          |
| CB 3A  | SRL D          | Shift D right logical                          |
| CB 3B  | SRL E          | Shift E right logical                          |
| CB 3C  | SRL H          | Shift H right logical                          |
| CB 3D  | SRL L          | Shift L right logical                          |
| CB 3E  | SRL (HL)       | Shift value at memory HL right logical         |
| CB 3F  | SRL A          | Shift A right logical                          |
| CB 40  | BIT 0,B        | Test bit 0 of B                                |
| CB 41  | BIT 0,C        | Test bit 0 of C                                |
| CB 42  | BIT 0,D        | Test bit 0 of D                                |
| CB 43  | BIT 0,E        | Test bit 0 of E                                |
| CB 44  | BIT 0,H        | Test bit 0 of H                                |
| CB 45  | BIT 0,L        | Test bit 0 of L                                |
| CB 46  | BIT 0,(HL)     | Test bit 0 of value at memory HL               |
| CB 47  | BIT 0,A        | Test bit 0 of A                                |
| CB 48  | BIT 1,B        | Test bit 1 of B                                |
| CB 49  | BIT 1,C        | Test bit 1 of C                                |
| CB 4A  | BIT 1,D        | Test bit 1 of D                                |
| CB 4B  | BIT 1,E        | Test bit 1 of E                                |
| CB 4C  | BIT 1,H        | Test bit 1 of H                                |
| CB 4D  | BIT 1,L        | Test bit 1 of L                                |
| CB 4E  | BIT 1,(HL)     | Test bit 1 of value at memory HL               |
| CB 4F  | BIT 1,A        | Test bit 1 of A                                |
| CB 50  | BIT 2,B        | Test bit 2 of B                                |
| CB 51  | BIT 2,C        | Test bit 2 of C                                |
| CB 52  | BIT 2,D        | Test bit 2 of D                                |
| CB 53  | BIT 2,E        | Test bit 2 of E                                |
| CB 54  | BIT 2,H        | Test bit 2 of H                                |
| CB 55  | BIT 2,L        | Test bit 2 of L                                |
| CB 56  | BIT 2,(HL)     | Test bit 2 of value at memory HL               |
| CB 57  | BIT 2,A        | Test bit 2 of A                                |
| CB 58  | BIT 3,B        | Test bit 3 of B                                |
| CB 59  | BIT 3,C        | Test bit 3 of C                                |
| CB 5A  | BIT 3,D        | Test bit 3 of D                                |
| CB 5B  | BIT 3,E        | Test bit 3 of E                                |
| CB 5C  | BIT 3,H        | Test bit 3 of H                                |
| CB 5D  | BIT 3,L        | Test bit 3 of L                                |
| CB 5E  | BIT 3,(HL)     | Test bit 3 of value at memory HL               |
| CB 5F  | BIT 3,A        | Test bit 3 of A                                |
| CB 60  | BIT 4,B        | Test bit 4 of B                                |
| CB 61  | BIT 4,C        | Test bit 4 of C                                |
| CB 62  | BIT 4,D        | Test bit 4 of D                                |
| CB 63  | BIT 4,E        | Test bit 4 of E                                |
| CB 64  | BIT 4,H        | Test bit 4 of H                                |
| CB 65  | BIT 4,L        | Test bit 4 of L                                |
| CB 66  | BIT 4,(HL)     | Test bit 4 of value at memory HL               |
| CB 67  | BIT 4,A        | Test bit 4 of A                                |
| CB 68  | BIT 5,B        | Test bit 5 of B                                |
| CB 69  | BIT 5,C        | Test bit 5 of C                                |
| CB 6A  | BIT 5,D        | Test bit 5 of D                                |
| CB 6B  | BIT 5,E        | Test bit 5 of E                                |
| CB 6C  | BIT 5,H        | Test bit 5 of H                                |
| CB 6D  | BIT 5,L        | Test bit 5 of L                                |
| CB 6E  | BIT 5,(HL)     | Test bit 5 of value at memory HL               |
| CB 6F  | BIT 5,A        | Test bit 5 of A                                |
| CB 70  | BIT 6,B        | Test bit 6 of B                                |
| CB 71  | BIT 6,C        | Test bit 6 of C                                |
| CB 72  | BIT 6,D        | Test bit 6 of D                                |
| CB 73  | BIT 6,E        | Test bit 6 of E                                |
| CB 74  | BIT 6,H        | Test bit 6 of H                                |
| CB 75  | BIT 6,L        | Test bit 6 of L                                |
| CB 76  | BIT 6,(HL)     | Test bit 6 of value at memory HL               |
| CB 77  | BIT 6,A        | Test bit 6 of A                                |
| CB 78  | BIT 7,B        | Test bit 7 of B                                |
| CB 79  | BIT 7,C        | Test bit 7 of C                                |
| CB 7A  | BIT 7,D        | Test bit 7 of D                                |
| CB 7B  | BIT 7,E        | Test bit 7 of E                                |
| CB 7C  | BIT 7,H        | Test bit 7 of H                                |
| CB 7D  | BIT 7,L        | Test bit 7 of L                                |
| CB 7E  | BIT 7,(HL)     | Test bit 7 of value at memory HL               |
| CB 7F  | BIT 7,A        | Test bit 7 of A                                |
| CB 80  | RES 0,B        | Reset bit 0 of B                               |
| CB 81  | RES 0,C        | Reset bit 0 of C                               |
| CB 82  | RES 0,D        | Reset bit 0 of D                               |
| CB 83  | RES 0,E        | Reset bit 0 of E                               |
| CB 84  | RES 0,H        | Reset bit 0 of H                               |
| CB 85  | RES 0,L        | Reset bit 0 of L                               |
| CB 86  | RES 0,(HL)     | Reset bit 0 of value at memory HL              |
| CB 87  | RES 0,A        | Reset bit 0 of A                               |
| CB 88  | RES 1,B        | Reset bit 1 of B                               |
| CB 89  | RES 1,C        | Reset bit 1 of C                               |
| CB 8A  | RES 1,D        | Reset bit 1 of D                               |
| CB 8B  | RES 1,E        | Reset bit 1 of E                               |
| CB 8C  | RES 1,H        | Reset bit 1 of H                               |
| CB 8D  | RES 1,L        | Reset bit 1 of L                               |
| CB 8E  | RES 1,(HL)     | Reset bit 1 of value at memory HL              |
| CB 8F  | RES 1,A        | Reset bit 1 of A                               |
| CB 90  | RES 2,B        | Reset bit 2 of B                               |
| CB 91  | RES 2,C        | Reset bit 2 of C                               |
| CB 92  | RES 2,D        | Reset bit 2 of D                               |
| CB 93  | RES 2,E        | Reset bit 2 of E                               |
| CB 94  | RES 2,H        | Reset bit 2 of H                               |
| CB 95  | RES 2,L        | Reset bit 2 of L                               |
| CB 96  | RES 2,(HL)     | Reset bit 2 of value at memory HL              |
| CB 97  | RES 2,A        | Reset bit 2 of A                               |
| CB 98  | RES 3,B        | Reset bit 3 of B                               |
| CB 99  | RES 3,C        | Reset bit 3 of C                               |
| CB 9A  | RES 3,D        | Reset bit 3 of D                               |
| CB 9B  | RES 3,E        | Reset bit 3 of E                               |
| CB 9C  | RES 3,H        | Reset bit 3 of H                               |
| CB 9D  | RES 3,L        | Reset bit 3 of L                               |
| CB 9E  | RES 3,(HL)     | Reset bit 3 of value at memory HL              |
| CB 9F  | RES 3,A        | Reset bit 3 of A                               |
| CB A0  | RES 4,B        | Reset bit 4 of B                               |
| CB A1  | RES 4,C        | Reset bit 4 of C                               |
| CB A2  | RES 4,D        | Reset bit 4 of D                               |
| CB A3  | RES 4,E        | Reset bit 4 of E                               |
| CB A4  | RES 4,H        | Reset bit 4 of H                               |
| CB A5  | RES 4,L        | Reset bit 4 of L                               |
| CB A6  | RES 4,(HL)     | Reset bit 4 of value at memory HL              |
| CB A7  | RES 4,A        | Reset bit 4 of A                               |
| CB A8  | RES 5,B        | Reset bit 5 of B                               |
| CB A9  | RES 5,C        | Reset bit 5 of C                               |
| CB AA  | RES 5,D        | Reset bit 5 of D                               |
| CB AB  | RES 5,E        | Reset bit 5 of E                               |
| CB AC  | RES 5,H        | Reset bit 5 of H                               |
| CB AD  | RES 5,L        | Reset bit 5 of L                               |
| CB AE  | RES 5,(HL)     | Reset bit 5 of value at memory HL              |
| CB AF  | RES 5,A        | Reset bit 5 of A                               |
| CB B0  | RES 6,B        | Reset bit 6 of B                               |
| CB B1  | RES 6,C        | Reset bit 6 of C                               |
| CB B2  | RES 6,D        | Reset bit 6 of D                               |
| CB B3  | RES 6,E        | Reset bit 6 of E                               |
| CB B4  | RES 6,H        | Reset bit 6 of H                               |
| CB B5  | RES 6,L        | Reset bit 6 of L                               |
| CB B6  | RES 6,(HL)     | Reset bit 6 of value at memory HL              |
| CB B7  | RES 6,A        | Reset bit 6 of A                               |
| CB B8  | RES 7,B        | Reset bit 7 of B                               |
| CB B9  | RES 7,C        | Reset bit 7 of C                               |
| CB BA  | RES 7,D        | Reset bit 7 of D                               |
| CB BB  | RES 7,E        | Reset bit 7 of E                               |
| CB BC  | RES 7,H        | Reset bit 7 of H                               |
| CB BD  | RES 7,L        | Reset bit 7 of L                               |
| CB BE  | RES 7,(HL)     | Reset bit 7 of value at memory HL              |
| CB BF  | RES 7,A        | Reset bit 7 of A                               |
| CB C0  | SET 0,B        | Set bit 0 of B                                 |
| CB C1  | SET 0,C        | Set bit 0 of C                                 |
| CB C2  | SET 0,D        | Set bit 0 of D                                 |
| CB C3  | SET 0,E        | Set bit 0 of E                                 |
| CB C4  | SET 0,H        | Set bit 0 of H                                 |
| CB C5  | SET 0,L        | Set bit 0 of L                                 |
| CB C6  | SET 0,(HL)     | Set bit 0 of value at memory HL                |
| CB C7  | SET 0,A        | Set bit 0 of A                                 |
| CB C8  | SET 1,B        | Set bit 1 of B                                 |
| CB C9  | SET 1,C        | Set bit 1 of C                                 |
| CB CA  | SET 1,D        | Set bit 1 of D                                 |
| CB CB  | SET 1,E        | Set bit 1 of E                                 |
| CB CC  | SET 1,H        | Set bit 1 of H                                 |
| CB CD  | SET 1,L        | Set bit 1 of L                                 |
| CB CE  | SET 1,(HL)     | Set bit 1 of value at memory HL                |
| CB CF  | SET 1,A        | Set bit 1 of A                                 |
| CB D0  | SET 2,B        | Set bit 2 of B                                 |
| CB D1  | SET 2,C        | Set bit 2 of C                                 |
| CB D2  | SET 2,D        | Set bit 2 of D                                 |
| CB D3  | SET 2,E        | Set bit 2 of E                                 |
| CB D4  | SET 2,H        | Set bit 2 of H                                 |
| CB D5  | SET 2,L        | Set bit 2 of L                                 |
| CB D6  | SET 2,(HL)     | Set bit 2 of value at memory HL                |
| CB D7  | SET 2,A        | Set bit 2 of A                                 |
| CB D8  | SET 3,B        | Set bit 3 of B                                 |
| CB D9  | SET 3,C        | Set bit 3 of C                                 |
| CB DA  | SET 3,D        | Set bit 3 of D                                 |
| CB DB  | SET 3,E        | Set bit 3 of E                                 |
| CB DC  | SET 3,H        | Set bit 3 of H                                 |
| CB DD  | SET 3,L        | Set bit 3 of L                                 |
| CB DE  | SET 3,(HL)     | Set bit 3 of value at memory HL                |
| CB DF  | SET 3,A        | Set bit 3 of A                                 |
| CB E0  | SET 4,B        | Set bit 4 of B                                 |
| CB E1  | SET 4,C        | Set bit 4 of C                                 |
| CB E2  | SET 4,D        | Set bit 4 of D                                 |
| CB E3  | SET 4,E        | Set bit 4 of E                                 |
| CB E4  | SET 4,H        | Set bit 4 of H                                 |
| CB E5  | SET 4,L        | Set bit 4 of L                                 |
| CB E6  | SET 4,(HL)     | Set bit 4 of value at memory HL                |
| CB E7  | SET 4,A        | Set bit 4 of A                                 |
| CB E8  | SET 5,B        | Set bit 5 of B                                 |
| CB E9  | SET 5,C        | Set bit 5 of C                                 |
| CB EA  | SET 5,D        | Set bit 5 of D                                 |
| CB EB  | SET 5,E        | Set bit 5 of E                                 |
| CB EC  | SET 5,H        | Set bit 5 of H                                 |
| CB ED  | SET 5,L        | Set bit 5 of L                                 |
| CB EE  | SET 5,(HL)     | Set bit 5 of value at memory HL                |
| CB EF  | SET 5,A        | Set bit 5 of A                                 |
| CB F0  | SET 6,B        | Set bit 6 of B                                 |
| CB F1  | SET 6,C        | Set bit 6 of C                                 |
| CB F2  | SET 6,D        | Set bit 6 of D                                 |
| CB F3  | SET 6,E        | Set bit 6 of E                                 |
| CB F4  | SET 6,H        | Set bit 6 of H                                 |
| CB F5  | SET 6,L        | Set bit 6 of L                                 |
| CB F6  | SET 6,(HL)     | Set bit 6 of value at memory HL                |
| CB F7  | SET 6,A        | Set bit 6 of A                                 |
| CB F8  | SET 7,B        | Set bit 7 of B                                 |
| CB F9  | SET 7,C        | Set bit 7 of C                                 |
| CB FA  | SET 7,D        | Set bit 7 of D                                 |
| CB FB  | SET 7,E        | Set bit 7 of E                                 |
| CB FC  | SET 7,H        | Set bit 7 of H                                 |
| CB FD  | SET 7,L        | Set bit 7 of L                                 |
| CB FE  | SET 7,(HL)     | Set bit 7 of value at memory HL                |
| CB FF  | SET 7,A        | Set bit 7 of A                                 |

### ED Prefix (Extended Instructions)
| Byte   | Mnemonic          | Description                                      |
|--------|-------------------|--------------------------------------------------|
| ED 40  | IN B,(C)          | Input from port C into B                         |
| ED 41  | OUT (C),B         | Output B to port C                               |
| ED 42  | SBC HL,BC         | Subtract BC from HL with borrow                  |
| ED 43  | LD (nn),BC        | Store BC in memory at address nn                 |
| ED 44  | NEG               | Negate A                                         |
| ED 45  | RETN              | Return from interrupt                            |
| ED 46  | IM 0              | Set interrupt mode 0                             |
| ED 47  | LD I,A            | Load A into I                                    |
| ED 48  | IN C,(C)          | Input from port C into C                         |
| ED 49  | OUT (C),C         | Output C to port C                               |
| ED 4A  | ADC HL,BC         | Add BC to HL with carry                          |
| ED 4B  | LD BC,(nn)        | Load BC from memory at address nn                |
| ED 4C  | NEG               | Negate A                                         |
| ED 4D  | RETI              | Return from interrupt                            |
| ED 4E  | IM 0              | Set interrupt mode 0                             |
| ED 4F  | LD R,A            | Load A into R                                    |
| ED 50  | IN D,(C)          | Input from port C into D                         |
| ED 51  | OUT (C),D         | Output D to port C                               |
| ED 52  | SBC HL,DE         | Subtract DE from HL with borrow                  |
| ED 53  | LD (nn),DE        | Store DE in memory at address nn                 |
| ED 54  | NEG               | Negate A                                         |
| ED 55  | RETN              | Return from interrupt                            |
| ED 56  | IM 1              | Set interrupt mode 1                             |
| ED 57  | LD A,I            | Load I into A                                    |
| ED 58  | IN E,(C)          | Input from port C into E                         |
| ED 59  | OUT (C),E         | Output E to port C                               |
| ED 5A  | ADC HL,DE         | Add DE to HL with carry                          |
| ED 5B  | LD DE,(nn)        | Load DE from memory at address nn                |
| ED 5C  | NEG               | Negate A                                         |
| ED 5D  | RETN              | Return from interrupt                            |
| ED 5E  | IM 2              | Set interrupt mode 2                             |
| ED 5F  | LD A,R            | Load R into A                                    |
| ED 60  | IN H,(C)          | Input from port C into H                         |
| ED 61  | OUT (C),H         | Output H to port C                               |
| ED 62  | SBC HL,HL         | Subtract HL from HL with borrow                  |
| ED 63  | LD (nn),HL        | Store HL in memory at address nn                 |
| ED 64  | NEG               | Negate A                                         |
| ED 65  | RETN              | Return from interrupt                            |
| ED 66  | IM 0              | Set interrupt mode 0                             |
| ED 67  | RRD               | Rotate right digit                               |
| ED 68  | IN L,(C)          | Input from port C into L                         |
| ED 69  | OUT (C),L         | Output L to port C                               |
| ED 6A  | ADC HL,HL         | Add HL to HL with carry                          |
| ED 6B  | LD HL,(nn)        | Load HL from memory at address nn                |
| ED 6C  | NEG               | Negate A                                         |
| ED 6D  | RETN              | Return from interrupt                            |
| ED 6E  | IM 0              | Set interrupt mode 0                             |
| ED 6F  | RLD               | Rotate left digit                                |
| ED 70  | IN F,(C)          | Input from port C into F                         |
| ED 71  | OUT (C),0         | Output 0 to port C                               |
| ED 72  | SBC HL,SP         | Subtract SP from HL with borrow                  |
| ED 73  | LD (nn),SP        | Store SP in memory at address nn                 |
| ED 74  | NEG               | Negate A                                         |
| ED 75  | RETN              | Return from interrupt                            |
| ED 76  | IM 1              | Set interrupt mode 1                             |
| ED 77  | NOP               | No Operation                                     |
| ED 78  | IN A,(C)          | Input from port C into A                         |
| ED 79  | OUT (C),A         | Output A to port C                               |
| ED 7A  | ADC HL,SP         | Add SP to HL with carry                          |
| ED 7B  | LD SP,(nn)        | Load SP from memory at address nn                |
| ED 7C  | NEG               | Negate A                                         |
| ED 7D  | RETN              | Return from interrupt                            |
| ED 7E  | IM 2              | Set interrupt mode 2                             |
| ED 7F  | NOP               | No Operation                                     |
| ED A0  | LDI               | Load and increment                               |
| ED A1  | CPI               | Compare and increment                            |
| ED A2  | INI               | Input and increment                              |
| ED A3  | OUTI              | Output and increment                             |
| ED A8  | LDD               | Load and decrement                               |
| ED A9  | CPD               | Compare and decrement                            |
| ED AA  | IND               | Input and decrement                              |
| ED AB  | OUTD              | Output and decrement                             |
| ED B0  | LDIR              | Load, increment and repeat                       |
| ED B1  | CPIR              | Compare, increment and repeat                    |
| ED B2  | INIR              | Input, increment and repeat                      |
| ED B3  | OTIR              | Output, increment and repeat                     |
| ED B8  | LDDR              | Load, decrement and repeat                       |
| ED B9  | CPDR              | Compare, decrement and repeat                    |
| ED BA  | INDR              | Input, decrement and repeat                      |
| ED BB  | OTDR              | Output, decrement and repeat                     |

### DD Prefix (IX Instructions)
| Byte   | Mnemonic          | Description                                      |
|--------|-------------------|--------------------------------------------------|
| DD 09  | ADD IX,BC         | Add BC to IX                                     |
| DD 19  | ADD IX,DE         | Add DE to IX                                     |
| DD 21  | LD IX,nn          | Load 16-bit immediate into IX                    |
| DD 22  | LD (nn),IX        | Store IX in memory at address nn                 |
| DD 23  | INC IX            | Increment IX                                     |
| DD 24  | INC IXH           | Increment IXH                                    |
| DD 25  | DEC IXH           | Decrement IXH                                    |
| DD 26  | LD IXH,n          | Load 8-bit immediate into IXH                    |
| DD 29  | ADD IX,IX         | Add IX to IX                                     |
| DD 2A  | LD IX,(nn)        | Load IX from memory at address nn                |
| DD 2B  | DEC IX            | Decrement IX                                     |
| DD 2C  | INC IXL           | Increment IXL                                    |
| DD 2D  | DEC IXL           | Decrement IXL                                    |
| DD 2E  | LD IXL,n          | Load 8-bit immediate into IXL                    |
| DD 34  | INC (IX+d)        | Increment value at memory IX+d                   |
| DD 35  | DEC (IX+d)        | Decrement value at memory IX+d                   |
| DD 36  | LD (IX+d),n       | Load 8-bit immediate into memory IX+d            |
| DD 39  | ADD IX,SP         | Add SP to IX                                     |
| DD 46  | LD B,(IX+d)       | Load value at memory IX+d into B                 |
| DD 4E  | LD C,(IX+d)       | Load value at memory IX+d into C                 |
| DD 56  | LD D,(IX+d)       | Load value at memory IX+d into D                 |
| DD 5E  | LD E,(IX+d)       | Load value at memory IX+d into E                 |
| DD 66  | LD H,(IX+d)       | Load value at memory IX+d into H                 |
| DD 6E  | LD L,(IX+d)       | Load value at memory IX+d into L                 |
| DD 70  | LD (IX+d),B       | Store B in memory at address IX+d                |
| DD 71  | LD (IX+d),C       | Store C in memory at address IX+d                |
| DD 72  | LD (IX+d),D       | Store D in memory at address IX+d                |
| DD 73  | LD (IX+d),E       | Store E in memory at address IX+d                |
| DD 74  | LD (IX+d),H       | Store H in memory at address IX+d                |
| DD 75  | LD (IX+d),L       | Store L in memory at address IX+d                |
| DD 77  | LD (IX+d),A       | Store A in memory at address IX+d                |
| DD 7E  | LD A,(IX+d)       | Load value at memory IX+d into A                 |
| DD 86  | ADD A,(IX+d)      | Add value at memory IX+d to A                    |
| DD 8E  | ADC A,(IX+d)      | Add value at memory IX+d with carry to A         |
| DD 96  | SUB (IX+d)        | Subtract value at memory IX+d from A             |
| DD 9E  | SBC A,(IX+d)      | Subtract value at memory IX+d with borrow from A |
| DD A6  | AND (IX+d)        | Logical AND value at memory IX+d with A          |
| DD AE  | XOR (IX+d)        | Logical XOR value at memory IX+d with A          |
| DD B6  | OR (IX+d)         | Logical OR value at memory IX+d with A           |
| DD BE  | CP (IX+d)         | Compare value at memory IX+d with A              |
| DD CB 06 | RLC (IX+d)      | Rotate value at memory IX+d left                 |
| DD CB 0E | RRC (IX+d)      | Rotate value at memory IX+d right                |
| DD CB 16 | RL (IX+d)       | Rotate value at memory IX+d left through carry   |
| DD CB 1E | RR (IX+d)       | Rotate value at memory IX+d right through carry  |
| DD CB 26 | SLA (IX+d)      | Shift value at memory IX+d left arithmetic       |
| DD CB 2E | SRA (IX+d)      | Shift value at memory IX+d right arithmetic      |
| DD CB 3E | SRL (IX+d)      | Shift value at memory IX+d right logical         |
| DD CB 46 | BIT 0,(IX+d)    | Test bit 0 of value at memory IX+d               |
| DD CB 4E | BIT 1,(IX+d)    | Test bit 1 of value at memory IX+d               |
| DD CB 56 | BIT 2,(IX+d)    | Test bit 2 of value at memory IX+d               |
| DD CB 5E | BIT 3,(IX+d)    | Test bit 3 of value at memory IX+d               |
| DD CB 66 | BIT 4,(IX+d)    | Test bit 4 of value at memory IX+d               |
| DD CB 6E | BIT 5,(IX+d)    | Test bit 5 of value at memory IX+d               |
| DD CB 76 | BIT 6,(IX+d)    | Test bit 6 of value at memory IX+d               |
| DD CB 7E | BIT 7,(IX+d)    | Test bit 7 of value at memory IX+d               |
| DD CB 86 | RES 0,(IX+d)    | Reset bit 0 of value at memory IX+d              |
| DD CB 8E | RES 1,(IX+d)    | Reset bit 1 of value at memory IX+d              |
| DD CB 96 | RES 2,(IX+d)    | Reset bit 2 of value at memory IX+d              |
| DD CB 9E | RES 3,(IX+d)    | Reset bit 3 of value at memory IX+d              |
| DD CB A6 | RES 4,(IX+d)    | Reset bit 4 of value at memory IX+d              |
| DD CB AE | RES 5,(IX+d)    | Reset bit 5 of value at memory IX+d              |
| DD CB B6 | RES 6,(IX+d)    | Reset bit 6 of value at memory IX+d              |
| DD CB BE | RES 7,(IX+d)    | Reset bit 7 of value at memory IX+d              |
| DD CB C6 | SET 0,(IX+d)    | Set bit 0 of value at memory IX+d                |
| DD CB CE | SET 1,(IX+d)    | Set bit 1 of value at memory IX+d                |
| DD CB D6 | SET 2,(IX+d)    | Set bit 2 of value at memory IX+d                |
| DD CB DE | SET 3,(IX+d)    | Set bit 3 of value at memory IX+d                |
| DD CB E6 | SET 4,(IX+d)    | Set bit 4 of value at memory IX+d                |
| DD CB EE | SET 5,(IX+d)    | Set bit 5 of value at memory IX+d                |
| DD CB F6 | SET 6,(IX+d)    | Set bit 6 of value at memory IX+d                |
| DD CB FE | SET 7,(IX+d)    | Set bit 7 of value at memory IX+d                |

### FD Prefix (IY Instructions)
| Byte   | Mnemonic          | Description                                      |
|--------|-------------------|--------------------------------------------------|
| FD 09  | ADD IY,BC         | Add BC to IY                                     |
| FD 19  | ADD IY,DE         | Add DE to IY                                     |
| FD 21  | LD IY,nn          | Load 16-bit immediate into IY                    |
| FD 22  | LD (nn),IY        | Store IY in memory at address nn                 |
| FD 23  | INC IY            | Increment IY                                     |
| FD 24  | INC IYH           | Increment IYH                                    |
| FD 25  | DEC IYH           | Decrement IYH                                    |
| FD 26  | LD IYH,n          | Load 8-bit immediate into IYH                    |
| FD 29  | ADD IY,IY         | Add IY to IY                                     |
| FD 2A  | LD IY,(nn)        | Load IY from memory at address nn                |
| FD 2B  | DEC IY            | Decrement IY                                     |
| FD 2C  | INC IYL           | Increment IYL                                    |
| FD 2D  | DEC IYL           | Decrement IYL                                    |
| FD 2E  | LD IYL,n          | Load 8-bit immediate into IYL                    |
| FD 34  | INC (IY+d)        | Increment value at memory IY+d                   |
| FD 35  | DEC (IY+d)        | Decrement value at memory IY+d                   |
| FD 36  | LD (IY+d),n       | Load 8-bit immediate into memory IY+d            |
| FD 39  | ADD IY,SP         | Add SP to IY                                     |
| FD 46  | LD B,(IY+d)       | Load value at memory IY+d into B                 |
| FD 4E  | LD C,(IY+d)       | Load value at memory IY+d into C                 |
| FD 56  | LD D,(IY+d)       | Load value at memory IY+d into D                 |
| FD 5E  | LD E,(IY+d)       | Load value at memory IY+d into E                 |
| FD 66  | LD H,(IY+d)       | Load value at memory IY+d into H                 |
| FD 6E  | LD L,(IY+d)       | Load value at memory IY+d into L                 |
| FD 70  | LD (IY+d),B       | Store B in memory at address IY+d                |
| FD 71  | LD (IY+d),C       | Store C in memory at address IY+d                |
| FD 72  | LD (IY+d),D       | Store D in memory at address IY+d                |
| FD 73  | LD (IY+d),E       | Store E in memory at address IY+d                |
| FD 74  | LD (IY+d),H       | Store H in memory at address IY+d                |
| FD 75  | LD (IY+d),L       | Store L in memory at address IY+d                |
| FD 77  | LD (IY+d),A       | Store A in memory at address IY+d                |
| FD 7E  | LD A,(IY+d)       | Load value at memory IY+d into A                 |
| FD 86  | ADD A,(IY+d)      | Add value at memory IY+d to A                    |
| FD 8E  | ADC A,(IY+d)      | Add value at memory IY+d with carry to A         |
| FD 96  | SUB (IY+d)        | Subtract value at memory IY+d from A             |
| FD 9E  | SBC A,(IY+d)      | Subtract value at memory IY+d with borrow from A |
| FD A6  | AND (IY+d)        | Logical AND value at memory IY+d with A          |
| FD AE  | XOR (IY+d)        | Logical XOR value at memory IY+d with A          |
| FD B6  | OR (IY+d)         | Logical OR value at memory IY+d with A           |
| FD BE  | CP (IY+d)         | Compare value at memory IY+d with A              |
| FD CB 06 | RLC (IY+d)      | Rotate value at memory IY+d left                 |
| FD CB 0E | RRC (IY+d)      | Rotate value at memory IY+d right                |
| FD CB 16 | RL (IY+d)       | Rotate value at memory IY+d left through carry   |
| FD CB 1E | RR (IY+d)       | Rotate value at memory IY+d right through carry  |
| FD CB 26 | SLA (IY+d)      | Shift value at memory IY+d left arithmetic       |
| FD CB 2E | SRA (IY+d)      | Shift value at memory IY+d right arithmetic      |
| FD CB 3E | SRL (IY+d)      | Shift value at memory IY+d right logical         |
| FD CB 46 | BIT 0,(IY+d)    | Test bit 0 of value at memory IY+d               |
| FD CB 4E | BIT 1,(IY+d)    | Test bit 1 of value at memory IY+d               |
| FD CB 56 | BIT 2,(IY+d)    | Test bit 2 of value at memory IY+d               |
| FD CB 5E | BIT 3,(IY+d)    | Test bit 3 of value at memory IY+d               |
| FD CB 66 | BIT 4,(IY+d)    | Test bit 4 of value at memory IY+d               |
| FD CB 6E | BIT 5,(IY+d)    | Test bit 5 of value at memory IY+d               |
| FD CB 76 | BIT 6,(IY+d)    | Test bit 6 of value at memory IY+d               |
| FD CB 7E | BIT 7,(IY+d)    | Test bit 7 of value at memory IY+d               |
| FD CB 86 | RES 0,(IY+d)    | Reset bit 0 of value at memory IY+d              |
| FD CB 8E | RES 1,(IY+d)    | Reset bit 1 of value at memory IY+d              |
| FD CB 96 | RES 2,(IY+d)    | Reset bit 2 of value at memory IY+d              |
| FD CB 9E | RES 3,(IY+d)    | Reset bit 3 of value at memory IY+d              |
| FD CB A6 | RES 4,(IY+d)    | Reset bit 4 of value at memory IY+d              |
| FD CB AE | RES 5,(IY+d)    | Reset bit 5 of value at memory IY+d              |
| FD CB B6 | RES 6,(IY+d)    | Reset bit 6 of value at memory IY+d              |
| FD CB BE | RES 7,(IY+d)    | Reset bit 7 of value at memory IY+d              |
| FD CB C6 | SET 0,(IY+d)    | Set bit 0 of value at memory IY+d                |
| FD CB CE | SET 1,(IY+d)    | Set bit 1 of value at memory IY+d                |
| FD CB D6 | SET 2,(IY+d)    | Set bit 2 of value at memory IY+d                |
| FD CB DE | SET 3,(IY+d)    | Set bit 3 of value at memory IY+d                |
| FD CB E6 | SET 4,(IY+d)    | Set bit 4 of value at memory IY+d                |
| FD CB EE | SET 5,(IY+d)    | Set bit 5 of value at memory IY+d                |
| FD CB F6 | SET 6,(IY+d)    | Set bit 6 of value at memory IY+d                |
| FD CB FE | SET 7,(IY+d)    | Set bit 7 of value at memory IY+d                |
