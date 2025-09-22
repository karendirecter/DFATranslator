# 编译器和编译选项
CXX = g++
CXXFLAGS = -g -Wall -std=c++11  # 启用调试信息、警告提示和C++11标准

# 目标文件和可执行文件
TARGET = main.exe
SRCS = main.cpp func.cpp        # 源文件列表
OBJS = $(SRCS:.cpp=.o)          # 目标文件列表

# 目录和文件路径
VIS_DIR = visualize
DOT_NFA = nfa_graph.dot
DOT_DFA = dfa_graph.dot
PNG_NFA = $(VIS_DIR)/nfa_graph.png
PNG_DFA = $(VIS_DIR)/dfa_graph.png

# 默认目标：仅编译
all: $(TARGET)

# 编译并运行程序，然后生成PNG
run: $(TARGET)
	$(TARGET)       
	$(MAKE) png     

# 链接生成可执行文件
$(TARGET): $(OBJS)
	$(CXX) $(CXXFLAGS) -o $@ $(OBJS)

# 编译.cpp文件为.o目标文件
%.o: %.cpp head.h
	$(CXX) $(CXXFLAGS) -c $< -o $@

# 生成PNG图片
png: $(PNG_NFA) $(PNG_DFA)

# 转换NFA的dot文件到PNG
$(PNG_NFA): $(DOT_NFA)
	if not exist $(VIS_DIR) mkdir $(VIS_DIR)  
	dot -Tpng $(DOT_NFA) -o $(PNG_NFA)       

# 转换DFA的dot文件到PNG
$(PNG_DFA): $(DOT_DFA)
	if not exist $(VIS_DIR) mkdir $(VIS_DIR)  
	dot -Tpng $(DOT_DFA) -o $(PNG_DFA)      

# 清理所有生成文件
clean:
	del /f /q $(OBJS) $(TARGET) $(DOT_NFA) $(DOT_DFA)
	if exist $(VIS_DIR) rmdir /s /q $(VIS_DIR)

# 伪目标声明
.PHONY: all clean png run
