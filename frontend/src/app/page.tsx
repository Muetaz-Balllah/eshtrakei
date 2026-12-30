import type { Metadata } from "next";
import { WelcomeScreen } from "@/components/welcome/welcome-screen";
import { ar } from "@/messages/ar";

export const metadata: Metadata = {
  title: ar.welcomeTitle,
  description: ar.welcomeSubtitle,
};

export default function HomePage() {
  return <WelcomeScreen />;
}
