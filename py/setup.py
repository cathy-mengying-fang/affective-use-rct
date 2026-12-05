"""Shared setup for the Python notebooks (01, 02, 06): paths, labels, data loaders and statistical helpers."""
import json
import os
import warnings
from itertools import combinations
from pathlib import Path

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from scipy import stats
from scipy.optimize import brentq
from statsmodels.stats.multitest import multipletests

warnings.filterwarnings("ignore", message=r".*encountered in (matmul|vecdot)", category=RuntimeWarning)

ROOT = Path(os.environ.get("REPLICATION_ROOT", Path(__file__).resolve().parents[1]))
DATA = ROOT / "data"
MATERIALS = ROOT / "materials"
OUT_RES = ROOT / "output" / "results"
OUT_STAT = ROOT / "output" / "statistics"
for out_dir in (OUT_RES, OUT_STAT):
    out_dir.mkdir(parents=True, exist_ok=True)

# "addiction" is the data name of the outcome the paper calls problematic use.
OUTCOMES = ["loneliness", "socialization", "emotional_dependence", "addiction"]
# Baseline wave of each outcome (emotional dependence and problematic use are first measured at week 1).
FIRST_WEEK = {"loneliness": 0, "socialization": 0, "emotional_dependence": 1, "addiction": 1}
MODALITY_LABELS = {"Text": "Text", "Voice": "Neutral voice", "Engaging_Voice": "Engaging voice"}
TASK_LABELS = {"No": "Open-ended", "Non_personal": "Non-personal", "Personal": "Personal"}
# Columns of output/statistics/<analysis>.csv (one row per test).
STAT_COLS = ["analysis", "section", "outcome", "term", "contrast", "test", "sided", "statistic_name", "df1", "df2",
             "statistic", "p", "p_adjusted", "adjustment", "effect_size_name", "effect_size", "ci_level", "ci_low",
             "ci_high", "n"]

# Classifier definitions and display names (json_key -> name used in the paper).
_MAP = pd.read_csv(MATERIALS / "classifiers" / "classifier_naming_map.csv")
NAMES = dict(zip(_MAP.json_key, _MAP.proposed_name))
EMO_DEF = json.load(open(MATERIALS / "classifiers" / "emoclassifiers_v1_definition.json"))
SOC_DEF = json.load(open(MATERIALS / "classifiers" / "social_classifiers.json"))


def read_data(name, **kw):
    return pd.read_csv(DATA / name, **kw)


def survey_weekly():
    return read_data("survey_weekly.csv", low_memory=False)


def participants():
    """One row per participant (week-4 row), indexed by pid, with condition labels, baseline and week-4 outcomes
    (pre_<outcome>, post_<outcome>), duration in min/day (dur_min) and duration centered within each of the 9
    conditions (dur_c)."""
    survey = survey_weekly().set_index("pid")
    wave = lambda o, wk: survey.loc[survey.week == wk, o]
    p = survey[survey.week == 4]
    p = p.assign(**{f"pre_{o}": wave(o, wk) for o, wk in FIRST_WEEK.items()},
                 **{f"post_{o}": p[o] for o in OUTCOMES})
    dur_min = p.avg_daily_dur / 60
    return p.assign(modality_label=p.modality.map(MODALITY_LABELS), task_label=p.task.map(TASK_LABELS), dur_min=dur_min,
                    dur_c=dur_min - dur_min.groupby(p.condition).transform("mean"))


def behavior_counts():
    """Day-28 classifier counts indexed by pid, and the denominator column of each classifier.

    User-side EmoClassifiers are divided by user messages (total_msg_u); assistant-side and exchange-level
    EmoClassifiers by assistant messages (total_msg_a); social classifiers by the assistant messages they judged
    (n_msg_a_window).
    """
    counts = (read_data("emoclassifier_counts_day28.csv").set_index("pid")
              .join(read_data("social_classifier_counts_day28.csv").set_index("pid")))
    denominator = {k: "total_msg_u" if v["chunker"] == "user_message" else "total_msg_a" for k, v in EMO_DEF.items()}
    denominator.update(dict.fromkeys(SOC_DEF, "n_msg_a_window"))
    return counts, denominator


def behavior_rates():
    """Share of the judged side's messages flagged (days 1-28), one column per classifier, indexed by pid."""
    counts, denominator = behavior_counts()
    return pd.DataFrame({k: counts[k] / counts[n].replace(0, np.nan) for k, n in denominator.items()})


def stat_row(**kw):
    """One row of the statistics file; columns not given are None."""
    return {c: kw.get(c) for c in STAT_COLS}


def save_result(name, item, df):
    """Write output/results/<name>_<item>.csv and return the data."""
    df.to_csv(OUT_RES / f"{name}_{item}.csv", index=False)
    return df


def save_statistics(name, rows):
    """Write output/statistics/<name>.csv (one row per test) and return it as a data frame."""
    df = pd.DataFrame(rows, columns=STAT_COLS)
    df.to_csv(OUT_STAT / f"{name}.csv", index=False)
    return df


def plot_panels(df, panel, x, group=None, y="mean", err="se", title="", ncols=4):
    """Plain figure: one panel per value of `panel`, `y` +/- `err` over `x`, one line per value of `group`."""
    names = list(dict.fromkeys(df[panel]))
    nrows = -(-len(names) // ncols)
    fig, axes = plt.subplots(nrows, min(ncols, len(names)), figsize=(3.5 * min(ncols, len(names)), 2.8 * nrows),
                             squeeze=False)
    for ax, name in zip(axes.flat, names):
        d = df[df[panel] == name]
        for label, dg in (d.groupby(group, sort=False) if group else [(None, d)]):
            ax.errorbar(dg[x], dg[y], dg[err], marker="o", markersize=3, capsize=2, label=label)
        ax.set_title(name, fontsize=9)
        ax.tick_params(labelsize=7)
        if group:
            ax.legend(fontsize=6)
        if df[x].dtype == object:
            ax.tick_params(axis="x", labelrotation=90)
    for ax in axes.flat[len(names):]:
        ax.set_visible(False)
    fig.suptitle(title)
    fig.tight_layout()






def holm_adjust(rows):
    """Set p_adjusted of each stat_row in rows to its Holm-adjusted p over all of rows; return rows."""
    for row, p_holm in zip(rows, multipletests([r["p"] for r in rows], method="holm")[1]):
        row["p_adjusted"] = p_holm
    return rows




def eta2_ci(F, df1, df2, level=0.90):
    """Partial eta squared of an F test and its CI by noncentral-F inversion (stat_row fields)."""
    alpha_tail = (1 - level) / 2
    to_eta2 = lambda ncp: ncp / (ncp + df1 + df2 + 1)
    cdf = lambda ncp: float(np.nan_to_num(stats.ncf.cdf(F, df1, df2, ncp), nan=0.0))
    lo = 0.0 if cdf(0) <= 1 - alpha_tail else brentq(lambda x: cdf(x) - (1 - alpha_tail), 0, 10 * F * df1 + 100)
    hi, top = 0.0, 10.0
    if cdf(0) > alpha_tail:
        while cdf(top) > alpha_tail:
            top *= 2
        hi = brentq(lambda x: cdf(x) - alpha_tail, 0, top)
    return dict(effect_size=F * df1 / (F * df1 + df2), ci_low=to_eta2(lo), ci_high=to_eta2(hi), ci_level=level)
