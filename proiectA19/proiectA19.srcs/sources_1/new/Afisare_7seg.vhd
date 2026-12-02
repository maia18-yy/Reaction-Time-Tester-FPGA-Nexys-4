----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11.05.2026 18:21:51
-- Design Name: 
-- Module Name: Afisare_7seg - Behavioral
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

entity Afisare_7seg is
    Port ( clk      : in  STD_LOGIC;
           en_disp  : in  STD_LOGIC;     
           number   : in  unsigned(15 downto 0); 
           anodes   : out STD_LOGIC_VECTOR (3 downto 0);
           segments : out STD_LOGIC_VECTOR (6 downto 0)
    );
end Afisare_7seg;

architecture Behavioral of Afisare_7seg is

    signal digit_select : unsigned(1 downto 0) := "00";
    signal current_digit : unsigned(3 downto 0);
    

    signal d0, d1, d2, d3 : unsigned(3 downto 0);

begin

  d3 <= "1011" when number = 9999 else resize((number / 1000) mod 10, 4);
d2 <= "1100" when number = 9999 else resize((number / 100) mod 10, 4);
d1 <= "1100" when number = 9999 else resize((number / 10) mod 10, 4); -- Acela?i cod pentru O
d0 <= "1101" when number = 9999 else resize((number mod 10), 4);


    process(clk)
    begin
        if rising_edge(clk) then
            if en_disp = '1' then
                digit_select <= digit_select + 1;
            end if;
        end if;
    end process;

    process(digit_select, d0, d1, d2, d3)
    begin
        case digit_select is
            when "00" => anodes <= "1110"; current_digit <= d0; 
            when "01" => anodes <= "1101"; current_digit <= d1;
            when "10" => anodes <= "1011"; current_digit <= d2;
            when "11" => anodes <= "0111"; current_digit <= d3; 
            when others => anodes <= "1111"; current_digit <= "0000";
        end case;
    end process;

  
    process(current_digit)
    begin
        case current_digit is
           
            when "0000" => segments <= "1000000";
            when "0001" => segments <= "1111001";
            when "0010" => segments <= "0100100"; 
            when "0011" => segments <= "0110000"; 
            when "0100" => segments <= "0011001"; 
            when "0101" => segments <= "0010010"; 
            when "0110" => segments <= "0000010"; 
            when "0111" => segments <= "1111000"; 
            when "1000" => segments <= "0000000"; 
            when "1001" => segments <= "0010000"; 
            when "1011" => segments <= "1000110"; --c
            when "1100" => segments <= "1000000"; --0
            when "1101" => segments <= "1000111"; --l
            when others => segments <= "1111111"; 
        end case;
    end process;
end Behavioral;
   

