#!/usr/bin/env python3
"""
Automated OOXML structural, hygiene, and speaker-notes auditor for PPTX decks.

Usage:
  python3 ooxml_audit.py deck.pptx \
    --expect-slides 29 \
    --expect-notes \
    --forbid-leak "旧实验室名称" "旧作者" \
    --forbid-note-term "左图" "右图" "ΔH"
"""

import argparse
import posixpath
import re
import sys
import xml.etree.ElementTree as ET
import zipfile


def resolve_target(rels_path: str, target: str) -> str:
    # ppt/slides/_rels/slide1.xml.rels -> base dir is ppt/slides
    rels_dir = posixpath.dirname(rels_path)
    base_dir = posixpath.dirname(rels_dir) if posixpath.basename(rels_dir) == "_rels" else rels_dir
    return posixpath.normpath(posixpath.join(base_dir, target))


def extract_text(xml_bytes: bytes) -> str:
    ns = {"a": "http://schemas.openxmlformats.org/drawingml/2006/main"}
    root = ET.fromstring(xml_bytes)
    paras = []
    for p in root.findall(".//a:p", ns):
        txt = "".join(t.text or "" for t in p.findall(".//a:t", ns))
        if txt:
            paras.append(txt)
    return "\n".join(paras)


def audit_pptx(args) -> int:
    errors = []
    with zipfile.ZipFile(args.pptx, "r") as z:
        names = set(z.namelist())

        # 1. XML well-formedness across all .xml / .rels
        xml_files = sorted(n for n in names if n.endswith(".xml") or n.endswith(".rels"))
        for fn in xml_files:
            try:
                ET.fromstring(z.read(fn))
            except Exception as e:
                errors.append(f"Malformed XML: {fn}: {e}")

        # 2. Broken internal relationships
        broken_rels = []
        for fn in sorted(n for n in names if n.endswith(".rels")):
            root = ET.fromstring(z.read(fn))
            for rel in root:
                if rel.attrib.get("TargetMode") == "External":
                    continue
                tgt = rel.attrib.get("Target", "")
                if not tgt or tgt.startswith("http"):
                    continue
                resolved = resolve_target(fn, tgt).lstrip("/")
                if resolved not in names:
                    broken_rels.append((fn, tgt, resolved))
        if broken_rels:
            errors.append(f"Broken rels ({len(broken_rels)}): {broken_rels[:5]}")

        # 3. Stale [Content_Types].xml Overrides
        stale_ct = []
        if "[Content_Types].xml" in names:
            ct_root = ET.fromstring(z.read("[Content_Types].xml"))
            for el in ct_root:
                if el.tag.endswith("Override"):
                    part = el.attrib.get("PartName", "").lstrip("/")
                    if part and part not in names:
                        stale_ct.append(part)
        if stale_ct:
            errors.append(f"Stale Content_Types overrides ({len(stale_ct)}): {stale_ct[:5]}")

        # 4. Slide & Notes counts
        slides = sorted(
            (n for n in names if re.fullmatch(r"ppt/slides/slide\d+\.xml", n)),
            key=lambda s: int(re.search(r"\d+", s).group()),
        )
        notes = sorted(
            (n for n in names if re.fullmatch(r"ppt/notesSlides/notesSlide\d+\.xml", n)),
            key=lambda s: int(re.search(r"\d+", s).group()),
        )
        if args.expect_slides is not None and len(slides) != args.expect_slides:
            errors.append(f"Slide count mismatch: got {len(slides)}, expected {args.expect_slides}")
        if args.expect_notes and len(notes) != len(slides):
            errors.append(f"Notes count mismatch: {len(notes)} notes vs {len(slides)} slides")

        # 5. Global residual template leaks
        for leak in args.forbid_leak:
            hits = [n for n in xml_files if leak in z.read(n).decode("utf-8", "ignore")]
            if hits:
                errors.append(f"Residual leak {leak!r} found in: {hits}")

        # 6. Forbidden slide terms
        for term in args.forbid_slide_term:
            hits = [n for n in slides if term in extract_text(z.read(n))]
            if hits:
                errors.append(f"Forbidden slide term {term!r} found in: {hits}")

        # 7. Forbidden speaker-note terms + note character statistics
        tot_note_zh = 0
        for term in args.forbid_note_term:
            hits = [n for n in notes if term in extract_text(z.read(n))]
            if hits:
                errors.append(f"Forbidden note term {term!r} found in: {hits}")

        for nf in notes:
            txt = extract_text(z.read(nf))
            # Exclude 【建议时长...】 header line and trailing slide-number line from speech char count
            body_lines = [
                ln for ln in txt.splitlines()
                if not ln.startswith("【建议时长") and not ln.strip().isdigit()
            ]
            tot_note_zh += len(re.findall(r"[\u4e00-\u9fff]", "".join(body_lines)))

    print("=== OOXML AUDIT SUMMARY ===")
    print(f"File:          {args.pptx}")
    print(f"Slides:        {len(slides)}")
    print(f"Notes slides:  {len(notes)} (spoken body: {tot_note_zh} zh chars, ~{tot_note_zh / args.pace:.1f} min @ {args.pace:.0f} zh/min)")
    print(f"XML checked:   {len(xml_files)} files")
    if errors:
        print("STATUS: FAIL")
        for err in errors:
            print(f"  - {err}")
        return 1
    print("STATUS: ALL CHECKS PASSED!")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(description="Audit a built PPTX deck for OOXML and content hygiene.")
    parser.add_argument("pptx", help="Path to the .pptx file")
    parser.add_argument("--expect-slides", type=int, default=None, help="Expected number of slides")
    parser.add_argument("--expect-notes", action="store_true", help="Assert every slide has a native notesSlide")
    parser.add_argument("--forbid-leak", nargs="*", default=[], help="Strings forbidden anywhere in XML")
    parser.add_argument("--forbid-slide-term", nargs="*", default=[], help="Terms forbidden in slide text")
    parser.add_argument("--forbid-note-term", nargs="*", default=[], help="Terms forbidden in speaker notes")
    parser.add_argument("--pace", type=float, default=235.0, help="Chinese chars/min speaking pace for duration estimate")
    return audit_pptx(parser.parse_args())


if __name__ == "__main__":
    sys.exit(main())
