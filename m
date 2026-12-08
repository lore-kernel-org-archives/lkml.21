Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796767248;
	b=Qg3zx6HzJHwLQCv5YUq/cc0UiA05xVWYa5TbTkSjz/SyMsk56Y+pyCyLfSfZUrYxkTkQ
	 w7OyRVIyJZ2AUWYVMSf7ruvRn5OQiLu8jEv+Pxd1qfZzDqsrZUZkEWG0uxwlNX8afGLV6
	 aAv7J2v50RNM6YLK1t28ZT8zolYF74TfgraLIoRqR4flonkSHI4FvaMHW7Pbl/5AtaKYK
	 Ta2abWZiEEQ8QOQFB1Iyz+hSKL/cDB/WruoqJWwLRfvIpEQkeAwrjQcTidne7U/NmirjH
	 9rLmL9nPxgWyISy6JLDzwGiSgnQhqr88RIyfQAC7u/vukNvkW3BTGR2ZWUvOO8nm2Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796767248;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=CBNECBGHydo1Ol64wVsRX/2OXTCFa5vGnUWFFr/ENgI=;
	b=d78R5P1SjJ+V/zXUMnFIeJKw8v6ejlnoRk2/AxnItdKJUlIs0+wDNqad5iV7A8zlhtnK
	 e6YTwb3vDYJMxUuNmbzIronyvkUUfy4TzC2lCPon/VaqyScbGjkTA2SLoqkUwulvnLabS
	 +Osc8TzIS8FFj2EjhY3G8pr/zkFWFkyNLz/0nncD1i6VL3GWTmKjqkZfNLXXkqsTi10R3
	 uFqsguVwsDo2f+vNbSTuayzTEEQNP5v6Ju6cpKDLThl3lzHeS+IMeDHOPcW7eGO8cEgXu
	 azYWJFyw6v0U0RKPxcFePhejOdVlTySFHTINZIlvlrGMSLokUqgE2Nx/GPJxMkQriDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8eNbT77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7D4606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8eNbT77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D42A21F00A11
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 22:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767247;
	bh=CBNECBGHydo1Ol64wVsRX/2OXTCFa5vGnUWFFr/ENgI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D8eNbT77fKPfDRm+pkwcpSOlc5m15rPiGS4EEV4UwvTcjucsTJEViYbJrWDWoTCCw
	 w69704kjjRwOPKbfxJcd6M4M6IC0cNzYHV/kdwhSj+A+nGnGANIaLTomrcaNYahLUz
	 WVzhCnVyWOnv1huV69Imxsi4/vo8UQQQORsP6z8SqRvkFL8GV72xiRMMRfbB1UjTfW
	 CI96AfZ/9GKRG77tjgzCQq0Pcw1Yqi+dNwaIzzNRqSlswafFuvgqejSILconDcu9fk
	 GgxTZhEIwmolaI5/hbpLs6PgGSAcY0J1bxnAebrnCqoc//5d7rFHe8KocC5wI9r+c2
	 BPKzPA1LjH5AQ==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c521de65d01so33846966b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 14:00:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHaEbrE1nSgnFleM/hZEKDfvlHzPMiEAs4qgD3dTneZ42wipTxvruJ7BS2AvXDKMJtMDWPtNu83wlrucy8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zXFqCjRezmiEz9nrTw4+WzJOgFQ8QLJJ4VYx8NvAZ6OVnGIXI
	6QqSsomtmBTqc6j96On8CrUS1sXAH4NHZsuhrTTrqpMTqNBpOyqJckG1o3o+e6bFOwAEiKn+DJE
	nrbNrdp4kJJtHqZ1OuLXBBiB0qte0SZ8=
X-Received: by 2002:a17:906:684e:b0:c55:7261:595f with SMTP id
 a640c23a62f3a-c55965f0ba7mr47052566b.41.1796767246812; Tue, 08 Dec 2026
 14:00:46 -0800 (PST)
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
In-Reply-To: <20261208214248.2212252-1-usama.arif@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 14:00:33 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com>
X-Gm-Features: Aa3M54osIs3PU6skmnGPkQLsqXCakaNyQnBdnZBRcjBS79dUgUT9ACH1L52njYE
Message-ID: <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> +/**
> + * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disables zswap
> + * @memcg: memcg to check, or NULL
> + *
> + * Unlike obj_cgroup_may_zswap(), this ignores current usage.
> + *
> + * Context: RCU or a reference must keep @memcg alive.
> + * Return: true if memory.zswap.max is 0 for @memcg or one of its ancestors.
> + */
> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)

mem_cgroup_zswap_enabled() (with reverse polarity)?

> +{
> +       for (; memcg && !mem_cgroup_is_root(memcg);
> +            memcg = parent_mem_cgroup(memcg))
> +               if (!READ_ONCE(memcg->zswap_max))
> +                       return true;
> +
> +       return false;
> +}
> +
[..]
> +/**
> + * zswap_folio_skips_device - check whether a folio will stay off the device
> + * @folio: folio about to be swapped out
> + *
> + * This is a hint: zswap_store() can still reject the folio for other reasons.
> + *
> + * Context: @folio must be locked. Does not sleep.
> + * Return: true if zswap is enabled and either writeback is disabled for the
> + * folio's cgroup, or the zswap pool isn't full and memory.zswap.max isn't 0
> + * for the cgroup or an ancestor.
> + */
> +bool zswap_folio_skips_device(const struct folio *folio)

I don't like the name tbh. I want it to be clear that this is a hint.
Have 'likely or 'unlikely' in the name. I am also not sure if 'device'
is the correct terminology, maybe 'writeback'?

I can't put together a good name though :/

folio_swap_writeback_likely()?
folio_swap_to_device_likely()?

Better suggestions are welcome :)

> +{
> +       struct mem_cgroup *memcg;
> +       bool ret;
> +
> +       if (!zswap_enabled)
> +               return false;
> +
> +       rcu_read_lock();
> +       memcg = folio_memcg(folio);
> +       ret = (!READ_ONCE(zswap_pool_reached_full) &&
> +              !mem_cgroup_zswap_max_is_zero(memcg)) ||
> +             !mem_cgroup_zswap_writeback_enabled(memcg);
> +       rcu_read_unlock();
> +       return ret;
> +}
