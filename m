Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552262;
	b=J5Nwbm14MsLMb0wVqQOR0NkVxG3WFSh/M1X/iNgCGDxS1vB7Q+rsxIUtfwgBm1xYcL9Q
	 H75GNHTi1TdmA4m1v8jG+YJtOfCjV2lp1sHd6Zn6w9oVv0XA7n7Xy4HkJc5NSf4WHcIts
	 qAoNvS7ghB+soyGezB58LNuQYgRaOsy+6uHa8cR+vXMCVIx6PFH33HA8Dssn/IFHqWdYP
	 Nsadtqiuwdp6Pb8yZ7WLPkoXxp2qwFbKhWrx+picTV1pm3Wdm33r+7p5csmCNweSd9xSU
	 v4AcvdMzXj5JLsKVTpts/fNIcB6ehcm902ZI7UdJOjYE2ZxqCvkazy0hC9fvMD6KsIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yCzA0TE7MwWNcqKkO/ge3AroxQcF2ZjbGulWNlkdwMI=;
	b=HiDKJN3y6GQ817nLkMCYpjIPb6lXnasn6tKdF2lzvDzqT+Ck9HWoUvqK1GWr91E8TLin
	 OC9eSz4cFeyr+ZMN+2hoR3wO8r4U9vOp1dsrY5C0tD79Xn2KYO5eTVUpJAf6mXkVcDdRg
	 BVTiZBAAfl5g1pbR+xaFcavSgYcd7stlYZiRt/vB8dqlj3h8euPN7d0xzbB6VF3V4Lz7O
	 jepMnNsYhZXCRwwKiaxKP/sNl3BDEtq3zZ5LdwmG1/6XZs5EgDB/qje1G1JASe7cmrMJl
	 Mt8r4TQP/clutUvLLUJ9yWWvv3bRIyfbyFfXruezQ/FoOhcC4gWSa25Sns54YGno+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6HPHQmB;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DC3606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:51:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6HPHQmB
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1507310a7so2427182f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 05:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798552260; x=1799157060; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCzA0TE7MwWNcqKkO/ge3AroxQcF2ZjbGulWNlkdwMI=;
        b=w6HPHQmBWLKhFRmLbJ+AjwRO+wDA45pYoTKzc/jNTCNB91lHHgTdYkj51A27Nxymgv
         p7AJrXBXWFLvtvAxxYQzo6H3XQBjccZKhZxR3K8aae38g9SOhI8COr0rUOjczcUWxdV7
         D6wFxjhm1G9cxQS7428vr3jdRmk4eQI20qeE8DyvQgWFrXD/nwGQVqbeaOA3DQRDBZCn
         A/heg4d7bbByIcrgVkHK3D5sw6cX6hlOjAXC2dQducM9iFUfrbZx7leYpqKQ3eg1Ab8h
         2hVK+iXwY8w+qavuncaCoTO3e+ptbQzWDAlzRZWUSe0jhNhT8isAQbwL4N+IRtHae4F+
         86xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552260; x=1799157060;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCzA0TE7MwWNcqKkO/ge3AroxQcF2ZjbGulWNlkdwMI=;
        b=pIXWWqL6vwUV2elQTF09vHto08cBtruG5XDzl246xIRJbtYryjIbOH2qsIDB8KG0q5
         YkT3f5eMvCtOZ+mT0PJUC7+ozIubLvKWku4xbdq0QnDp7DNIQz9AJn3KJuFmNBwKdGog
         PH/OPLVjPssyf7JF1qW1HDJSsGKX4brmoHY+Rs+qpAd39cUaBbzqMNQa1CnvVbXi55YS
         LsJTXqln78+etUvnVDTsw5HsVfo5mBqqUy/So9DbqIkgiKK+mjNcfVgJE/1tfWqsp5OR
         vsa99/HdrYjwkTspusQ/4KiwZ5QaTMSgg+OfzKlkXF2KCTGatHM9xdQH8Jp7/c9BMO/+
         alcQ==
X-Forwarded-Encrypted: i=1; AL+hErEuisaQK5wSUGLOXKI21rnJae5Kuky/T/bVj+CrAdjOVGz3VjskATf+vmmWO84EdNihMVB39bzPDItSw1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGt7t7jEj/g8MQdtZfdQyjCNDj4+1Rn67lNwW3Sk+xB/Y8lPbNL
	VOPHI4FGyMtLnncZHI8a33BNtJpWMw6vuLivbEm8Auaq1d/XeRUSf1Td
X-Gm-Gg: AZFdTZcyzzFXdTVE7jWgDrkkIrHxjEp3HYhb1Q22gq0edpqgr8N9gSC481UNw673t8C
	gDJNRdSpHNn4A/7gHVDGUrF19J7FNt5Eux2ti3zWhhz3b0gW3yR2QExmfqnv8M7XOUbmybPY3pH
	bxRAlpEOEa18tTr2cki+1TQ/mjLm9ZVn1lFuLzoLg9+g0Lhl64yMtjHdATEmkQNdEz41Ou4Lzl0
	F7ZNdO/RwSeXjyiVl4ORyTVBpd8pK/DjeQZ5Prwiypkt0N8WWB3bmLvXAA6p5B/MdhvetgZYw1E
	4zsvd3e0J8MjaS7OO2r2GuVxh7n3HEXEOJdVTWECCnzvPpGltY1DSHukzmENpthgNhlaJj8Mg/I
	LP2TNKETm+72t0g57Uc3Oi7ByCxTKxNwsAyyR108hsJYNoTyuz/jfP/WYfkuAdWgQPBMjU4D7tF
	fNUniKUuWPxS0o2stFYU6pjBtIkLl6RfiqtGEqUnDwnzdYb5TOHyZUQQjghzMl3j3VUuLYvYcro
	a3iaxFfHScLr2SZDkZda34dAasX96Kua3w0eHliDHpYcYcOi28AHfIadUab2Zvp7U17dcWHvw9l
	o1ccdBJyI1RHZO9iYr6r9LGAYuuaWi3RBJcP5qYXrMHyAWZRmqkb3xbLGIzI/NLXQ2ZTykzYnJl
	rD/i3syhfzxM=
X-Received: by 2002:a05:6000:389:b0:4f1:515f:9a08 with SMTP id ffacd0b85a97d-4f1515f9dd3mr24691015f8f.16.1798552259620;
        Tue, 29 Dec 2026 05:50:59 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm59153772f8f.27.2026.12.29.05.50.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:50:59 -0800 (PST)
Date: Tue, 29 Dec 2026 13:50:58 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Butsuk Danila <danilabutsuk@yandex.ru>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton
 <akpm@linux-foundation.org>, Rasmus Villemoes <linux@rasmusvillemoes.dk>,
 linux-kernel@vger.kernel.org, Butsuk Danila <vacuum.infinitum@gmail.com>
Subject: Re: [PATCH 1/2] container_of: expand ptr once and preserve const in
 container_of_const()
Message-ID: <20261229135058.38ec3aa7@pumpkin>
In-Reply-To: <20261229002024.733512-2-danilabutsuk@yandex.ru>
References: <20261229002024.733512-1-danilabutsuk@yandex.ru>
	<20261229002024.733512-2-danilabutsuk@yandex.ru>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 29 Dec 2026 07:20:23 +0700
Butsuk Danila <danilabutsuk@yandex.ru> wrote:

> From: Butsuk Danila <vacuum.infinitum@gmail.com>
> 
> At the moment, container_of_const() expands @ptr 8 times in total across
> _Generic() and container_of(), risking exponential macro expansion when
> used in conjunction with another macro or nesting calls.

That has been a problem, but container_of() is pretty much only used
with a function argument.
So the bloat that you add here is probably worse overall.

> Moreover,
> routing through container_of() casts @ptr to an unqualified (void *)
> before subtracting offsetof(), discarding const qualifiers on the
> intermediate pointer arithmetic under -Wcast-qual, and does not propagate
> const qualifiers present on @type.
> 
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

Isn't that just detecting the condition in which the line below fails.
No point doing that at all.

> +	typedef typeof(1 ? _mptr : &__member_of(_cont_t, member))		\
> +		_comp_mptr_t;							\

No point breaking that line (or the one below).
And the &__member_of() is also entirely horrid and likely to generate
a compiler warning.
I'm also not sure what the ?: achieves here (apart from a type check).
The type check can be more easily done after the result pointer is
generated.
I'm sure it doesn't matter if container_of(p, t, m) and
container_of(p, const t, m) are both the same.
I doubt there are any typedefs for const types in the kernel,
it might happen for:
	const t *s = container_of(p, typeof(*s), m);
but then it is only an intermediary. 

> +	typedef typeof(*(_comp_mptr_t)0)					\
> +		_comp_m_t;							\
> +	typedef __copy_pointee_const2(_comp_mptr_t, _comp_m_t, _cont_t, void)	\
> +		_qcont_qvoid_t;							\
> +	(typeof_member(_qcont_qvoid_t, _1))(					\
> +		(typeof_member(_qcont_qvoid_t, _2))_mptr			\
> +			- offsetof(_cont_t, member)				\

That takes far too much brain-power to unravel.
Especially since you can just use (long)_mptr if you really want to stop
the compiler bleating about casting away qualifiers from (void *)_mptr.

> +	);									\
> +})
> +
>  /**
>   * container_of_const - cast a member of a structure out to the containing
>   *			structure and preserve the const-ness of the pointer
> - * @ptr:		the pointer to the member
> - * @type:		the type of the container struct this is embedded in.
> + * @ptr:		the pointer to the member.
> + * @type:		the type of the container struct this is embedded in,
> + *			or an expression of that type.
>   * @member:		the name of the member within the struct.
>   *
> + * Evaluates and expands @ptr and @type once, preserves const qualifiers
> + * from both onto the returned pointer.
> + *
>   * Always prefer container_of_const() instead of container_of() in new code.

I had a feeling the intention was to only have the const-preserving version
at some point.
At which point the longer name is just silly.

It would almost be better to have a W=1 build use the 'const preserving' form.

>   */
> -#define container_of_const(ptr, type, member)				\
> -	_Generic(ptr,							\
> -		const typeof(*(ptr)) *: ((const type *)container_of(ptr, type, member)),\
> -		default: ((type *)container_of(ptr, type, member))	\

This version seems to work and propagates 'const' from both p and t.
It is pretty much the same as the original as well.
So I'm not at all sure what you are fixing.
I don't think any of the versions propagate other qualifiers (eg volatile).

#define _container_of(const, p, t, m) ({ \
	__auto_type _container = ((t *)((long)(p) - __builtin_offsetof(t, m)));    \
	_Generic(p, \
		const typeof(*(p)) *: (const typeof(t) *)_container,    \
		int: p == &_container->m, \
		default: _container);    \
})

#define container_of(p, t, m) _container_of(, p, t, m)
#define container_of_const(p, t, m) _container_of(const, p, t, m)

If you use typeof(t) in the offsetof line, you can do:
	foo *s = container_of(p, *s, m);

David

> -	)
> +#define container_of_const(ptr, type, member)					\
> +	__container_of_const(__UNIQUE_ID(mptr), __UNIQUE_ID(cont_t),		\
> +			     __UNIQUE_ID(comp_mptr_t), __UNIQUE_ID(comp_m_t),	\
> +			     __UNIQUE_ID(qcont_qvoid_t), ptr, type, member)
>  
>  #endif	/* _LINUX_CONTAINER_OF_H */

