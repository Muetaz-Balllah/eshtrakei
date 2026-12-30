import { Cairo } from "next/font/google";
import Image from "next/image";
import Link from "next/link";
import { ar } from "@/messages/ar";

const cairo = Cairo({
  subsets: ["arabic", "latin"],
  weight: ["400", "500", "600", "700", "800"],
});

export function WelcomeScreen() {
  return (
    <div className={`${cairo.className} fixed inset-0 overflow-hidden bg-[#f8f9ff] text-[#1a2b4c]`}>
      <div className="pointer-events-none absolute -start-16 -top-16 h-48 w-48 rounded-full bg-[#f58220]/10 blur-3xl lg:h-72 lg:w-72" />
      <div className="pointer-events-none absolute top-1/3 -end-16 h-48 w-48 rounded-full bg-[#1a2b4c]/5 blur-3xl lg:h-72 lg:w-72" />

      <div className="relative mx-auto flex h-full w-full max-w-6xl flex-col px-5 py-4 sm:px-8 lg:px-12 lg:py-5">
        <main className="flex min-h-0 flex-1 flex-col items-center justify-center gap-3 sm:gap-4">
          <section className="relative flex min-h-0 w-full max-w-xl flex-1 items-center justify-center overflow-hidden rounded-3xl border border-slate-100/80 bg-white p-4 shadow-[0_10px_30px_-5px_rgba(26,43,76,0.08),0_4px_12px_-2px_rgba(26,43,76,0.04)] sm:p-6 lg:max-w-3xl lg:rounded-[2rem] lg:p-6">
            <div className="absolute right-6 top-0 h-1 w-12 rounded-b-full bg-[#f58220] lg:right-10 lg:h-1.5 lg:w-16" />
            <Image
              src="/welcome-hero.png"
              alt={ar.welcomeHeroAlt}
              width={512}
              height={512}
              priority
              className="mx-auto h-auto max-h-full w-auto max-w-[min(240px,72vw)] rounded-2xl object-contain sm:max-w-[280px] lg:max-w-[320px]"
            />
          </section>

          <section className="w-full max-w-2xl shrink-0 px-1 text-center lg:max-w-3xl">
            <h1 className="mb-2 text-[26px] font-extrabold leading-snug text-[#1a2b4c] sm:mb-3 lg:text-[32px]">
              {ar.welcomeTitleLead}
              <br />
              {ar.welcomeTitleAccent}
            </h1>
            <p className="text-sm font-medium leading-relaxed text-slate-500 lg:text-[15px]">{ar.welcomeSubtitle}</p>
          </section>
        </main>

        <footer className="mx-auto w-full max-w-xl shrink-0 pt-3 lg:max-w-lg">
          <Link
            href="/login"
            className="flex w-full items-center justify-center gap-2.5 rounded-2xl bg-[#1a2b4c] py-3.5 text-base font-bold text-white shadow-[0_10px_25px_-4px_rgba(26,43,76,0.35)] transition hover:bg-[#243a63] active:scale-[0.99] sm:py-4"
          >
            <span>{ar.welcomeContinue}</span>
            <svg
              className="h-5 w-5 text-[#f58220]"
              fill="none"
              stroke="currentColor"
              strokeLinecap="round"
              strokeLinejoin="round"
              strokeWidth="2.5"
              viewBox="0 0 24 24"
              aria-hidden="true"
            >
              <line x1="19" x2="5" y1="12" y2="12" />
              <polyline points="12 19 5 12 12 5" />
            </svg>
          </Link>
          <p className="mt-3 text-center text-xs font-medium text-slate-500">
            <Link href="/register" className="font-bold text-[#1a2b4c] underline-offset-4 transition-colors hover:text-[#f58220] hover:underline">
              {ar.noAccount}
            </Link>
          </p>
        </footer>
      </div>
    </div>
  );
}
