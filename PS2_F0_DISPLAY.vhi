
-- VHDL Instantiation Created from source file PS2_F0_DISPLAY.vhd -- 13:15:04 05/16/2024
--
-- Notes: 
-- 1) This instantiation template has been automatically generated using types
-- std_logic and std_logic_vector for the ports of the instantiated module
-- 2) To use this template to instantiate this entity, cut-and-paste and then edit

	COMPONENT PS2_F0_DISPLAY
	PORT(
		CLK : IN std_logic;
		RESET : IN std_logic;
		DATA_RDY : IN std_logic;
		F0_IN : IN std_logic;
		DATA_IN : IN std_logic_vector(7 downto 0);          
		DATA_OUT : OUT std_logic_vector(7 downto 0);
		DATA_RDY_OUT : OUT std_logic
		);
	END COMPONENT;

	Inst_PS2_F0_DISPLAY: PS2_F0_DISPLAY PORT MAP(
		CLK => ,
		RESET => ,
		DATA_RDY => ,
		F0_IN => ,
		DATA_IN => ,
		DATA_OUT => ,
		DATA_RDY_OUT => 
	);


