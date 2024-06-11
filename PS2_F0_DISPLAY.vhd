library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use ieee.std_logic_signed.all;

-- Modul dziala tak, ze otrzymuje bajt z poprzedniego modulu (PS2_FILTER)
-- i wysyła dwa bajty do wyswietlenia na ekranie monitora.
-- Pierwszy bajt to informacja o tym, czy poprzedni bajt byl F0 (puszczenie guzika)
-- Drugi bajt to kod klawisza, ktory zostal nacisniety.

entity PS2_F0_DISPLAY is
    Port ( CLK : in  STD_LOGIC; 		-- zegar
           DATA_RDY : in  STD_LOGIC;	-- sygnal gotowosci danych (z poprzedniego modulu)
		   F0_IN : in STD_LOGIC;		-- sygnal informujacy o tym, czy poprzedni bajt byl F0
		   BUSY_IN : in STD_LOGIC;		-- sygnal informujacy o zajetosci linii wypisywania bajtu
           DATA_IN : in  STD_LOGIC_VECTOR (7 downto 0);	-- bajt do wyswietlenia (z poprzedniego modulu)
           DATA_OUT : out  STD_LOGIC_VECTOR (7 downto 0); -- bajt do wyswietlenia (kod klawisza albo informacja o F0)
           DATA_RDY_OUT : out  STD_LOGIC);	-- sygnal gotowosci danych
end PS2_F0_DISPLAY;

architecture Behavioral of PS2_F0_DISPLAY is

	-- deklaracja stanow
	type state is (idle, readyFirst, waitBetween, readySecond);
	signal currentState, nextState : state;	
	
	-- kod wyswieltany jezeli bajt byl poprzedzony F0 (puszczenie guzika)
	constant WAS_F0 : STD_LOGIC_VECTOR (7 downto 0) := X"01";

	-- kod wyswietlany jezeli bajt nie byl poprzedzony F0 (nacisniecie/trzymanie guzika)
	constant NOT_F0 : STD_LOGIC_VECTOR (7 downto 0) := X"02"; -- 2 dla nie F0
	
	-- zmienna przechowujaca informacje czy poprzedni bajt byl F0
	signal wasF0 : STD_LOGIC := '0';

	-- zmienna przechowujaca aktualny bajt do wyswietlenia
	signal currentData : STD_LOGIC_VECTOR (7 downto 0) := X"11";

	-- zmienna przechowujaca otrzymany pierwotnie bajt (z poprzedniego modulu)
	signal keyDataHolder : STD_LOGIC_VECTOR (7 downto 0);

begin
	-- standardowy proces zmiany stanow
	STATE_SETUP : process(CLK) begin
		if rising_edge(CLK) then
			currentState <= nextState; 
		end if;
	end process;

    -- proces obslugujacy stan
	STATE_MACHINE : process(currentState, DATA_RDY, F0_IN ) begin
		-- przypisanie obecnego stanu do nastepnego (jesli nie bedzie zmiany stanu) 
		nextState <= currentState;
		
		case currentState is

			-- czekaj na bajt
			when idle => 		
				-- jezeli jest nowy bajt
				if DATA_RDY = '1' then
					-- zapisz bajt nacisnietego guzika
					keyDataHolder <= DATA_IN;
					
					-- ustaw stan na na nastepny
					nextState <= readyFirst;

					-- zapisz informacje czy z otrzymanym bajtem byla informacja o F0 (czy guzik został puszczony czy nacisniety)
					wasF0 <= F0_IN;
				end if;
				
			-- jest bajt do wyswietlenia, ale najpierw wyswietl informacje o tym, czy bylo F0
			when readyFirst =>
				-- jezeli bajt byl poprzedzony F0
				if wasF0 = '1' then
					-- aktualny bajt do wyswietlenia to kod zmiennej WAS_F0
					currentData <= WAS_F0;
				else
					-- jezeli bajt nie byl poprzedzony F0, to wyswietl kod zmiennej NOT_F0
					currentData <= NOT_F0;
				end if;

				-- ustaw stan na czekanie na zwolnienie linii
				nextState <= waitBetween;
				
			-- dopoki czeka na zwolnienie linii
			when waitBetween =>
				-- jezeli linia jest wolna (poprzedni bajt zostal juz wyslany)
				if BUSY_IN = '0' then
					-- zmien stan na nastepny
					nextState <= readySecond;
				end if;
				
			-- wyswietl kod klawisza
			when readySecond =>
				-- ustaw aktualny bajt na ten, ktory zostal otrzymany pierwotnie (kod klawisza)
				currentData <= keyDataHolder;

				-- zmien stan na czekanie na nowy bajt
				nextState <= idle;
				
			-- w innych przypadkach, zmien stan na czekanie na nowy bajt (nie powinno byc nigdy wywolane)
			when others => 
				nextState <= idle;
				
		end case;
	end process;
	
	-- jezeli jest gotowy pierwszy bajt (informacja o F0) albo drugi bajt (kod klawisza), wyslij sygnal gotowosci
	-- dziala, poniewaz trwa on tylko jeden cykl zegara
	DATA_RDY_OUT <= '1' when currentState = readyFirst or currentState = readySecond else '0';

	-- ustaw wyjscie na aktualny bajt
	DATA_OUT <= currentData;

end Behavioral;