import { ar } from "@/messages/ar";

export function formatPackageData(dataGb: number, isUnlimited?: boolean) {
  return isUnlimited ? ar.unlimited : `${dataGb} GB`;
}
