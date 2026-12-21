Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885336;
	b=r5QVqMPQwuVL+TUnBQJWHTbCGGFOnNpGuaAv08OldLv4GlAVkcdMKUMXs607DlHCM9kL
	 gXPgVV+nu5rTHzkB3NovkGSHCIB9QMXIvjLcoYh3PqpK/t4lBRZ99xbUcHLAePaRc0ORV
	 +wNu9JesL7ZXFF/9iKgyIYPHfTjfpobbt5HdwjwiDQbwiHa+0XcnY/MSoA2vFWN000d0w
	 hAUuI6jciNEIcsEgp0PPqGj6/Udfjsy9H+UMWjrN3LyxFJ0+QCpAAMbWrZpE/z9NXAe8U
	 WpAAcOUe+pWnYShqzL+Khgda53kJ2tdXwpJcFXhQamI09N03VIb2R07lWz2NjKfenaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885336;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=E2DKDvHTdHxMP7ZgIc9Cj2phKEBqdXDjxsfodY9XPIo=;
	b=FuvxqLiuCD6GWgYtN/QvxuBYjNl+wnQwDsB/JFSS0xM0ZTNu+yDZ3aDA85HfTt0nh/Yx
	 O/yk0vzQC1eq0NaLM6Oo5WMR15RQB/pKkz1TVzJE8OhmeGEa2aBJ/RN4fTSaYJMZeMnZm
	 dt6GWTsQn+ubqtJnEXNlH7rHLp06tRPGtiwa/4jrQjiDZtEm15OyofpID4LhE/E85BEAs
	 brZgD3AxAMpweEgKZQlKoF94M5Lcxc6xNqPLV3md5buUxxKrERSv1MPSqBX9vpBI8JJ6C
	 bceeRDAtWK1RNQKaGfQAiROcz04QH+tVER/1hzpRvWBYqy09JlzM5IbeFzMUxR4JSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bslniP1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792BB606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bslniP1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C04C1F008B3
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:35:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885336;
	bh=E2DKDvHTdHxMP7ZgIc9Cj2phKEBqdXDjxsfodY9XPIo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bslniP1XgLIjzgk7Bk4bUfxnv/e1LY9zUFQIM/IxjwZJFPtvVlwsJWC1NxSTJxWbN
	 hdd12y9xCtCdx/ReHYMnr/4+bC0+E6SdTB/wHG+6IH/tWabsDQXDTVoaTfasfuFqal
	 WrPtAwWiDfKUJpU9JWqv99S/vE3qJM3OfqjLAoldxN6vjbMSush5XFS5fH4XY3lf95
	 sbuN9UpGXOyAKCsEeeGlvJAQhn+BXGoOofYfpfMDUPNGFF8yp/ej+o2/PllTJJhh5M
	 d2wT65ynCK2GoUxuKafyVCpNHRS5Pr68BBv1eRtvEe6PX6zFRKC5BR/WEBw8RnmVaB
	 73kyPY2oB/F1Q==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c598d65ffddso29050866b.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:35:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEtDHg06NwcGNF90cEZZyJ0nuvaWosTtIrH94xk+aM2rtgeri4ugJlgOvKiaVGpfcOz9aXVwr65dAjRiE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhZ1BUui3pNJdMX3eMZX/ZInIQaovPsejjfVctyO0S/t6CKfnt
	wBbpA5RLsY1e6hkwGvJKErgMA8i+OPAI62ibzE3861sTrYD+sBXsxXPuBA4LPTf5RREixjBe3Bu
	44YP4jLauHIzK2hriHnitHXy1DOiJw6g=
X-Received: by 2002:a17:907:3e0d:b0:c51:a239:835d with SMTP id
 a640c23a62f3a-c599c200ac8mr592154066b.4.1797885334885; Mon, 21 Dec 2026
 12:35:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com>
 <20261219080037.83640-1-lianux.mm@gmail.com> <20261219103917.15356-1-lianux.mm@gmail.com>
In-Reply-To: <20261219103917.15356-1-lianux.mm@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 21 Dec 2026 12:35:21 -0800
X-Gmail-Original-Message-ID: <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
X-Gm-Features: Aa3M54pgYQHnVvGQJVYyHl3XtIIG1sBKnwb4grg2M2i3XQxU7R_GaF60CBEvYJ0
Message-ID: <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Lian Wang <lianux.mm@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:39=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi Sergey, Yosry and Barry,

Hi Lian,

Thanks for the analysis!

>
> On Sat, Dec 19, 2026 at 04:00:22PM +0800, Lian Wang wrote:
> > I haven't measured the CPU cost of sorting yet.
>
> We increased the concurrency of our production workload and
> collected another 30-second trace covering about 2.34 million
> objects across four zram devices. We observed similar patterns
> of interleaved size classes at higher concurrency.
>
> I replayed the size class IDs in userspace to get a rough idea
> of the sorting cost, using the same batch boundaries as before,
> with up to 32 objects per pool within each
> swapcache_free_entries() call.
>
> Compared with merging adjacent frees of the same size class,
> sorting gave the following results, including short batches.
>
>                            Consecutive slots    Gaps allowed
> Extra lock acquisitions saved          1.20%          33.64%
> Extra CPU time per object            1.43 ns        22.46 ns

I don't understand what Gaps allowed means? I thought it meant
batching class->lock acquisitions from non-consecutive slots (i.e. via
sorting), but the previous email has different figures for the sorting
for whether gaps are allowed or not.

>
> With gaps allowed, this works out to about 84 ns of sorting per
> additional lock acquisition avoided.

What is the tradeoff? How much time do we save from avoiding the lock
acquisition? I guess it's more nuanced because contention reduction
has effects across different threads while the sorting is just local.

> One thing I found interesting is that batches with fewer than 32
> objects accounted for about 69% of those additional savings.
>
> The replay only measures the cost of ordering the class IDs. It
> doesn't include handle lookups, locking or freeing the objects.
>
> Based on what we've seen so far, I think batching looks quite
> promising for our workload, especially if we can batch frees
> from the same pool across gaps in slot numbers. What do you
> think?

We were looking for numbers from production workloads. If
sorting+batching is a net positive for most workloads, then we
probably want it?

> I'll start working on a zram prototype based on these findings
> and compare adjacent merging with sorting in the kernel.

You should look at Hongfeng's series:
https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0212@=
gmail.com/

The plan is basically to merge both (and separating the zswap-only
changes). I would coordinate with Hongfeng to make sure the work is
not redundant.

>
> I also have a few other ideas for reducing lock contention that
> I'd be happy to share. I plan to post an RFC with the updated
> code and measurements once I have them.

Looking forward to that.

>
> Thanks for the suggestions and the discussion so far. It's been
> really helpful!
>
> Thanks,
> Lian
