import { execSync } from "node:child_process";

export default function () {
  try {
    const commit = execSync("git rev-parse --short HEAD", {
      encoding: "utf8",
    }).trim();
    return { commit };
  } catch {
    return { commit: "unknown" };
  }
}
