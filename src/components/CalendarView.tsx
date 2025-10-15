import React, { useEffect, useState } from 'react';
import { supabase } from '../lib/supabase';
import { useAuth } from '../contexts/AuthContext';
import { Calendar, ChevronLeft, ChevronRight } from 'lucide-react';

interface ImportantDate {
  id: string;
  date: string;
  title: string;
  date_type: string;
  recurring: boolean;
  reminder_days: number;
  person_id: string;
}

interface Person {
  id: string;
  name: string;
  relationship: string;
  purpose: string;
}

interface DateWithPerson extends ImportantDate {
  person: Person;
}

interface GlobalCelebration {
  id: string;
  name: string;
  date: string;
  category: string;
  religion: string | null;
  culture: string | null;
  description: string;
}

interface CalendarDay {
  date: Date;
  isCurrentMonth: boolean;
  events: DateWithPerson[];
  celebrations: GlobalCelebration[];
}

interface CalendarViewProps {
  onCelebrationClick?: (celebration: GlobalCelebration) => void;
}

export const CalendarView: React.FC<CalendarViewProps> = ({ onCelebrationClick }) => {
  const { user } = useAuth();
  const [allDates, setAllDates] = useState<DateWithPerson[]>([]);
  const [globalCelebrations, setGlobalCelebrations] = useState<GlobalCelebration[]>([]);
  const [loading, setLoading] = useState(true);
  const [currentDate, setCurrentDate] = useState(new Date());

  useEffect(() => {
    if (user) {
      loadAllDates();
      loadGlobalCelebrations();
    }
  }, [user]);

  const loadAllDates = async () => {
    setLoading(true);

    const { data: dates } = await supabase
      .from('important_dates')
      .select('*')
      .eq('user_id', user!.id);

    const { data: people } = await supabase
      .from('people')
      .select('id, name, relationship, purpose')
      .eq('user_id', user!.id);

    if (dates && people) {
      const peopleMap = new Map(people.map(p => [p.id, p]));

      const datesWithPeople: DateWithPerson[] = dates
        .map(date => {
          const person = peopleMap.get(date.person_id);
          if (!person) return null;

          return {
            ...date,
            person,
          };
        })
        .filter((d): d is DateWithPerson => d !== null);

      setAllDates(datesWithPeople);
    }

    setLoading(false);
  };

  const loadGlobalCelebrations = async () => {
    const { data } = await supabase
      .from('global_celebrations')
      .select('*');

    if (data) {
      setGlobalCelebrations(data);
    }
  };

  const generateCalendarDays = (): CalendarDay[] => {
    const year = currentDate.getFullYear();
    const month = currentDate.getMonth();

    const firstDay = new Date(year, month, 1);
    const lastDay = new Date(year, month + 1, 0);
    const startingDayOfWeek = firstDay.getDay();

    const days: CalendarDay[] = [];

    for (let i = 0; i < startingDayOfWeek; i++) {
      const date = new Date(year, month, -startingDayOfWeek + i + 1);
      days.push({ date, isCurrentMonth: false, events: [], celebrations: [] });
    }

    for (let day = 1; day <= lastDay.getDate(); day++) {
      const date = new Date(year, month, day);
      const events = getEventsForDate(date);
      const celebrations = getCelebrationsForDate(date);
      days.push({ date, isCurrentMonth: true, events, celebrations });
    }

    const remainingDays = 42 - days.length;
    for (let i = 1; i <= remainingDays; i++) {
      const date = new Date(year, month + 1, i);
      days.push({ date, isCurrentMonth: false, events: [], celebrations: [] });
    }

    return days;
  };

  const getEventsForDate = (date: Date): DateWithPerson[] => {
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');

    return allDates.filter(event => {
      const eventDate = event.date;
      const eventMonth = eventDate.substring(5, 7);
      const eventDay = eventDate.substring(8, 10);

      return eventMonth === month && eventDay === day;
    });
  };

  const getCelebrationsForDate = (date: Date): GlobalCelebration[] => {
    const month = String(date.getMonth() + 1).padStart(2, '0');
    const day = String(date.getDate()).padStart(2, '0');
    const dateString = `${month}-${day}`;

    return globalCelebrations.filter(celebration => celebration.date === dateString);
  };

  const goToPreviousMonth = () => {
    setCurrentDate(new Date(currentDate.getFullYear(), currentDate.getMonth() - 1));
  };

  const goToNextMonth = () => {
    setCurrentDate(new Date(currentDate.getFullYear(), currentDate.getMonth() + 1));
  };

  const goToToday = () => {
    setCurrentDate(new Date());
  };

  const isToday = (date: Date): boolean => {
    const today = new Date();
    return date.getDate() === today.getDate() &&
           date.getMonth() === today.getMonth() &&
           date.getFullYear() === today.getFullYear();
  };

  if (loading) {
    return (
      <div className="flex items-center justify-center py-12">
        <div className="text-gray-600">Loading calendar...</div>
      </div>
    );
  }

  const calendarDays = generateCalendarDays();
  const monthName = currentDate.toLocaleString('default', { month: 'long', year: 'numeric' });

  return (
    <div className="bg-white rounded-lg shadow-lg p-6">
      <div className="flex items-center justify-between mb-6">
        <div className="flex items-center gap-3">
          <Calendar className="w-8 h-8 text-rose-600" />
          <h2 className="text-2xl font-bold text-gray-900">{monthName}</h2>
        </div>

        <div className="flex items-center gap-2">
          <button
            onClick={goToToday}
            className="px-4 py-2 text-sm bg-rose-100 text-rose-700 rounded-lg hover:bg-rose-200 transition"
          >
            Today
          </button>
          <button
            onClick={goToPreviousMonth}
            className="p-2 hover:bg-gray-100 rounded-lg transition"
          >
            <ChevronLeft className="w-5 h-5" />
          </button>
          <button
            onClick={goToNextMonth}
            className="p-2 hover:bg-gray-100 rounded-lg transition"
          >
            <ChevronRight className="w-5 h-5" />
          </button>
        </div>
      </div>

      <div className="grid grid-cols-7 gap-2">
        {['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'].map(day => (
          <div key={day} className="text-center font-semibold text-gray-700 py-2 text-sm">
            {day}
          </div>
        ))}

        {calendarDays.map((day, index) => (
          <div
            key={index}
            className={`min-h-24 border rounded-lg p-2 ${
              day.isCurrentMonth ? 'bg-white' : 'bg-gray-50'
            } ${isToday(day.date) ? 'ring-2 ring-rose-500' : ''}`}
          >
            <div className={`text-sm font-semibold mb-1 ${
              day.isCurrentMonth ? 'text-gray-900' : 'text-gray-400'
            } ${isToday(day.date) ? 'text-rose-600' : ''}`}>
              {day.date.getDate()}
            </div>

            <div className="space-y-1">
              {day.events.slice(0, 2).map(event => (
                <div
                  key={event.id}
                  className="text-xs bg-rose-100 text-rose-800 px-2 py-1 rounded truncate"
                  title={`${event.person.name} - ${event.title}`}
                >
                  {event.person.name}
                </div>
              ))}
              {day.celebrations.slice(0, 2).map(celebration => (
                <button
                  key={celebration.id}
                  onClick={() => onCelebrationClick?.(celebration)}
                  className="w-full text-left text-xs bg-amber-100 text-amber-800 px-2 py-1 rounded truncate hover:bg-amber-200 transition"
                  title={celebration.name}
                >
                  🌍 {celebration.name}
                </button>
              ))}
              {(day.events.length + day.celebrations.length) > 4 && (
                <div className="text-xs text-gray-500">
                  +{(day.events.length + day.celebrations.length) - 4} more
                </div>
              )}
            </div>
          </div>
        ))}
      </div>

      {allDates.length === 0 && (
        <div className="text-center py-12 mt-6 border-t">
          <p className="text-gray-600">No events added yet. Add people and their important dates to see them on the calendar.</p>
        </div>
      )}
    </div>
  );
};
