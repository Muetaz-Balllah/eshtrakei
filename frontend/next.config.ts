import type { NextConfig } from "next";

const apiUpstream = (process.env.API_UPSTREAM || process.env.NEXT_PUBLIC_API_URL || "http://127.0.0.1:8000").replace(
  /\/$/,
  "",
);

const nextConfig: NextConfig = {
  allowedDevOrigins: ["192.168.0.*", "192.168.0.110", "192.168.0.108", "192.168.0.107", "192.168.0.104", "172.16.224.31", "127.0.0.1", "26.213.150.253"],
  async rewrites() {
    return [{ source: "/api/:path*", destination: `${apiUpstream}/api/:path*` }];
  },
};

export default nextConfig;
