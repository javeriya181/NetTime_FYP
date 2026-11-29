'use client';

import React, { useState } from 'react';
import { useRouter } from 'next/navigation';
import { Check } from 'lucide-react';

export default function AdminLoginPage() {
  const router = useRouter();
  const [email, setEmail] = useState('admin@smashzone.pk');
  const [password, setPassword] = useState('••••••••••••••');
  const [keepActive, setKeepActive] = useState(true);

  const handleLogin = (e: React.FormEvent) => {
    e.preventDefault();
    router.push('/dashboard/calendar');
  };

  return (
    <div className="min-h-screen bg-[#121212] text-white flex flex-col justify-between p-6 md:p-10 selection:bg-[#FFD600] selection:text-black">
      {/* Top Navbar */}
      <header className="flex items-center justify-between w-full max-w-[1440px] mx-auto">
        <div className="flex items-center gap-3">
          <div className="w-8 h-8 rounded-lg border border-[#FFD600]/60 bg-[#FFD600]/10 flex items-center justify-center text-[#FFD600] font-bold text-xs tracking-tighter">
            NT
          </div>
          <span className="text-lg font-bold tracking-tight">
            Net<span className="text-[#FFD600]">Time</span>
          </span>
          <span className="ml-2 px-2.5 py-1 rounded-md bg-[#1E1E1E] border border-[#2C2C2C] text-[10px] font-semibold tracking-wider text-neutral-400 uppercase">
            ADMIN PORTAL
          </span>
        </div>

        <div className="px-4 py-1.5 rounded-full bg-[#1A1A1A] border border-[#2A2A2A] text-xs text-neutral-300 font-medium">
          Dark Mode
        </div>
      </header>

      {/* Center Login Card */}
      <main className="flex-1 flex items-center justify-center my-8">
        <div className="w-full max-w-[430px] bg-[#191919] border border-[#262626] rounded-2xl p-8 shadow-2xl">
          <p className="text-[11px] font-bold tracking-[0.12em] text-[#FFD600] uppercase mb-2">
            FACILITY MANAGEMENT
          </p>
          <h1 className="text-2xl font-bold text-white tracking-tight mb-2">
            Sign in to your arena
          </h1>
          <p className="text-xs text-neutral-400 leading-relaxed mb-7">
            Manage live court schedules, walk-in bookings, and member invite codes.
          </p>

          <form onSubmit={handleLogin} className="space-y-5">
            <div>
              <label className="block text-xs font-medium text-neutral-300 mb-2">
                Admin Email
              </label>
              <input
                type="email"
                value={email}
                onChange={(e) => setEmail(e.target.value)}
                required
                className="w-full bg-[#121212] border border-[#2A2A2A] focus:border-[#FFD600] rounded-lg px-4 py-3 text-sm text-white outline-none transition-colors"
              />
            </div>

            <div>
              <div className="flex items-center justify-between mb-2">
                <label className="text-xs font-medium text-neutral-300">
                  Password
                </label>
                <button
                  type="button"
                  onClick={() => alert('Password reset link sent to ' + email)}
                  className="text-xs font-medium text-[#FFD600] hover:underline"
                >
                  Reset password?
                </button>
              </div>
              <input
                type="password"
                value={password}
                onChange={(e) => setPassword(e.target.value)}
                required
                className="w-full bg-[#121212] border border-[#2A2A2A] focus:border-[#FFD600] rounded-lg px-4 py-3 text-sm text-white tracking-widest outline-none transition-colors"
              />
            </div>

            <div
              onClick={() => setKeepActive(!keepActive)}
              className="flex items-center gap-2.5 cursor-pointer select-none pt-1"
            >
              <div
                className={`w-4 h-4 rounded flex items-center justify-center transition-colors ${
                  keepActive
                    ? 'bg-[#FFD600] text-black'
                    : 'bg-[#121212] border border-[#333333]'
                }`}
              >
                {keepActive && <Check className="w-3 h-3 stroke-[3]" />}
              </div>
              <span className="text-xs text-neutral-400">
                Keep session active on front desk
              </span>
            </div>

            <button
              type="submit"
              className="w-full bg-[#FFD600] hover:bg-[#f2cb00] text-black font-bold text-sm py-3.5 rounded-lg transition-all cursor-pointer shadow-lg shadow-[#FFD600]/10"
            >
              Sign In to Dashboard
            </button>
          </form>

          <div className="mt-7 pt-5 border-t border-[#262626] flex items-center justify-between text-[11px]">
            <span className="text-neutral-500">Role-based JWT Access</span>
            <span className="text-neutral-400">
              Super Admin?{' '}
              <button
                type="button"
                onClick={() => setEmail('superadmin@nettime.pk')}
                className="text-[#FFD600] font-semibold hover:underline"
              >
                Switch Portal →
              </button>
            </span>
          </div>
        </div>
      </main>

      {/* Footer */}
      <footer className="flex flex-col sm:flex-row items-center justify-between w-full max-w-[1440px] mx-auto text-[11px] text-neutral-500 gap-2">
        <div>© 2026 NetTime Platform • Multi-Tenant Arena Engine</div>
        <div>
          System Status:{' '}
          <span className="text-emerald-400 font-medium">
            All WebSockets Operational
          </span>
        </div>
      </footer>
    </div>
  );
}