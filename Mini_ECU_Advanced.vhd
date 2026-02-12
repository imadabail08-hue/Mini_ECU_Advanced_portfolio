library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Mini_ECU_Advanced is
    Port (
        clk      : in  STD_LOGIC;
        reset    : in  STD_LOGIC;
        temp     : in  INTEGER;
        fan_pwm  : out STD_LOGIC;
        alarm    : out STD_LOGIC
    );
end Mini_ECU_Advanced;

architecture Behavioral of Mini_ECU_Advanced is

    -- FSM states
    type state_type is (IDLE, NORMAL, HOT, CRITICAL);
    signal state : state_type := IDLE;

    -- PWM signals
    signal pwm_counter : INTEGER range 0 to 99 := 0;
    signal duty_cycle  : INTEGER range 0 to 100 := 0;

begin

    --------------------------------------------------
    -- FSM PROCESS
    --------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            state <= IDLE;
            alarm <= '0';

        elsif rising_edge(clk) then

            case state is

                when IDLE =>
                    duty_cycle <= 0;
                    alarm <= '0';
                    if temp > 20 then
                        state <= NORMAL;
                    end if;

                when NORMAL =>
                    duty_cycle <= 30;
                    alarm <= '0';
                    if temp > 60 then
                        state <= HOT;
                    elsif temp <= 20 then
                        state <= IDLE;
                    end if;

                when HOT =>
                    duty_cycle <= 70;
                    alarm <= '0';
                    if temp > 90 then
                        state <= CRITICAL;
                    elsif temp <= 60 then
                        state <= NORMAL;
                    end if;

                when CRITICAL =>
                    duty_cycle <= 100;
                    alarm <= '1';
                    if temp <= 90 then
                        state <= HOT;
                    end if;

            end case;
        end if;
    end process;


    --------------------------------------------------
    -- PWM PROCESS
    --------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then

            if pwm_counter = 99 then
                pwm_counter <= 0;
            else
                pwm_counter <= pwm_counter + 1;
            end if;

            if pwm_counter < duty_cycle then
                fan_pwm <= '1';
            else
                fan_pwm <= '0';
            end if;

        end if;
    end process;

end Behavioral;
