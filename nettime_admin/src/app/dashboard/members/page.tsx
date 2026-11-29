'use client';

import React, { useState } from 'react';
import { Plus, Search } from 'lucide-react';

interface MemberItem {
  id: string;
  initials: string;
  name: string;
  email: string;
  playStyle: string;
  elo: number;
  noShows: number;
  status: 'Active' | 'Warning' | 'Suspended';
  avatarBg: string;
}

export default function MembersAndInvitesPage() {
  const [searchQuery, setSearchQuery] = useState('');
  const [filterTab, setFilterTab] = useState<'All' | 'Active' | 'Flagged'>('All');
  const [copiedCode, setCopiedCode] = useState<string | null>(null);

  const [members, setMembers] = useState<MemberItem[]>([
    {
      id: '1',
      initials: 'MI',
      name: 'Momin Irfan',
      email: 'momin@nettime.app',
      playStyle: 'Singles',
      elo: 1240,
      noShows: 0,
      status: 'Active',
      avatarBg: 'bg-[#292511] text-[#FFD600] border-[#FFD600]/40',
    },
    {
      id: '2',
      initials: 'AR',
      name: 'Ali Raza',
      email: 'ali.raza@gmail.com',
      playStyle: 'Singles',
      elo: 1310,
      noShows: 0,
      status: 'Active',
      avatarBg: 'bg-[#222222] text-neutral-300 border-[#333333]',
    },
    {
      id: '3',
      initials: 'ZA',
      name: 'Zainab Ahmed',
      email: 'zainab.a@outlook.com',
      playStyle: 'Both',
      elo: 1260,
      noShows: 1,
      status: 'Active',
      avatarBg: 'bg-[#222222] text-neutral-300 border-[#333333]',
    },
    {
      id: '4',
      initials: 'HK',
      name: 'Hamza Khan',
      email: 'hamza.k@gmail.com',
      playStyle: 'Doubles',
      elo: 1185,
      noShows: 2,
      status: 'Warning',
      avatarBg: 'bg-[#222222] text-neutral-300 border-[#333333]',
    },
    {
      id: '5',
      initials: 'BT',
      name: 'Bilal Tariq',
      email: 'bilal.t@yahoo.com',
      playStyle: 'Singles',
      elo: 1120,
      noShows: 3,
      status: 'Suspended',
      avatarBg: 'bg-[#2C181B] text-rose-400 border-rose-500/30',
    },
  ]);

  const handleCopy = (code: string) => {
    navigator.clipboard.writeText(code);
    setCopiedCode(code);
    setTimeout(() => setCopiedCode(null), 2000);
  };

  const handleRestore = (id: string) => {
    setMembers((prev) =>
      prev.map((m) =>
        m.id === id
          ? {
              ...m,
              status: 'Active',
              noShows: 0,
              avatarBg: 'bg-[#222222] text-neutral-300 border-[#333333]',
            }
          : m
      )
    );
  };

  const filteredMembers = members.filter((m) => {
    const matchesSearch =
      m.name.toLowerCase().includes(searchQuery.toLowerCase()) ||
      m.email.toLowerCase().includes(searchQuery.toLowerCase());

    if (filterTab === 'Active') return matchesSearch && m.status === 'Active';
    if (filterTab === 'Flagged')
      return (
        matchesSearch && (m.status === 'Warning' || m.status === 'Suspended')
      );
    return matchesSearch;
  });

  return (
    <div className="p-6 md:p-8 max-w-[1300px]">
      {/* Header */}
      <div className="flex flex-wrap items-center justify-between gap-4 mb-7">
        <div>
          <h1 className="text-xl font-bold tracking-tight">
            Members & Invite Codes
          </h1>
          <p className="text-xs text-neutral-400 mt-1">
            Control private tenant access via invite codes and manage registered arena players
          </p>
        </div>

        <button
          onClick={() =>
            alert('New invite code generator ready for backend API!')
          }
          className="flex items-center gap-1.5 bg-[#FFD600] hover:bg-[#f2cb00] text-black font-bold text-xs px-4 py-2.5 rounded-lg transition-colors cursor-pointer"
        >
          <Plus className="w-4 h-4 stroke-[2.5]" />
          Generate Invite Code
        </button>
      </div>

      {/* Active Facility Invite Codes */}
      <div className="mb-7">
        <p className="text-[11px] font-bold tracking-wider text-neutral-400 uppercase mb-3">
          ACTIVE FACILITY INVITE CODES
        </p>

        <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
          {/* Primary Code Card */}
          <div className="bg-[#181713] border border-[#FFD600]/40 rounded-2xl p-4 flex items-center justify-between gap-4">
            <div>
              <div className="flex items-center gap-2.5">
                <span className="font-mono text-sm font-extrabold tracking-widest text-[#FFD600]">
                  SMASH-2026-PK
                </span>
                <span className="px-2 py-0.5 rounded bg-emerald-500/15 border border-emerald-500/30 text-[10px] font-semibold text-emerald-400">
                  Primary
                </span>
              </div>
              <p className="text-xs text-neutral-400 mt-1.5">
                General arena access • 48 / 100 uses • Expires 31 Dec 2026
              </p>
            </div>

            <div className="flex items-center gap-2 shrink-0">
              <button
                onClick={() => handleCopy('SMASH-2026-PK')}
                className="px-3 py-1.5 rounded-lg bg-[#202020] hover:bg-[#2A2A2A] border border-[#303030] text-xs font-semibold text-white cursor-pointer"
              >
                {copiedCode === 'SMASH-2026-PK' ? 'Copied!' : 'Copy'}
              </button>
              <button className="px-3 py-1.5 rounded-lg bg-[#261618] hover:bg-[#321c1f] border border-rose-500/30 text-xs font-semibold text-rose-400 cursor-pointer">
                Revoke
              </button>
            </div>
          </div>

          {/* Club Batch Code Card */}
          <div className="bg-[#171717] border border-[#262626] rounded-2xl p-4 flex items-center justify-between gap-4">
            <div>
              <div className="flex items-center gap-2.5">
                <span className="font-mono text-sm font-extrabold tracking-widest text-white">
                  SMASH-PRO-26
                </span>
                <span className="px-2 py-0.5 rounded bg-[#242424] border border-[#333333] text-[10px] font-semibold text-neutral-300">
                  Club Batch
                </span>
              </div>
              <p className="text-xs text-neutral-400 mt-1.5">
                Competitive league players • 16 / 25 uses • No expiry
              </p>
            </div>

            <div className="flex items-center gap-2 shrink-0">
              <button
                onClick={() => handleCopy('SMASH-PRO-26')}
                className="px-3 py-1.5 rounded-lg bg-[#202020] hover:bg-[#2A2A2A] border border-[#303030] text-xs font-semibold text-white cursor-pointer"
              >
                {copiedCode === 'SMASH-PRO-26' ? 'Copied!' : 'Copy'}
              </button>
              <button className="px-3 py-1.5 rounded-lg bg-[#261618] hover:bg-[#321c1f] border border-rose-500/30 text-xs font-semibold text-rose-400 cursor-pointer">
                Revoke
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* Members Directory Table Container */}
      <div className="bg-[#171717] border border-[#262626] rounded-2xl p-5">
        {/* Search & Filter Row */}
        <div className="flex flex-wrap items-center justify-between gap-4 mb-5">
          <div className="relative w-full sm:w-[320px]">
            <Search className="w-3.5 h-3.5 text-neutral-500 absolute left-3.5 top-1/2 -translate-y-1/2" />
            <input
              type="text"
              placeholder="Search member by name or email..."
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              className="w-full bg-[#121212] border border-[#292929] focus:border-[#FFD600] rounded-lg pl-9 pr-10 py-2 text-xs text-white placeholder-neutral-500 outline-none"
            />
            <span className="absolute right-3 top-1/2 -translate-y-1/2 text-[10px] text-neutral-500 font-mono">
              ⌘K
            </span>
          </div>

          <div className="flex items-center gap-2">
            {(
              [
                { key: 'All', label: 'All (64)' },
                { key: 'Active', label: 'Active (61)' },
                { key: 'Flagged', label: 'Flagged (3)' },
              ] as const
            ).map((tab) => (
              <button
                key={tab.key}
                onClick={() => setFilterTab(tab.key)}
                className={`px-3.5 py-1.5 rounded-lg text-xs font-bold transition-colors cursor-pointer ${
                  filterTab === tab.key
                    ? 'bg-[#FFD600] text-black'
                    : 'bg-[#1D1D1D] border border-[#2B2B2B] text-neutral-400 hover:text-white'
                }`}
              >
                {tab.label}
              </button>
            ))}
          </div>
        </div>

        {/* Table */}
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse">
            <thead>
              <tr className="border-b border-[#242424] text-[10px] font-bold tracking-wider text-neutral-500 uppercase">
                <th className="pb-3 pl-2">PLAYER</th>
                <th className="pb-3">PLAY STYLE</th>
                <th className="pb-3">ELO RATING</th>
                <th className="pb-3">NO-SHOWS</th>
                <th className="pb-3">STATUS</th>
                <th className="pb-3 text-right pr-2">ACTION</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-[#202020] text-xs">
              {filteredMembers.map((member) => (
                <tr
                  key={member.id}
                  className="hover:bg-[#1B1B1B] transition-colors"
                >
                  <td className="py-3.5 pl-2">
                    <div className="flex items-center gap-3">
                      <div
                        className={`w-8 h-8 rounded-full border flex items-center justify-center text-[11px] font-bold ${member.avatarBg}`}
                      >
                        {member.initials}
                      </div>
                      <div>
                        <p className="font-bold text-white">{member.name}</p>
                        <p className="text-[11px] text-neutral-500">
                          {member.email}
                        </p>
                      </div>
                    </div>
                  </td>

                  <td className="py-3.5 text-neutral-300">
                    {member.playStyle}
                  </td>

                  <td
                    className={`py-3.5 font-bold ${
                      member.status === 'Suspended'
                        ? 'text-neutral-500'
                        : 'text-[#FFD600]'
                    }`}
                  >
                    {member.elo.toLocaleString()}
                  </td>

                  <td
                    className={`py-3.5 font-semibold ${
                      member.noShows === 0
                        ? 'text-emerald-400'
                        : member.noShows === 1
                        ? 'text-neutral-300'
                        : member.noShows === 2
                        ? 'text-[#FFD600]'
                        : 'text-rose-400'
                    }`}
                  >
                    {member.noShows} / 3
                  </td>

                  <td className="py-3.5">
                    <span
                      className={`px-2.5 py-0.5 rounded text-[10px] font-semibold border ${
                        member.status === 'Active'
                          ? 'bg-emerald-500/15 text-emerald-400 border-emerald-500/30'
                          : member.status === 'Warning'
                          ? 'bg-[#FFD600]/15 text-[#FFD600] border-[#FFD600]/30'
                          : 'bg-rose-500/15 text-rose-400 border-rose-500/30'
                      }`}
                    >
                      {member.status}
                    </span>
                  </td>

                  <td className="py-3.5 text-right pr-2">
                    {member.status === 'Suspended' ? (
                      <button
                        onClick={() => handleRestore(member.id)}
                        className="text-xs font-bold text-[#FFD600] hover:underline cursor-pointer"
                      >
                        Restore →
                      </button>
                    ) : (
                      <button className="text-xs font-medium text-neutral-400 hover:text-white cursor-pointer">
                        Manage →
                      </button>
                    )}
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    </div>
  );
}