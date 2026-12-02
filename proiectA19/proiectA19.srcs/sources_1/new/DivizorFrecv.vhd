----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 29.04.2026 14:13:24
-- Design Name: 
-- Module Name: DivizorFrecv - Behavioral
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

entity DivizorFrecv is
    Port ( clk : in STD_LOGIC;          
           reset : in STD_LOGIC;       
           en_1ms : out STD_LOGIC;      
           en_disp : out STD_LOGIC      
    );
end DivizorFrecv;

architecture Behavioral of DivizorFrecv is
 
    signal count_ms : unsigned(16 downto 0) := (others => '0');
    signal count_disp : unsigned(15 downto 0) := (others => '0');

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                count_ms <= (others => '0');
                en_1ms <= '0';
            else
                if count_ms = 99999 then 
                    count_ms <= (others => '0');
                    en_1ms <= '1'; 
                else
                    count_ms <= count_ms + 1;
                    en_1ms <= '0';
                end if;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            count_disp <= count_disp + 1;
        end if;
    end process;

    en_disp <= '1' when count_disp = 0 else '0';

end Behavioral;
