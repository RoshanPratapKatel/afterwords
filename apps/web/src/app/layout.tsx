import type { Metadata } from "next";

export const metadata: Metadata = {
  title: "Afterwords",
  description: "Write clear, blameless incident postmortems.",
};

export default function RootLayout({ children }: LayoutProps<"/">) {
  return (
    <html lang="en">
      <body>{children}</body>
    </html>
  );
}
