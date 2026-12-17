Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540550;
	b=jsy1gw+5NmrMLA2kMTg40T7GNQLTLKRj4hQSPY4elU4OUPeRv8luuKiA1nFDU8OF93wa
	 +TFKw/Pi5wOZUYbHUMM02tJDpPHEIIwQOVyUSLQ0mgvj2bexTG0k2MIm2oS9r+47k7/mM
	 dA9axoWtHDYtQDtvhUY3g3qorIgdzSO2HVyrVf9+K3cTryDkTEm1cquxE3lnQ/OkyCN8K
	 qCyjUAtwHDBhmK9Mujsxa0dw13fwNta94PW9ALGlt2Sub17R9ymIBOhb9F1zbYDUPmd61
	 S+LswXxLM/GMnT54eBXId+pA7xuXMMrTqMInR7gnznNa4Q+ClP1JCDfN4V789zhiZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540550;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Lvu4yARnWn0hOXe3ikU/0LlVhpNj62IeSNB1OldS1AE=;
	b=Yc16ruopc5mjWgkCKcFQZz2azscnxggn/wjs/5ZNpH7UHNJjSg1HIN5sl6xxdBIKwO/Y
	 cl74MMM6P7b2Q2ge6dYWR/KPyxo6Gs/0ViDsHv3k/Z1Ej41UrBVUBkp/k6fCAxK9+3ayU
	 RZYEUh38528gzNTLtfa9Vk78yRBzqW682shhAb/XQTRVtR8w5Z7QANKBBDjS0s9KjmMAe
	 eEMX2Cql/2zctvaLnkiVUGEIehfpcYnNi4P6cTy72v48H3gh4XgFsDwti+nxLkGTsGbcG
	 qgj5ierc2bXmpi6bM0wzzGP577rtQjPvyxLpUN+WulGPURVN3uTOy7xmYpGHGtbV+iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2aCXhbu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95804606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2aCXhbu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DAA41F000DD
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797540550;
	bh=Lvu4yARnWn0hOXe3ikU/0LlVhpNj62IeSNB1OldS1AE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=H2aCXhbuU8wsNHy4AnsdCBU92HHXdV6+dw/CtrbL4KPfLHn3obGYY6w1exKN/2iXn
	 0VmYCg/3ArWL7+PswYttvuVmmd0jIPvOVjIm3cPC5P2JnZwhYd+kLueAsF4ByLNSsZ
	 r60F9iGMNY7jh7ATTe2lo6oIcN/mFosv5hAiMHAOKZdEGy1RUGEVVO9kiBL+nlYWXD
	 XGuavzhwj0eXDbskfSBJIsKnM1Z7vHWje9aWupIUxlp1TxDpQSsopg1CDCVlgy1HU5
	 4VmtMCBnwKnk5PjW0zLyczL9jeb7H991Wt/7LVkZx6v9c0ewh87G9AsLWwCdl0iioA
	 1L4K7jFyyncUA==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so220720866b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:49:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGBoIVhQ9Lq2gI2nfbQ3jn2ekfP73OSIvLe9MZXjAcNeigkpv/5x6Gkj3GZCJ/jxrFz6pfgPo1mdVPWjVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkEziHJfCAe8zM/1y9e4pnx2BF+tsZBy0+OyFMuf8jk9eFmyNP
	GRWtkdThx071ix7CaSvA+tyLqOKvRxyFMaWA2dMPDglclIlWwelp8+j87e0Xih2BakzFXzd5Cgv
	jcqlBBL2kVA/x8J+3lOdtWAZOvIVYpes=
X-Received: by 2002:a17:906:7306:b0:c56:7a27:5971 with SMTP id
 a640c23a62f3a-c56bf445c15mr2005766b.7.1797540549191; Thu, 17 Dec 2026
 12:49:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217141511.3973653-1-usama.arif@linux.dev>
 <CAO9r8zOE0BgzA049Rq+QQibvxmyrhaRPqbd6U+1Ae4W2hH-uHw@mail.gmail.com> <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
In-Reply-To: <e897bb93-3cdd-44a3-b4b5-a9be122b47e0@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 17 Dec 2026 12:48:56 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
X-Gm-Features: Aa3M54pQIDFkf5x5_rJYa1rqkQxI7ZP0z_PxZ2_XqtHaS82n1gCPly9Ye0wY5gw
Message-ID: <CAO9r8zMa_GvsSAN=3_4RNt_FAnDLAbmYiAEkmf-Z2FnNj-XwCQ@mail.gmail.com>
Subject: Re: [PATCH v3] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> >> +/**
> >> + * folio_swap_to_device_likely - check if a folio likely goes to the swap device
> >> + * @folio: folio about to be swapped out
> >> + *
> >> + * This is a hint: zswap_store() can still store or reject the folio for
> >> + * other reasons.
> >> + *
> >> + * Context: @folio must be locked. Does not sleep.
> >> + * Return: true if zswap is disabled, or if writeback is enabled for the
> >> + * folio's cgroup and the zswap pool is full, the zswap shrinker is enabled,
> >> + * or memory.zswap.max is 0 for the cgroup or an ancestor.
> >> + */
> >> +bool folio_swap_to_device_likely(const struct folio *folio)
> >> +{
> >> +       struct mem_cgroup *memcg;
> >> +       bool ret;
> >> +
> >> +       if (!zswap_enabled)
> >> +               return true;
> >> +
> >> +       rcu_read_lock();
> >> +       memcg = folio_memcg(folio);
> >> +       ret = (READ_ONCE(zswap_pool_reached_full) ||
> >> +              READ_ONCE(zswap_shrinker_enabled) ||
> >
> > Both of these can be checked before holding the RCU lock, and we can
> > use guard(rcu)() to avoid the temp variable.
>
> Thanks! will do in next revision, the two flags will go in a local variable
> so they are read before the lock.

I didn't realize you were combining this with writeback being enabled,
I don't think we should move them before the RCU lock in this case.

> > But why are we checking zswap_shrinker_enabled? The zswap shrinker
> > won't writeback folios in a memcg with writeback enabled, so why not
> > just mem_cgroup_zswap_writeback_enabled()?
> >
> > If the idea is that writeback being enabled on its own is not enough
> > to make writeback likely, then we would want to check
> > zswap_shrinker_enabled && mem_cgroup_zswap_writeback_enabled(), but I
> > am not sure what's the intention here.
>
>
> It's the second. memory.zswap.writeback defaults to 1, so checking it
> alone would keep free-first almost everywhere, including on the host
> in the commit message, whose workload has writeback enabled but runs
> with the zswap shrinker disabled, and writes nothing to the device.
>
> The expression already is mem_cgroup_zswap_writeback_enabled() && (a
> way for the folio to reach the device): the shrinker writes it back,
> or zswap_store() rejects it because the pool is full or
> memory.zswap.max is 0. The shrinker part comes from Alexandre's
> numbers [1]: with the shrinker writing back most stored pages,
> nonfull-first cost his mysql test 3% of throughput under iocost.

Ack, sorry I misread it. On a separate note, I think the shrinker
might be too aggressive.

>
> The way I wrote it hides that, so I'll check writeback first:
>
>         shrinker_or_full = READ_ONCE(zswap_shrinker_enabled) ||
>                            READ_ONCE(zswap_pool_reached_full);
>
>         guard(rcu)();
>         memcg = folio_memcg(folio);
>         if (!mem_cgroup_zswap_writeback_enabled(memcg))
>                 return false;
>
>         return shrinker_or_full || !mem_cgroup_zswap_enabled(memcg);

As I mentioned above, it's probably not with the local variable.

>
> >
> > zswap_pool_reached_full is transient, unlike the rest of the items we
> > check here. It could be a sign that zswap is heavily used, and even if
> > it goes below the limit it may hit it again soon, but it's all very
> > hand wavy tbh.
> >
>
> It's transient, but while it's set zswap_store() rejects every folio
> until usage drops to the accept threshold, so those folios go to the
> device at swapout, and shrink_worker writes back stored entries at the
> same time. The flag can stay set after usage drops, but only until the
> next store rechecks it. In a VM with the pool always full, a cgroup
> writing 192M to swap needed 244 write requests with free-first and
> 19,623 without this check. With a small pool that fills and drains,
> the check removed a third to a half of the extra requests.

But do we often hit the pool limit in practice? I wonder if we should
just only check the shrinker.

>
> > I am generally not a big fan of this heuristic, but IIUC this is just
> > temporary until vswap lands, so it's probably fine, as long as we come
> > up with something reasonable and not too tailed for a specific
> > situation.
>
> Yes, it's meant to hold until vswap. Once that lands, we won't need
> this.
>
> Until then, hosts that only use zswap regress memory usage as soon as
> they pick up 2ec6ad932675, for e.g. upgrading to 7.4 will result in
> increased memory usage of ~180M without this patch within 2 hours
> of running one of Meta's big workloads.

I was gonna say let's revert 2ec6ad932675 instead, but apparently that
fixes a regression from 9a42aed48421, so we'd need to revert both. Not
sure how people would feel about that.
