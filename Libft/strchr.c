/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   strchr.c                                           :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: sbolivar <sbolivar@student.42.fr>          +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2024/09/20 13:54:56 by sbolivar          #+#    #+#             */
/*   Updated: 2025/03/05 14:10:12 by sbolivar         ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include "libft.h"
#include <unistd.h>

char	*ft_strchr(const char *str, int c)
{
	int	i;

	i = 0;
	while (str[i] != '\0')
	{
		if (str[i] == ((char)c))
		{
			return (&((char *)str)[i]);
		}
		i++;
	}
}

/*#include <stdio.h>
int main()
{
	const char *str;
	int c;

	c = 'm';
	str = "hola mundo";
	printf("%s\n", ft_strchr(str, c));
}*/
