----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06.05.2026 14:11:11
-- Design Name: 
-- Module Name: generator_de_nr_aleatorii - Behavioral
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

entity generator_de_nr_aleatorii is
    Port ( clk : in STD_LOGIC ;
         btn_start  : in  STD_LOGIC;
        btn_react  : in  STD_LOGIC;
        btn_reset  : in  STD_LOGIC;
           led_signal:out STD_LOGIC;
           led_fault: out STD_LOGIC;
           timer_out : out unsigned(15 downto 0);
           en_1ms : in STD_LOGIC
           );
end generator_de_nr_aleatorii;


architecture Behavioral of generator_de_nr_aleatorii is

    signal s_start, s_react, s_reset: STD_LOGIC;
   signal lfsr_reg : std_logic_vector(2 downto 0) := "001";
    signal wait_seconds: integer range 1 to 5;
    
    type state_type is (IDLE, WAIT_RANDOM, RUNNING, DISPLAY_RESULT, FAULT);
    signal state : state_type:=IDLE;
    
    signal timer_ms: unsigned(15 downto 0) :=(others=> '0');
    signal count_ms: unsigned(16 downto 0) :=(others=> '0');
    signal count_1s: unsigned(26 downto 0):= (others=>'0');
    signal current_wait_cnt: integer:=0;
    signal best_time: unsigned (15 downto 0) := (others=>'1');
    
begin
   
  
    process(clk)
    begin
        if rising_edge(clk) then
           lfsr_reg <= lfsr_reg(1 downto 0) & (lfsr_reg(2) xnor lfsr_reg(1)); 
          end if;
    end process;
   
   process(clk)
   begin
        if rising_edge(clk) then
            if btn_reset = '1' then
                state <=IDLE;
                led_signal<='0';
                led_fault<='0';
                best_time<=(others => '1');
            else
                case state is
                
                    when IDLE =>
                        led_signal<='0';
                        led_fault <='0';
                        timer_ms <= (others => '0');
                        if btn_start ='1' then
                           case lfsr_reg is
                                    when "001"  => wait_seconds <= 1;
                                    when "010"  => wait_seconds <= 2;
                                    when "011"  => wait_seconds <= 3; 
                                    when "100"  => wait_seconds <= 4;
                                    when "101"  => wait_seconds <= 5; 
                                    when others => wait_seconds <= 3; 
                                end case;
                            current_wait_cnt <=0;
                            count_1s <=(others => '0');
                            state <=WAIT_RANDOM;
                         end if;
                         
                     when WAIT_RANDOM =>
                        if btn_react= '1' then
                            state<=FAULT;
                         else
                            if (count_1s < 100000000) then
                                count_1s<= count_1s +1;
                             else
                                count_1s <= (others => '0');
                                if current_wait_cnt < wait_seconds then
                                       current_wait_cnt <= current_wait_cnt +1;
                                 else
                                       state <= RUNNING;
                                 end if;
                             end if;
                          end if;
                          
                        when RUNNING =>
                        led_signal <= '1';
                        if btn_react = '1' then
                            state <= DISPLAY_RESULT;
                        elsif en_1ms='1' then
                                   timer_ms <= timer_ms + 1;
                                end if;

                    when FAULT =>
                        led_fault <= '1';
                        if btn_start = '1' then state <= IDLE; end if;

                    when DISPLAY_RESULT =>
                        led_signal <= '0';
                        count_1s <= count_1s + 1;
                        if btn_start = '1' then
                        if (timer_ms < best_time) and (timer_ms/=0) then
                            best_time<=timer_ms;
                         end if;
                            state<=IDLE;
                          end if;

                end case;
            end if;
        end if;
    end process;

    process(state, timer_ms, best_time)
    begin
        if state = IDLE then   
            if best_time /= x"FFFF" then
                timer_out <= best_time;
            else
                timer_out <= (others => '0');
            end if;
            
        elsif state = DISPLAY_RESULT then
            if (timer_ms < best_time) and (timer_ms /= 0) then
                if count_1s(25) = '1' then
                      timer_out <= to_unsigned(9999, 16);
                 else 
                        timer_out <= timer_ms;
                 end if; 
            else
                 timer_out<=timer_ms;
           end if;
 
      else
            timer_out <= timer_ms;
        end if; 
        
    end process;
    

  
end Behavioral;


