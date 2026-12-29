Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798534893;
	b=Lmb5K/fzIAbfM0Esme2A1cPahxmRqG/x1fSJkyYkaighpKM2Z0lgS6wWfUaWRsAmalT7
	 +77dBHb+3MsovsOQ02xf3q1vHaSlymd+BLLLXPPv+Om0lHKywrbNXtFp8fxKo99qdllIE
	 MZ4WrRAyL6UTLf7aJDKfL05TT9U3kOBBMuE5frwpYTP4kLQ4e+T524OCyF3YEHCDhChMN
	 wQ2wCD2SlXK8CrZbK7A5CWpvupEnoFTSOWKvWclZpDERW09+2zNF3dVVjEmfvj/CUgTEl
	 dq+pfRkpMajWKcpCgUOvCR332qHi9CrQwvyBN4PX0xnLARGg/4sNMRVyK8ELqn7Dg3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FpoY4vn/OjIi/j8nfJ/0MFg3uIeX6E+9X8eDKeB0t+Y=;
	b=jQNkmqde6yqk6NEkjY7YajANQtJbOL0bkZtc8ymsBTr77W67qzLag0Of/Nym8WSDVAxP
	 ZTgBjVIQP3xdCaAjgn65rxmJJxj8kWsYylY+Q0CEtOJz5M6GFjh6d70/L6h9gTPV/spGE
	 B4iNg3qHkngh8odou0YQQqcAVbKjuqB3meljgzMAUJDOu5rH2/Qz5bJJXJOtVbUb2ynuG
	 PgSmGwPAcRxK2EG6TEAEyRjvU4mfV/f2hazsONcs07snAChK3mULK2s+NSy7ZAAjUhtoQ
	 GLeK5S0j/Juewu3fmBizX6kWzzseToPmwwnqsAqfsRUKajgyuiWIJlYgCwlQjSawEug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doPF2mHI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02831606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02831606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=doPF2mHI
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681df432936so2307562d50.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:01:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798534892; cv=none;
        d=google.com; s=arc-20260327;
        b=UyOQ2S8ZJN69mziENalq8ysC41rgguFg/G/3H0l9HH1WMeceMdfZjoRnBSwb46sAmA
         y0iIsxNRVZ8iiqStxCxIQ9+Ky6Y8lkYuZLUo42HdW0aCP6Erk3qKtfEviYadJE0TEFXj
         pnW8WJlY7OSyBAIPMe4AdbLvbR8vuwiKsIvGpCNIfip3ShMmsX41JaDJ+t9Ve+f6/koW
         oZSkVT1L/tkN2Mo+Lw7EyaSZOegKbpNh7+Ut4nYRACS7D+P3BWbGF2kBbAcUW15z/jUY
         c4dF5Y4UR/GbRZ+zfzHSTz324UmYZ3BHc1VzYOgvvrHaXVE8zhNJ3IZgfAN+DPMi4X8E
         P7PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FpoY4vn/OjIi/j8nfJ/0MFg3uIeX6E+9X8eDKeB0t+Y=;
        fh=+Ztqosws4GPbkCfQklFedWX5PxIEECpguI20Yb9cRaA=;
        b=Bhv8GCbfI1abbzp6A+dtHxNzjRWOZkYXuoWcQK+x8XpDEEZJitoeekjg8Ga2UVGRc+
         dkb1UmbZRJ1t3NlPynhapjQ/zYs/2dcFbu7vkq53uXj/DCrnr8FBF15f4eOuU5EAQfGf
         M66NupgcfEz3/mQomnxqP42zgQ11hEWmTYM92INEBAahEL4dMvrGLql9aSkSZUk8rRPD
         +mRsWdmS/02qa2NW6nWrQjVtxYdCpmcLFCw3PMjepb2BLBDQoegxuY8CKevb6znTAR7j
         Hiwh78xLCZNXwtmHvUsNXt56AfXRhCNZDHAphGgqC1aMK5W+BPpaAqZvAlwypYy4gvlf
         CjQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798534892; x=1799139692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FpoY4vn/OjIi/j8nfJ/0MFg3uIeX6E+9X8eDKeB0t+Y=;
        b=doPF2mHI0wsJIoEZWg+BaGdxxI+whTRhCbYKxBPgtSPzS4wjUvYciea1dIJMkjR5IG
         HrtO8hCfqDVd4j9cFFhnml84/LXdB1GH57A6c43prydmCjmwJMU1XaavpxjfB8En0VaA
         buZhpJizzmbmKhQsjDjD8LE3H50XijYHpfzB/4h6BiB3jGplBd3y2PSp9BvMqg+TJeu/
         vnYx0n/KPsognPRnH4fR+VG+onaM2egj6fcaJh8srIdJWBsOl38ETtexaxtT6HF7eEH+
         clKsyA3f27PlVFWzaCJ1fpsmS/MYO0/WmBi0qhfx42tGi+YIiQQQs5KNVkkjX4ihiJX5
         BPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534892; x=1799139692;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FpoY4vn/OjIi/j8nfJ/0MFg3uIeX6E+9X8eDKeB0t+Y=;
        b=qf/XPPDW5i1NlY+W85AjTaGSujjpvvPEseGsblzTu/qG5trtq9pB0OHh+GWWzPyLRQ
         kTaK1WnQ5Tir2X5fyf1A5ru6Eocj41JY8fARfOZTjbFrh+1GOyErvO6YcgS2h0df/A6G
         o2JX8oh1nykNK00SW2jpBwJ2DG9rREQFp+xDACaAgo3qyMXedd4JINwUHOmWSEeTmtWr
         qH/TtytZZR3B/ZcG78iKMDSZ+c8vDdghNaQam3r9KuF7RXul1g7W/UNZIlBLjbZkjsoQ
         NKuHMryofEEAR9U1LEjqJJPaiiHPvdntXjrKR+NJxSDQ7UTIamfCIDlz7pxa4mnUbw1v
         shJA==
X-Forwarded-Encrypted: i=1; AL+hErE/s2AsQy+tvljM39xKBLXbTKRwOhgGvFvbCpPxwtHnZdtwzMvXIfnUF8XP4chuwcH0/H6FMJPbFir8USc=@vger.kernel.org
X-Gm-Message-State: AB4q+uESnzUzwgzjEnHAE0RLtDac6tKwTNNU/6nGm0Y9CDxYqRbwRwQ7
	aV3SakaASFus7R2tLn7jOsnmMA4eB9KZLQIygJ8q+6EFp3XpvrKdjDz86xbZGoDyVKnbv/3Cfem
	qiaWNQGxegm3x7rcew9sA1Obcp4oCHdA=
X-Gm-Gg: AZFdTZdkfQhylh75HNAs8x8DB1VgIt0iS8/7RVR+TTylcGBenhrL2u9H6zHg+FZha/P
	hZhwMMyqzojq0jxNGshXiHXbj337yvraJw7oOPGiHQEVcRKv5TrFoBhuMmRmNGV6KTZR79dAj4a
	XgDz0P44+5Tp9mDdj0NrQO0+SEgiCjgfwrQZCLzzpt6DtzEo8vhQj4mxAfYSnjCGSg8OuVv/gcs
	jGG4y61HVLrPm3iIp8wQ94EpoSbj1NLB05mecu+sFKVsXbdHadyPRftsJYRCa2U79dBMKS+qgmA
	Q4jqWhVbAWPVIAAeloLJoGZ4H1s6lepK2Pw4kTqdQtMiHp8IyA6ucm24pN9ZhmaOnfk+cXrmu7X
	F04PFijBGSNWBDxWzJQW7uuWFS81Lku9/cIY5j/IMpvUOGUSYpZuwf77dEg==
X-Received: by 2002:a05:690e:11ce:b0:682:1040:ea91 with SMTP id
 956f58d0204a3-6821040f63cmr7298727d50.63.1798534891945; Tue, 29 Dec 2026
 01:01:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229002024.733512-1-danilabutsuk@yandex.ru>
 <20261229002024.733512-2-danilabutsuk@yandex.ru> <2026122907-uproot-backshift-f6b4@gregkh>
In-Reply-To: <2026122907-uproot-backshift-f6b4@gregkh>
From: vaccum-infinitum <vacuum.infinitum@gmail.com>
Date: Tue, 29 Dec 2026 16:01:21 +0700
X-Gm-Features: Aa3M54od3tIKuEXa_TAOyGza3Cp0P-alO8X8yWGkVwIHQs9m1R5xRzOyAqW-4HY
Message-ID: <CAET0rWfmQm5ZzgKuu1KjX8A=Sou9GVJcmrZ6n8Rt5HNYa1fzYw@mail.gmail.com>
Subject: Re: [PATCH 1/2] container_of: expand ptr once and preserve const in container_of_const()
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Butsuk Danila <danilabutsuk@yandex.ru>, Andrew Morton <akpm@linux-foundation.org>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 2:02=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Tue, Dec 29, 2026 at 07:20:23AM +0700, Butsuk Danila wrote:
> > From: Butsuk Danila <vacuum.infinitum@gmail.com>
> >
> > At the moment, container_of_const() expands @ptr 8 times in total acros=
s
> > _Generic() and container_of(), risking exponential macro expansion when
> > used in conjunction with another macro or nesting calls.
>
> But does that ever happen?  Does anyone in the kernel call this with a
> macro today?

Fair point, at the moment there are no call-sites hitting an expansion
blowup with container_of_const().

> > Moreover,
> > routing through container_of() casts @ptr to an unqualified (void *)
> > before subtracting offsetof(), discarding const qualifiers on the
> > intermediate pointer arithmetic under -Wcast-qual, and does not propaga=
te
> > const qualifiers present on @type.
>
> But we don't use that option, right?  And what do you mean by that last
> part, how is the const qualifier on @type lost?

My mistake, -Wcast-qual is only enabled for W=3D3, not W=3D1. And if we
don't care about -Wcast-qual on the intermediate (void *), the helper
can be simplified significantly by dropping the two-pointer struct.

As for @type I worded that poorly. Mainline doesn't drop const on
@type - it actually fails to compile when @ptr is non-const and @type is
const-qualified, which doesn't happen in the kernel either:

  struct foo s;
  const struct foo *p =3D container_of_const(&s.member, const struct foo, m=
ember);

Because typeof_member(const struct foo, member) has type
`const typeof(s.member)`, __same_type(*(ptr), typeof_member(type, member))
evaluates to false and triggers the static_assert.

> > -#define typeof_member(T, m)  typeof(((T*)0)->m)
> > +#define __member_of(T, m)    (((T *)0)->m)
> > +#define typeof_member(T, m)  typeof(__member_of(T, m))
>
> Why?

Only to avoid repeating `((_cont_t *)0)->member` in both typeof_member()
and `&__member_of(...)`. Happy to drop __member_of() and inline it.

> > + * Evaluates to type of an anonymous struct:
> > + * `struct {
> > + *   @dst_t_1 [const] *_1;
> > + *   @dst_t_2 [const] *_2;
> > + * }`
>
> Ok, but why?  And does markdown make sense here?

Fair point on the markdown, I can replace it with plain comment text.

> > +     (typeof_member(_qcont_qvoid_t, _1))(                             =
       \
> > +             (typeof_member(_qcont_qvoid_t, _2))_mptr                 =
       \
> > +                     - offsetof(_cont_t, member)                      =
       \
> > +     );                                                               =
       \
> > +})
>
> It's too early for me to unwind this :)
>
> But again, where is this needed and what is the change overall of the
> end result?
>
> >  /**
> >   * container_of_const - cast a member of a structure out to the contai=
ning
> >   *                   structure and preserve the const-ness of the poin=
ter
> > - * @ptr:             the pointer to the member
> > - * @type:            the type of the container struct this is embedded=
 in.
> > + * @ptr:             the pointer to the member.
> > + * @type:            the type of the container struct this is embedded=
 in,
> > + *                   or an expression of that type.
>
> Why the "or" here?  Why is this changing?  What code needs that?

The idea was to allow the same `*ptr` idiom used with sizeof(*ptr) in
allocations so the container type doesn't have to be repeated:

  const struct foo *p =3D container_of_const(mptr, *p, member);

When `*p` is passed as @type, @type carries `const struct foo`, which
is why merging qualifiers from both @ptr and @type (and fixing the
static_assert above) was needed.

That being said, I understand that this is a preemptive quality-of-life,
macro-hygiene/safety improvement rather than a fix for an existing bug in
the tree.

> > +#define container_of_const(ptr, type, member)                         =
               \
> > +     __container_of_const(__UNIQUE_ID(mptr), __UNIQUE_ID(cont_t),     =
       \
> > +                          __UNIQUE_ID(comp_mptr_t), __UNIQUE_ID(comp_m=
_t),   \
> > +                          __UNIQUE_ID(qcont_qvoid_t), ptr, type, membe=
r)
>
> Does all of our supported compliers handle __UNIQUE_ID() properly?

They should, __UNIQUE_ID() is defined in <linux/compiler.h> (via __COUNTER_=
_)
and already used in core headers like <linux/minmax.h> and <linux/cleanup.h=
>.

> But again, I'm still missing what is wrong with the original code here,
> some examples of it being used incorrectly?

For context, this is my first time submitting kernel patches - I
primarily work on userspace C tooling and implemented this for my own
library, so I figured I'd share it upstream as a QoL improvement. If
you prefer keeping container_of_const() simple until an actual in-tree
caller needs this, I'm completely fine dropping the series (or sending a
much simpler v2 without the -Wcast-qual struct workaround).

Thanks for taking the time to review :)
