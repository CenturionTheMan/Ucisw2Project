LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
ENTITY ps2_filterTestBech IS
END ps2_filterTestBech;
 
ARCHITECTURE behavior OF ps2_filterTestBech IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT PS2_FILTER
    PORT(
         DATA_IN : IN  std_logic_vector(7 downto 0);
         DATA_READY : IN  std_logic;
         DATA_OUT : OUT  std_logic_vector(7 downto 0);
         F0 : OUT  std_logic;
         DATA_READY_OUT : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal DATA_IN : std_logic_vector(7 downto 0) := (others => '0');
   signal DATA_READY : std_logic := '0';

 	--Outputs
   signal DATA_OUT : std_logic_vector(7 downto 0);
   signal F0 : std_logic;
   signal DATA_READY_OUT : std_logic;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
   --constant <clock>_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: PS2_FILTER PORT MAP (
          DATA_IN => DATA_IN,
          DATA_READY => DATA_READY,
          DATA_OUT => DATA_OUT,
          F0 => F0,
          DATA_READY_OUT => DATA_READY_OUT
        );


   PROCESS
		procedure TransmPS2( Byte : std_logic_vector( 7 downto 0 ) ) is
		  variable Frame : std_logic_vector( 10 downto 0 ) := "11" & Byte & '0';
		begin
		  -- Parity calculation
		  for i in 0 to 7 loop
			Frame( 9 ) := Frame( 9 ) xor Byte( i );
		  end loop;
		  -- Transmission of the frame; Fclk = 10kHz
		  for i in 0 to 10 loop
			PS2_Data <= Frame( i );
			wait for 5 us;
			PS2_Clk <= '0', '1' after 50 us;
			wait for 95 us;
		  end loop;
		end procedure;
	BEGIN
		wait for 15 us;
		TransmPS2( X"81" );
		wait for 200 us;
		TransmPS2( X"81" );
		wait for 200 us;
		TransmPS2( X"F0" );
		wait for 200 us;
		TransmPS2( X"81" );
		
		wait; -- will wait forever
	END PROCESS;


END;
