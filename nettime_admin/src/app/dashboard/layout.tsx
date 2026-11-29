'use client';

import React from 'react';
import Link from 'next/link';
import { usePathname } from 'next/navigation';

export default function DashboardLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  const pathname = usePathname();

  const navItems = [
    { label: 'Master Calendar', href: '/dashboard/calendar' },
    { label: 'Courts & Hours', href: '/dashboard/courts' },
    { label: 'Members & Invites', href: '/dashboard/members' },
  ];

  const phase2Items = ['Payments & Strikes', 'Dispute Queue', 'Analytics'];

  // Dynamic status text based on current tab
  const facilityStatus =
    pathname === '/dashboard/courts'
      ? '3 of 4 Courts Active'
      : pathname === '/dashboard/members'
      ? '64 Verified Members'
      : '4 Courts Online';

  return (
    <div className="min-h-screen bg-[#121212] text-white flex selection:bg-[#FFD600] selection:text-black">
      {/* Left Sidebar */}
      <aside className="w-[240px] shrink-0 bg-[#161616] border-r border-[#242424] flex flex-col justify-between p-5">
        <div>
          {/* Logo */}
          <Link href="/" className="flex items-center gap-3 mb-7">
            <div className="w-8 h-8 rounded-lg bg-[#FFD600] flex items-center justify-center text-black font-extrabold text-xs tracking-tighter">
              NT
            </div>
            <span className="text-lg font-bold tracking-tight">
              Net<span className="text-[#FFD600]">Time</span>
            </span>
          </Link>

          {/* Active Facility Card */}
          <div className="bg-[#1C1C1C] border border-[#292929] rounded-xl p-3.5 mb-6">
            <p className="text-[10px] font-semibold tracking-wider text-neutral-500 uppercase mb-1">
              ACTIVE FACILITY
            </p>
            <p className="text-xs font-bold text-white mb-1.5">
              SmashZone Badminton
            </p>
            <div className="flex items-center gap-1.5 text-[11px] text-emerald-400 font-medium">
              <span className="w-1.5 h-1.5 rounded-full bg-emerald-400"></span>
              {facilityStatus}
            </div>
          </div>

          {/* Primary Navigation */}
          <nav className="space-y-1.5 mb-8">
            {navItems.map((item) => {
              const isActive = pathname === item.href;
              return (
                <Link
                  key={item.href}
                  href={item.href}
                  className={`block px-3.5 py-2.5 rounded-lg text-xs font-semibold transition-all ${
                    isActive
                      ? 'bg-[#292511] border border-[#FFD600]/50 text-[#FFD600]'
                      : 'text-neutral-400 hover:text-white hover:bg-[#1E1E1E] border border-transparent'
                  }`}
                >
                  {item.label}
                </Link>
              );
            })}
          </nav>

          {/* Phase 2 Modules */}
          <div>
            <p className="px-3.5 text-[10px] font-bold tracking-wider text-neutral-600 uppercase mb-2.5">
              PHASE 2 MODULES
            </p>
            <div className="space-y-1">
              {phase2Items.map((label) => (
                <div
                  key={label}
                  className="px-3.5 py-2 text-xs text-neutral-600 cursor-not-allowed select-none"
                >
                  {label}
                </div>
              ))}
            </div>
          </div>
        </div>

        {/* Bottom Admin Profile */}
        <div className="pt-4 border-t border-[#242424] flex items-center gap-3">
          <div className="w-8 h-8 rounded-full bg-[#242424] border border-[#333333] flex items-center justify-center text-[11px] font-bold text-[#FFD600]">
            SZ
          </div>
          <div>
            <p className="text-xs font-semibold text-white leading-tight">
              Usman Tariq
            </p>
            <p className="text-[10px] text-neutral-500">Facility Admin</p>
          </div>
        </div>
      </aside>

      {/* Main Content Area */}
      <main className="flex-1 overflow-x-auto">{children}</main>
    </div>
  );
}