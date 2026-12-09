Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774928;
	b=0pmqI3MIZMH81PGCVpI/kSSQ6QYUktyRyfFlKK6bp0A4CnNU0z1Nryf0PcmFgIkq90oD
	 naIleDUkUd7s79Nx07UnLyrTnF/5yKu53/MSm78P20oXQUvA6WFSRhwivcgqIyjoacD7p
	 TmntN/vSOZk7XQ9QL+GSc9ngwCK/240EMS27Nilu+IGHXlb3kKmFAIbBTRgAzqncXaCIK
	 DRReJAOxFHj9JK8n/jfR+KzrxkS46Qsp3eHf8CptUbvJFF7emW93L1iaoqsi4LYxMRKX2
	 sczvOoqwcXNFyqx/NA88PxQB9ENcLYzilm3R0r+f9Niy3pnjESGd8Cj9TmISZFpPn+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774928;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UZDFAs9VH3z/hWstxjq7qGw8Mi8nTpuPjbdvw7psD1M=;
	b=nT82Paz4NlhIbO9Fod59+YfB7yFMZwr3wV+Tcd/0501MWIlUR1UuGbLYvjPdbUjdIJNJ
	 bvJz6WtUFMy3WoC5pg50jp997l5DZYgZ8mDmBeOkpEx7QmtrixAs0vMDOr2EMxjAPh/Yb
	 T/uRGXYc76ubsnl2h9/qjI3Frzp0I1S42V+8ZsUTSqAMlZtOREN3UnjfPJkKgpEiremfd
	 KwcnG00toa7s6oiYNAOYQu5XHT6azaHtZPl1nBZyHBTTi4Fxb8ut4YWnWjw6HkIanslBT
	 maGBLVxXlyahVKfdJDxBCYPS2tq/bokgFCMH4Qux0epZOGpZwhwITqrP5qSCpNVFYPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeRYDxp5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF00A606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VeRYDxp5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 793B31F00A04
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796774928;
	bh=UZDFAs9VH3z/hWstxjq7qGw8Mi8nTpuPjbdvw7psD1M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VeRYDxp5XV+oZlWt0wB9F7M/dnCNFrKGXHMKhwWaMfZY2wbWzS3ERfocCRjdD/OgK
	 o8pxfyJ8JNNPQvfwR/5twC6oWcRahZG4koRsOuTY4PBlqWlBppEn2tFj6iJ5NcePA7
	 2CqeKYx2j09asjRUf4olQYpFZaQHznLJoJUA3/5Y8O2F9BZqXYrbGrIr7dkzLjGhNq
	 t+fV/8voKK4Ou3JIqlekBiIlhuTxptbhGj+uoFRAX0tedrUm/rA5KUUnlb9oNsJVdj
	 FLLYDThiI1UJ2XkgPOoMiRRbvlFfAXFmeGfqPUIiXxl6ozdM8IRKeolWu+nhOh5Xbw
	 qiV4UMbSMe5aQ==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c554de631e7so46047366b.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:08:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFt6RWD1tGDBT9HKE3YYgaA93i79QSt+bODV9CUG96Usn2N1WefwyrUgz1v2VyDHQy1bpqbWaqGoISSV1M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1KjEuIZwb8akjtUc3uPeks1z5FLmgo+iswhVu8u95AIcT/L7U
	E49gzYX/PC0G51K3egteluExotdEaVOfAAXEZpFjO7rJxMnmyj3NuIddg6BYunPpY8Z+R1uYLAQ
	xUiR67wwWkGG+fh8XExjf8KI6Lrn6mTs=
X-Received: by 2002:a17:906:e297:b0:c50:4b7a:de71 with SMTP id
 a640c23a62f3a-c55961cde80mr73223166b.28.1796774927298; Tue, 08 Dec 2026
 16:08:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208214248.2212252-1-usama.arif@linux.dev>
 <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com> <4028ff94-14a4-4952-a579-d4e146fd239c@linux.dev>
In-Reply-To: <4028ff94-14a4-4952-a579-d4e146fd239c@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 16:08:35 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNMr8uE425s3EmLSbwOcFp1Mht0yenO-_eDsPr2T4Kkkw@mail.gmail.com>
X-Gm-Features: Aa3M54qZsFldCT-IrOBKjk4eRcJ8rc4jmYcgC34odJzBzlH7iyX5MUj_C8xjgxc
Message-ID: <CAO9r8zNMr8uE425s3EmLSbwOcFp1Mht0yenO-_eDsPr2T4Kkkw@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:55=E2=80=AFPM Usama Arif <usama.arif@linux.dev> wr=
ote:
>
>
>
> On 08/12/2026 14:00, Yosry Ahmed wrote:
> >> +/**
> >> + * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disa=
bles zswap
> >> + * @memcg: memcg to check, or NULL
> >> + *
> >> + * Unlike obj_cgroup_may_zswap(), this ignores current usage.
> >> + *
> >> + * Context: RCU or a reference must keep @memcg alive.
> >> + * Return: true if memory.zswap.max is 0 for @memcg or one of its anc=
estors.
> >> + */
> >> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)
> >
> > mem_cgroup_zswap_enabled() (with reverse polarity)?
> >
>
> Sure, will rename it in v3.
>
> >> +{
> >> +       for (; memcg && !mem_cgroup_is_root(memcg);
> >> +            memcg =3D parent_mem_cgroup(memcg))
> >> +               if (!READ_ONCE(memcg->zswap_max))
> >> +                       return true;
> >> +
> >> +       return false;
> >> +}
> >> +
> > [..]
> >> +/**
> >> + * zswap_folio_skips_device - check whether a folio will stay off the=
 device
> >> + * @folio: folio about to be swapped out
> >> + *
> >> + * This is a hint: zswap_store() can still reject the folio for other=
 reasons.
> >> + *
> >> + * Context: @folio must be locked. Does not sleep.
> >> + * Return: true if zswap is enabled and either writeback is disabled =
for the
> >> + * folio's cgroup, or the zswap pool isn't full and memory.zswap.max =
isn't 0
> >> + * for the cgroup or an ancestor.
> >> + */
> >> +bool zswap_folio_skips_device(const struct folio *folio)
> >
> > I don't like the name tbh. I want it to be clear that this is a hint.
> > Have 'likely or 'unlikely' in the name. I am also not sure if 'device'
> > is the correct terminology, maybe 'writeback'?
> >
> > I can't put together a good name though :/
> >
> > folio_swap_writeback_likely()?
> > folio_swap_to_device_likely()?
> >
> > Better suggestions are welcome :)
>
> Agreed that the name should say it's a hint. I wouldd go with
> folio_swap_to_device_likely(), returning true when swapout will
> likely write the folio to the swap device. I would rather avoid
> "writeback" here: to avoid confusion with zswap writeback as
> here it is about where the folio goes at swapout.

I mentioned writeback because:
1. The zswap.writeback knob also controls writing to disk when zswap
is disabled.
2. Writeback is also the terminology used for writing swap pages to
disk (e.g. __swap_writeout()->folio_start_writeback()).

In retrospect, zswap.writeback is not a great knob, maybe we can
deprecate it when zswap lands in favor of setting swap.max=3D0. Anyway,
if you wanna avoid writeback, I understand.
