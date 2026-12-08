Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760302;
	b=Yny2cz0rKuipnu4+2nxJKArtb7KBe9vecXeVGAon4gpCDAagvli1lwpU1qL2YS/15laJ
	 RtiWQJMHMPsK7/lkj3sWdGbyZN/9jP2zeQmC98ptOTVjI3buSgdXtGC0WRtfc2FvH2OdG
	 FlZ2e8UgLfm0MSpVN1e3ifxUHg9geanTHwZuvxe9EqZbE+Eh6kbGwV6b36P5/917peQ+4
	 qSUSkyK4NupOYc1++bG8UmPXdF7oWzW2Tnms0GcLJjvf6KsTVPZw7vfbWYGNtHfCc8kwn
	 TmfI/IFS4HyDr2Ygv95HRFgW3Y1mDch5CpQbL0N9tO2wM8978liuA+sxW0Fiz9CTF1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760302;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qOcfcgEVEDHCUDVrQaehrTWFRHOYiWBiybIq8RA1Fow=;
	b=ZaDSmNTPuA0UuFQOy8/tHRgD40L8eH+KzVvGeTG636j3cKxIyZ0sHKSLJXuOTQSIz4g+
	 g7LiZtyZhdyvwTsUmyf6C9k1McuDRP332Jw1oftfCb368cY9yD2GyYVEwi4pzJ38yfdCr
	 JEP2xkkv1P3QSQAlx6yTRfsUQIg3QTDLLSwwNf2fZoQmTtj0cMqXJJObZn3cQdh6b0qXR
	 Mkj//tECBMHfzwLrDsbxynTwVMTHcgyYufB8fO+yeODo4PxC2V711Ed/YeDzSkUa/Rf2X
	 Z3hgw3SS/S0n79FH3oMXXICoTZdy8PEarjaSQp0QuHtQMOaz7BMVBY/HWFttN7vEo9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOwBB2jd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B1C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:05:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nOwBB2jd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D6851F00A06
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 20:05:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760302;
	bh=qOcfcgEVEDHCUDVrQaehrTWFRHOYiWBiybIq8RA1Fow=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nOwBB2jd1jPayOjucml92yD9Fun0as5DSDPCmX089x8tL+dAKa4BgEC5WSUT9d9Jd
	 PtMmjd33Vnf241cagaJQ4fwO3TYTVRbCF+dQeFj4c9TTdoENwJsWDBcDbBsQLzlNbp
	 TmpD+GkbuwpKzaeU2K2OIYxgnrIuQsbXjUVWK+SoirUST1NLEQ/38TKtHbt1brgxR7
	 W48UWCXDt0ALUolL5IAregNSwA47iUTaDM4GnQ1XGupTVuSHpSm9LvFXuWRNcHCIDM
	 9XWugoawNwfC5aFVpVaLY/L93x/UZiOvnAglk2d/xS1yCgq34zc5staRHX4v6VGXkS
	 tR95CZX/PIQwQ==
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-9495c633eb5so16376685a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 12:05:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+cr5sdA37rlBc4nNq94pcbVWPyuvVmwULPkI8RfISV9C7e8xFSuPpnek8WKnzbntJsOQSnrkN1W8mIeQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3jlV5caG2BbcGLTtphlQaknMh2+22kcNVMd+a3EvlRSQ0O4yn
	SCePpYYA8rNDSwtQCzxjdX2wDZah7E1Tz9j6acMa1xmc2K+BH46kKYNJiCGzmot6wX6z7s7hBc/
	tglrwPCo/SfkKOTDNrjUOhKEy4SQmCm0=
X-Received: by 2002:a05:620a:44c9:b0:947:920d:3408 with SMTP id
 af79cd13be357-94ac2f1715bmr110528285a.46.1796760301617; Tue, 08 Dec 2026
 12:05:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-2-youngjun.park@lge.com> <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
 <axgOwnOPFp1GHCCB@gmail.com>
In-Reply-To: <axgOwnOPFp1GHCCB@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Wed, 9 Dec 2026 04:04:50 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4x5R-og8ietbytY2zSi5QMy6sfqqeX-T-Krqpwo8+QZPw@mail.gmail.com>
X-Gm-Features: Aa3M54r9elTuq-PsAkttmRhomEqCy1tVJQHbhmue8ZaJCZb84_n_x_vmaB-AHiw
Message-ID: <CAGsJ_4x5R-og8ietbytY2zSi5QMy6sfqqeX-T-Krqpwo8+QZPw@mail.gmail.com>
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap priority
To: Youngjun Park <her0gyugyu@gmail.com>
Cc: Youngjun Park <youngjun.park@lge.com>, Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:06=E2=80=AFPM Youngjun Park <her0gyugyu@gmail.com=
> wrote:
>
> On Tue, Dec 08, 2026 at 04:25:48PM +0800, Barry Song wrote:
> > On Wed, Dec 2, 2026 at 4:48 PM Youngjun Park <youngjun.park@lge.com> wr=
ote:
> [...]
> > > +static inline short swap_tier(struct swap_info_struct *si)
> > > +{
> > > +       return si->prio;
> > > +}
> >
> > I'm having a hard time understanding why a priority is a tier and
> > a tier is a priority. Treating the two as interchangeable seems
> > rather counterintuitive to me.
> >
>
> Hi Barry! Thanks for the review.
>
> Up to v10, a tier was defined through a sysfs interface. Here the
> helper simply says that a tier is the set of swap devices with the
> same priority.
>
> As I have defined it, a tier is one group of swap devices with the
> same service speed. Devices in a tier are used round-robin(possibly chang=
ed when we introduce interface)
> , and ordering exists only between tiers. A swap priority already works
> this way, so each priority is a tier.
>
> If it still feels counterintuitive, could you point me to which part?

My understanding of tiers is something like tier 1, tier 2, tier 3,
etc. Typically, tier 1 is faster, smaller, and more expensive, while
tier 2 is slower, larger, and cheaper.

Also, with tiers, we usually have some notion of promotion and
demotion. For example, if I wanted to enjoy life a bit more, I
might choose to demote myself from a tier 1 city to a tier 2 or
tier 3 city. :-)

I find it rather counterintuitive that tier 100 (priority 100) is
supposed to be faster than tier 50 (priority 50). And why would we
even have such large tier numbers in the first place?

>
> > Would it be possible to drop the tier abstraction entirely from
> > the code for now? We could simply have something like:
> [...]
> > This would make the code more intuitive. We can always introduce
> > a proper tier abstraction later when there is a concrete need for
> > one.
>
> After working on the swap tier concept through v10, I settled on
> defining a tier by the priority itself. I think this also lines up
> with the per-priority allocation queue from Kairui and Lian.
>
> My use case would still work without the tier abstraction. But I have
> been proposing it as a use case of swap tiers all along, and I think
> the current proposal fits it well.
>
> What do you think?

Your use case makes perfect sense to me, and I'm perfectly fine
with using the tier concept in the cover letter and changelogs.

However, if the current implementation doesn't fit the conventional
notion of tiers, I think we'd be better off keeping the code as
simple as possible for now. We can introduce a proper tier
abstraction later when there is a concrete need for one and when
the concept makes sense in both the design and the code.

For now, I find that it just makes the code harder to read and
rather confusing.

Thanks,
Barry
