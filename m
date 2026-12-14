Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797288858;
	b=NuZTK0ZeLKyNR3EA5J3QhI6EmCSg1oIvtLjJG+/1BVKTSIDzuaOmxj4Ji+7xhx3IuNXR
	 sZMiKMMmRjzgsMhN64zA12CKMsezvCyS9w8DKvPKXkFaZtYjD/KX39gp+a4kDOAPyup0n
	 emaqpiEF3cMg6K1urK1cNf44xZEa1FujzEwzf83KIwYviZ+lPz8YfpKZH9idhmm3Wn2BB
	 6W2d+KfiM+Z3jEJ4CWJ8KvFoFy+Sf8SHnd95HVyLlc/2KJaArLhzeD4ZYInd//xoBoP+3
	 CBT6OsCKZiToohlQYExgwzz1tB40RRxhFeItBdKlDpFyuUAuxS45BoCzMOP0sVCIbBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
	b=opBOR489898mDT/d59lrOvhyzwzMAqydyRh4ax/9vcv8ehQsQJgVW6eP4pWKTOHOZ8vv
	 ILcZ1x5Sizoa/diTbJYTu83kfYHwc22KOjKeskMZA0+nDYc/GnxFF1gOOKA8XSaHzZ9aZ
	 cI9zF/mAWBC7cjXvEFbbqc+KTXS6MPJmI+UfgnXUTtfZtTIhurd7yFf8jYwWtVAMxyoSD
	 Zso7t5l07UzYeiktYpKWlpe9Bvp3JnhueZrA0EcwjkZkJ+9RYVD1TwMeEtUp6GA5ziG6E
	 DP6RG+Q0fhZZqkgV3f3r8pj1hJ8eGivQM884sV9QqDhJMn2b3p2rny8J+AOoSzwoYlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvG6g6GC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C526606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:54:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C526606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JvG6g6GC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a357b1c649so66546f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:54:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797288855; cv=none;
        d=google.com; s=arc-20260327;
        b=get6/lXxTJWxhZEjtWbRykPUQzdPuwgwytwa3vNdKP6qquEp+JPxVBEiraqmQB29ng
         zI52l1QQGcBYyvFxalHirOcPXZkrLQJVWP2x4c1mYjnPbWMpe0jbQxoXJofj04RsKlr+
         6PLVZEEjFkbOnXVW4mGwLiwby2Ja9fD5GiEPyk7hYDfkTApppmXCIWL+NwQVFYsYH/qS
         TZpLnCXwJUyRYvrIbZ6Ylj8K9cdIwqc6kKB3f4czhLf4ShZ6DSkVANfIXof8XSsITX8l
         L7QTlreqMNFctfjjUDeTGDj6EE5+aGE55eRAUPYA5PnTnsFlwJJkGNB29A1TGxpPyXqC
         w75g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        fh=kTnvl5YNHquU8Uoe0k4eLZj9ZA3XCSVZ3PGxfNFS0Vs=;
        b=ZzdWr1KjjCZVMRBFFWbH75tzLVmhwizVJV4yDWdEP9p+hxjmDvNW9Mrt8g+GWDcjBY
         fG22Rw1YIS9AI6Sujo5rnsBvBZE8oNUjJ99tA33h8CJFo584UCBiIT6N6d+6WxTpOB0e
         zAa7tv13xDpXZXKB2dBT2qKqyZ1MWFjrs610bZzKxmiI9rMQiTfd+RSJq6l+2JeQobra
         rU+/nTcyOI1KKtmMJce2L5esXGp/zQbgCYOhg8eY5Yuvw2wqky+euF1f+GhxgPKrEUA9
         R4DavVSjADaOiAW5QfkRasQtI9rCJ/13uCi4B0m7hrfqQT/4e6BNLjCvRJXzcE8wPgUr
         lD9Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288855; x=1797893655; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        b=JvG6g6GCEC8kp5cxd3Kz/ikcVzSkBtb9oF2pmu5AErgk19TfUiwD7GI200S8k5FDgh
         PtTRfdp7WXdD/C+YpQkHx1BYhsQjN5eCb5ApEA7bnqQIKhcHrAcluMP9YTUWO7UBw46a
         lC9VuXzpmoOV6WMLNHxQSz8+0Tt0fZgVra88bpfzWSUqO2AsNxSuviwiF2tfqNAEsojr
         fEjwZewQloW0k6GJfrCVz56TzmCLF6S7olFPSRvpQUBbkPZWaxDoreD2UgeKfSBzhM1u
         dCQAz0kX7IfZHs5mEzXCIIjA1qW6Uqu/Q7aIWmAQ8Mg5qUtwTvy3JwaNPLYAGJa7GdKZ
         BjJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288855; x=1797893655;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hj34If+Qt/JEBzXS7WHyVlc4lHx24BPlTq6FiYRA1m4=;
        b=fC88mLqXwJDuN/oZ7mi9UkMr57+QvTzZ65ClgqroDKzB18G/BSPCK3uFVGCKkCqOo/
         MniCkF6ADX3ItfeDkiKr+PpZfDVXleslyUwz7Ml29ubxCnv17VPRNznXpW03I6NisX2e
         tkl1TCify2q4bmLZyGtJPsdgyu7qf8xettJrgO2b7L/8wY/JvTbSSJ8/cxtDKCNRYb+i
         85GsmMd5c+2I75F4geNpYr8zYscW56YboAzOJcvIs2RedOeVZRtkZ/bgDUZwsjOf1bCX
         atGXa3ckvFwNJwS8Qu97IKMFLLrk54Vle0byEoSHDiWxOgIHUYZVtmm4rMAZ1LSdpzmC
         Sk7A==
X-Forwarded-Encrypted: i=1; AL+hErFD3EfHqoJKl9Z2yE5O+MiHvs+Kl/EUEtE3Z/uTgEqf9sIsxz7/9KCtjcHwTPbTO2ooSLU1zs3mlWTF934=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0kkFeG5VQfWbUCfK4DN+5eSin/yQsilY4WFgaL9OmfN1/6Mse
	mVIojBL5Q7qilqFsrFl/CYfWGZQggeULXQLz1bCfg4yRVQv5S7Ufhv/sw8UiNcuoexWj16kIjOd
	RfzQwevGB/kaqrmXVmXcfMpcYH5OeDwmyP7eO+gGA
X-Gm-Gg: AZFdTZeG2+tkWtRQSxOTBmdYG4x10Nh0D3bF6eULi8ZwS+1imoaxEi6wnmMg9309D2s
	mGLAvUgC0W1KWIDSxIt7Dd0cAkMuW8f5u8G9Kwr8hX4bEA6hxFJtoZO1b4SdwvW+NDrF5DgJcsn
	pEi6/fR77ZDMjfYYECn5liTygtq1+XN2y5va+yYnE6YMFs7J5a2yWQL7CjoF+axbBuQcJVYOlBp
	gSf2kmaB2VULrSSuQ8pJwxkljusZdW6wFGhrPQmDS6JQQ7/i/wbJukb8LG28WPIkREcLE+kKpFw
	7UfsF3o8vJjfkEXbmpkdRbPJevEwL8CKcYkMOWFGOTsHPP7XLF2YVEIDt3a9h2dbloLTlA6Xn0N
	dgK/uySwHKyY1JnYAXBPs5aNJNXEfMYq4F6nG9jKtNme88ljIiOiPY1gboMiQ/iaB318XTlu0iu
	pYP2uNFv5YQyOGz8xiQt/EAzeip8/Y8RPSFJfWoPmy7Fud85dg4AS95I4=
X-Received: by 2002:a05:6000:22c9:b0:4a6:4f35:336b with SMTP id
 ffacd0b85a97d-4e921f24cdfmr247047f8f.5.1797288855131; Mon, 14 Dec 2026
 14:54:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213001621.353-1-kylesonfon@gmail.com> <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
In-Reply-To: <8f21e385-6aef-4177-8020-e69844b992f1@lunn.ch>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 14 Dec 2026 23:54:02 +0100
X-Gm-Features: Aa3M54rvMzv1pgliM-Kxt0O4k6_uc16LOvma5HKOXOjMhK1Xsi0OCk3Ip2qEyJQ
Message-ID: <CAH5fLgh4KLsRCXBZmgQbfbuJtStThjVDag3fFyi6oLOProrF3w@mail.gmail.com>
Subject: Re: [PATCH net-next] rust: net: phy: mark trivial C wrappers as inline
To: Andrew Lunn <andrew@lunn.ch>
Cc: Kyle Stanfield <kylesonfon@gmail.com>, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	netdev@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	Trevor Gross <tmgross@umich.edu>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:04=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote=
:
>
> On Sat, Dec 12, 2026 at 04:16:21PM -0800, Kyle Stanfield wrote:
> > When building with CONFIG_RUST_PHYLIB_ABSTRACTIONS=3Dy, the following
> > trivial C wrapper functions in phy.rs and phy/reg.rs are emitted in
> > vmlinux:
> >
> >   T <kernel::net::phy::Device>::read_paged
> >   T <kernel::net::phy::Device>::resolve_aneg_linkmode
> >   T <kernel::net::phy::Device>::genphy_soft_reset
> >   T <kernel::net::phy::Device>::init_hw
> >   T <kernel::net::phy::Device>::start_aneg
> >   T <kernel::net::phy::Device>::genphy_resume
> >   T <kernel::net::phy::Device>::genphy_suspend
> >   T <kernel::net::phy::Device>::genphy_update_link
> >   T <kernel::net::phy::Device>::genphy_read_lpa
> >   T <kernel::net::phy::Device>::genphy_read_abilities
> >   T <kernel::net::phy::Registration as core::ops::drop::Drop>::drop
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::re=
ad
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::wr=
ite
> >   T <kernel::net::phy::reg::C22 as kernel::net::phy::reg::Register>::re=
ad_status
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::re=
ad
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::wr=
ite
> >   T <kernel::net::phy::reg::C45 as kernel::net::phy::reg::Register>::re=
ad_status
> >
> > These methods are simple wrappers around C phylib / mdiobus functions.
> > Mark them #[inline] so callers invoke the C function directly.
> >
> > After this change, none of these symbols are emitted when running
> > `nm vmlinux | grep ' _R' | rustfilt | grep 'net::phy'`.
> >
> > Suggested-by: Alice Ryhl <aliceryhl@google.com>
> > Link: https://github.com/Rust-for-Linux/linux/issues/1145
> > Signed-off-by: Kyle Stanfield <kylesonfon@gmail.com>
>
> I don't know much about the Rust compiler, but for a C compiler, it is
> considered bad practice to mark functions as inline, since it takes
> the choice away from the compiler, and the compiler is generally
> better at deciding than a human.
>
> Could this cause us problems in the future when the Rust compiler gets
> better at inlining?

The reason it matters here is because the symbol's user is in another
compilation unit.

The symbols absolutely can and do get inlined without #[inline], but
without the annotation, Rust creates the symbols *just in case* a
downstream kernel module wants to call it without inlining.

As an analogy to C, this is more like choosing whether the function
should be a `static inline` function in a header file, or whether it
should have a forward declaration and be defined in a .c file.

Alice
