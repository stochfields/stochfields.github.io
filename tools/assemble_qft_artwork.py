#!/usr/bin/env python3
"""Keep the original QFT diagrams' vector information over painted backgrounds.

The assembled SVG is the web version: its labels and mathematical notation
remain vector elements.  A matching PNG is also rendered for native TeXmacs,
whose SVG converter cannot process the embedded painted background.  Original
vector diagrams and source artwork remain untouched.
"""

import base64
import copy
from pathlib import Path
import shutil
import subprocess
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
ASSETS = ROOT / "resources/qft-eqft"
NAMES = ("wick-os-bridge", "os-positivity", "markov-specification", "markov-segal-gluing")
NS = "http://www.w3.org/2000/svg"
ET.register_namespace("", NS)


def tag(name):
    return f"{{{NS}}}{name}"


def vector_information(element, name):
    """Retain text, its group transforms, and the essential arrow paths."""
    kind = element.tag.rsplit("}", 1)[-1]
    if kind == "text":
        result = copy.deepcopy(element)
        for node in result.iter():
            color = node.get("fill", "")
            if color in ("#ffffff", "#dce7ee"):
                node.set("fill", "#263e50")
            elif color == "#e9c994":
                node.set("fill", "#8b5d24")
            elif color == "#64748b":
                node.set("fill", "#496779")
        # A fine paper-coloured halo keeps text clear over watercolour washes.
        result.set("paint-order", "stroke fill")
        result.set("stroke", "#fcf8f1")
        result.set("stroke-width", "2")
        result.set("stroke-opacity", "0.8")
        result.set("stroke-linejoin", "round")
        text = "".join(result.itertext())
        if name == "wick-os-bridge" and text in ("Lorentzian QFT", "Euclidean QFT"):
            result.set("y", "142")
        if name == "wick-os-bridge" and text in ("real time t", "imaginary time τ"):
            result.set("y", "165")
        if name == "markov-specification" and text.startswith(("outside information", "resampling a smaller")):
            result.set("font-size", "16.5")
        if name == "os-positivity" and text.startswith("positive-time shifts"):
            result.set("y", "433")
        if name == "os-positivity" and text == "physical Hilbert space H":
            result.set("y", "398")
        if name == "markov-segal-gluing":
            caption_y = {"inside ⊥ outside": "475", "conditional on the boundary germ": "501",
                         "Z(M2 ∘ M1) = Z(M2) Z(M1)": "465",
                         "integrate over the shared boundary data": "498"}
            if text in caption_y:
                result.set("y", caption_y[text])
        return result
    if kind == "path" and element.get("marker-end"):
        result = copy.deepcopy(element)
        if name == "wick-os-bridge" and result.get("d") == "M440 238 C530 190 670 190 760 238":
            result.set("d", "M440 260 C530 212 670 212 760 260")
        if name == "os-positivity":
            if result.get("d") == "M235 190 L235 306":
                result.set("d", "M255 190 L255 292")
            arrows = {"M197 112 L197 173": "M197 132 L197 153", "M197 300 L197 361": "M197 296 L197 317"}
            if result.get("d") in arrows:
                result.set("d", arrows[result.get("d")])
                result.set("stroke-width", "2")
        return result
    if kind in ("svg", "g"):
        result = ET.Element(tag("g"), dict(element.attrib) if kind == "g" else {})
        for child in element:
            kept = vector_information(child, name)
            if kept is not None:
                result.append(kept)
        if len(result):
            if name == "os-positivity":
                if result.get("transform") == "translate(155 82)":
                    result.set("transform", "translate(175 82)")
                elif result.get("transform") == "translate(155 329)":
                    result.set("transform", "translate(175 316)")
            return result
    return None


def assemble(name):
    original = ET.parse(ASSETS / f"{name}.svg").getroot()
    result = ET.Element(original.tag, dict(original.attrib))
    for element in original:
        if element.tag in (tag("title"), tag("desc"), tag("defs")):
            result.append(copy.deepcopy(element))
    _, _, width, height = original.get("viewBox").split()
    # TeXmacs' SVG converter needs an intrinsic size; a viewBox alone is not
    # sufficient even though web browsers infer the intended aspect ratio.
    result.set("width", width)
    result.set("height", height)
    artwork = base64.b64encode((ASSETS / f"{name}-artwork.png").read_bytes()).decode("ascii")
    ET.SubElement(result, tag("image"), {
        "width": width, "height": height, "preserveAspectRatio": "none",
        "href": "data:image/png;base64," + artwork,
    })
    result.append(vector_information(original, name))
    # Guard against accidentally dropping or changing scientific content.
    texts = lambda root: ["".join(node.itertext()) for node in root.iter(tag("text"))]
    assert texts(original) == texts(result), name
    svg_path = ASSETS / f"{name}-artistic.svg"
    png_path = ASSETS / f"{name}-artistic.png"
    ET.ElementTree(result).write(svg_path, encoding="utf-8", xml_declaration=True)
    converter = shutil.which("rsvg-convert")
    if converter is None:
        raise RuntimeError(
            "rsvg-convert is required to create the native TeXmacs fallback"
        )
    subprocess.run(
        [converter, "--output", str(png_path), str(svg_path)],
        check=True,
    )
    print(f"Assembled {name}: {len(texts(result))} exact vector text elements")


if __name__ == "__main__":
    for name in NAMES:
        assemble(name)
