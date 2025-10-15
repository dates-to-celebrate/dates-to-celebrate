import React, { useEffect, useState } from 'react';
import { supabase } from '../lib/supabase';
import { Gift, ExternalLink, DollarSign, Search, TrendingUp, Store, Sparkles } from 'lucide-react';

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

interface PopularGift {
  suggestion: string;
  count: number;
  categories: string[];
}

const GIFT_CATEGORIES = [
  'Electronics',
  'Fashion',
  'Books',
  'Home & Garden',
  'Jewelry',
  'Sports',
  'Beauty',
  'Toys & Games',
  '18+',
  'Travel'
];

export const PartnerGifts: React.FC = () => {
  const [gifts, setGifts] = useState<PartnerGift[]>([]);
  const [popularGifts, setPopularGifts] = useState<PopularGift[]>([]);
  const [filteredGifts, setFilteredGifts] = useState<PartnerGift[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategories, setSelectedCategories] = useState<string[]>([]);
  const [ageVerified, setAgeVerified] = useState(false);
  const [showAgeVerification, setShowAgeVerification] = useState(false);

  useEffect(() => {
    loadData();
  }, []);

  useEffect(() => {
    filterGifts();
  }, [searchQuery, selectedCategories, gifts]);

  const loadData = async () => {
    setLoading(true);

    const { data: giftsData } = await supabase
      .from('partner_gifts')
      .select('*')
      .eq('active', true)
      .order('created_at', { ascending: false });

    if (giftsData) {
      setGifts(giftsData);
    }

    const { data: suggestionsData } = await supabase
      .from('gift_suggestions')
      .select('suggestion, categories');

    if (suggestionsData) {
      const giftCounts = suggestionsData.reduce((acc: Record<string, PopularGift>, item) => {
        const suggestion = item.suggestion.toLowerCase();
        if (!acc[suggestion]) {
          acc[suggestion] = {
            suggestion: item.suggestion,
            count: 0,
            categories: item.categories || []
          };
        }
        acc[suggestion].count += 1;
        return acc;
      }, {});

      const sorted = Object.values(giftCounts)
        .sort((a, b) => b.count - a.count)
        .slice(0, 12);

      setPopularGifts(sorted);
    }

    setLoading(false);
  };

  const filterGifts = () => {
    let filtered = [...gifts];

    if (selectedCategories.length > 0) {
      filtered = filtered.filter(gift =>
        selectedCategories.some(cat =>
          gift.tags.includes(cat) || gift.category === cat
        )
      );
    }

    if (searchQuery.trim()) {
      const query = searchQuery.toLowerCase();
      filtered = filtered.filter(gift =>
        gift.title.toLowerCase().includes(query) ||
        gift.description.toLowerCase().includes(query) ||
        gift.tags.some(tag => tag.toLowerCase().includes(query))
      );
    }

    setFilteredGifts(filtered);
  };

  const toggleCategory = (category: string) => {
    if (category === '18+' && !ageVerified) {
      setShowAgeVerification(true);
      return;
    }

    setSelectedCategories(prev =>
      prev.includes(category)
        ? prev.filter(c => c !== category)
        : [...prev, category]
    );
  };

  const handleAgeVerification = (verified: boolean) => {
    setShowAgeVerification(false);
    if (verified) {
      setAgeVerified(true);
      setSelectedCategories(prev => [...prev, '18+']);
    }
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center py-12">
        <div className="text-gray-600">Loading gift suggestions...</div>
      </div>
    );
  }

  return (
    <div className="space-y-8">
      {showAgeVerification && (
        <div className="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
          <div className="bg-white rounded-lg p-8 max-w-md mx-4 shadow-xl">
            <h3 className="text-2xl font-bold text-gray-900 mb-4">Age Verification Required</h3>
            <p className="text-gray-600 mb-6">
              You must be 18 years or older to view this category. Please confirm your age to continue.
            </p>
            <div className="flex gap-3">
              <button
                onClick={() => handleAgeVerification(true)}
                className="flex-1 bg-rose-600 text-white px-6 py-3 rounded-lg font-semibold hover:bg-rose-700 transition"
              >
                I am 18 or older
              </button>
              <button
                onClick={() => handleAgeVerification(false)}
                className="flex-1 bg-gray-200 text-gray-700 px-6 py-3 rounded-lg font-semibold hover:bg-gray-300 transition"
              >
                Cancel
              </button>
            </div>
          </div>
        </div>
      )}

      <div className="mb-8">
        <div className="flex items-center gap-3 mb-4">
          <Gift className="w-8 h-8 text-rose-600" />
          <div>
            <h2 className="text-2xl font-bold text-gray-900">Gift Ideas & Partners</h2>
            <p className="text-gray-600 text-sm">Discover perfect gifts and exclusive partner offers</p>
          </div>
        </div>

        <div className="flex flex-col gap-4 mt-6">
          <div className="relative">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 w-5 h-5 text-gray-400" />
            <input
              type="text"
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
              placeholder="Search gifts..."
              className="w-full pl-10 pr-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
            />
          </div>

          <div>
            <label className="block text-sm font-medium text-gray-700 mb-2">Filter by Category</label>
            <div className="flex flex-wrap gap-2">
              {GIFT_CATEGORIES.map((category) => (
                <button
                  key={category}
                  onClick={() => toggleCategory(category)}
                  className={`px-4 py-2 rounded-lg text-sm font-medium transition ${
                    selectedCategories.includes(category)
                      ? 'bg-rose-500 text-white'
                      : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                  }`}
                >
                  {category}
                </button>
              ))}
            </div>
          </div>
        </div>
      </div>

      <div className="bg-gradient-to-br from-amber-50 to-rose-50 rounded-2xl p-6 shadow-md">
        <div className="flex items-center gap-2 mb-4">
          <TrendingUp className="w-6 h-6 text-amber-600" />
          <h3 className="text-xl font-bold text-gray-900">Popular Gift Choices</h3>
        </div>
        <p className="text-sm text-gray-600 mb-4">See what gifts our community loves the most</p>

        {popularGifts.length === 0 ? (
          <p className="text-gray-500 text-center py-8">No popular gifts yet</p>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-3">
            {popularGifts.map((gift, index) => (
              <div
                key={index}
                className="bg-white rounded-lg p-4 shadow-sm hover:shadow-md transition"
              >
                <div className="flex items-start justify-between mb-2">
                  <p className="font-semibold text-gray-900 flex-1">{gift.suggestion}</p>
                  <span className="text-xs bg-amber-100 text-amber-700 px-2 py-1 rounded-full ml-2">
                    {gift.count}x
                  </span>
                </div>
                {gift.categories.length > 0 && (
                  <div className="flex flex-wrap gap-1 mt-2">
                    {gift.categories.slice(0, 3).map((cat, idx) => (
                      <span
                        key={idx}
                        className="text-xs bg-rose-100 text-rose-700 px-2 py-1 rounded-full"
                      >
                        {cat}
                      </span>
                    ))}
                  </div>
                )}
              </div>
            ))}
          </div>
        )}
      </div>

      <div>
        <div className="flex items-center gap-2 mb-6">
          <Store className="w-6 h-6 text-rose-600" />
          <h3 className="text-xl font-bold text-gray-900">Partner Offers</h3>
        </div>

        {filteredGifts.length === 0 ? (
          <div className="text-center py-12 bg-white rounded-lg shadow">
            <Gift className="w-16 h-16 text-gray-400 mx-auto mb-4" />
            <h3 className="text-xl font-semibold text-gray-900 mb-2">No partner offers found</h3>
            <p className="text-gray-600">
              {selectedCategories.length > 0 || searchQuery
                ? 'Try adjusting your search or filters'
                : 'Check back soon for exclusive partner deals'}
            </p>
          </div>
        ) : (
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            {filteredGifts.map((gift) => (
              <div
                key={gift.id}
                className="bg-white rounded-lg shadow-md hover:shadow-xl transition overflow-hidden"
              >
                {gift.image_url ? (
                  <div className="h-48 bg-gray-200 overflow-hidden">
                    <img
                      src={gift.image_url}
                      alt={gift.title}
                      className="w-full h-full object-cover"
                    />
                  </div>
                ) : (
                  <div className="h-48 bg-gradient-to-br from-rose-100 to-amber-100 flex items-center justify-center">
                    <Gift className="w-16 h-16 text-rose-400" />
                  </div>
                )}

                <div className="p-6">
                  <div className="flex items-start justify-between mb-2">
                    <h3 className="font-bold text-gray-900 text-lg flex-1">{gift.title}</h3>
                    <div className="flex items-center gap-1 text-rose-600 font-bold text-lg">
                      <DollarSign className="w-5 h-5" />
                      {gift.price.toFixed(2)}
                    </div>
                  </div>

                  <p className="text-sm text-gray-600 mb-3 line-clamp-2">{gift.description}</p>

                  <div className="flex flex-wrap gap-2 mb-4">
                    {gift.tags.slice(0, 3).map((tag, index) => (
                      <span
                        key={index}
                        className="text-xs bg-rose-100 text-rose-700 px-2 py-1 rounded-full"
                      >
                        {tag}
                      </span>
                    ))}
                  </div>

                  <div className="flex items-center justify-between pt-4 border-t">
                    <span className="text-sm text-gray-500">via {gift.partner_name}</span>
                    <a
                      href={gift.affiliate_link}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="flex items-center gap-2 bg-gradient-to-r from-rose-500 to-amber-500 text-white px-4 py-2 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition text-sm"
                    >
                      View Gift
                      <ExternalLink className="w-4 h-4" />
                    </a>
                  </div>
                </div>
              </div>
            ))}
          </div>
        )}
      </div>

      <div className="bg-white rounded-2xl p-6 shadow-md">
        <div className="flex items-center gap-2 mb-4">
          <Sparkles className="w-6 h-6 text-rose-600" />
          <h3 className="text-xl font-bold text-gray-900">Explore More Ideas</h3>
        </div>
        <p className="text-gray-600 mb-6">
          Need inspiration? Browse by category to discover the perfect gift for any occasion.
        </p>
        <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-5 gap-3">
          {GIFT_CATEGORIES.map((category) => (
            <button
              key={category}
              onClick={() => {
                setSelectedCategories([category]);
                window.scrollTo({ top: 0, behavior: 'smooth' });
              }}
              className="p-4 bg-gradient-to-br from-rose-50 to-amber-50 hover:from-rose-100 hover:to-amber-100 rounded-lg text-center transition font-medium text-gray-700 hover:text-gray-900"
            >
              {category}
            </button>
          ))}
        </div>
      </div>
    </div>
  );
};
