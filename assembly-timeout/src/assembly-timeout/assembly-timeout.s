.equ MAX_SLOT_HEIGHT, 0x2898
.equ CURRENT_SLOT_HEIGHT, 0x0060

.globl e
e:
  ldxdw r2, [r1+MAX_SLOT_HEIGHT] // store target slot height
  ldxdw r1, [r1+CURRENT_SLOT_HEIGHT]
  jle r1, r2, end // If r1 (current slot height) <= r2 (max slot height) skip the lddw
  lddw r0, 1
end:
  exit