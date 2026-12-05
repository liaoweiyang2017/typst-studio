#set page(width: 350pt, height: auto, margin: 15pt)
#set text(size: 12pt)
#set par(leading: 2pt)
NormalTop \
NormalMiddle A fraction $(a^2 + 1)/(b^2 + 2)$ in text \
NormalBottom

LargeTop \
LargeMiddle A fraction #text(top-edge: "bounds", bottom-edge: "bounds")[$display((a^2 + 1)/(b^2 + 2))$] in text \
LargeBottom

Use the Typeset menu to insert a large inline fraction in a paragraph.
Edit the numerator and denominator inside #raw("display(...)").
