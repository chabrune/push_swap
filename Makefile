NAME = push_swap
CC = gcc
CFLAGS = -Wall -Wextra -Werror -g
LIBFT_DIR ?= ../libft
CPPFLAGS += -I$(LIBFT_DIR)
LIBS = $(LIBFT_DIR)/libft.a
PRINTF_DIR ?= ../printf
CPPFLAGS += -I$(PRINTF_DIR)
LIBS += $(PRINTF_DIR)/libftprintf.a
SRCS = main.c swap.c push.c reverse_rotate.c rotate.c error_and_fill.c sort_five.c sort_four.c sort_other_and_radix.c utils.c all_free_ft.c
OBJS = $(SRCS:.c=.o)

all: $(NAME)

$(NAME): $(OBJS) $(LIBS)
	$(CC) $(CFLAGS) $(OBJS) $(LIBS) -o $@

$(OBJS): push_swap.h

$(LIBFT_DIR)/libft.a: FORCE
	$(MAKE) -C $(LIBFT_DIR)

$(PRINTF_DIR)/libftprintf.a: FORCE
	$(MAKE) -C $(PRINTF_DIR)

debug:
	$(MAKE) fclean
	$(MAKE) CFLAGS="$(CFLAGS) -fsanitize=address"

clean:
	$(RM) $(OBJS)

fclean: clean
	$(RM) $(NAME)

re: fclean
	$(MAKE) all

.PHONY: all clean fclean re debug FORCE
