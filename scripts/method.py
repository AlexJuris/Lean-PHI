"""Research instructions shared by the CLI, draft generator and offline reader."""

QUESTION = "哲学家声称能够从这些前提推出这个结论，他真的推出来了吗？"
VERDICTS = ("可推出", "不能推出", "前提冲突", "作者自举反例", "尚未判定", "读者追问")


def argument_text(unit):
    """A proposed textual step is a target for checking, never a finding."""
    if "argument" not in unit:
        return "先在原文中定位作者实际作出的推断。若只有读者的追问，勿把它算作原典缺口。"
    arg = unit["argument"]
    return "\n".join(["待核原文推断（节述）",
                      *(f"P{i}　{p}" for i, p in enumerate(arg["premises"], 1)),
                      f"C　{arg['conclusion']}", "先逐条核对归属和强度，再检验这一步。"])


STEPS = (
    "忠实提取原典明确给出的前提和结论。",
    "不预先补充任何用于挽救论证的假设。",
    "优先寻找矛盾、反例、循环论证、概念偷换和缺失前提。",
    "精确定位论证在哪一步失效。",
    "将可能的修补方案单独记录，保留原始问题。",
)
INSTRUCTIONS = "\n".join([QUESTION, *(f"{i}. {s}" for i, s in enumerate(STEPS, 1)),
    "核对说话者、论域、量词与主张强度。区分作者断言、作者举的反例和研究者的加强。"
    "原推断成立或尚未判定也要如实记录。证明失败不作反例。"
    "先报告可定位的论证缺口、机验反例、未经证明的隐含前提各自的增量与证据，避免重复计数。"])
ACTIONS = {
    "source": "核对版本、原文和相邻段落。列出明引和逐步推断，标出疑点和初判。注明“文本分析，未机验”。",
    "text": "先单独检验原推断。反例须在同一模型中保留前提并否定目标，证明须检查前提有实例。"
            "保留旧读法，显式列出假设，每条命名定理附 #print axioms。",
    "formal": "核查原典依据有无遗漏、定义有无预设结论、前件是否有实例、反例针对何种推断。"
              "检查三项计数和修补是否分列。给出待人核对的意见，不自签独立复核。",
}
