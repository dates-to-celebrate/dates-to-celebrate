import React, { useEffect, useState } from 'react';
import { supabase } from '../lib/supabase';
import { useAuth } from '../contexts/AuthContext';
import { ArrowLeft, Calendar, Gift as GiftIcon, Plus, Trash2, X, Check, Edit2, ExternalLink, DollarSign } from 'lucide-react';

interface Person {
  id: string;
  name: string;
  relationship: string;
  purpose: string;
  notes: string;
}

interface ImportantDate {
  id: string;
  date_type: string;
  date: string;
  title: string;
  recurring: boolean;
  reminder_days: number;
  reminder_rule_preset: string;
}

interface GiftSuggestion {
  id: string;
  suggestion: string;
  price_range: string;
  purchased: boolean;
  for_date_id: string | null;
  categories: string[];
}

interface PartnerGift {
  id: string;
  title: string;
  description: string;
  image_url: string | null;
  price: number;
  currency: string;
  partner_name: string;
  affiliate_link: string;
  category: string;
  tags: string[];
}

interface PersonDetailProps {
  person: Person;
  onBack: () => void;
  onUpdate: () => void;
}

export const PersonDetail: React.FC<PersonDetailProps> = ({ person, onBack, onUpdate }) => {
  const { user } = useAuth();
  const [dates, setDates] = useState<ImportantDate[]>([]);
  const [gifts, setGifts] = useState<GiftSuggestion[]>([]);
  const [partnerGifts, setPartnerGifts] = useState<PartnerGift[]>([]);
  const [userCurrency, setUserCurrency] = useState('USD');
  const [showDateForm, setShowDateForm] = useState(false);
  const [showGiftForm, setShowGiftForm] = useState(false);
  const [editingDate, setEditingDate] = useState<ImportantDate | null>(null);
  const [editingGift, setEditingGift] = useState<GiftSuggestion | null>(null);
  const [dateForm, setDateForm] = useState({
    date_type: 'birthday',
    date: '',
    title: '',
    recurring: true,
    reminder_days: 7,
    reminder_rule_preset: 'intensive',
  });
  const [giftForm, setGiftForm] = useState({
    suggestion: '',
    price_range: '',
    categories: [] as string[],
  });

  useEffect(() => {
    detectUserCurrency();
    loadDates();
    loadGifts();
  }, [person.id]);

  useEffect(() => {
    loadPartnerGifts();
  }, [gifts]);

  const detectUserCurrency = () => {
    try {
      const userLocale = navigator.language || 'en-US';
      const regionCurrencyMap: Record<string, string> = {
        'en-US': 'USD',
        'en-GB': 'GBP',
        'de': 'EUR',
        'fr': 'EUR',
        'es': 'EUR',
        'it': 'EUR',
        'nl': 'EUR',
        'pt': 'EUR',
        'ja': 'JPY',
        'zh': 'CNY',
        'ko': 'KRW',
        'ru': 'RUB',
        'in': 'INR',
      };

      for (const [locale, currency] of Object.entries(regionCurrencyMap)) {
        if (userLocale.startsWith(locale)) {
          setUserCurrency(currency);
          return;
        }
      }

      if (userLocale.includes('EU') || userLocale.endsWith('-EU')) {
        setUserCurrency('EUR');
      }
    } catch (error) {
      setUserCurrency('USD');
    }
  };

  const loadDates = async () => {
    const { data } = await supabase
      .from('important_dates')
      .select('*')
      .eq('person_id', person.id)
      .order('date', { ascending: true });

    if (data) setDates(data);
  };

  const loadGifts = async () => {
    const { data } = await supabase
      .from('gift_suggestions')
      .select('*')
      .eq('person_id', person.id)
      .order('created_at', { ascending: false });

    if (data) setGifts(data);
  };

  const loadPartnerGifts = async () => {
    if (gifts.length === 0) {
      setPartnerGifts([]);
      return;
    }

    const allCategories = gifts.flatMap(g => g.categories || []);
    const allPriceRanges = gifts.map(g => g.price_range).filter(Boolean);

    if (allCategories.length === 0) {
      setPartnerGifts([]);
      return;
    }

    const maxPrice = allPriceRanges.length > 0
      ? Math.max(...allPriceRanges.map(pr => {
          const match = pr.match(/(\d+)/g);
          return match ? Math.max(...match.map(Number)) : 0;
        }))
      : 500;

    const { data } = await supabase
      .from('partner_gifts')
      .select('*')
      .eq('active', true)
      .lte('price', maxPrice)
      .order('created_at', { ascending: false })
      .limit(6);

    if (data) {
      const filtered = data.filter(gift =>
        allCategories.some(cat =>
          gift.tags.includes(cat) || gift.category === cat
        )
      );
      setPartnerGifts(filtered);
    }
  };

  const handleAddDate = async (e: React.FormEvent) => {
    e.preventDefault();

    const getTitle = () => {
      if (dateForm.date_type === 'custom' && dateForm.title) {
        return dateForm.title;
      }
      if (dateForm.date_type === 'birthday') return 'Birthday';
      if (dateForm.date_type === 'anniversary') return 'Anniversary';
      if (dateForm.date_type === 'name day') return 'Name day';
      return 'Important Date';
    };

    const { data, error } = await supabase
      .from('important_dates')
      .insert({
        person_id: person.id,
        user_id: user!.id,
        date_type: dateForm.date_type,
        date: dateForm.date,
        title: getTitle(),
        recurring: dateForm.recurring,
        reminder_days: dateForm.reminder_days,
        reminder_rule_preset: dateForm.reminder_rule_preset,
      })
      .select()
      .single();

    if (!error && data) {
      if (dateForm.reminder_rule_preset === 'intensive') {
        await supabase.from('reminder_rules').insert([
          { important_date_id: data.id, user_id: user!.id, rule_type: 'fixed', days_before: 30, frequency: 'once', active: true },
          { important_date_id: data.id, user_id: user!.id, rule_type: 'countdown', days_before: 21, frequency: 'weekly', active: true },
          { important_date_id: data.id, user_id: user!.id, rule_type: 'countdown', days_before: 7, frequency: 'daily', active: true },
        ]);
      }

      setDates([...dates, data]);
      setDateForm({ date_type: 'birthday', date: '', title: '', recurring: true, reminder_days: 7, reminder_rule_preset: 'intensive' });
      setShowDateForm(false);
    }
  };

  const handleEditDate = (date: ImportantDate) => {
    setEditingDate(date);
    setDateForm({
      date_type: date.date_type,
      date: date.date,
      title: date.title,
      recurring: date.recurring,
      reminder_days: date.reminder_days,
      reminder_rule_preset: date.reminder_rule_preset,
    });
    setShowDateForm(true);
  };

  const handleUpdateDate = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!editingDate) return;

    const getTitle = () => {
      if (dateForm.date_type === 'custom' && dateForm.title) {
        return dateForm.title;
      }
      if (dateForm.date_type === 'birthday') return 'Birthday';
      if (dateForm.date_type === 'anniversary') return 'Anniversary';
      if (dateForm.date_type === 'name day') return 'Name day';
      return 'Important Date';
    };

    const { error } = await supabase
      .from('important_dates')
      .update({
        date_type: dateForm.date_type,
        date: dateForm.date,
        title: getTitle(),
        recurring: dateForm.recurring,
        reminder_days: dateForm.reminder_days,
        reminder_rule_preset: dateForm.reminder_rule_preset,
        updated_at: new Date().toISOString(),
      })
      .eq('id', editingDate.id);

    if (!error) {
      await supabase.from('reminder_rules').delete().eq('important_date_id', editingDate.id);

      if (dateForm.reminder_rule_preset === 'intensive') {
        await supabase.from('reminder_rules').insert([
          { important_date_id: editingDate.id, user_id: user!.id, rule_type: 'fixed', days_before: 30, frequency: 'once', active: true },
          { important_date_id: editingDate.id, user_id: user!.id, rule_type: 'countdown', days_before: 21, frequency: 'weekly', active: true },
          { important_date_id: editingDate.id, user_id: user!.id, rule_type: 'countdown', days_before: 7, frequency: 'daily', active: true },
        ]);
      }

      await loadDates();
      setDateForm({ date_type: 'birthday', date: '', title: '', recurring: true, reminder_days: 7, reminder_rule_preset: 'intensive' });
      setShowDateForm(false);
      setEditingDate(null);
    }
  };

  const handleDeleteDate = async (id: string) => {
    const { error } = await supabase
      .from('important_dates')
      .delete()
      .eq('id', id);

    if (!error) {
      setDates(dates.filter(d => d.id !== id));
    }
  };

  const handleAddGift = async (e: React.FormEvent) => {
    e.preventDefault();

    const { data, error } = await supabase
      .from('gift_suggestions')
      .insert({
        person_id: person.id,
        user_id: user!.id,
        suggestion: giftForm.suggestion,
        price_range: giftForm.price_range,
        purchased: false,
        categories: giftForm.categories,
      })
      .select()
      .single();

    if (!error && data) {
      setGifts([data, ...gifts]);
      setGiftForm({ suggestion: '', price_range: '', categories: [] });
      setShowGiftForm(false);
    }
  };

  const handleEditGift = (gift: GiftSuggestion) => {
    setEditingGift(gift);
    setGiftForm({
      suggestion: gift.suggestion,
      price_range: gift.price_range,
      categories: gift.categories || [],
    });
    setShowGiftForm(true);
  };

  const handleUpdateGift = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!editingGift) return;

    const { error } = await supabase
      .from('gift_suggestions')
      .update({
        suggestion: giftForm.suggestion,
        price_range: giftForm.price_range,
        categories: giftForm.categories,
        updated_at: new Date().toISOString(),
      })
      .eq('id', editingGift.id);

    if (!error) {
      await loadGifts();
      setGiftForm({ suggestion: '', price_range: '', categories: [] });
      setShowGiftForm(false);
      setEditingGift(null);
    }
  };

  const toggleGiftPurchased = async (gift: GiftSuggestion) => {
    const { error } = await supabase
      .from('gift_suggestions')
      .update({ purchased: !gift.purchased })
      .eq('id', gift.id);

    if (!error) {
      setGifts(gifts.map(g => g.id === gift.id ? { ...g, purchased: !g.purchased } : g));
    }
  };

  const handleDeleteGift = async (id: string) => {
    const { error } = await supabase
      .from('gift_suggestions')
      .delete()
      .eq('id', id);

    if (!error) {
      setGifts(gifts.filter(g => g.id !== id));
    }
  };

  const formatDate = (dateStr: string) => {
    const date = new Date(dateStr + 'T00:00:00');
    return date.toLocaleDateString('en-US', { month: 'long', day: 'numeric', year: 'numeric' });
  };

  return (
    <div>
      <button
        onClick={onBack}
        className="flex items-center gap-2 text-gray-600 hover:text-gray-900 mb-6 transition"
      >
        <ArrowLeft className="w-5 h-5" />
        Back to People
      </button>

      <div className="bg-white rounded-lg shadow-lg p-6 mb-6">
        <div className="flex items-start justify-between">
          <div>
            <h2 className="text-3xl font-bold text-gray-900 mb-2">{person.name}</h2>
            <p className="text-gray-600">{person.relationship}</p>
            {person.notes && (
              <p className="text-gray-700 mt-4">{person.notes}</p>
            )}
          </div>
        </div>
      </div>

      <div className="space-y-6">
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
          <div className="bg-white rounded-lg shadow-lg p-6">
            <div className="flex justify-between items-center mb-6">
              <h3 className="text-xl font-bold text-gray-900 flex items-center gap-2">
                <Calendar className="w-6 h-6 text-rose-600" />
                Important Dates
              </h3>
            <button
              onClick={() => setShowDateForm(true)}
              className="flex items-center gap-2 bg-rose-500 text-white px-4 py-2 rounded-lg hover:bg-rose-600 transition text-sm"
            >
              <Plus className="w-4 h-4" />
              Add Date
            </button>
          </div>

          {dates.length === 0 ? (
            <p className="text-gray-600 text-center py-8">No dates added yet</p>
          ) : (
            <div className="space-y-3">
              {dates.map((date) => (
                <div key={date.id} className="flex items-center justify-between p-4 bg-rose-50 rounded-lg">
                  <div className="flex-1">
                    <p className="font-semibold text-gray-900">{date.title}</p>
                    <p className="text-sm text-gray-600">{formatDate(date.date)}</p>
                    <p className="text-xs text-gray-500 mt-1">
                      {date.recurring ? 'Annual' : 'One-time'} •
                      {date.reminder_rule_preset === 'intensive' ? ' Intensive reminders (30d, weekly, daily)' : ` Remind ${date.reminder_days} days before`}
                    </p>
                  </div>
                  <div className="flex gap-2">
                    <button
                      onClick={() => handleEditDate(date)}
                      className="text-gray-400 hover:text-blue-600 transition"
                    >
                      <Edit2 className="w-4 h-4" />
                    </button>
                    <button
                      onClick={() => handleDeleteDate(date.id)}
                      className="text-gray-400 hover:text-red-600 transition"
                    >
                      <Trash2 className="w-4 h-4" />
                    </button>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>

        <div className="bg-white rounded-lg shadow-lg p-6">
          <div className="flex justify-between items-center mb-6">
            <h3 className="text-xl font-bold text-gray-900 flex items-center gap-2">
              <GiftIcon className="w-6 h-6 text-amber-600" />
              Gift Ideas
            </h3>
            <button
              onClick={() => setShowGiftForm(true)}
              className="flex items-center gap-2 bg-amber-500 text-white px-4 py-2 rounded-lg hover:bg-amber-600 transition text-sm"
            >
              <Plus className="w-4 h-4" />
              Add Gift
            </button>
          </div>

          {gifts.length === 0 ? (
            <p className="text-gray-600 text-center py-8">No gift ideas yet</p>
          ) : (
            <div className="space-y-3">
              {gifts.map((gift) => (
                <div key={gift.id} className={`flex items-start justify-between p-4 rounded-lg ${gift.purchased ? 'bg-green-50' : 'bg-amber-50'}`}>
                  <div className="flex items-start gap-3 flex-1">
                    <button
                      onClick={() => toggleGiftPurchased(gift)}
                      className={`mt-1 w-5 h-5 rounded border-2 flex items-center justify-center transition ${
                        gift.purchased
                          ? 'bg-green-500 border-green-500'
                          : 'border-gray-300 hover:border-amber-500'
                      }`}
                    >
                      {gift.purchased && <Check className="w-3 h-3 text-white" />}
                    </button>
                    <div className="flex-1">
                      <p className={`font-semibold ${gift.purchased ? 'line-through text-gray-600' : 'text-gray-900'}`}>
                        {gift.suggestion}
                      </p>
                      {gift.price_range && (
                        <p className="text-sm text-gray-600">{gift.price_range}</p>
                      )}
                    </div>
                  </div>
                  <div className="flex gap-2 ml-2">
                    <button
                      onClick={() => handleEditGift(gift)}
                      className="text-gray-400 hover:text-blue-600 transition"
                    >
                      <Edit2 className="w-4 h-4" />
                    </button>
                    <button
                      onClick={() => handleDeleteGift(gift.id)}
                      className="text-gray-400 hover:text-red-600 transition"
                    >
                      <Trash2 className="w-4 h-4" />
                    </button>
                  </div>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>

      {partnerGifts.length > 0 && (
        <div className="bg-gradient-to-br from-rose-50 to-amber-50 rounded-lg shadow-lg p-6">
          <div className="flex items-center gap-2 mb-4">
            <GiftIcon className="w-6 h-6 text-rose-600" />
            <div>
              <h3 className="text-xl font-bold text-gray-900">Partner Suggestions for {person.name}</h3>
              <p className="text-sm text-gray-600">Based on your gift ideas and preferences</p>
            </div>
          </div>

          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
            {partnerGifts.map((gift) => (
              <div
                key={gift.id}
                className="bg-white rounded-lg shadow hover:shadow-md transition overflow-hidden"
              >
                {gift.image_url ? (
                  <div className="h-32 bg-gray-200 overflow-hidden">
                    <img
                      src={gift.image_url}
                      alt={gift.title}
                      className="w-full h-full object-cover"
                    />
                  </div>
                ) : (
                  <div className="h-32 bg-gradient-to-br from-rose-100 to-amber-100 flex items-center justify-center">
                    <GiftIcon className="w-12 h-12 text-rose-400" />
                  </div>
                )}

                <div className="p-4">
                  <div className="flex items-start justify-between mb-2">
                    <h4 className="font-bold text-gray-900 text-sm flex-1 line-clamp-2">{gift.title}</h4>
                    <div className="flex items-center gap-0.5 text-rose-600 font-bold text-sm ml-2">
                      <DollarSign className="w-4 h-4" />
                      {gift.price.toFixed(0)}
                    </div>
                  </div>

                  <p className="text-xs text-gray-600 mb-2 line-clamp-2">{gift.description}</p>

                  <div className="flex flex-wrap gap-1 mb-3">
                    {gift.tags.slice(0, 2).map((tag, index) => (
                      <span
                        key={index}
                        className="text-xs bg-rose-100 text-rose-700 px-2 py-0.5 rounded-full"
                      >
                        {tag}
                      </span>
                    ))}
                  </div>

                  <div className="flex items-center justify-between pt-3 border-t">
                    <span className="text-xs text-gray-500">{gift.partner_name}</span>
                    <a
                      href={gift.affiliate_link}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="flex items-center gap-1 bg-gradient-to-r from-rose-500 to-amber-500 text-white px-3 py-1.5 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition text-xs"
                    >
                      View
                      <ExternalLink className="w-3 h-3" />
                    </a>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>
      )}
      </div>

      {showDateForm && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
          <div className="bg-white rounded-2xl shadow-2xl max-w-md w-full p-8 relative">
            <button
              onClick={() => {
                setShowDateForm(false);
                setEditingDate(null);
                setDateForm({ date_type: 'birthday', date: '', title: '', recurring: true, reminder_days: 7, reminder_rule_preset: 'intensive' });
              }}
              className="absolute top-4 right-4 text-gray-400 hover:text-gray-600"
            >
              <X className="w-6 h-6" />
            </button>

            <h3 className="text-2xl font-bold text-gray-900 mb-6">{editingDate ? 'Edit' : 'Add'} Important Date</h3>

            <form onSubmit={editingDate ? handleUpdateDate : handleAddDate} className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">Type *</label>
                <select
                  value={dateForm.date_type}
                  onChange={(e) => setDateForm({ ...dateForm, date_type: e.target.value })}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                  required
                >
                  <option value="birthday">Birthday</option>
                  <option value="anniversary">Anniversary</option>
                  <option value="name day">Name day</option>
                  <option value="custom">Custom</option>
                </select>
              </div>

              {dateForm.date_type === 'custom' && (
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">Custom Type *</label>
                  <input
                    type="text"
                    value={dateForm.title}
                    onChange={(e) => setDateForm({ ...dateForm, title: e.target.value })}
                    placeholder="Enter custom type (e.g., Graduation, Promotion)"
                    className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                    required
                  />
                </div>
              )}

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">Date *</label>
                <input
                  type="date"
                  value={dateForm.date}
                  onChange={(e) => setDateForm({ ...dateForm, date: e.target.value })}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                  required
                />
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">Reminder Schedule</label>
                <select
                  value={dateForm.reminder_rule_preset}
                  onChange={(e) => setDateForm({ ...dateForm, reminder_rule_preset: e.target.value })}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                >
                  <option value="default">Default (7 days before)</option>
                  <option value="intensive">Intensive (30 days, then weekly, then daily)</option>
                  <option value="custom">Custom</option>
                </select>
              </div>

              {dateForm.reminder_rule_preset === 'custom' && (
                <div>
                  <label className="block text-sm font-medium text-gray-700 mb-1">Remind me (days before)</label>
                  <input
                    type="number"
                    value={dateForm.reminder_days}
                    onChange={(e) => setDateForm({ ...dateForm, reminder_days: parseInt(e.target.value) })}
                    min="1"
                    max="365"
                    className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                  />
                </div>
              )}

              <div className="flex items-center gap-2">
                <input
                  type="checkbox"
                  id="recurring"
                  checked={dateForm.recurring}
                  onChange={(e) => setDateForm({ ...dateForm, recurring: e.target.checked })}
                  className="w-4 h-4 text-rose-600 border-gray-300 rounded focus:ring-rose-500"
                />
                <label htmlFor="recurring" className="text-sm text-gray-700">
                  Recurring (annual)
                </label>
              </div>

              <button
                type="submit"
                className="w-full bg-gradient-to-r from-rose-500 to-amber-500 text-white py-3 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition"
              >
                {editingDate ? 'Update' : 'Add'} Date
              </button>
            </form>
          </div>
        </div>
      )}

      {showGiftForm && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
          <div className="bg-white rounded-2xl shadow-2xl max-w-md w-full p-8 relative">
            <button
              onClick={() => {
                setShowGiftForm(false);
                setEditingGift(null);
                setGiftForm({ suggestion: '', price_range: '', categories: [] });
              }}
              className="absolute top-4 right-4 text-gray-400 hover:text-gray-600"
            >
              <X className="w-6 h-6" />
            </button>

            <h3 className="text-2xl font-bold text-gray-900 mb-6">{editingGift ? 'Edit' : 'Add'} Gift Idea</h3>

            <form onSubmit={editingGift ? handleUpdateGift : handleAddGift} className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">Gift Idea *</label>
                <input
                  type="text"
                  value={giftForm.suggestion}
                  onChange={(e) => setGiftForm({ ...giftForm, suggestion: e.target.value })}
                  placeholder="e.g., Wireless headphones"
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-amber-500 focus:border-transparent"
                  required
                />
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">Price Range</label>
                <select
                  value={giftForm.price_range}
                  onChange={(e) => setGiftForm({ ...giftForm, price_range: e.target.value })}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-amber-500 focus:border-transparent"
                >
                  <option value="">Select price range</option>
                  <option value={`0-50 ${userCurrency}`}>Up to 50 {userCurrency}</option>
                  <option value={`50-100 ${userCurrency}`}>50-100 {userCurrency}</option>
                  <option value={`100-500 ${userCurrency}`}>100-500 {userCurrency}</option>
                  <option value={`500+ ${userCurrency}`}>500+ {userCurrency}</option>
                </select>
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-2">
                  Gift Categories (for partner suggestions)
                </label>
                <div className="grid grid-cols-2 gap-2">
                  {['Electronics', 'Fashion', 'Books', 'Home & Garden', 'Jewelry', 'Sports', 'Beauty', 'Toys & Games', 'Adult Toys', 'Travel'].map((category) => (
                    <label key={category} className="flex items-center gap-2 p-2 border border-gray-200 rounded-lg hover:bg-gray-50 cursor-pointer">
                      <input
                        type="checkbox"
                        checked={giftForm.categories.includes(category)}
                        onChange={(e) => {
                          const newCategories = e.target.checked
                            ? [...giftForm.categories, category]
                            : giftForm.categories.filter(c => c !== category);
                          setGiftForm({ ...giftForm, categories: newCategories });
                        }}
                        className="w-4 h-4 text-amber-600 border-gray-300 rounded focus:ring-amber-500"
                      />
                      <span className="text-sm text-gray-700">{category}</span>
                    </label>
                  ))}
                </div>
                <p className="text-xs text-gray-500 mt-2">
                  Select categories to receive personalized offers from our partners
                </p>
              </div>

              <button
                type="submit"
                className="w-full bg-gradient-to-r from-rose-500 to-amber-500 text-white py-3 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition"
              >
                {editingGift ? 'Update' : 'Add'} Gift Idea
              </button>
            </form>
          </div>
        </div>
      )}
    </div>
  );
};
