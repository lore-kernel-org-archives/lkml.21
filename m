Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268273;
	b=C+2uGYkXxpV6ua3BxA6pbEPWQ4CyeUYSHh5a78dI4Q2qBRho9Bzh7mKoNPQg+HUcyJRd
	 War9DsVrawG11s0AFWenHLmD2rvZ3K9yzMYf59JdaEd4x8j5sk/LgVmfQMOgpbnFA395+
	 yf22Q4oSa4BVbMLpdRUr3yZfYTPKEBuoa022AVR5j5O6cmww0p4R8SsnmrjlWLCw+Qc0J
	 v5p9VCWkxH5wbdO39KUWDKQh0jQ9B0xNx2haP+G0L9aUyaIS7Hjv/3uEDk/cNb45KjxcH
	 pj9Xqchp97s4lAXi5aACanCL53WCMs0JWJSIJiHQ/K+kdxIQkd/1JDGQK1Udki4uxSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268273;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nd+h1eGDTnS23xjnCwJeqcyhC5cErlcSq8X5hjfOLeA=;
	b=t+3jLGxVWHWAv2WSaAzB5TifmRcLUsL2m3JLUU0gmcQB/EwNII83/lUBoucDYvAK+qAf
	 E0l4sQ2I+mI65dyHOWnCESJH+H+kw0mmq3KjzOFgvAKUCAD6ve0HgZd+XdxEsNZS64UAB
	 MHnm5sduHwkx5U0hvD74MCiPc4Gf2pw5c+fAjjuc6vCAI1fCO/k/WdkquOFrUJczgsSdi
	 zjNHy9VFeJGRZ/iocsck2lDSLn3nP9Icqox8QT0s9B69LKiHo2tND6lTQ1V0ibc17r3p4
	 6gZPcH2SfSbx7QK8gxNHA3itDyn/36U7wTFxqU9KJ/8dBWYPRUeNesWi9ZqzmAP3Bbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2WJ7Y3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEC0606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l2WJ7Y3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A0D51F00899
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796268273;
	bh=nd+h1eGDTnS23xjnCwJeqcyhC5cErlcSq8X5hjfOLeA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=l2WJ7Y3u9SjvoJ9ONATxkdgD2kpmJrbE7dkGFCN2qmfIV3Zh6k+G8Ok6hjCHOEa7W
	 bdljVrV3n50R2EHKqvkQgfhuW4jLEfbPcrnmfgmjpf/5EpoiN7BSkZJr+qkTjjd+uQ
	 UsBmQ7XaTmOiC+WeFyc+SJy1r9UklFvnfsoyJd+Pxo2Wl1IZbAVnmnukAazBUXivep
	 yaL9I2+o1JVM/PLAco/B732EYowf72ePKk4CiWni5Fu8r3z758Santuie+zEGmZ/0F
	 vyZkjfbG0R8a2+Xc+h/2npYANDtihlkL5MIJm6f5YA7ypW3LUe5eBjnV+QiyNBED+X
	 tpLVuAU6n0QCA==
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92125687442so133058626d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 19:24:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbMyz7JYdRhiZHLbyhXMwBH6xaiQg59NrpMuVqVrMew909COwLMlZ9N8MbeDz5DLh+oezVrpFZAj+f6wM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9m4txE35Dah+jgucj7cbdk1utuy19sMbG7OAYzJpznnq1I0Gpd
	3p0lmTob3Y7Z+B23W5SrvZFThTJiw/UWiz//oQjxcVKElSnk1YpN4UhI7JLtql0snyT7jlZXMrD
	UPEv0VL2pJ7uVBhWI1hAvuiBId5dy8Yc=
X-Received: by 2002:a05:6214:242f:b0:921:ccc4:54e with SMTP id
 6a1803df08f44-921ccc405e1mr52800806d6.21.1796268272481; Wed, 02 Dec 2026
 19:24:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
In-Reply-To: <axDcRh5HUDWJQXfe@google.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 3 Dec 2026 11:24:20 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
X-Gm-Features: Aa3M54p8jQFgd8KdCHUH5WrjRZCagcdM-K-I55opUhhtGuytAc_kjbu8GBDl-Ys
Message-ID: <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Chris Wiseman <chriswiseman@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Nanzhe Zhao <nzzhao@126.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:08=E2=80=AFAM Sergey Senozhatsky
<senozhatsky@chromium.org> wrote:
>
> Hi Barry,
>
> On (26/12/02 18:21), Barry Song wrote:
> > > > Hi Chris, Xueyuan and all,
> > > >
> > > > Thanks for the patch and the report. Just curious, do we need
> > > > userspace-triggered proactive compaction
> > >
> > > Wouldn't hurt to keep it around, I guess.  But maybe can NOOP it
> > > in the future (removing zram device attributes is a bit difficult,
> > > we usually give around 3-5 years of deprecation cooldown period
> > > before removal.)
> >
> > Hi Sergey,
> >
> > Thanks for your reply. Sorry, I might not have expressed my question
> > clearly. Here is what I meant:
>
> Oh, my bad!
>
> > We used to have automatic compaction through the shrinker. Now that
> > we have removed it, do we still expect compaction to be triggered,
> > either automatically or manually by writing to the zram sysfs
> > attribute?
> >
> > I know the changelog already says:
> >
> > " Testing on ARM64 QEMU shows that removing the shrinker eliminates
> >  mid-swap compaction churn without increasing active pool memory
> >  usage for either zram or zswap."
> >
> > But what about periods when swap-out is not active? Would compaction
> > still be beneficial in those cases?
>
> I suppose compaction will be beneficial after a huge app swap-in, e.g.
> bringing back a web browser with (usual) million tabs.  Or after a huge
> app kill/termination, if the app had swap presence.  Both of these
> release memory from zsmalloc and create fragmentation, so we might
> benefit from doing a de-fragmentation.

Right. I had Nanzhe(Cc-ed) test this patch on Pixel 6 phones by repeatedly
launching apps in a loop. We observed some negative results with
this patch in the absence of proactive compaction.

Nanzhe collected the time series of (mem_used_total - compr_data_size).
Without the patch, the median was 32 MB. With the patch, it increased
to 182 MB, peaking at 622 MB.

The median memory overhead due to fragmentation increased from
2.5% without the patch to 16.87% with the patch.

So it seems that while mid-swap compaction is undesirable from a
performance perspective, it does help reduce the memory footprint
on phones.

I agree that once we remove mid-swap compaction, we should trigger
compaction from userspace, either after killing some apps or after
proactive swap-out.

Thanks,
Barry
