'use client';

import React, { useState } from 'react';
import { ArrowLeft, ArrowRight, Plus, X } from 'lucide-react';

type SlotStatus = 'available' | 'locked' | 'booked';

interface SlotData {
  status: SlotStatus;
  playerName?: string;
  badge?: string;
  subtitle?: string;
}

const initialGrid: Record<string, Record<string, SlotData>> = {
  '5:00 PM': {
    c1: { status: 'available' },
    c2: {
      status: 'booked',
      playerName: 'Hamza Khan',
      badge: 'Paid',
      subtitle: 'Casual • Mobile App',
    },
    c3: { status: 'available' },
  },
  '6:00 PM': {
    c1: {
      status: 'booked',
      playerName: 'Ali Raza',
      badge: 'Counter',
      subtitle: 'Ranked Match • #NT-4810',
    },
    c2: { status: 'available' },
    c3: {
      status: 'booked',
      playerName: 'Bilal (Walk-In)',
      badge: 'Paid',
      subtitle: 'Front Desk Booking',
    },
  },
  '7:00 PM': {
    c1: {
      status: 'locked',
      playerName: 'Row-Locked',
      badge: '04:58',
      subtitle: 'Momin Irfan checking out...',
    },
    c2: { status: 'available' },
    c3: { status: 'available' },
  },
  '8:00 PM': {
    c1: { status: 'available' },
    c2: {
      status: 'booked',
      playerName: 'Zainab Ahmed',
      badge: 'Paid',
      subtitle: 'Doubles • Mobile App',
    },
    c3: { status: 'available' },
  },
};

export default function MasterCalendarPage() {
  const [grid, setGrid] = useState(initialGrid);
  const [drawerOpen, setDrawerOpen] = useState(true);

  // Walk-In Form State
  const [selectedCourt, setSelectedCourt] = useState('c2');
  const [selectedTime, setSelectedTime] = useState('7:00 PM');
  const [guestName, setGuestName] = useState('Saad Mahmood (Walk-In)');
  const [paymentStatus, setPaymentStatus] = useState<'Paid' | 'Unpaid'>('Paid');

  const courtRates: Record<string, number> = {
    c1: 1500,
    c2: 1800,
    c3: 1200,
  };

  const handleConfirmWalkIn = (e: React.FormEvent) => {
    e.preventDefault();
    if (!guestName.trim()) return;

    setGrid((prev) => ({
      ...prev,
      [selectedTime]: {
        ...prev[selectedTime],
        [selectedCourt]: {
          status: 'booked',
          playerName: guestName,
          badge: paymentStatus === 'Paid' ? 'Paid' : 'Counter',
          subtitle: 'Front Desk Booking',
        },
      },
    }));
  };

  const timeSlots = ['5:00 PM', '6:00 PM', '7:00 PM', '8:00 PM'];

  return (
    <div className="flex min-h-screen">
      {/* Calendar Main Section */}
      <div className="flex-1 p-6 md:p-8">
        {/* Top Bar */}
        <div className="flex flex-wrap items-center justify-between gap-4 mb-6">
          <div className="flex items-center gap-4">
            <h1 className="text-xl font-bold tracking-tight">Master Calendar</h1>
            <div className="flex items-center gap-3 bg-[#1A1A1A] border border-[#292929] rounded-lg px-3 py-1.5 text-xs font-medium text-neutral-300">
              <button className="text-neutral-500 hover:text-white">
                <ArrowLeft className="w-3.5 h-3.5" />
              </button>
              <span>Mon, 23 Nov 2026</span>
              <button className="text-neutral-500 hover:text-white">
                <ArrowRight className="w-3.5 h-3.5" />
              </button>
            </div>
          </div>

          <div className="flex items-center gap-3">
            <div className="flex items-center gap-2 px-3.5 py-2 rounded-full bg-[#13261E] border border-emerald-500/30 text-xs font-semibold text-emerald-400">
              <span className="w-2 h-2 rounded-full bg-emerald-400 animate-pulse"></span>
              WebSocket Live
            </div>
            <button
              onClick={() => setDrawerOpen(true)}
              className="flex items-center gap-1.5 bg-[#FFD600] hover:bg-[#f2cb00] text-black font-bold text-xs px-4 py-2.5 rounded-lg transition-colors cursor-pointer"
            >
              <Plus className="w-4 h-4 stroke-[2.5]" />
              Walk-In Booking
            </button>
          </div>
        </div>

        {/* Status Legend */}
        <div className="flex flex-wrap items-center justify-between gap-4 mb-4 text-xs text-neutral-400">
          <div className="flex items-center gap-6">
            <div className="flex items-center gap-2">
              <span className="w-2.5 h-2.5 rounded-full bg-emerald-400"></span>
              <span>Available</span>
            </div>
            <div className="flex items-center gap-2">
              <span className="w-2.5 h-2.5 rounded-full bg-[#FFD600]"></span>
              <span>Row-Locked (5-Min Checkout)</span>
            </div>
            <div className="flex items-center gap-2">
              <span className="w-2.5 h-2.5 rounded-full bg-rose-500"></span>
              <span>Booked / Occupied</span>
            </div>
          </div>
          <span className="text-[11px] text-neutral-500">
            Showing 4:00 PM – 10:00 PM Peak Window
          </span>
        </div>

        {/* Court Grid Table */}
        <div className="bg-[#171717] border border-[#262626] rounded-2xl overflow-hidden">
          {/* Header Row */}
          <div className="grid grid-cols-[90px_1fr_1fr_1fr] border-b border-[#262626] px-4 py-3.5 text-xs">
            <div className="text-neutral-500 font-medium">Time</div>
            <div className="px-2 font-bold text-white">
              Court 1 — Synthetic Pro{' '}
              <span className="font-normal text-neutral-400 ml-1">Rs. 1,500</span>
            </div>
            <div className="px-2 font-bold text-white">
              Court 2 — Wooden Floor{' '}
              <span className="font-normal text-neutral-400 ml-1">Rs. 1,800</span>
            </div>
            <div className="px-2 font-bold text-white">
              Court 3 — Synthetic Std{' '}
              <span className="font-normal text-neutral-400 ml-1">Rs. 1,200</span>
            </div>
          </div>

          {/* Time Rows */}
          {timeSlots.map((time) => (
            <div
              key={time}
              className="grid grid-cols-[90px_1fr_1fr_1fr] border-b border-[#222222] last:border-b-0 px-4 py-3"
            >
              <div className="text-xs text-neutral-400 font-medium pt-2">
                {time}
              </div>

              {(['c1', 'c2', 'c3'] as const).map((courtKey) => {
                const slot = grid[time][courtKey];

                if (slot.status === 'available') {
                  return (
                    <div key={courtKey} className="px-2">
                      <button
                        onClick={() => {
                          setSelectedCourt(courtKey);
                          setSelectedTime(time);
                          setDrawerOpen(true);
                        }}
                        className="w-full h-[115px] rounded-xl bg-[#13221C] hover:bg-[#172b23] border border-emerald-500/25 flex items-center justify-center text-xs font-semibold text-emerald-400 transition-colors cursor-pointer"
                      >
                        Available
                      </button>
                    </div>
                  );
                }

                if (slot.status === 'locked') {
                  return (
                    <div key={courtKey} className="px-2">
                      <div className="w-full h-[115px] rounded-xl bg-[#2A240E] border border-[#FFD600]/60 p-3.5 flex flex-col justify-between">
                        <div className="flex items-center justify-between">
                          <span className="text-xs font-bold text-[#FFD600]">
                            {slot.playerName}
                          </span>
                          <span className="px-2 py-0.5 rounded bg-[#FFD600] text-black font-bold text-[10px]">
                            {slot.badge}
                          </span>
                        </div>
                        <p className="text-[11px] text-neutral-300">
                          {slot.subtitle}
                        </p>
                      </div>
                    </div>
                  );
                }

                return (
                  <div key={courtKey} className="px-2">
                    <div className="w-full h-[115px] rounded-xl bg-[#261719] border border-rose-500/30 p-3.5 flex flex-col justify-between">
                      <div className="flex items-center justify-between">
                        <span className="text-xs font-bold text-white">
                          {slot.playerName}
                        </span>
                        <span
                          className={`px-2 py-0.5 rounded text-[10px] font-semibold ${
                            slot.badge === 'Paid'
                              ? 'bg-emerald-500/15 text-emerald-400 border border-emerald-500/30'
                              : 'bg-[#FFD600]/15 text-[#FFD600] border border-[#FFD600]/30'
                          }`}
                        >
                          {slot.badge}
                        </span>
                      </div>
                      <p className="text-[11px] text-neutral-400">
                        {slot.subtitle}
                      </p>
                    </div>
                  </div>
                );
              })}
            </div>
          ))}
        </div>
      </div>

      {/* Right Drawer: New Walk-In Booking */}
      {drawerOpen && (
        <aside className="w-[330px] shrink-0 bg-[#161616] border-l border-[#242424] p-6 flex flex-col justify-between">
          <div>
            <div className="flex items-start justify-between mb-6">
              <div>
                <p className="text-[10px] font-bold tracking-wider text-[#FFD600] uppercase mb-1">
                  FRONT DESK OVERRIDE
                </p>
                <h2 className="text-lg font-bold text-white">
                  New Walk-In Booking
                </h2>
              </div>
              <button
                onClick={() => setDrawerOpen(false)}
                className="w-7 h-7 rounded-lg bg-[#1F1F1F] hover:bg-[#2A2A2A] flex items-center justify-center text-neutral-400 hover:text-white cursor-pointer"
              >
                <X className="w-4 h-4" />
              </button>
            </div>

            <form
              id="walkin-form"
              onSubmit={handleConfirmWalkIn}
              className="space-y-4"
            >
              <div>
                <label className="block text-xs text-neutral-400 mb-1.5">
                  Select Court
                </label>
                <select
                  value={selectedCourt}
                  onChange={(e) => setSelectedCourt(e.target.value)}
                  className="w-full bg-[#121212] border border-[#2A2A2A] rounded-lg px-3.5 py-2.5 text-xs font-medium text-white outline-none focus:border-[#FFD600]"
                >
                  <option value="c1">Court 1 — Synthetic Pro</option>
                  <option value="c2">Court 2 — Wooden Floor</option>
                  <option value="c3">Court 3 — Synthetic Std</option>
                </select>
              </div>

              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className="block text-xs text-neutral-400 mb-1.5">
                    Date
                  </label>
                  <input
                    type="text"
                    readOnly
                    value="23 Nov 2026"
                    className="w-full bg-[#121212] border border-[#2A2A2A] rounded-lg px-3 py-2.5 text-xs text-neutral-300 outline-none"
                  />
                </div>
                <div>
                  <label className="block text-xs text-neutral-400 mb-1.5">
                    Time Slot
                  </label>
                  <select
                    value={selectedTime}
                    onChange={(e) => setSelectedTime(e.target.value)}
                    className="w-full bg-[#121212] border border-[#2A2A2A] rounded-lg px-2.5 py-2.5 text-xs text-white outline-none focus:border-[#FFD600]"
                  >
                    <option value="5:00 PM">5:00 PM – 6:00 PM</option>
                    <option value="6:00 PM">6:00 PM – 7:00 PM</option>
                    <option value="7:00 PM">7:00 PM – 8:00 PM</option>
                    <option value="8:00 PM">8:00 PM – 9:00 PM</option>
                  </select>
                </div>
              </div>

              <div>
                <label className="block text-xs text-neutral-400 mb-1.5">
                  Player Name / Walk-In Guest
                </label>
                <input
                  type="text"
                  value={guestName}
                  onChange={(e) => setGuestName(e.target.value)}
                  className="w-full bg-[#121212] border border-[#FFD600]/80 rounded-lg px-3.5 py-2.5 text-xs text-white outline-none"
                />
              </div>

              <div>
                <label className="block text-xs text-neutral-400 mb-1.5">
                  Payment Status
                </label>
                <div className="grid grid-cols-2 gap-2.5">
                  <button
                    type="button"
                    onClick={() => setPaymentStatus('Paid')}
                    className={`py-2.5 rounded-lg text-xs font-semibold border transition-colors cursor-pointer ${
                      paymentStatus === 'Paid'
                        ? 'bg-[#13261E] border-emerald-500/40 text-emerald-400'
                        : 'bg-[#121212] border-[#2A2A2A] text-neutral-400'
                    }`}
                  >
                    Paid at Desk
                  </button>
                  <button
                    type="button"
                    onClick={() => setPaymentStatus('Unpaid')}
                    className={`py-2.5 rounded-lg text-xs font-semibold border transition-colors cursor-pointer ${
                      paymentStatus === 'Unpaid'
                        ? 'bg-[#2A240E] border-[#FFD600]/50 text-[#FFD600]'
                        : 'bg-[#121212] border-[#2A2A2A] text-neutral-400'
                    }`}
                  >
                    Pay Later
                  </button>
                </div>
              </div>

              <div className="bg-[#1C1C1C] border border-[#292929] rounded-xl p-4 flex items-center justify-between mt-2">
                <span className="text-xs text-neutral-400">Total Charge</span>
                <span className="text-base font-bold text-white">
                  Rs. {courtRates[selectedCourt].toLocaleString()}
                </span>
              </div>
            </form>
          </div>

          <div className="space-y-2.5 pt-6">
            <button
              type="submit"
              form="walkin-form"
              className="w-full bg-[#FFD600] hover:bg-[#f2cb00] text-black font-bold text-xs py-3.5 rounded-lg transition-colors cursor-pointer"
            >
              Confirm & Broadcast Slot
            </button>
            <button
              type="button"
              onClick={() => setDrawerOpen(false)}
              className="w-full bg-transparent hover:bg-[#1E1E1E] border border-[#2A2A2A] text-neutral-300 font-semibold text-xs py-3 rounded-lg transition-colors cursor-pointer"
            >
              Cancel
            </button>
          </div>
        </aside>
      )}
    </div>
  );
}