----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 29.03.2026 10:38:50
-- Design Name: 
-- Module Name: mpg - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Debouncer is 
 Port ( btn_start: in STD_LOGIC;
        btn_react: in STD_LOGIC;
        btn_reset: in STD_LOGIC;
        en_start: out STD_LOGIC;
        en_react: out STD_LOGIC;
        en_reset: out STD_lOGIC;
        clk: in STD_LOGIC );
end Debouncer;

architecture Behavioral of Debouncer is

signal count: unsigned( 17 downto 0 ) := (others=> '0');
signal t: std_logic;  

signal s1, s2, s3: std_logic;
signal rct1, rct2, rct3: std_logic;
signal rst1, rst2, rst3: std_logic;

begin

    process(clk)
    begin
        if (rising_edge(clk)) then
            count <= count+1;
         end if;
     end process;

t<= '1' when count = x"FFFF" else '0';   --val max

    process(clk)
    begin
        if(rising_edge(clk)) then 
            if(t='1') then
                s1<=btn_start;
                rct1<=btn_react;
                rst1<=btn_reset;
             end if;
         end if;
      end process;
      
      process(clk)
      begin
        if(rising_edge(clk)) then
            if (t='1') then
            s2<= s1;
            s3<=s2;
            
            rct2<=rct1;
            rct3<=rct2;
            
            rst2<=rst1;
            rst3<=rst2;
         end if;
        end if;
       end process;
        
    en_start <= s2 ;
    en_react<= rct2 ;
    en_reset<=rst2 ;
    
end Behavioral;
