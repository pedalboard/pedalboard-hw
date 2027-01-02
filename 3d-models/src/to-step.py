# SPDX-License-Identifier: CERN-OHL-P-2.0
"""Convert the OpenSCAD models in this folder to STEP files with colors.

Run it with "make models" in the main folder. Needs OpenSCAD and FreeCAD.

Every top level color() block in a model becomes one part with that color.
"""

import glob
import os
import re
import subprocess
import tempfile

import FreeCAD
import importCSG
import Part

SRC = os.environ["MODEL_SRC"]


def color_blocks(csg):
    """Return (color, text) for each top level color() block."""
    return [
        (tuple(float(c) for c in m[1].split(",")[:3]), m[2])
        for m in re.finditer(r"^color\(\[([^\]]*)\]\) \{\n(.*?)^\}", csg, re.M | re.S)
    ]


def solids(csg, folder):
    """Build the solids of one block."""
    path = os.path.join(folder, "part.csg")
    with open(path, "w") as f:
        f.write(csg)
    doc = importCSG.open(path) or FreeCAD.ActiveDocument
    doc.recompute()
    shapes = [o.Shape.copy() for o in doc.Objects if not o.InList and o.Shape.Solids]
    FreeCAD.closeDocument(doc.Name)
    shape = shapes[0].multiFuse(shapes[1:]).removeSplitter() if len(shapes) > 1 else shapes[0]
    assert shape.isValid()
    return shape.Solids


def add_colors(path, colors):
    """Write one color per solid into the STEP file."""
    with open(path) as f:
        text = f.read()
    breps = re.findall(r"^#(\d+) = MANIFOLD_SOLID_BREP", text, re.M)
    assert len(breps) == len(colors), path
    context = re.search(r"^#(\d+) = \( ?GEOMETRIC_REPRESENTATION_CONTEXT", text, re.M)[1]
    n = max(int(i) for i in re.findall(r"^#(\d+) =", text, re.M))
    lines, styled = [], []
    for brep, (r, g, b) in zip(breps, colors):
        lines += [
            f"#{n + 1} = COLOUR_RGB('',{r},{g},{b});",
            f"#{n + 2} = FILL_AREA_STYLE_COLOUR('',#{n + 1});",
            f"#{n + 3} = FILL_AREA_STYLE('',(#{n + 2}));",
            f"#{n + 4} = SURFACE_STYLE_FILL_AREA(#{n + 3});",
            f"#{n + 5} = SURFACE_SIDE_STYLE('',(#{n + 4}));",
            f"#{n + 6} = SURFACE_STYLE_USAGE(.BOTH.,#{n + 5});",
            f"#{n + 7} = PRESENTATION_STYLE_ASSIGNMENT((#{n + 6}));",
            f"#{n + 8} = STYLED_ITEM('color',(#{n + 7}),#{brep});",
        ]
        n += 8
        styled.append(f"#{n}")
    lines.append(
        f"#{n + 1} = MECHANICAL_DESIGN_GEOMETRIC_PRESENTATION_REPRESENTATION('',({','.join(styled)}),#{context});"
    )
    head, tail = text.rsplit("ENDSEC;", 1)
    # no date, so that the file only changes when the model does
    head = re.sub(r"(FILE_NAME\('[^']*',')[^']*'", r"\g<1>2027-01-01T00:00:00'", head)
    with open(path, "w") as f:
        f.write(head + "\n".join(lines) + "\nENDSEC;" + tail)


for scad in sorted(glob.glob(os.path.join(SRC, "*.scad"))):
    name = os.path.splitext(os.path.basename(scad))[0]
    with tempfile.TemporaryDirectory() as tmp:
        csg = os.path.join(tmp, name + ".csg")
        subprocess.run(["openscad", "-o", csg, scad], check=True, capture_output=True)
        with open(csg) as f:
            blocks = color_blocks(f.read())
        parts = [(s, c) for c, text in blocks for s in solids(text, tmp)]
        shape = Part.makeCompound([s for s, _ in parts])
        out = os.path.join(SRC, "..", name + ".step")
        shape.exportStep(out)
        add_colors(out, [c for _, c in parts])
        b = shape.BoundBox
        box = " ".join(f"{v:.2f}" for v in (b.XMin, b.XMax, b.YMin, b.YMax, b.ZMin, b.ZMax))
        print(f"{name}: {len(parts)} parts, {box}", flush=True)
