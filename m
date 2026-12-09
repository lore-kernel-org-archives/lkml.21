Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778855;
	b=KKny7vUHci9AoANFwJm5LL+GXR8cMc6ghvK/mvtcKiSsoHK4u0iFpAdty0QDgUqeWLHv
	 8sEa50lrG17PjfNw5umpEzEl4xEePSKPq7SBLn38V1JT21FIpFFVFYZZ4uN6Zxf93n+1L
	 Ylt/Awwjs9BW9UqKs6DRrwoqLXzpIFwJq+ydaf76vSdxQ68rvutk4cP4U2TB0qZQygBoG
	 W6nN4DvHbEh6jwSeyrmI0KUggSy2N1M8qM7YShMtkhvwzz/3+e5itOlQM49iqCqirR1n5
	 3cuPTPYVJ+6frob8Re5syzNJPr+db3I/xiEroyOYz6S2wLEyx+pBzUJKvZUcZfu3QMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778855;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OoXxi81IYfd+voOBU9bB4rDWKvB1FKZkBV9OJ2rbjWY=;
	b=tmCsSHYFh2GhVuaRnu1wAUmotHMCW5ThFxBTpSeR4H/BwaJuFIA6QH80mLm0P4/JMKuC
	 Voxoow7CaXLG9p8OxtRWIbFvO54aOQdDf/Y8gX+BRC2CHOMHmb1D/I/MnbQDPZQ74e1sZ
	 YMkA31Kekqx0ttZYwZ7fsqyF+pLxgWX1+2ccWlTFnz9m57hrL1hdrXkhAcpe8WCOZzCkz
	 /JinoniijK5f6vWpfgkoSWhqgnAqq7kq434+L/enRDVpaEFVlvcruOUIZSjOmLB2KmNcV
	 U4WKzpDLN/wwuvzQMFjGrZZamv3v7hXsbFdv7aWQqLxmCjjUfaR18+lIetnrTR+szeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEAxukbo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BD7606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEAxukbo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B9E1F00A12
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778855;
	bh=OoXxi81IYfd+voOBU9bB4rDWKvB1FKZkBV9OJ2rbjWY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DEAxukboIPI6UNyQZdoy19Dm7oBkFf4FMsCaCJNdn9clrPwWCWkN+27ZGz7bNJj38
	 aU6SB1ZlUISKvJXFwYnoj1SipN5cinY3MXOl+jAYT6u7nNF3jnAH/6iRjGhW7mBcE9
	 s6RazAHPmOMIscNuUAHU4QNC1bJ6Z/70/A/1p6/GdA920aolg+3kZ/t5Fs+r9MyvyB
	 ywtM/zOPjDJiRUjBeBluVsYWgDsaclXxnxZsAkltQSzLU6b+pV83DYyQeVNqw8qXVU
	 +WvjtpOX4wdvk5b0OiwsvtJqUsMdbmyhwNt3nWPq/kUxzAWIxzApBqh8lyNq4MADHU
	 e7xs9lNXiOK+Q==
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so439420a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:14:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFNb4I+eGLzm1jn/oUxK+zuyDElLReOWWuQe1nQ49Z1vC8YdmU7AwpB5W08nVPEP6R7p5H6v+GRWVAwN1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z897QfLTCFQCgmxaZsSveFOD9yxLn4+V5b3PI+8dd1UsvlJjF0X
	q9cQD1U8wvk1utMxiOQ0Ykq/666JKcDCaJpsrsNL9cCxbArx9ZNCBlEZcin1UzsTgDn13n2WcOR
	moA1fLOgvFVuFEaiZu9WMs/ui4RSHYzA=
X-Received: by 2002:a17:907:8521:b0:c51:8c15:7eba with SMTP id
 a640c23a62f3a-c5596236b1bmr85966966b.16.1796778854054; Tue, 08 Dec 2026
 17:14:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208222554.1468689-2-yosry@kernel.org> <20261209011312.101191-1-sj@kernel.org>
In-Reply-To: <20261209011312.101191-1-sj@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 17:14:00 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMrJtYBUqETHexegfWPub+QWGFdCCvDxA4K5Ro4JpHO4A@mail.gmail.com>
X-Gm-Features: Aa3M54ouMSgz_68yrY3bNYq8XCxRErKcdZZBk2d_gdjSgIUsd4v5N_up28xoj3M
Message-ID: <CAO9r8zMrJtYBUqETHexegfWPub+QWGFdCCvDxA4K5Ro4JpHO4A@mail.gmail.com>
Subject: Re: [PATCH 2/2] mm: zswap: Add folio_memcg_zswap_writeback_enabled()
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:13=E2=80=AFPM SJ Park <sj@kernel.org> wrote:
>
> On Tue,  8 Dec 2026 22:25:54 +0000 Yosry Ahmed <yosry@kernel.org> wrote:
>
> > A couple of callers of memcg_zswap_writeback_enabled() hold the RCU rea=
d
> > lock only across the call just to pass in folio_memcg() safely, which
> > leads to annoying to read error paths.
> >
> > Add a folio_*() helper that takes in a folio and takes care of holding
> > the RCU read lock.
> >
> > No functional change intended.
>
> I'm not yet a big fan of guard()

I am curious why that is?

(Thanks for taking a look!)
