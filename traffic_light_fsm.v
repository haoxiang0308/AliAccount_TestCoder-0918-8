// 交通灯状态机控制器
// 模块输入：时钟信号(clk)、复位信号(rst)、时钟使能信号(clk_en)
// 模块输出：红灯(r_out)、黄灯(y_out)、绿灯(g_out)

module traffic_light_fsm (
    input clk,        // 系统时钟
    input rst,        // 复位信号，高电平有效
    input clk_en,     // 时钟使能信号，用于控制状态转换时机
    output reg r_out, // 红灯输出
    output reg y_out, // 黄灯输出
    output reg g_out  // 绿灯输出
);

    // 定义状态
    parameter RED    = 2'b00;    // 红灯状态
    parameter GREEN  = 2'b01;    // 绿灯状态
    parameter YELLOW = 2'b10;    // 黄灯状态
    
    // 状态寄存器
    reg [1:0] current_state, next_state;

    // 状态寄存器更新
    always @(posedge clk or posedge rst) begin
        if (rst)
            current_state <= RED;  // 复位时进入红灯状态
        else
            current_state <= next_state;  // 根据下一个状态更新当前状态
    end

    // 状态转换逻辑
    always @(*) begin
        case (current_state)
            RED: 
                if (clk_en) next_state = GREEN;  // 红灯结束后转绿灯
                else next_state = RED;
            
            GREEN:
                if (clk_en) next_state = YELLOW; // 绿灯结束后转黄灯
                else next_state = GREEN;
            
            YELLOW:
                if (clk_en) next_state = RED;    // 黄灯结束后转红灯
                else next_state = YELLOW;
            
            default: next_state = RED;  // 默认状态为红灯
        endcase
    end

    // 输出逻辑 - 根据当前状态设置灯的输出
    always @(*) begin
        case (current_state)
            RED: begin
                r_out = 1'b1;  // 红灯亮
                y_out = 1'b0;  // 黄灯灭
                g_out = 1'b0;  // 绿灯灭
            end
            
            GREEN: begin
                r_out = 1'b0;  // 红灯灭
                y_out = 1'b0;  // 黄灯灭
                g_out = 1'b1;  // 绿灯亮
            end
            
            YELLOW: begin
                r_out = 1'b0;  // 红灯灭
                y_out = 1'b1;  // 黄灯亮
                g_out = 1'b0;  // 绿灯灭
            end
            
            default: begin
                r_out = 1'b1;  // 默认红灯亮
                y_out = 1'b0;
                g_out = 1'b0;
            end
        endcase
    end

endmodule

// 测试模块
module tb_traffic_light_fsm;

    reg clk;
    reg rst;
    reg clk_en;
    wire r_out;
    wire y_out;
    wire g_out;

    // 实例化交通灯模块
    traffic_light_fsm uut (
        .clk(clk),
        .rst(rst),
        .clk_en(clk_en),
        .r_out(r_out),
        .y_out(y_out),
        .g_out(g_out)
    );

    // 生成时钟信号
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10个时间单位的周期
    end

    // 测试序列
    initial begin
        // 初始化
        rst = 1;
        clk_en = 0;
        #10;
        rst = 0;  // 释放复位
        #10;
        
        // 模拟时钟使能信号，控制状态转换
        clk_en = 1;
        #50;  // 红灯
        clk_en = 0;
        #10;
        clk_en = 1;
        #50;  // 绿灯
        clk_en = 0;
        #10;
        clk_en = 1;
        #50;  // 黄灯
        clk_en = 0;
        #10;
        clk_en = 1;
        #50;  // 回到红灯
        
        $finish;
    end

    // 监控输出
    initial begin
        $monitor("Time: %0t | State: %b | Red: %b, Yellow: %b, Green: %b", 
                 $time, uut.current_state, r_out, y_out, g_out);
    end

endmodule