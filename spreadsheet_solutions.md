# Spreadsheet Solutions

Use VLOOKUP or INDEX MATCH to map ticket_created_at.
=VLOOKUP(A2, ticket!E:B, 4, FALSE)

Same Day Column
=IF(INT(B2)=INT(C2),"Yes","No")

Same Hour Column
=IF(AND(INT(B2)=INT(C2),HOUR(B2)=HOUR(C2)),"Yes","No")

Outlet-wise Count
COUNTIFS