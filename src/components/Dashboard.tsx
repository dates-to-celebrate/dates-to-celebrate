import React, { useState } from 'react';
import { useAuth } from '../contexts/AuthContext';
import { LogOut, Users, Calendar, Gift, Globe, Sparkles } from 'lucide-react';
import { PeopleList } from './PeopleList';
import { CalendarView } from './CalendarView';
import { PartnerGifts } from './PartnerGifts';
import { GlobalCelebrations } from './GlobalCelebrations';

type View = 'people' | 'calendar' | 'gifts' | 'celebrations';

export const Dashboard: React.FC = () => {
  const { user, signOut } = useAuth();
  const [currentView, setCurrentView] = useState<View>('people');
  const [selectedCelebrationId, setSelectedCelebrationId] = useState<string | undefined>();

  return (
    <div className="min-h-screen bg-gradient-to-br from-rose-50 via-amber-50 to-rose-50">
      <nav className="bg-white border-b border-gray-200">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="flex justify-between items-center h-16">
            <div className="flex items-center gap-2">
              <Gift className="w-8 h-8 text-rose-600" />
              <span className="text-xl font-bold bg-gradient-to-r from-rose-600 to-amber-600 bg-clip-text text-transparent">
                Dates To Celebrate
              </span>
            </div>

            <div className="flex items-center gap-4">
              <span className="text-sm text-gray-600 hidden sm:block">
                {user?.email}
              </span>
              <button
                onClick={() => signOut()}
                className="flex items-center gap-2 px-4 py-2 text-gray-700 hover:text-rose-600 transition"
              >
                <LogOut className="w-4 h-4" />
                <span className="hidden sm:inline">Sign Out</span>
              </button>
            </div>
          </div>
        </div>
      </nav>

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <div className="flex flex-wrap gap-3 mb-8">
          <button
            onClick={() => setCurrentView('people')}
            className={`flex items-center gap-2 px-5 py-2.5 rounded-lg font-semibold transition text-sm ${
              currentView === 'people'
                ? 'bg-gradient-to-r from-rose-500 to-amber-500 text-white shadow-lg'
                : 'bg-white text-gray-700 hover:bg-gray-50'
            }`}
          >
            <Users className="w-5 h-5" />
            People
          </button>
          <button
            onClick={() => setCurrentView('calendar')}
            className={`flex items-center gap-2 px-5 py-2.5 rounded-lg font-semibold transition text-sm ${
              currentView === 'calendar'
                ? 'bg-gradient-to-r from-rose-500 to-amber-500 text-white shadow-lg'
                : 'bg-white text-gray-700 hover:bg-gray-50'
            }`}
          >
            <Calendar className="w-5 h-5" />
            Calendar
          </button>
          <button
            onClick={() => setCurrentView('celebrations')}
            className={`flex items-center gap-2 px-5 py-2.5 rounded-lg font-semibold transition text-sm ${
              currentView === 'celebrations'
                ? 'bg-gradient-to-r from-rose-500 to-amber-500 text-white shadow-lg'
                : 'bg-white text-gray-700 hover:bg-gray-50'
            }`}
          >
            <Globe className="w-5 h-5" />
            World Celebrations
          </button>
          <button
            onClick={() => setCurrentView('gifts')}
            className={`flex items-center gap-2 px-5 py-2.5 rounded-lg font-semibold transition text-sm ${
              currentView === 'gifts'
                ? 'bg-gradient-to-r from-rose-500 to-amber-500 text-white shadow-lg'
                : 'bg-white text-gray-700 hover:bg-gray-50'
            }`}
          >
            <Sparkles className="w-5 h-5" />
            Gift Ideas
          </button>
        </div>

        {currentView === 'people' && <PeopleList />}
        {currentView === 'calendar' && (
          <CalendarView
            onCelebrationClick={(celebration) => {
              setSelectedCelebrationId(celebration.id);
              setCurrentView('celebrations');
            }}
          />
        )}
        {currentView === 'celebrations' && (
          <GlobalCelebrations selectedCelebrationId={selectedCelebrationId} />
        )}
        {currentView === 'gifts' && <PartnerGifts />}
      </div>
    </div>
  );
};
