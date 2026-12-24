import { rankValue } from './cards';
import type { Play, Seat, Suit } from './types';

export const ledSuit = (trick: readonly Play[]): Suit | null => trick[0]?.card.suit ?? null;

/** The highest spade, or with none the highest card of the suit led. */
export function trickWinner(plays: readonly Play[]): Seat {
  let best = plays[0];
  for (const p of plays.slice(1)) {
    const a = p.card,
      b = best.card;
    if (a.suit === b.suit ? rankValue(a) > rankValue(b) : a.suit === 'spades') best = p;
  }
  return best.seat;
}
