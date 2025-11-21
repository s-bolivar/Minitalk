NAMEC = client
NAMES = server
LIBFT = libft.a
SRCC =	client.c
SRCS =	server.c
OBJC = ${SRCC:.c=.o}
OBJS = ${SRCS:.c=.o}
CC			= cc
CFLAGS		= -Wall -Werror -Wextra
INCLUDE = -I Libft
RM = rm -rf

all:	$(NAMEC) $(NAMES)

$(NAMEC) : $(OBJC)
		@make -C Libft
		$(CC) $(CFLAGS) $(OBJC) $(INCLUDE) Libft/$(LIBFT) -o $(NAMEC)

$(NAMES) : $(OBJS)
		@make -C Libft
		$(CC) $(CFLAGS) $(OBJS) $(INCLUDE) Libft/$(LIBFT) -o $(NAMES)

clean :
		@make clean -C Libft
		${RM} ${OBJC}
		${RM} ${OBJS}
		${RM} ${OBJBC}
		${RM} ${OBJBS}

fclean : clean
		@make fclean -C Libft
		${RM} $(NAMEC)
		${RM} $(NAMES)
		${RM} $(LIBFT)

re : fclean all

.PHONY:		all clean fclean re