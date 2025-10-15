import React, { useEffect, useState } from 'react';
import { supabase } from '../lib/supabase';
import { useAuth } from '../contexts/AuthContext';
import { Calendar, Globe, Settings, X } from 'lucide-react';

interface GlobalCelebration {
  id: string;
  name: string;
  date: string;
  category: string;
  religion: string | null;
  culture: string | null;
  description: string;
  how_to_celebrate: string;
  partner_offers: string;
}

interface CelebrationPreferences {
  show_religious: boolean;
  religions: string[];
  show_cultural: boolean;
  cultures: string[];
  show_international_days: boolean;
}

interface GlobalCelebrationsProps {
  selectedCelebrationId?: string;
}

export const GlobalCelebrations: React.FC<GlobalCelebrationsProps> = ({ selectedCelebrationId }) => {
  const { user } = useAuth();
  const [celebrations, setCelebrations] = useState<GlobalCelebration[]>([]);
  const [filteredCelebrations, setFilteredCelebrations] = useState<GlobalCelebration[]>([]);
  const [preferences, setPreferences] = useState<CelebrationPreferences>({
    show_religious: false,
    religions: [],
    show_cultural: false,
    cultures: [],
    show_international_days: true,
  });
  const [showSettings, setShowSettings] = useState(false);
  const [loading, setLoading] = useState(true);
  const [selectedCelebration, setSelectedCelebration] = useState<GlobalCelebration | null>(null);

  const availableReligions = ['Christian', 'Muslim', 'Jewish', 'Hindu', 'Buddhist'];
  const availableCultures = ['USA', 'China', 'India', 'Global'];

  useEffect(() => {
    loadPreferences();
    loadCelebrations();
  }, []);

  useEffect(() => {
    if (selectedCelebrationId && celebrations.length > 0) {
      const celebration = celebrations.find(c => c.id === selectedCelebrationId);
      if (celebration) {
        setSelectedCelebration(celebration);
      }
    }
  }, [selectedCelebrationId, celebrations]);

  useEffect(() => {
    filterCelebrations();
  }, [celebrations, preferences]);

  const loadPreferences = async () => {
    const { data } = await supabase
      .from('user_celebration_preferences')
      .select('*')
      .eq('user_id', user!.id)
      .maybeSingle();

    if (data) {
      setPreferences({
        show_religious: data.show_religious,
        religions: data.religions,
        show_cultural: data.show_cultural,
        cultures: data.cultures,
        show_international_days: data.show_international_days,
      });
    }
  };

  const loadCelebrations = async () => {
    setLoading(true);
    const { data } = await supabase
      .from('global_celebrations')
      .select('*')
      .order('date', { ascending: true });

    if (data) {
      setCelebrations(data);
    }
    setLoading(false);
  };

  const filterCelebrations = () => {
    let filtered = celebrations.filter(celebration => {
      if (celebration.category === 'religious') {
        return preferences.show_religious &&
          celebration.religion &&
          preferences.religions.includes(celebration.religion);
      }

      if (celebration.category === 'cultural') {
        if (!preferences.show_cultural) return false;
        if (preferences.cultures.length === 0) return true;
        return celebration.culture && preferences.cultures.includes(celebration.culture);
      }

      if (celebration.category === 'international_day' || celebration.category === 'awareness_day') {
        return preferences.show_international_days;
      }

      return true;
    });

    setFilteredCelebrations(filtered);
  };

  const savePreferences = async () => {
    const { data: existing } = await supabase
      .from('user_celebration_preferences')
      .select('id')
      .eq('user_id', user!.id)
      .maybeSingle();

    if (existing) {
      await supabase
        .from('user_celebration_preferences')
        .update({
          show_religious: preferences.show_religious,
          religions: preferences.religions,
          show_cultural: preferences.show_cultural,
          cultures: preferences.cultures,
          show_international_days: preferences.show_international_days,
          updated_at: new Date().toISOString(),
        })
        .eq('user_id', user!.id);
    } else {
      await supabase
        .from('user_celebration_preferences')
        .insert({
          user_id: user!.id,
          show_religious: preferences.show_religious,
          religions: preferences.religions,
          show_cultural: preferences.show_cultural,
          cultures: preferences.cultures,
          show_international_days: preferences.show_international_days,
        });
    }

    setShowSettings(false);
  };

  const toggleReligion = (religion: string) => {
    setPreferences(prev => ({
      ...prev,
      religions: prev.religions.includes(religion)
        ? prev.religions.filter(r => r !== religion)
        : [...prev.religions, religion]
    }));
  };

  const toggleCulture = (culture: string) => {
    setPreferences(prev => ({
      ...prev,
      cultures: prev.cultures.includes(culture)
        ? prev.cultures.filter(c => c !== culture)
        : [...prev.cultures, culture]
    }));
  };

  const formatDate = (dateStr: string) => {
    const [month, day] = dateStr.split('-');
    const date = new Date(2024, parseInt(month) - 1, parseInt(day));
    return date.toLocaleDateString('en-US', { month: 'long', day: 'numeric' });
  };

  const getCategoryBadgeColor = (category: string) => {
    switch (category) {
      case 'religious': return 'bg-blue-100 text-blue-700';
      case 'cultural': return 'bg-green-100 text-green-700';
      case 'international_day': return 'bg-amber-100 text-amber-700';
      case 'awareness_day': return 'bg-rose-100 text-rose-700';
      default: return 'bg-gray-100 text-gray-700';
    }
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center py-12">
        <div className="text-gray-600">Loading celebrations...</div>
      </div>
    );
  }

  return (
    <div>
      <div className="flex justify-between items-start mb-8">
        <div className="flex items-center gap-3">
          <Globe className="w-8 h-8 text-rose-600" />
          <div>
            <h2 className="text-2xl font-bold text-gray-900">World Celebrations</h2>
            <p className="text-gray-600 text-sm">
              {filteredCelebrations.length} celebrations displayed
            </p>
          </div>
        </div>

        <button
          onClick={() => setShowSettings(true)}
          className="flex items-center gap-2 bg-white border border-gray-300 px-4 py-2 rounded-lg hover:bg-gray-50 transition"
        >
          <Settings className="w-5 h-5" />
          <span className="hidden sm:inline">Filter</span>
        </button>
      </div>

      {showSettings && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
          <div className="bg-white rounded-2xl shadow-2xl max-w-md w-full p-8 relative max-h-[90vh] overflow-y-auto">
            <button
              onClick={() => setShowSettings(false)}
              className="absolute top-4 right-4 text-gray-400 hover:text-gray-600"
            >
              <X className="w-6 h-6" />
            </button>

            <h3 className="text-2xl font-bold text-gray-900 mb-6">Celebration Preferences</h3>

            <div className="space-y-6">
              <div>
                <div className="flex items-center gap-2 mb-3">
                  <input
                    type="checkbox"
                    id="showInternational"
                    checked={preferences.show_international_days}
                    onChange={(e) => setPreferences({ ...preferences, show_international_days: e.target.checked })}
                    className="w-4 h-4 text-rose-600 border-gray-300 rounded focus:ring-rose-500"
                  />
                  <label htmlFor="showInternational" className="font-medium text-gray-900">
                    Show International Days
                  </label>
                </div>
                <p className="text-sm text-gray-600 ml-6">Coffee Day, Pizza Day, etc.</p>
              </div>

              <div>
                <div className="flex items-center gap-2 mb-3">
                  <input
                    type="checkbox"
                    id="showReligious"
                    checked={preferences.show_religious}
                    onChange={(e) => setPreferences({ ...preferences, show_religious: e.target.checked })}
                    className="w-4 h-4 text-rose-600 border-gray-300 rounded focus:ring-rose-500"
                  />
                  <label htmlFor="showReligious" className="font-medium text-gray-900">
                    Show Religious Celebrations
                  </label>
                </div>

                {preferences.show_religious && (
                  <div className="ml-6 space-y-2">
                    {availableReligions.map(religion => (
                      <div key={religion} className="flex items-center gap-2">
                        <input
                          type="checkbox"
                          id={`religion-${religion}`}
                          checked={preferences.religions.includes(religion)}
                          onChange={() => toggleReligion(religion)}
                          className="w-4 h-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
                        />
                        <label htmlFor={`religion-${religion}`} className="text-sm text-gray-700">
                          {religion}
                        </label>
                      </div>
                    ))}
                  </div>
                )}
              </div>

              <div>
                <div className="flex items-center gap-2 mb-3">
                  <input
                    type="checkbox"
                    id="showCultural"
                    checked={preferences.show_cultural}
                    onChange={(e) => setPreferences({ ...preferences, show_cultural: e.target.checked })}
                    className="w-4 h-4 text-rose-600 border-gray-300 rounded focus:ring-rose-500"
                  />
                  <label htmlFor="showCultural" className="font-medium text-gray-900">
                    Show Cultural Celebrations
                  </label>
                </div>

                {preferences.show_cultural && (
                  <div className="ml-6 space-y-2">
                    {availableCultures.map(culture => (
                      <div key={culture} className="flex items-center gap-2">
                        <input
                          type="checkbox"
                          id={`culture-${culture}`}
                          checked={preferences.cultures.includes(culture)}
                          onChange={() => toggleCulture(culture)}
                          className="w-4 h-4 text-green-600 border-gray-300 rounded focus:ring-green-500"
                        />
                        <label htmlFor={`culture-${culture}`} className="text-sm text-gray-700">
                          {culture}
                        </label>
                      </div>
                    ))}
                  </div>
                )}
              </div>
            </div>

            <button
              onClick={savePreferences}
              className="w-full mt-6 bg-gradient-to-r from-rose-500 to-amber-500 text-white py-3 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition"
            >
              Save Preferences
            </button>
          </div>
        </div>
      )}

      {filteredCelebrations.length === 0 ? (
        <div className="text-center py-12 bg-white rounded-lg shadow">
          <Calendar className="w-16 h-16 text-gray-400 mx-auto mb-4" />
          <h3 className="text-xl font-semibold text-gray-900 mb-2">No celebrations to show</h3>
          <p className="text-gray-600 mb-4">Adjust your filters to see celebrations</p>
          <button
            onClick={() => setShowSettings(true)}
            className="inline-flex items-center gap-2 bg-rose-500 text-white px-6 py-3 rounded-lg hover:bg-rose-600 transition"
          >
            <Settings className="w-5 h-5" />
            Open Filters
          </button>
        </div>
      ) : selectedCelebration ? (
        <div className="bg-white rounded-lg shadow-lg p-8">
          <button
            onClick={() => setSelectedCelebration(null)}
            className="mb-4 text-rose-600 hover:text-rose-700 font-medium flex items-center gap-2"
          >
            ← Back to all celebrations
          </button>

          <div className="flex items-center gap-3 mb-4">
            <h2 className="text-3xl font-bold text-gray-900">{selectedCelebration.name}</h2>
            <span className={`text-xs px-3 py-1 rounded-full ${getCategoryBadgeColor(selectedCelebration.category)}`}>
              {selectedCelebration.category.replace('_', ' ')}
            </span>
            {selectedCelebration.religion && (
              <span className="text-xs bg-blue-50 text-blue-700 px-3 py-1 rounded-full">
                {selectedCelebration.religion}
              </span>
            )}
          </div>

          <div className="flex items-center gap-2 text-gray-600 mb-6">
            <Calendar className="w-5 h-5" />
            <span className="text-lg">{formatDate(selectedCelebration.date)}</span>
          </div>

          <div className="space-y-6">
            <div>
              <h3 className="text-xl font-semibold text-gray-900 mb-2">Why This Day is Celebrated</h3>
              <p className="text-gray-700 leading-relaxed">{selectedCelebration.description}</p>
            </div>

            {selectedCelebration.how_to_celebrate && (
              <div>
                <h3 className="text-xl font-semibold text-gray-900 mb-3">How to Celebrate</h3>
                <div className="bg-gradient-to-r from-rose-50 to-amber-50 rounded-lg p-6">
                  <ul className="space-y-2">
                    {selectedCelebration.how_to_celebrate.split(',').map((idea, index) => (
                      <li key={index} className="flex items-start gap-3">
                        <span className="text-rose-600 font-bold mt-1">•</span>
                        <span className="text-gray-800">{idea.trim()}</span>
                      </li>
                    ))}
                  </ul>
                </div>
              </div>
            )}

            {/* Partner Offers Section - Reserved for future affiliate offers */}
            {selectedCelebration.partner_offers && selectedCelebration.partner_offers.trim() !== '' && (
              <div>
                <h3 className="text-xl font-semibold text-gray-900 mb-3">Special Offers & Deals</h3>
                <div className="bg-gradient-to-br from-green-50 via-emerald-50 to-teal-50 rounded-lg p-6 border border-green-200">
                  <p className="text-sm text-green-800 mb-4 font-medium">
                    🎁 Exclusive partner offers to help you celebrate this special day!
                  </p>
                  <div className="space-y-3">
                    {selectedCelebration.partner_offers.split('|').map((offer, index) => (
                      <div key={index} className="bg-white rounded-lg p-4 shadow-sm hover:shadow-md transition">
                        <div className="flex items-start gap-3">
                          <span className="text-green-600 font-bold text-lg">✓</span>
                          <div className="flex-1">
                            <p className="text-gray-900 font-medium">{offer.trim()}</p>
                          </div>
                        </div>
                      </div>
                    ))}
                  </div>
                  <p className="text-xs text-gray-600 mt-4 italic">
                    * Partner offers are subject to availability and terms. Click through to learn more.
                  </p>
                </div>
              </div>
            )}
          </div>
        </div>
      ) : (
        <div className="space-y-4">
          {filteredCelebrations.map((celebration) => (
            <div
              key={celebration.id}
              onClick={() => setSelectedCelebration(celebration)}
              className="bg-white rounded-lg shadow-md hover:shadow-lg transition p-6 cursor-pointer"
            >
              <div className="flex items-start justify-between">
                <div className="flex-1">
                  <div className="flex items-center gap-3 mb-2">
                    <h3 className="font-bold text-gray-900 text-lg">{celebration.name}</h3>
                    <span className={`text-xs px-2 py-1 rounded-full ${getCategoryBadgeColor(celebration.category)}`}>
                      {celebration.category.replace('_', ' ')}
                    </span>
                    {celebration.religion && (
                      <span className="text-xs bg-blue-50 text-blue-700 px-2 py-1 rounded-full">
                        {celebration.religion}
                      </span>
                    )}
                  </div>

                  <p className="text-gray-600 mb-2">{celebration.description}</p>

                  <div className="flex items-center gap-2 text-sm text-gray-500">
                    <Calendar className="w-4 h-4" />
                    <span>{formatDate(celebration.date)}</span>
                  </div>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
};
