--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   11:48:19 04/18/2024
-- Design Name:   
-- Module Name:   C:/Users/lab/Czw1115/Ucisw2Project/ps2FilterTestBench.vhd
-- Project Name:  Ucisw2Project
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: PS2_FILTER
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY ps2FilterTestBench IS
END ps2FilterTestBench;
 
ARCHITECTURE behavior OF ps2FilterTestBench IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT PS2_FILTER
    PORT(
         DATA_IN : IN  std_logic_vector(7 downto 0);
         DATA_READY : IN  std_logic;
			CLK : in  STD_LOGIC;
         DATA_OUT : OUT  std_logic_vector(7 downto 0);
         F0 : OUT  std_logic;
         DATA_READY_OUT : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal DATA_IN : std_logic_vector(7 downto 0) := (others => '0');
   signal DATA_READY : std_logic := '0';
	signal CLK : std_logic := '0';

 	--Outputs
   signal DATA_OUT : std_logic_vector(7 downto 0);
   signal F0 : std_logic;
   signal DATA_READY_OUT : std_logic;
   -- No clocks detected in port list. Replace <clock> below with 
   -- appropriate port name 
 
   constant CLK_period : time := 20 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: PS2_FILTER PORT MAP (
          DATA_IN => DATA_IN,
          DATA_READY => DATA_READY,
			 CLK => CLK,
          DATA_OUT => DATA_OUT,
          F0 => F0,
          DATA_READY_OUT => DATA_READY_OUT
        );

	-- Clock process definitions
   CLK_process :process
   begin
		CLK <= '0';
		wait for CLK_period/2;
		CLK <= '1';
		wait for CLK_period/2;
   end process;


   tmp :process
   begin
		wait for 15 us;
		DATA_IN <= X"81";
		DATA_READY <= '1';
		wait for CLK_period;
		DATA_READY <= '0';
		wait for 200 us;
		
		DATA_IN <= X"81";
		DATA_READY <= '1';
		wait for CLK_period;
		DATA_READY <= '0';
		wait for 200 us;
		
		DATA_IN <= X"F0";
		DATA_READY <= '1';
		wait for CLK_period;
		DATA_READY <= '0';
		wait for 200 us;
		
		DATA_IN <= X"81";
		DATA_READY <= '1';
		wait for CLK_period;
		DATA_READY <= '0';
		wait for 200 us;
		
		wait for 15 us;
		DATA_IN <= X"81";
		DATA_READY <= '1';
		wait for CLK_period;
		DATA_READY <= '0';
		wait for 200 us;
		
		DATA_IN <= X"81";
		DATA_READY <= '1';
		wait for CLK_period;
		DATA_READY <= '0';
		wait for 200 us;
		
		DATA_IN <= X"F0";
		DATA_READY <= '1';
		wait for CLK_period;
		DATA_READY <= '0';
		wait for 200 us;
		
		DATA_IN <= X"81";
		DATA_READY <= '1';
		wait for CLK_period;
		DATA_READY <= '0';
		wait for 200 us;
   end process;

END;
