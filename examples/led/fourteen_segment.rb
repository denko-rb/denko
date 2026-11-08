#
# Demo available characters on a fourteen-segment display.
#
require 'bundler/setup'
require 'denko'

PINS  = {
          a:  14,
          b:   5,
          c:  13,
          d:  11,
          e:   6,
          f:  19,
          g1: 15,
          g2: 10,
          h:  18,
          j:  17,
          k:  16,
          l:   9,
          m:   8,
          n:   7,
          cathode: 3
        }

board = Denko::Board.new(Denko::Connection::Serial.new)
fsd   = Denko::LED::FourteenSegment.new board: board,
                                         pins:  PINS

letters = ('A'..'Z').to_a
digits = (0..9).map(&:to_s)
symbols = %w[? ' " @ _ - + * / \\]
chars = letters + digits + symbols

fsd.clear
fsd.on

chars.cycle do |char|
  fsd.write(char)
  sleep 1
  fsd.clear
end
