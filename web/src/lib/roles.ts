export type StaffRole = "owner" | "lead" | "artist";

export const ROLE_LABEL: Record<StaffRole, string> = {
  owner: "Dono",
  lead: "Barbeiro responsável",
  artist: "Barbeiro",
};

export const ASSIGNABLE_ROLES: { value: Exclude<StaffRole, "owner">; label: string }[] = [
  { value: "lead", label: "Barbeiro responsável" },
  { value: "artist", label: "Barbeiro" },
];

const NAV: Record<StaffRole, string[]> = {
  owner: ["/app", "/app/agenda", "/app/clientes", "/app/relatorio", "/app/servicos", "/app/barbeiros", "/app/assinatura", "/app/config"],
  lead: ["/app", "/app/agenda", "/app/clientes", "/app/relatorio", "/app/servicos", "/app/barbeiros", "/app/config"],
  artist: ["/app", "/app/agenda", "/app/clientes", "/app/relatorio", "/app/config"],
};

export function asRole(value: string | null | undefined): StaffRole {
  if (value === "owner" || value === "lead" || value === "artist") return value;
  return "artist";
}

export function roleLabel(role: string) {
  return ROLE_LABEL[asRole(role)];
}

export function allowedHrefs(role: StaffRole) {
  return NAV[role];
}
