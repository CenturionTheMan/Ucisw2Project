library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use ieee.std_logic_signed.all;

entity PS2_Rx_Module is
    Port ( CLK : in  STD_LOGIC;
			  RESET : in STD_LOGIC;
           PS2_CLK : in  STD_LOGIC;
           PS2_DATA : in  STD_LOGIC;
           DATA_OUT : out  STD_LOGIC_VECTOR (7 downto 0);
           DATA_READY : out  STD_LOGIC);
end PS2_Rx_Module;

architecture Behavioral of PS2_Rx_Module is

	-- deklaracja stanow
	type state is (idle, busy, dataCheck, dataReady);
	
	-- zmienne przechowujace obecny stan i nastepny stan do przejscia
	signal currentState, nextState : state;
	
	-- zmienna przechowujaca otrzymane bity z portu. 8- dane, 3- konfiguracyjne
	signal dataReg: STD_LOGIC_VECTOR (10 downto 0) := "11111111111";
	
	-- zmienna liczaca otrzymane bity (liczy ile bitow juz zostalo odebranych)
	signal bitCounter: STD_LOGIC_VECTOR (3 downto 0) := "0000";
	
	-- zmienna przechowujaca poprzednia i obecna wartosc sygnalu zegara ps2 (uzuwana do wykrywania zbocza opadajacego)
	signal ps2ClockChangeReg: STD_LOGIC_VECTOR (1 downto 0) := "11";
	
	-- zmienna uzywana do uproszczenia warunkow 'if'. Ustawiana jest na '1' gdy wykryto zbocze opadajace zegara ps2
	signal isPs2ClockFalingEdge: STD_LOGIC := '0';
	
	-- zmienna uzywana do sprawdzania parzystosci odebranych bitow
	signal parityCheck: STD_LOGIC := '0';
	
begin

	-- W tym procesie wykrywane jest zbocze opadajace zegara ps2
	PS2_CLOCK_SYNCH : process(CLK) begin
		-- kiedy jest zbocze narastajace zegara
		if rising_edge(CLK) then 
			-- przypisz poprzednia wartosc zegara ps2 (z indeksu 1) do indexu 0
			ps2ClockChangeReg(0) <= ps2ClockChangeReg(1);
			-- przypisz obecna wartosc zegara ps2 do indexu 1
			ps2ClockChangeReg(1) <= PS2_CLK; -- assign current value of ps2 clock into index 1 of ps2ClockChangeReg (current value of ps2 clock)
		end if;
	end process;
	
	-- przypisz flage zbocza opadajacego zegara ps2
	-- z '1' do '0' == zbocze opadajace
	isPs2ClockFalingEdge <= ps2ClockChangeReg(0) and (not ps2ClockChangeReg(1));

	
	-- Licz odebrane bity (uzywane do identyfikacji stanu)
	COUNTER_PROCESS : process(CLK) begin
		if rising_edge(CLK) then
			-- jezeli jest reset lub obecny stan to dataReady
			if RESET = '1' or currentState = dataReady then
				-- zeruj licznik bitow
				bitCounter <= X"0";

			-- inaczej, jezeli jest zbocze opadajace zegara ps2
			elsif (isPs2ClockFalingEdge = '1') then 
				-- zwieksz licznik bitow
				bitCounter <= bitCounter + 1;
			end if;
		end if;
	end process;
	
	
	-- Zapisz bity do rejestru przesuwajac rejestr w prawo przy kazdym zboczu opadajacym zegara ps2
	-- (PS2 wysyla od najmniej znaczacego bitu do najbardziej znaczacego bitu)
	BITS_RECEIVER : process(CLK) begin
		if rising_edge(CLK) then
			-- jezeli jest reset
			if RESET = '1' then
				-- zeruj rejestry
				dataReg <= "11111111111";

			-- inaczej, jezeli jest zbocze opadajace zegara ps2
			elsif (isPs2ClockFalingEdge = '1') then
				-- przesun rejestry w prawo
				dataReg(9 downto 0) <= dataReg(10 downto 1);
				-- zapisz nowy bit do rejestru
				dataReg(10) <= PS2_DATA;
			end if;
		end if;	
	end process;
	
	-- sprawdz parzystosc odebranych bitow
	parityCheck <= not(dataReg(8) xor dataReg(7) xor dataReg(6) xor dataReg(5) 
						xor dataReg(4) xor dataReg(3) xor dataReg(2) xor dataReg(1));

	
	-- Process zmiany stanow
	STATE_SETUP : process(CLK) begin
		if rising_edge(CLK) then
			if reset = '1' then
				currentState <= idle;
			else
				currentState <= nextState; 
			end if;
		end if;
	end process;
		
	
	-- obsluga stanow
	STATE_MACHINE : process(currentState, dataReg, parityCheck, ps2ClockChangeReg, bitCounter) begin
		nextState <= currentState;
		
		case currentState is
			-- otrzymano pierwszy bit (start)
			when idle =>
				-- jezeli otrzymano start bit 
				if dataReg(10) = '0' then
					-- nastepny stan
					nextState <= busy;
				end if;
			
			-- jest w trakcie odbierania danych (kolejnyc bitow)
			when busy =>
				-- jezeli otrzymano 11 bitow
				if bitCounter = "1011" then
					-- nastepny stan
					nextState <= dataCheck;
				end if;
		
			-- sprawdz poprawnosc odebranych danych
			when dataCheck =>
				-- jezeli parzystosc jest poprawna i start bit = 0 i stop bit = 1
				if parityCheck = dataReg(9) and dataReg(0) = '0' and dataReg(10) = '1' then
					-- nastepny stan
					nextState <= dataReady;
				else 
					-- w innym przypadku, wroc do stanu poczatkowego
					nextState <= idle;
				end if;
			
			-- jezeli inny stan (np. dataReady)
			when others => 
				-- wroc do stanu poczatkowego
				nextState <= idle;
			
		end case;
	end process;
	
	-- sygnalizuj gotowosc danych
	DATA_READY <= '1' when currentState = dataReady else '0';

	-- przekazanie danych do wyjscia
	DATA_OUT <= dataReg(8 downto 1);
	
end Behavioral;