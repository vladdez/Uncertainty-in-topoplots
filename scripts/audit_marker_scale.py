"""Audit illustration: ring size in the uncertainty-markers design vs. a size proportional to SE.

Survey code (individual_uncert.jl, plot_markers): diameter = 10 + 30 * (SE - min) / (max - min) px,
line width = 0.25 * diameter. Usage: python marker_scale.py SE_MIN SE_MAX OUT.png
"""
import sys
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import Circle

se_min, se_max, out = float(sys.argv[1]), float(sys.argv[2]), sys.argv[3]
se = np.linspace(se_min, se_max, 5)
d_ours = 10 + 30 * (se - se_min) / (se_max - se_min)
d_prop = 40 * se / se_max                       # same largest ring, diameter proportional to SE
rows = [
    (f"Survey stimuli: rings scaled from the smallest to the largest SE\n"
     f"SE {se_max / se_min:.1f}× larger → ring {d_ours[-1] / d_ours[0]:.0f}× wider, line {d_ours[-1] / d_ours[0]:.0f}× thicker",
     d_ours, 0.25 * d_ours, (178 / 255, 34 / 255, 34 / 255)),
    (f"Proportional to SE, for comparison\n"
     f"SE {se_max / se_min:.1f}× larger → ring {d_prop[-1] / d_prop[0]:.1f}× wider, same line width",
     d_prop, np.full(5, 0.25 * 10), (0, 110 / 255, 60 / 255)),
]

plt.rcParams.update({"font.size": 12})
fig, axes = plt.subplots(2, 1, figsize=(7.5, 4.4), dpi=200)
for ax, (title, d, lw, col) in zip(axes, rows):
    ax.set_xlim(0, 5 * 60)
    ax.set_ylim(-28, 30)
    ax.set_aspect("equal")
    ax.axis("off")
    for i, (di, lwi) in enumerate(zip(d, lw)):
        cx = 30 + 60 * i
        # line width in px -> points at 72/200 scale is not needed: draw in data units (1 unit = 1 px)
        ax.add_patch(Circle((cx, 8), di / 2, fill=False, lw=0, ec="none"))
        ring = Circle((cx, 8), di / 2 - lwi / 2, fill=False, ec="black")
        ring.set_linewidth(lwi * 72 / 200 * 2)  # approximate px -> pt at the saved size
        ax.add_patch(ring)
        ax.text(cx, -24, f"{se[i]:.1f}", ha="center", va="bottom", fontsize=11)
    ax.set_title(title, loc="left", fontsize=12, color=col, fontweight="bold")
axes[1].text(-6, -24, "SE [µV]", ha="right", va="bottom", fontsize=11)
fig.tight_layout()
fig.savefig(out, facecolor="white")
print(out)
