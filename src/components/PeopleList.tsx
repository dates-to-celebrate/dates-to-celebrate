import React, { useEffect, useState } from 'react';
import { supabase } from '../lib/supabase';
import { useAuth } from '../contexts/AuthContext';
import { Plus, User, Calendar, Gift as GiftIcon, Trash2, Edit2, X } from 'lucide-react';
import { PersonDetail } from './PersonDetail';

interface Person {
  id: string;
  name: string;
  relationship: string;
  purpose: string;
  photo_url: string | null;
  notes: string;
  created_at: string;
}

interface Profile {
  is_premium: boolean;
}

export const PeopleList: React.FC = () => {
  const { user } = useAuth();
  const [people, setPeople] = useState<Person[]>([]);
  const [profile, setProfile] = useState<Profile | null>(null);
  const [loading, setLoading] = useState(true);
  const [showAddForm, setShowAddForm] = useState(false);
  const [showEditForm, setShowEditForm] = useState(false);
  const [editingPerson, setEditingPerson] = useState<Person | null>(null);
  const [selectedPerson, setSelectedPerson] = useState<Person | null>(null);
  const [formData, setFormData] = useState({
    name: '',
    relationship: 'Brother',
    relationshipCustom: '',
    purpose: 'Birthday',
    notes: '',
    dateType: '',
    dateTypeCustom: '',
    date: '',
  });
  const [error, setError] = useState('');

  useEffect(() => {
    if (user) {
      loadProfile();
      loadPeople();
    }
  }, [user]);

  const loadProfile = async () => {
    const { data } = await supabase
      .from('profiles')
      .select('is_premium')
      .eq('id', user!.id)
      .maybeSingle();

    if (data) {
      setProfile(data);
    }
  };

  const loadPeople = async () => {
    setLoading(true);
    const { data, error } = await supabase
      .from('people')
      .select('*')
      .eq('user_id', user!.id)
      .order('created_at', { ascending: false });

    if (error) {
      console.error('Error loading people:', error);
    } else {
      setPeople(data || []);
    }
    setLoading(false);
  };

  const relationshipOptions = [
    'Brother', 'Father', 'Friend', 'Grandfather', 'Grandmother',
    'Husband', 'Mother', 'Sister', 'Wife', 'Custom'
  ];


  const handleAddPerson = async (e: React.FormEvent) => {
    e.preventDefault();
    setError('');

    const maxPeople = profile?.is_premium ? 10 : 2;
    if (people.length >= maxPeople) {
      setError(`You've reached the limit of ${maxPeople} people. ${!profile?.is_premium ? 'Upgrade to Premium to add up to 10 people.' : ''}`);
      return;
    }

    if (!formData.name.trim()) {
      setError('Please enter a name');
      return;
    }

    const finalRelationship = formData.relationship === 'Custom'
      ? formData.relationshipCustom.trim()
      : formData.relationship;

    if (!finalRelationship) {
      setError('Please enter a relationship');
      return;
    }

    if (formData.dateType && !formData.date) {
      setError('Please enter a date for the selected type');
      return;
    }

    if (formData.dateType === 'custom' && !formData.dateTypeCustom.trim()) {
      setError('Please enter a custom type for the date');
      return;
    }

    if (formData.date && !formData.dateType) {
      setError('Please select a type for the date');
      return;
    }

    const { data, error: insertError } = await supabase
      .from('people')
      .insert({
        user_id: user!.id,
        name: formData.name.trim(),
        relationship: finalRelationship,
        purpose: formData.purpose,
        notes: formData.notes.trim(),
      })
      .select()
      .single();

    if (insertError) {
      setError('Failed to add person');
      console.error(insertError);
    } else {
      if (formData.dateType && formData.date) {
        const getTitle = () => {
          if (formData.dateType === 'custom' && formData.dateTypeCustom) {
            return formData.dateTypeCustom;
          }
          if (formData.dateType === 'birthday') return 'Birthday';
          if (formData.dateType === 'anniversary') return 'Anniversary';
          if (formData.dateType === 'name day') return 'Name day';
          return 'Important Date';
        };

        await supabase.from('important_dates').insert({
          person_id: data.id,
          user_id: user!.id,
          date_type: formData.dateType,
          date: formData.date,
          title: getTitle(),
          recurring: true,
          reminder_days: 7,
          reminder_rule_preset: 'intensive'
        });
      }

      setPeople([data, ...people]);
      setFormData({
        name: '',
        relationship: 'Brother',
        relationshipCustom: '',
        purpose: 'Birthday',
        notes: '',
        dateType: '',
        dateTypeCustom: '',
        date: '',
      });
      setShowAddForm(false);
    }
  };

  const handleEditPerson = (person: Person) => {
    setEditingPerson(person);
    const isCustomRelationship = !relationshipOptions.slice(0, -1).includes(person.relationship);

    setFormData({
      name: person.name,
      relationship: isCustomRelationship ? 'Custom' : person.relationship,
      relationshipCustom: isCustomRelationship ? person.relationship : '',
      purpose: person.purpose,
      notes: person.notes,
      dateType: '',
      dateTypeCustom: '',
      date: '',
    });
    setShowEditForm(true);
  };

  const handleUpdatePerson = async (e: React.FormEvent) => {
    e.preventDefault();
    setError('');

    if (!editingPerson) return;

    if (!formData.name.trim()) {
      setError('Please enter a name');
      return;
    }

    const finalRelationship = formData.relationship === 'Custom'
      ? formData.relationshipCustom.trim()
      : formData.relationship;

    if (!finalRelationship) {
      setError('Please enter a relationship');
      return;
    }

    const { error: updateError } = await supabase
      .from('people')
      .update({
        name: formData.name.trim(),
        relationship: finalRelationship,
        notes: formData.notes.trim(),
        updated_at: new Date().toISOString(),
      })
      .eq('id', editingPerson.id);

    if (updateError) {
      setError('Failed to update person');
      console.error(updateError);
    } else {
      await loadPeople();
      setFormData({
        name: '',
        relationship: 'Brother',
        relationshipCustom: '',
        purpose: 'Birthday',
        notes: '',
        dateType: '',
        dateTypeCustom: '',
        date: '',
      });
      setShowEditForm(false);
      setEditingPerson(null);
    }
  };

  const handleDeletePerson = async (id: string) => {
    if (!confirm('Are you sure you want to delete this person? This will also delete all their dates and gift suggestions.')) {
      return;
    }

    const { error } = await supabase
      .from('people')
      .delete()
      .eq('id', id);

    if (error) {
      console.error('Error deleting person:', error);
    } else {
      setPeople(people.filter(p => p.id !== id));
    }
  };

  const maxPeople = profile?.is_premium ? 10 : 2;
  const canAddMore = people.length < maxPeople;

  if (loading) {
    return (
      <div className="flex items-center justify-center py-12">
        <div className="text-gray-600">Loading...</div>
      </div>
    );
  }

  if (selectedPerson) {
    return (
      <PersonDetail
        person={selectedPerson}
        onBack={() => setSelectedPerson(null)}
        onUpdate={loadPeople}
      />
    );
  }

  return (
    <div>
      <div className="flex justify-between items-center mb-6">
        <div>
          <h2 className="text-2xl font-bold text-gray-900">Your People</h2>
          <p className="text-gray-600 text-sm mt-1">
            {people.length} of {maxPeople} people {!profile?.is_premium && '(Free tier)'}
          </p>
        </div>
        {canAddMore && (
          <button
            onClick={() => setShowAddForm(true)}
            className="flex items-center gap-2 bg-gradient-to-r from-rose-500 to-amber-500 text-white px-6 py-3 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition shadow-lg"
          >
            <Plus className="w-5 h-5" />
            Add Person
          </button>
        )}
      </div>

      {!canAddMore && (
        <div className="bg-amber-50 border border-amber-200 rounded-lg p-4 mb-6">
          <p className="text-amber-800">
            {profile?.is_premium
              ? "You've reached the maximum of 10 people."
              : "You've reached the free tier limit. Upgrade to Premium to add up to 10 people."}
          </p>
        </div>
      )}

      {showAddForm && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
          <div className="bg-white rounded-2xl shadow-2xl max-w-md w-full p-8 relative">
            <button
              onClick={() => {
                setShowAddForm(false);
                setError('');
                setFormData({
                  name: '',
                  relationship: 'Brother',
                  relationshipCustom: '',
                  purpose: 'Birthday',
                  notes: '',
                  dateType: '',
                  dateTypeCustom: '',
                  date: '',
                });
              }}
              className="absolute top-4 right-4 text-gray-400 hover:text-gray-600"
            >
              <X className="w-6 h-6" />
            </button>

            <h3 className="text-2xl font-bold text-gray-900 mb-6">Add New Person</h3>

            <form onSubmit={handleAddPerson} className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Name *
                </label>
                <input
                  type="text"
                  value={formData.name}
                  onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                  required
                />
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Relationship *
                </label>
                <select
                  value={formData.relationship}
                  onChange={(e) => setFormData({ ...formData, relationship: e.target.value, relationshipCustom: '' })}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                  required
                >
                  {relationshipOptions.map(option => (
                    <option key={option} value={option}>{option}</option>
                  ))}
                </select>
                {formData.relationship === 'Custom' && (
                  <input
                    type="text"
                    value={formData.relationshipCustom}
                    onChange={(e) => setFormData({ ...formData, relationshipCustom: e.target.value })}
                    placeholder="Enter custom relationship"
                    className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent mt-2"
                    required
                  />
                )}
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Notes
                </label>
                <textarea
                  value={formData.notes}
                  onChange={(e) => setFormData({ ...formData, notes: e.target.value })}
                  placeholder="Any additional notes about this person..."
                  rows={3}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                />
              </div>

              <div className="border-t pt-4 bg-rose-50 -mx-8 px-8 py-4 rounded-lg">
                <h4 className="text-base font-semibold text-gray-900 mb-1">
                  Add an important date (optional)
                </h4>
                <p className="text-xs text-gray-600 mb-3">You can always add more dates later from the person's detail page</p>

                <div className="space-y-3">
                  <div>
                    <label className="block text-sm font-medium text-gray-700 mb-1">Type</label>
                    <select
                      value={formData.dateType}
                      onChange={(e) => setFormData({ ...formData, dateType: e.target.value, dateTypeCustom: '' })}
                      className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                    >
                      <option value="">Select type (or skip to add later)</option>
                      <option value="birthday">Birthday</option>
                      <option value="anniversary">Anniversary</option>
                      <option value="name day">Name day</option>
                      <option value="custom">Custom</option>
                    </select>
                  </div>

                  {formData.dateType === 'custom' && (
                    <div>
                      <label className="block text-sm font-medium text-gray-700 mb-1">Custom Type *</label>
                      <input
                        type="text"
                        value={formData.dateTypeCustom}
                        onChange={(e) => setFormData({ ...formData, dateTypeCustom: e.target.value })}
                        placeholder="e.g., Graduation, Wedding, Promotion"
                        className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                        required
                      />
                    </div>
                  )}

                  <div>
                    <label className="block text-sm font-medium text-gray-700 mb-1">Date</label>
                    <input
                      type="date"
                      value={formData.date}
                      onChange={(e) => setFormData({ ...formData, date: e.target.value })}
                      className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                    />
                  </div>
                </div>
              </div>

              {error && (
                <div className="bg-red-50 text-red-600 px-4 py-3 rounded-lg text-sm">
                  {error}
                </div>
              )}

              <button
                type="submit"
                className="w-full bg-gradient-to-r from-rose-500 to-amber-500 text-white py-3 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition"
              >
                Add Person
              </button>
            </form>
          </div>
        </div>
      )}

      {showEditForm && editingPerson && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
          <div className="bg-white rounded-2xl shadow-2xl max-w-md w-full p-8 relative max-h-[90vh] overflow-y-auto">
            <button
              onClick={() => {
                setShowEditForm(false);
                setEditingPerson(null);
                setError('');
                setFormData({
                  name: '',
                  relationship: 'Brother',
                  relationshipCustom: '',
                  purpose: 'Birthday',
                  purposeCustom: '',
                  notes: '',
                  addDate: false,
                  dateType: 'birthday',
                  date: '',
                  dateTitle: ''
                });
              }}
              className="absolute top-4 right-4 text-gray-400 hover:text-gray-600"
            >
              <X className="w-6 h-6" />
            </button>

            <h3 className="text-2xl font-bold text-gray-900 mb-6">Edit Person</h3>

            <form onSubmit={handleUpdatePerson} className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Name *
                </label>
                <input
                  type="text"
                  value={formData.name}
                  onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                  required
                />
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Relationship *
                </label>
                <select
                  value={formData.relationship}
                  onChange={(e) => setFormData({ ...formData, relationship: e.target.value, relationshipCustom: '' })}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                  required
                >
                  {relationshipOptions.map(option => (
                    <option key={option} value={option}>{option}</option>
                  ))}
                </select>
                {formData.relationship === 'Custom' && (
                  <input
                    type="text"
                    value={formData.relationshipCustom}
                    onChange={(e) => setFormData({ ...formData, relationshipCustom: e.target.value })}
                    placeholder="Enter custom relationship"
                    className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent mt-2"
                    required
                  />
                )}
              </div>

              <div>
                <label className="block text-sm font-medium text-gray-700 mb-1">
                  Notes
                </label>
                <textarea
                  value={formData.notes}
                  onChange={(e) => setFormData({ ...formData, notes: e.target.value })}
                  placeholder="Any additional notes about this person..."
                  rows={3}
                  className="w-full px-4 py-3 border border-gray-300 rounded-lg focus:ring-2 focus:ring-rose-500 focus:border-transparent"
                />
              </div>

              {error && (
                <div className="bg-red-50 text-red-600 px-4 py-3 rounded-lg text-sm">
                  {error}
                </div>
              )}

              <button
                type="submit"
                className="w-full bg-gradient-to-r from-rose-500 to-amber-500 text-white py-3 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition"
              >
                Update Person
              </button>
            </form>
          </div>
        </div>
      )}

      {people.length === 0 ? (
        <div className="text-center py-12 bg-white rounded-lg shadow">
          <User className="w-16 h-16 text-gray-400 mx-auto mb-4" />
          <h3 className="text-xl font-semibold text-gray-900 mb-2">No people yet</h3>
          <p className="text-gray-600 mb-6">Start by adding people whose dates you want to track</p>
          <button
            onClick={() => setShowAddForm(true)}
            className="inline-flex items-center gap-2 bg-gradient-to-r from-rose-500 to-amber-500 text-white px-6 py-3 rounded-lg font-semibold hover:from-rose-600 hover:to-amber-600 transition"
          >
            <Plus className="w-5 h-5" />
            Add Your First Person
          </button>
        </div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {people.map((person) => (
            <div
              key={person.id}
              className="bg-white rounded-lg shadow-md hover:shadow-lg transition p-6 cursor-pointer"
              onClick={() => setSelectedPerson(person)}
            >
              <div className="flex items-start justify-between mb-4">
                <div className="flex items-center gap-3">
                  <div className="w-12 h-12 bg-gradient-to-r from-rose-500 to-amber-500 rounded-full flex items-center justify-center">
                    <User className="w-6 h-6 text-white" />
                  </div>
                  <div>
                    <h3 className="font-semibold text-gray-900">{person.name}</h3>
                    <p className="text-sm text-gray-600">{person.relationship}</p>
                  </div>
                </div>
                <div className="flex gap-2">
                  <button
                    onClick={(e) => {
                      e.stopPropagation();
                      handleEditPerson(person);
                    }}
                    className="text-gray-400 hover:text-blue-600 transition"
                  >
                    <Edit2 className="w-4 h-4" />
                  </button>
                  <button
                    onClick={(e) => {
                      e.stopPropagation();
                      handleDeletePerson(person.id);
                    }}
                    className="text-gray-400 hover:text-red-600 transition"
                  >
                    <Trash2 className="w-4 h-4" />
                  </button>
                </div>
              </div>

              {person.notes && (
                <p className="text-sm text-gray-600 mb-4 line-clamp-2">{person.notes}</p>
              )}

              <div className="flex gap-4 text-sm text-gray-500">
                <div className="flex items-center gap-1">
                  <Calendar className="w-4 h-4" />
                  <span>Dates</span>
                </div>
                <div className="flex items-center gap-1">
                  <GiftIcon className="w-4 h-4" />
                  <span>Gifts</span>
                </div>
              </div>
            </div>
          ))}
        </div>
      )}
    </div>
  );
};
