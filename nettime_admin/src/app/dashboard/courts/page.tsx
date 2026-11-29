'use client';

import React, { useState } from 'react';
import { Plus } from 'lucide-react';

interface CourtItem {
  id: string;
  code: string;
  name: string;
  description: string;
  rate: number;
  status: 'Active' | 'Maintenance';
}

export default function CourtsAndHoursPage() {
  const [courts, setCourts] = useState<CourtItem[]>([
    {
      id: '1',
      code: 'C1',
      name: 'Court 1 — Synthetic Pro',
      description: 'BWF-grade green mat • LED overhead lighting',
      rate: 1500,
      status: 'Active',
    },
    {
      id: '2',
      code: 'C2',
      name: 'Court 2 — Wooden Floor',
      description: 'Maple sprung wood • Ranked match preferred',
      rate: 1800,
      status: 'Active',
    },
    {
      id: '3',
      code: 'C3',
      name: 'Court 3 — Synthetic Std',
      description: 'Standard PVC mat • Casual & practice',
      rate: 1200,
      status: 'Active',
    },
    {
      id: '4',
      code: 'C4',
      name: 'Court 4 — Synthetic Std',
      description: 'Hidden from player bookings until re-enabled',
      rate: 1200,
      status: 'Maintenance',
    },
  ]);

  const [savedBanner, setSavedBanner] = useState(false);

  const toggleCourtStatus = (id: string) => {
    setCourts((prev) =>
      prev.map((c) =>
        c.id === id
          ? {
              ...c,
              status: c.status === 'Active' ? 'Maintenance' : 'Active',
              description:
                c.status === 'Active'
                  ? 'Hidden from player bookings until re-enabled'
                  : 'Standard PVC mat • Ready for booking',
            }
          : c
      )
    );
  };

  const handleSave = () => {
    setSavedBanner(true);
    setTimeout(() => setSavedBanner(false), 2500);
  };

  return (
    <div className="p-6 md:p-8 max-w-[1300px]">
      {/* Top Header */}
      <div className="flex flex-wrap items-center justify-between gap-4 mb-8">
        <div>
          <h1 className="text-xl font-bold tracking-tight">
            Courts & Operating Hours
          </h1>
          <p className="text-xs text-neutral-400 mt-1">
            Configure court pricing, availability status, and booking window rules
          </p>
        </div>

        <div className="flex items-center gap-3">
          {savedBanner && (
            <span className="text-xs text-emerald-400 font-medium">
              ✓ Changes synced to mobile app
            </span>
          )}
          <button
            onClick={() =>
              alert('New Court modal ready for backend integration!')
            }
            className="flex items-center gap-1.5 bg-[#1B1B1B] hover:bg-[#242424] border border-[#2E2E2E] text-white font-semibold text-xs px-4 py-2.5 rounded-lg transition-colors cursor-pointer"
          >
            <Plus className="w-3.5 h-3.5" />
            Add New Court
          </button>
          <button
            onClick={handleSave}
            className="bg-[#FFD600] hover:bg-[#f2cb00] text-black font-bold text-xs px-4 py-2.5 rounded-lg transition-colors cursor-pointer"
          >
            Save Changes
          </button>
        </div>
      </div>

      {/* Main 2-Column Grid */}
      <div className="grid grid-cols-1 lg:grid-cols-[1.4fr_1fr] gap-6">
        {/* Left: Arena Courts List */}
        <div>
          <div className="flex items-center justify-between mb-3.5">
            <span className="text-[11px] font-bold tracking-wider text-neutral-400 uppercase">
              ARENA COURTS ({courts.length})
            </span>
            <span className="text-[11px] text-neutral-500">
              Changes sync immediately to mobile calendar
            </span>
          </div>

          <div className="space-y-3.5">
            {courts.map((court) => {
              const isMaintenance = court.status === 'Maintenance';
              return (
                <div
                  key={court.id}
                  className={`rounded-2xl p-4 flex items-center justify-between gap-4 border transition-colors ${
                    isMaintenance
                      ? 'bg-[#1A1814] border-[#FFD600]/30'
                      : 'bg-[#171717] border-[#262626]'
                  }`}
                >
                  <div className="flex items-center gap-4">
                    <div
                      className={`w-11 h-11 rounded-xl flex items-center justify-center text-xs font-extrabold border ${
                        isMaintenance
                          ? 'bg-[#222222] border-[#333333] text-neutral-400'
                          : 'bg-[#292511] border-[#FFD600]/40 text-[#FFD600]'
                      }`}
                    >
                      {court.code}
                    </div>

                    <div>
                      <div className="flex items-center gap-2.5">
                        <h3 className="text-sm font-bold text-white">
                          {court.name}
                        </h3>
                        <span
                          className={`px-2 py-0.5 rounded text-[10px] font-semibold ${
                            isMaintenance
                              ? 'bg-[#FFD600]/15 text-[#FFD600] border border-[#FFD600]/30'
                              : 'bg-emerald-500/15 text-emerald-400 border border-emerald-500/30'
                          }`}
                        >
                          {court.status}
                        </span>
                      </div>
                      <p className="text-xs text-neutral-400 mt-1">
                        {court.description}
                      </p>
                    </div>
                  </div>

                  <div className="flex items-center gap-4 shrink-0">
                    <div className="text-right">
                      <p className="text-[9px] font-semibold tracking-wider text-neutral-500 uppercase">
                        HOURLY RATE
                      </p>
                      <p className="text-xs font-bold text-white mt-0.5">
                        Rs. {court.rate.toLocaleString()} / hr
                      </p>
                    </div>

                    <button
                      onClick={() => toggleCourtStatus(court.id)}
                      title="Click to toggle Active / Maintenance"
                      className="px-3.5 py-2 rounded-lg bg-[#202020] hover:bg-[#2A2A2A] border border-[#303030] text-xs font-semibold text-neutral-200 transition-colors cursor-pointer"
                    >
                      Edit
                    </button>
                  </div>
                </div>
              );
            })}
          </div>
        </div>

        {/* Right: Operating Hours & Concurrency Rules */}
        <div className="space-y-6">
          {/* Operating Hours Card */}
          <div className="bg-[#171717] border border-[#262626] rounded-2xl p-5">
            <h2 className="text-[11px] font-bold tracking-wider text-neutral-400 uppercase mb-4">
              OPERATING HOURS
            </h2>

            <div className="space-y-3">
              <div className="bg-[#121212] border border-[#242424] rounded-xl p-3.5 flex items-center justify-between">
                <div>
                  <p className="text-xs font-bold text-white">
                    Weekdays (Mon – Fri)
                  </p>
                  <p className="text-[11px] text-neutral-500 mt-0.5">
                    Standard evening peak
                  </p>
                </div>
                <div className="px-3 py-1.5 rounded-lg bg-[#221F12] border border-[#FFD600]/40 text-xs font-bold text-[#FFD600]">
                  16:00 – 23:00
                </div>
              </div>

              <div className="bg-[#121212] border border-[#242424] rounded-xl p-3.5 flex items-center justify-between">
                <div>
                  <p className="text-xs font-bold text-white">
                    Weekends (Sat – Sun)
                  </p>
                  <p className="text-[11px] text-neutral-500 mt-0.5">
                    Extended tournament hours
                  </p>
                </div>
                <div className="px-3 py-1.5 rounded-lg bg-[#221F12] border border-[#FFD600]/40 text-xs font-bold text-[#FFD600]">
                  14:00 – 00:00
                </div>
              </div>
            </div>
          </div>

          {/* Slot & Concurrency Rules Card */}
          <div className="bg-[#171717] border border-[#262626] rounded-2xl p-5">
            <h2 className="text-[11px] font-bold tracking-wider text-neutral-400 uppercase mb-4">
              SLOT & CONCURRENCY RULES
            </h2>

            <div className="divide-y divide-[#222222]">
              <div className="py-3 first:pt-0 flex items-center justify-between">
                <div>
                  <p className="text-xs font-bold text-white">Slot Duration</p>
                  <p className="text-[11px] text-neutral-500">
                    Fixed booking increment
                  </p>
                </div>
                <span className="px-3 py-1 rounded-lg bg-[#202020] border border-[#2E2E2E] text-xs font-semibold text-neutral-200">
                  60 Minutes
                </span>
              </div>

              <div className="py-3 flex items-center justify-between">
                <div>
                  <p className="text-xs font-bold text-white">
                    Row-Lock Checkout Timer
                  </p>
                  <p className="text-[11px] text-neutral-500">
                    PostgreSQL lock TTL before auto-release
                  </p>
                </div>
                <span className="px-3 py-1 rounded-lg bg-[#221F12] border border-[#FFD600]/40 text-xs font-bold text-[#FFD600]">
                  5 Minutes
                </span>
              </div>

              <div className="py-3 flex items-center justify-between">
                <div>
                  <p className="text-xs font-bold text-white">
                    Free Cancellation Window
                  </p>
                  <p className="text-[11px] text-neutral-500">
                    Minimum notice before slot start
                  </p>
                </div>
                <span className="px-3 py-1 rounded-lg bg-[#202020] border border-[#2E2E2E] text-xs font-semibold text-neutral-200">
                  2 Hours
                </span>
              </div>

              <div className="py-3 last:pb-0 flex items-center justify-between">
                <div>
                  <p className="text-xs font-bold text-white">
                    Advance Booking Limit
                  </p>
                  <p className="text-[11px] text-neutral-500">
                    How far ahead players can reserve
                  </p>
                </div>
                <span className="px-3 py-1 rounded-lg bg-[#202020] border border-[#2E2E2E] text-xs font-semibold text-neutral-200">
                  7 Days
                </span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}