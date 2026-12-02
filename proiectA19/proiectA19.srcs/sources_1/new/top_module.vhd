----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.05.2026 18:33:20
-- Design Name: 
-- Module Name: top_module - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_module is
    Port ( clk        : in  STD_LOGIC;                      
           btn_start  : in  STD_LOGIC;                      
           btn_react  : in  STD_LOGIC;                      
           btn_reset  : in  STD_LOGIC;                      
           led_signal : out STD_LOGIC;                    
           led_fault  : out STD_LOGIC;                      
           anodes     : out STD_LOGIC_VECTOR (3 downto 0);  
           segments   : out STD_LOGIC_VECTOR (6 downto 0)   
    );
end top_module;

architecture Behavioral of top_module is


    component DivizorFrecv is
        Port ( clk : in STD_LOGIC; reset : in STD_LOGIC;
               en_1ms : out STD_LOGIC; en_disp : out STD_LOGIC );
    end component;

    component Debouncer is 
        Port ( btn_start, btn_react, btn_reset : in STD_LOGIC;
               en_start, en_react, en_reset    : out STD_LOGIC;
               clk                             : in STD_LOGIC );
    end component;

    component generator_de_nr_aleatorii is
        Port ( clk : in STD_LOGIC;
               en_1ms : in STD_LOGIC; 
               btn_start, btn_react, btn_reset : in STD_LOGIC;
               led_signal, led_fault : out STD_LOGIC;
               timer_out : out unsigned(15 downto 0) );
    end component;

    component Afisare_7seg is
        Port ( clk : in STD_LOGIC; en_disp : in STD_LOGIC;
               number : in unsigned(15 downto 0);
               anodes : out STD_LOGIC_VECTOR (3 downto 0);
               segments : out STD_LOGIC_VECTOR (6 downto 0) );
    end component;

    signal s_en_1ms, s_en_disp : STD_LOGIC;
    signal s_start, s_react, s_reset : STD_LOGIC;
    signal s_timer_val : unsigned(15 downto 0);

begin


    PM_Divizor: DivizorFrecv port map (
        clk => clk, reset => s_reset,
        en_1ms => s_en_1ms, en_disp => s_en_disp
    );

    PM_Debouncer: Debouncer port map (
        clk => clk,
        btn_start => btn_start, btn_react => btn_react, btn_reset => btn_reset,
        en_start => s_start, en_react => s_react, en_reset => s_reset
    );

   PM_FSM: generator_de_nr_aleatorii port map (
        clk => clk, en_1ms => s_en_1ms,
        btn_start => s_start, btn_react => s_react, btn_reset => s_reset,
        led_signal => led_signal, led_fault => led_fault,
        timer_out => s_timer_val
    );

    PM_Display: Afisare_7seg port map (
        clk => clk, en_disp => s_en_disp,
        number => s_timer_val,
        anodes => anodes, segments => segments
    );

end Behavioral;