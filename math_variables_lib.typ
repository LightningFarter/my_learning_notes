#let current-chapter-title() = context {
    let head = query(heading.where(level: 1).before(here()))
    if head != () { head.last().body }
}

#let col-thm = blue
#let col-def = green.darken(15%)
#let col-ex  = orange
#let col-rem = gray
#let col-sol = teal

#let lightfill(c, body) = box(
    fill: luma(98%),
    stroke: 1pt + c,
    radius: 6pt,
    inset: 10pt,
    width: 100%,
    body,
)

#let c-ch  = counter("ch")
#let c-sch = counter("sch")
#let c-thm = counter("thm")
#let c-axm = counter("axm")
#let c-lem = counter("lem")
#let c-prp = counter("prp")
#let c-cor = counter("cor")
#let c-def = counter("def")
#let c-ex  = counter("ex")
#let c-exr = counter("exr")
#let c-pro = counter("pro")

#let make-env(kind, c: none, color: blue, title: none, body: content) = {
    if c != none { c.step() }

    layout(size => {
        let head = [
            *#kind*
            #if c != none {
                if c != c-pro {
                    context [#c-ch.display("1").#c-sch.display("1").#c.display("1")]
                }
                else {
                    context [#c.display("1")]
                }
            }
            #if title != none { [*-- #title*] }
        ]

        let inner = [
            #head
            \
            #body
        ]

        // Measure at the current available width.
        let probe = block(
            width: 100%,
            inset: (x: 10pt, y: 8pt),
            radius: 6pt,
            //   fill: color.lighten(85%),
            stroke: (paint: color.darken(20%), thickness: 0.6pt),
        )[ #inner ]

        let h = measure(probe, width: size.width).height
        let half = 50% * size.height

        // Only allow splitting if it's taller than half a page/container.
        let allow_split = h > half

        block(
            width: 100%,
            breakable: allow_split,
            inset: (x: 10pt, y: 8pt),
            radius: 6pt,
            //   fill: color.lighten(85%),
            stroke: (paint: color.darken(20%), thickness: 0.6pt),
        )[ #inner ]
    })
}


#let axiom(title: none, body) = make-env("Axiom", c: c-axm, color: col-thm, title: title, body: body)
#let theorem(title: none, body) = make-env("Theorem", c: c-thm, color: col-thm, title: title, body: body)
#let lemma(title: none, body) = make-env("Lemma", c: c-lem, color: col-thm, title: title, body: body)
#let proposition(title: none, body) = make-env("Proposition", c: c-prp, color: col-thm, title: title, body: body)
#let corollary(title: none, body) = make-env("Corollary", c: c-cor, color: col-thm, title: title, body: body)
#let definition(title: none, body) = make-env("Definition", c: c-def, color: col-def, title: title, body: body)
#let example(title: none, body) = make-env("Example", c: c-ex, color: col-ex, title: title, body: body)
#let remark(title: none, body) = block(lightfill(col-rem, [
    *Remark* #if title != none {[*-- #title*]}:

    #body
]))
#let exercise(title: none, body) = make-env("Exercise", c: c-exr, color: col-ex, title: title, body: body)
#let solution(title: none, show-solutions: true, body) = {
    if show-solutions {
        make-env("Solution", color: col-sol, title: title, body: body)
    } else { [] }
}
#let proof(body) = block(lightfill(col-rem, [
    *Proof.* #body
    #align(right)[□]
]))
#let todo(text) = block(lightfill(red, [*TODO:* #text]))
#let problem(title: none, body) = make-env("Problem", c: c-pro, color: col-ex, title: title, body: body)

#let axmtxt(id) = context [ Axiom #counter("ch").at(id).first().#counter("sch").at(id).first().#( counter("axm").at(id).first()+1 )]
#let thetxt(id) = context [ Theorem #counter("ch").at(id).first().#counter("sch").at(id).first().#( counter("thm").at(id).first()+1 )]
#let lemtxt(id) = context [ Lemma #counter("ch").at(id).first().#counter("sch").at(id).first().#( counter("lem").at(id).first()+1 )]
#let protxt(id) = context [ Proposition #counter("ch").at(id).first().#counter("sch").at(id).first().#( counter("prp").at(id).first()+1 )]
#let cortxt(id) = context [ Corollary #counter("ch").at(id).first().#counter("sch").at(id).first().#( counter("cor").at(id).first()+1 )]
#let deftxt(id) = context [ Definition #counter("ch").at(id).first().#counter("sch").at(id).first().#( counter("def").at(id).first()+1 )]
#let extxt(id) = context [ Example #counter("ch").at(id).first().#counter("sch").at(id).first().#(counter("ex").at(id).first()+1 )]
#let exetxt(id) = context [ Exercise #counter("ch").at(id).first().#counter("sch").at(id).first().#( counter("exr").at(id).first()+1 )]
#let protxt(id) = context [ Problem #counter("pro").at(id).first()]

#let axmref(id) = link(id, axmtxt(id))
#let theref(id) = link(id, thetxt(id))
#let lemref(id) = link(id, lemtxt(id))
#let proref(id) = link(id, protxt(id))
#let corref(id) = link(id, cortxt(id))
#let defref(id) = link(id, deftxt(id))
#let exref(id)  = link(id, extxt(id))
#let exeref(id) = link(id, exetxt(id))
#let proref(id) = link(id, protxt(id))

#let s0 = h(0.2cm)
#let h0 = h(0.5cm)
#let h1 = h(1cm)
#let h2 = h(1.5cm)
#let h3 = h(2cm)

#let suchthat = " such that "
#let mif = " if "
#let existsunique = $exists excl s0$
#let rank = "rank"
#let nullity = "nullity"
#let null = "null"
#let range = "range"
#let mlet = "let"
#let sign = "sign"
#let adj = "adj"
#let span = "span"
#let diag = "diag"
#let real = "Re"
#let ima = "Im"
#let GL = "GL"
#let inpd(x, y) = $lr(chevron.l #x | #y chevron.r)$
#let coim = "coim"
#let blank = "␣"
#let tenc(x) = $lr(chevron.l #x chevron.r)$
#let Union = $op(union.big, limits: #true)$
#let Inter = $op(inter.big, limits: #true)$
#let argmin = $op(arg min, limits: #true)$
#let argmax = $op(arg max, limits: #true)$
#let One = $bb(1)$
#let card(x) = $"#"(#x)$