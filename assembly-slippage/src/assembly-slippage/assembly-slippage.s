.equ TOKEN_ACCOUNT_BALANCE, 0x00a0
.equ TOKEN_ACCOUNT_DATA_LEN, 0x0058
.equ MINIMUM_BALANCE, 0x2910


.globl entrypoint
entrypoint:
  ldxdw r3, [r1+MINIMUM_BALANCE]      // Get amount from IX data
  ldxdw r5, [r1+TOKEN_ACCOUNT_DATA_LEN]
  add64 r3, r5
  ldxdw r4, [r1+TOKEN_ACCOUNT_BALANCE] // Get balance from token account
  jge r4, r3, end         // Skip to exit if balance is valid
  lddw r1, e              // Load error message address
  lddw r2, 17             // Load length of error message  
  call sol_log_           // Log out error message
  lddw r0, 1              // Return error code 1

end:
  exit
  
.rodata
    e: .ascii "Slippage exceeded"