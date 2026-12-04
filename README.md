# Printed Assembly Validator

A parametric parts library for an airborne magnetometer platform — and the validator it needs:
**a tool that proves a printed assembly can actually be put together.**

MIT licensed. OpenSCAD plus Python. Renders and checks locally; nothing here needs a network.

## The problem

A part can be geometrically valid, render perfectly, slice perfectly and print perfectly — and be
impossible to assemble. No tool in the chain tells you. The CAD is happy, the slicer is happy, and you
find out at the bench with the part in your hand.

This is not hypothetical. From the post-mortem in `docs/drone-2/parts/tail stabalizer and battery pack/README.md`,
after a clamp reached **revision five**:

> rev 5 was one part with a side-split collar … and brass heat-set inserts in the lower lip.
> **That part cannot be assembled.** The insert pocket's mouth faces *into* the pinch slot — from
> above it is covered by the upper lip, which offers only a 3.4 mm bolt hole, and from below the cage
> deck sits 2.1 mm under the lip. **There is no path for a heat-set tool from any direction.** The
> flaw is intrinsic to "insert pocket faces a pinch slot"; no amount of local relief fixes it.

Five revisions, each one rendered and reviewed, before anyone noticed. The failure is not in the
geometry of any single part — every surface is sound. It is in the *negative* space: whether a driver,
a hex key or a heat-set tool can reach each fastener along some approach path, and whether the pieces
can be brought together in any order at all.

## What makes it hard

Checking "do these solids overlap" is easy. The real question is a reachability problem:

- **Tool access** is a swept-volume test, not a point test. A driver needs a clear corridor of its own
  diameter and working length along an approach vector, through CSG geometry that may be an
  intersection of half a dozen operations.
- **The approach vector is not given.** The tool may come from any direction; proving a fastener is
  unreachable means proving *no* direction works, which is a search, not a lookup.
- **Assembly order matters.** Parts that can all be placed individually may have no valid sequence —
  the question is whether some ordering exists, which is a search over permutations with geometric
  constraints at each step.
- **Parametric means the answer changes with the parameters.** A clamp that assembles at 22 mm bore may
  not at 25 mm. The validator has to run over the parameter space, not one instance.
- **Fasteners are not the only consumers of space.** Heat-set inserts need an insertion axis *and* a
  flat bench reference; bolts need both a head corridor and a nut-side corridor.

## The bar

The oracle is unusual here and it is the reason this is checkable: **these parts were physically
built.** Roughly a hundred of them were printed, fitted and bolted to two airframes over three years,
and at least one was proven unbuildable by hand, in writing, with the reason recorded.

> Against a corpus of assemblies with known verdicts — including the rev-5 clamp that provably could
> not be assembled and the rev-6 split that could — the validator reproduces every verdict, names the
> blocked fastener and the obstructing geometry, and raises **no false "unbuildable"** on any part that
> was successfully assembled in practice.

A validator that rejects everything is useless, so both error directions are measured: missed
unbuildable parts, and false alarms on parts that went together fine.

## What is here today

Three years of parametric design for two airframes — an ARRIS M900 quadcopter and an EFT E616P
hexacopter — carrying a fluxgate magnetometer, a data logger and a radar altimeter.

| | Count |
|---|---|
| OpenSCAD sources | 139 files, **62,904 lines** |
| Python tooling | 17 files, including three Voronoi lattice generators for numerically justified lightweighting |
| Engineering documents | the design bible, the versioning house rule, and two part post-mortems |

Two constraints shape every part, and both are candidates for machine checking:

**Magnetic hygiene.** The sensor must sit far from anything ferrous, so there is a hard materials
whitelist — carbon fibre, aluminium, brass, nylon, PETG. No steel, no zinc-plated hardware, no ferrous
fasteners anywhere near the payload. The rule reaches as far as the slicer profile, which forbids
iron-filled filaments.

**No drilling.** Every joint is a pinch clamp or uses an existing hole. No carbon tube is ever drilled,
so parts attach through factory vent slots and slit pinch sockets with brass heat-set inserts — which
is precisely why tool access is the binding constraint and why rev 5 failed the way it did.

**And a house rule born of the same class of failure**, from `docs/drone-2/VERSIONING.md`:

> No part and no page leaves this folder tree without its revision number on it. Two revisions of the
> same clamp are indistinguishable once they are off the printer, and that has already cost us a bench
> session.

## Planned work

1. **Corpus and harness** — the built assemblies with recorded verdicts, and a runner that scores the
   validator against them.
2. **Geometry extraction from the mesh** — detect cylindrical pockets, their axes, diameters and
   depths directly from the committed meshes, rather than trusting hand annotation. This is a real
   sub-problem, not plumbing: a pocket is a cylindrical void whose axis has to be recovered from
   triangles, and distinguishing an insert pocket from a bolt clearance hole or a lightening cut is
   the whole job. The hand-authored features for the adjudicated pair exist so the solver has input
   on day one and so the detector has something to be scored against.
3. **Tool-access solver** — swept-volume reachability per fastener over candidate approach vectors,
   reporting the blocking geometry when none exists.
4. **Assembly-order search** — does any valid sequence exist, and if not, which pair of parts makes it
   impossible.
5. **Parameter sweeps** — the verdict across the parameter range, not a single instance.
6. **Materials check** — the magnetic-hygiene whitelist enforced mechanically instead of by memory.

## Scope

Nothing here involves AI, security, biology, real personal data or a live system. It is geometry,
printed plastic and a bench.

## Ownership

AuPt Industries LLC is my own company. Every part here was designed, printed and fitted by me for my
own airframes. No employer, client, partner or third party has any claim on these designs or this
code, and none of it is under an NDA.

## Licence

MIT — see `LICENSE`. Build outputs (STL, 3MF), vendor datasheets and photographs are not included;
this repository holds source only.
