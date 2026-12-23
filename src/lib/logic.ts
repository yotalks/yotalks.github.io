export interface FormalPremise {
  label: string;
  text: string;
  formal?: string;
}

export interface FormalConclusion {
  label?: string;
  text: string;
  formal?: string;
}

/**
 * Converts readable Unicode first-order / propositional logic
 * (e.g. "∀x((H(x) ∧ ¬M(x)) → ¬U(x))") into umsu.de/trees/ hash syntax.
 */
export function toUmsuFormula(raw: string): string {
  return raw
    .trim()
    .replace(/^[∴⊢⊨]\s*/, '')
    .replace(/^\((.*)\)$/, '$1')
    // Convert predicate calls like P(x), K(t,h,x), J(a,p) -> Px, Kthx, Jap
    .replace(/([A-Z])\(([a-z](?:\s*,\s*[a-z])*)\)/g, (_, pred: string, args: string) => {
      return pred + args.replace(/\s*,\s*/g, '');
    })
    .replace(/\s+/g, '')
    .replace(/∧/g, '~1')
    .replace(/∨/g, '~2')
    .replace(/¬/g, '~3')
    .replace(/↔/g, '~4')
    .replace(/→/g, '~5')
    .replace(/∀/g, '~6')
    .replace(/∃/g, '~7');
}

/**
 * Returns a live umsu.de/trees/ proof-tree URL for a formal argument.
 * Falls back to customProofUrl if provided; otherwise auto-generates from formal premises + conclusion.
 */
export function buildProofUrl(
  premises: FormalPremise[],
  conclusion: FormalConclusion,
  customProofUrl?: string
): string | null {
  if (customProofUrl && customProofUrl.trim()) return customProofUrl.trim();
  const formalPremises = premises
    .map((p) => (p.formal ? toUmsuFormula(p.formal) : ''))
    .filter(Boolean);
  const formalConclusion = conclusion.formal ? toUmsuFormula(conclusion.formal) : '';
  if (formalPremises.length === 0 || !formalConclusion) return null;

  const lhs = formalPremises.map((f) => `(${f})`).join(',');
  const rhs = `(${formalConclusion})`;
  return `https://www.umsu.de/trees/#${lhs}|=${rhs}`;
}

/**
 * Formats a formula cleanly wrapped in outer parentheses for upRoot-style display.
 */
export function formatDisplayFormula(raw: string, isConclusion = false): string {
  const trimmed = raw.trim().replace(/^\((.*)\)$/, '$1');
  if (isConclusion) {
    const body = trimmed.replace(/^[∴⊢⊨]\s*/, '');
    return `(∴ ${body})`;
  }
  return `(${trimmed})`;
}
