Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527761;
	b=3U9Yz9yUBocyE0k8ATMr/ue+0LBpvbH/NtLQPlJJ9S2xsWyxzdlZCyOm9+hbyjf1X3Ej
	 4NMyU88T7fvjlS9AWzpVYABRZe03LZn5OmMBpez4IB58+zjSe13Urc6wwEKPACjY0W6Tg
	 w7AOnM+F0UM9gJEYjxt6LJU8dkMwBW6kalJypAPCxQU3ZzQJ0JEGnwfw1vVTG1IBg+k9e
	 uTMcHw0NDOMPfkTuPyxeBB8NpkHCkcdBT2pRgpBkUGOGE5OyLG7wvgoG5x73QfKxFiuLf
	 fJDMn1xa9yLsslbgRNWwfCQJvi6Wc6+7X44NkKFmYcF+HUFbaVEUBYIysg+np19u9JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527761;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/zgKVPgWdACNYUNpjTb4Wvo0W3e667CjgkSJ6f3Wxhc=;
	b=XdkR0YezZa8Cu0YZnWoOLr+9SWVGReN8cR8IyW71u1R0YkkwD/SvO/MUk4tF7nNWQX29
	 ImAidIuisdNYybJSG0PkNNRvR9IhYrPmlHTfjjtiZl9HqtHRQD1Oq+w+Bvyw6g+MEcj+V
	 YieMcIlh7lPhQJK0FItkckPqnvEn1HK7+xg4yuQPT4gsKpV+IGyKkZdftTgWKYcwtDN88
	 VT8qXw8fqNyybGs7Ce0rtWM1tnEdCxmwT94wbNb3NNpfwWXOowtbNXmTDxfD/ECt4Gx2+
	 WVQD3UExOt72FbFVRl/Y/HESHGzDD5PXdq+mxpo+3p/zwUzU9IJOrNdMTOwl9l4EtbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MJ6bPe5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 551BB606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MJ6bPe5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B52C1F000DB;
	Tue, 29 Dec 2026 07:02:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798527760;
	bh=/zgKVPgWdACNYUNpjTb4Wvo0W3e667CjgkSJ6f3Wxhc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MJ6bPe5gcdE8zcX2HqBHwjDUUzBwk9h5gFJ5bB8k2JmW58I0zcGAvKovbJi5FcdfM
	 t7uve4uxcP0eJjhtb1ItBL5ifiJf0YL1YxlEm2QQpOis15ExDhbixPdQnLUs6bws/5
	 bHYK4+C458Q27xs1E45f/MT9dYuSkiVn4k3IdcV4=
Date: Tue, 29 Dec 2026 08:01:01 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Butsuk Danila <danilabutsuk@yandex.ru>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	linux-kernel@vger.kernel.org,
	Butsuk Danila <vacuum.infinitum@gmail.com>
Subject: Re: [PATCH 1/2] container_of: expand ptr once and preserve const in
 container_of_const()
Message-ID: <2026122907-uproot-backshift-f6b4@gregkh>
References: <20261229002024.733512-1-danilabutsuk@yandex.ru>
 <20261229002024.733512-2-danilabutsuk@yandex.ru>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261229002024.733512-2-danilabutsuk@yandex.ru>

On Tue, Dec 29, 2026 at 07:20:23AM +0700, Butsuk Danila wrote:
> From: Butsuk Danila <vacuum.infinitum@gmail.com>
> 
> At the moment, container_of_const() expands @ptr 8 times in total across
> _Generic() and container_of(), risking exponential macro expansion when
> used in conjunction with another macro or nesting calls.

But does that ever happen?  Does anyone in the kernel call this with a
macro today?

> Moreover,
> routing through container_of() casts @ptr to an unqualified (void *)
> before subtracting offsetof(), discarding const qualifiers on the
> intermediate pointer arithmetic under -Wcast-qual, and does not propagate
> const qualifiers present on @type.

But we don't use that option, right?  And what do you mean by that last
part, how is the const qualifier on @type lost?

> Reimplement container_of_const() using a statement expression that binds
> @ptr once via __auto_type and uses conditional-operator pointer conversion
> (`1 ? _mptr : &__member_of(...)`) to derive the composite pointer type,
> merging const qualifiers from both @ptr and @type. Propagate those
> qualifiers onto both the returned container pointer and the intermediate
> (void *) used for offset subtraction.
> 
> Signed-off-by: Butsuk Danila <vacuum.infinitum@gmail.com>
> ---
>  include/linux/container_of.h | 69 +++++++++++++++++++++++++++++++-----
>  1 file changed, 61 insertions(+), 8 deletions(-)
> 
> diff --git a/include/linux/container_of.h b/include/linux/container_of.h
> index 28db38e9e..97f0053b4 100644
> --- a/include/linux/container_of.h
> +++ b/include/linux/container_of.h
> @@ -5,7 +5,8 @@
>  #include <linux/build_bug.h>
>  #include <linux/stddef.h>
>  
> -#define typeof_member(T, m)	typeof(((T*)0)->m)
> +#define __member_of(T, m)	(((T *)0)->m)
> +#define typeof_member(T, m)	typeof(__member_of(T, m))

Why?

>  
>  /**
>   * container_of - cast a member of a structure out to the containing structure
> @@ -22,19 +23,71 @@
>  		      "pointer type mismatch in container_of()");	\
>  	(type *)((void *)(ptr) - offsetof(type, member)); })
>  
> +/*
> + * __copy_pointee_const2 - copy const qualifier from a pointer
> + *			   type onto two target pointee types
> + * @src_ptr_t:	qualified pointer type to inspect.
> + * @src_t:	qualified pointee type of @src_ptr_t.
> + * @dst_t_1:	first target pointee type.
> + * @dst_t_2:	second target pointee type.
> + *
> + * Evaluates to type of an anonymous struct:
> + * `struct {
> + *   @dst_t_1 [const] *_1;
> + *   @dst_t_2 [const] *_2;
> + * }`

Ok, but why?  And does markdown make sense here?


> + */
> +#define __copy_pointee_const2(src_ptr_t, src_t, dst_t_1, dst_t_2)		\
> +	typeof(*_Generic(((src_ptr_t)0),					\
> +	src_t const *: ((struct { dst_t_1 const *_1; dst_t_2 const *_2; } *)0),	\
> +	default      : ((struct { dst_t_1       *_1; dst_t_2       *_2; } *)0)	\
> +	))
> +
> +/*
> + * __container_of_const - internal helper for container_of_const()
> + *
> + * Uses `1 ? _mptr : &__member_of(...)` to form the composite pointer type,
> + * merging pointee qualifiers from both @mptr and @container (including void *).
> + * __copy_pointee_const2 then propagates those qualifiers onto both the returned
> + * container pointer (_1) and the intermediate void * (_2) so pointer
> + * arithmetic preserves qualifiers cleanly under -Wcast-qual.
> + */
> +#define __container_of_const(_mptr, _cont_t, _comp_mptr_t, _comp_m_t,		\
> +			     _qcont_qvoid_t, mptr, container, member)		\
> +({										\
> +	__auto_type _mptr = (mptr);						\
> +	typedef typeof(container) _cont_t;					\
> +	static_assert(__same_type(*_mptr, typeof_member(_cont_t, member)) ||	\
> +		      __same_type(*_mptr, void),				\
> +		      "pointer type mismatch in container_of()");		\
> +	typedef typeof(1 ? _mptr : &__member_of(_cont_t, member))		\
> +		_comp_mptr_t;							\
> +	typedef typeof(*(_comp_mptr_t)0)					\
> +		_comp_m_t;							\
> +	typedef __copy_pointee_const2(_comp_mptr_t, _comp_m_t, _cont_t, void)	\
> +		_qcont_qvoid_t;							\
> +	(typeof_member(_qcont_qvoid_t, _1))(					\
> +		(typeof_member(_qcont_qvoid_t, _2))_mptr			\
> +			- offsetof(_cont_t, member)				\
> +	);									\
> +})

It's too early for me to unwind this :)

But again, where is this needed and what is the change overall of the
end result?

>  /**
>   * container_of_const - cast a member of a structure out to the containing
>   *			structure and preserve the const-ness of the pointer
> - * @ptr:		the pointer to the member
> - * @type:		the type of the container struct this is embedded in.
> + * @ptr:		the pointer to the member.
> + * @type:		the type of the container struct this is embedded in,
> + *			or an expression of that type.

Why the "or" here?  Why is this changing?  What code needs that?


>   * @member:		the name of the member within the struct.
>   *
> + * Evaluates and expands @ptr and @type once, preserves const qualifiers
> + * from both onto the returned pointer.

So again, how are we loosing the type const here today?  That's the
point overall of this macro.

> + *
>   * Always prefer container_of_const() instead of container_of() in new code.
>   */
> -#define container_of_const(ptr, type, member)				\
> -	_Generic(ptr,							\
> -		const typeof(*(ptr)) *: ((const type *)container_of(ptr, type, member)),\
> -		default: ((type *)container_of(ptr, type, member))	\
> -	)
> +#define container_of_const(ptr, type, member)					\
> +	__container_of_const(__UNIQUE_ID(mptr), __UNIQUE_ID(cont_t),		\
> +			     __UNIQUE_ID(comp_mptr_t), __UNIQUE_ID(comp_m_t),	\
> +			     __UNIQUE_ID(qcont_qvoid_t), ptr, type, member)

Does all of our supported compliers handle __UNIQUE_ID() properly?

But again, I'm still missing what is wrong with the original code here,
some examples of it being used incorrectly?

thanks,

greg k-h
