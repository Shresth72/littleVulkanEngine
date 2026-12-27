include .env

CFLAGS = -std=c++17 -O2 -I. -I$(VULKAN_SDK_PATH)/include
LDFLAGS = -L$(VULKAN_SDK_PATH)/lib `pkg-config --static --libs glfw3` -lvulkan -ldl -lpthread -lX11 -lXxf86vm -lXrandr -lXi

SHADERS = shaders/simple_shader.vert.spv shaders/simple_shader.frag.spv

a.out: $(wildcard *.cpp) $(wildcard *.hpp) Makefile .env
	@g++ $(CFLAGS) -o $@ $(wildcard *.cpp) $(LDFLAGS)

$(SHADERS) &: shaders/simple_shader.vert shaders/simple_shader.frag compile.sh
	@./compile.sh

.PHONY: test clean format

test: a.out $(SHADERS)
	@./a.out

format:
	@clang-format -i --style=file $(wildcard *.cpp *.hpp)

clean:
	@rm -f a.out $(SHADERS)
