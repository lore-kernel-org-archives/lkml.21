Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272200;
	b=UBPV6r/tKkxEhxioPsSlF8e51OWuU4kEQO3W5x3xSiDyH5uEALmHYEJt1LeVTTowrvgD
	 rA957HPzgmtOfVL5m82jkftWvBS/6fTnJa1ADoAKsVN/OC1BfQTesoQmjTZUQLfyOlclY
	 Oy855u6I8mcNnAvm6PBuH8ISvcHX7hkRPI7U2xJaqaOhv+bJBSwhm4MMBj6klvUKaoKD8
	 XTIaZgVcsVWvwHHNXivOUa02pygFeoHSqD6WnOV+nXAFg2nzPIvHixVJMNPbZHHHCs+5S
	 XqKlQqEImH3hUfU5wlhS/shj7JFdBbU/WnzhAyeF8jHtK2O5CnCFKqWOrPnRggWKfMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RVxW0nmSmdNW+gjQJoYxvv4EgRU45aU3TMqXyjiHUM0=;
	b=sbghEjN3zpUEamXpp/bE9d+Ok59wDIs3p3Ux6RvfEME6L804OpAzFMFfmVZOb0HQH4BC
	 uHzBkANlWRgGFm8r4R39uS6YpDXXGfpJzj4hL1q4RxLpip2C351ujgKgDOM9DghVfKOoe
	 yBQBlO41+5iB6NFUFiaTPRqWH2uB+91zOENa+KpavRh6c1MY0r4Fh1VB/dPos2/enPkJk
	 rHxfoFcKSC9ueS/ShkDeHbjS+FUWO6mHTvUzIIwAX2eV6+LLQpbaOEUDDdl1zZVcrfQUg
	 MoC9yrIKKjnllM99KO98yjmgyz7CXt3gxKPnA6IDO4XZZr4llT8g0v3au08u09Roe/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QX8WU2Pe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DBC606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QX8WU2Pe
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1749162b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:16:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797272199; cv=none;
        d=google.com; s=arc-20260327;
        b=cVYjZ4qQVrlQ/7q6YMl1s22YKl+J9MwSM4fU1QEZR7XgJy2pxcxMfu3x+wYWE9j8pW
         wfCBjCoR7m4XYWtXAKoMm6vhpIvvoexWbEnl3oaVo0KHK1y7ml7FzyhbeKBED3f2lg0K
         pLUkupgojE3RSh04v6W3QRCDK6Si1MWcMocVieVIFfjkm0uDONuZwdWtaJYG7r563B32
         eTFpc4er7qa7foSvkoPMD9iZUsegexsQx9lkh55sE3YXFHFwZUgCEqNxy8U16mPRKv0v
         a0ko1L4GHrUHsbMufk6MCH1R2YTDlrtwhSYxxRqavakMWWL8vG5s7uFpSuzLa/rmCO+j
         fuzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RVxW0nmSmdNW+gjQJoYxvv4EgRU45aU3TMqXyjiHUM0=;
        fh=iDbIm7JyAaw7Wr9yy6B5+eO92+kfSH1jE8F4uoNaAls=;
        b=Oniryr9ga6aXzMrno6KQK3rXqr/JBcQRNkLwwQtZSD10M3uHaHLijSO2Fi7akMW0A3
         xAVJ2wKFPHdeWB2mGzGAduMxHDlmb4HmIX9SyznMz2TNU0duH+fFjXRhn+cSWcrg2otb
         fjnj7/ZSyGzkmHw/6PUiimn8sYsiw5p0kCC7bsz27RNiMYXBH3WztQxgGS56Lb7enfDP
         ogk5sLDN4wTTfR6j9GH4pnIxID/hn3Kerjso7hqLRon7JBRKRLG28SKH+pQMKkN3/wBV
         PXcpHnUeIeRjRX3PlWepiD9EGWbkcs3cKg10ZYfsvpsLxnSDPioaaXZBUPE32+5bipOE
         EjWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272199; x=1797876999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVxW0nmSmdNW+gjQJoYxvv4EgRU45aU3TMqXyjiHUM0=;
        b=QX8WU2Pegp8K+EmjpNcKfE+CB9lepEGY3GAQkeHbMtfGsVdT/obC9XY2q9T3UIR3dC
         ckhy65Z1i7u7TSBPDwbsAUP7VY98huK+hm4sKjzlbW/B4ftMHS6oHssarvEM10jIq+lu
         fwp2RaCQKOzeBa1EwVOztJ7GAAM9inehDMUktJhiVvVTKmHurp6kNYxPKV5ZhG/7Rkuf
         L6FNqCc6j+NGVJvtND+Ye+bzAXK4qu6ApjL6mZ+rg3JvoYu+Rt1lWA4NVNdfewqlyj3K
         m/g1y5lZRlLBMnyHRGd5iwbGAQ9XFoxn3Bn7Zx+I5H0eqy8TmNvO+yDzRENlEMHaD6h7
         8KLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272199; x=1797876999;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVxW0nmSmdNW+gjQJoYxvv4EgRU45aU3TMqXyjiHUM0=;
        b=kz/fxTxwEMUMZ9FFzz5V3cnOKMjRmhcex7xtD1rN7zgDBaBYBZZ+jjSzhvC+J4F0A9
         /2UPOA56LpPGkUO86BgfaVc+pYj1DBB4/+NQ2RJjDGILy48q7RSMxWm3hspBX9Jr4NRk
         joAxvHneZWFF6zwd5RUD0F1UJ8XeXNUKIStfQQvZqaiiesPlXvfVkEwhkD9cDnQw2KuZ
         FZuwsx1gHyJzF+k34zkhowDQ1W8pM2ZRmxic9qj+CNefSh/9PkXPX8NHU+JE9USSyQd6
         jRFOlYp5njmhMf14NHWoBzBtQiGhn0UrFrmnhKbSu5sBw4Sh6ex/HqwXYqP6LjTVguFm
         jMLg==
X-Forwarded-Encrypted: i=1; AL+hErEnnU9jqi+GBdmUouM7T3jXwHWFOmdlQpnzSkI0r8qHa+YheJZ9ryzUVlYk3EM4a1ZIWL+Q2ADYuwsqtr4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOou09lbCcZxVmLSzZXWy4+m7DcACvPCOwHLCBLYrl5ty289ff
	l9UJHGWgmee4TWtye8QkYEFA1GeA0rrFu3USoR+NgALuwJpPDUanUZu4rsJ+pzIK/LBqXdbvM7O
	zq8iA7QUyVB+I7votUQJeHXmEYH2ELFE=
X-Gm-Gg: AZFdTZeat+ziMcAAcQKTwBbZVoik1FO2yFIb76JtwwWmCbUCJP9W7j9e5iEYfOmXSdl
	26jOnQtymc1jxPfXSsGTliq5FceUzrHsAigu5B8v7XfP5/Iz0cKy5PGZm6xwcXBPW9YgwVLys4z
	RE9p8JvLgB9wFryMOx6yNtU/aJcxMQbr6Dzg+y/CaThstu2WCcLpsAA34BVEdTZjqkY0BzUbiWW
	m+QoVK4N9LzNfaVzKqhrCi6pspNZ/f2gPtWG37ZmttSn8xA6M/CrddcwiZu7qXkc85L0GMFEFZ8
	MD4YV8qL32tiXX6wKdrtwPMyWLtw8QTvwUhpe1vZInLHX6ADpgxam8bua6+mvaiREMrdOks36f/
	6M/qMjuXHCYVfTvaDU0jfMrG17u1J/IRHjAoui8WGZ7HPhcSrdzn43VeHiRKp8X0CmheXFw==
X-Received: by 2002:a05:6a00:32cf:b0:8e3:c62:3f05 with SMTP id
 d2e1a72fcca58-8e9ebf6679dmr5562531b3a.57.1797272198689; Mon, 14 Dec 2026
 10:16:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
In-Reply-To: <20261209193504.737094-1-shakeel.butt@linux.dev>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 15 Dec 2026 02:16:00 +0800
X-Gm-Features: Aa3M54rPP-G5WmiabEKXIG-sMMkHPHnjjSh0bidUgNlx5im4D0CpsOA6_yy_ghU
Message-ID: <CAMgjq7BRTdtLZ5LEEA6vj7qu8jntt9DEuthjpViiiZCgwKEX=g@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] mm, memcg: stop orphaned swap cache from using up
 memcg IDs
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, Zi Yan <ziy@nvidia.com>, Lorenzo Stoakes <ljs@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Nhat Pham <nphamcs@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 3:36=E2=80=AFAM Shakeel Butt <shakeel.butt@linux.de=
v> wrote:
>
> On Meta hosts that run many short-lived cgroups, about 13,000 new ones
> per hour, creating a memory cgroup started to fail with -EBUSY. All
> 65,535 memcg IDs were in use, nearly all by deleted cgroups, so systemd
> could not start units and container setup failed. drgn showed what held
> the IDs:

Hello Shakeel,

>
> - a 7.1 host: 58,431 IDs in use; 57,803 of the 57,806 dead ones held
>   only by orphaned swap cache, 262K slots (1 GB)
> - a 6.16 host: 22,777 IDs in use; all 22,284 dead ones held only by
>   orphaned swap cache, 1M slots (4 GB)

We had a similiar problem but with a different source, we are seening
that swapped out shmem pins the ID. And they can't be reclaimed, until
umount or swapoff, so I think the root fix should be something like:
https://lore.kernel.org/linux-mm/20261209-b4-objcg-map-v1-0-a896dc7ca970@te=
ncent.com/

Not saying I'm agains your fix :-D, actually I agree with fixing it
first. And orphaned swap cache is a problem, and we have another
related report and fix attempt here:
https://lore.kernel.org/linux-mm/20261014090821.227366-1-jiayuan.chen@linux=
.dev/

>
> An orphan is a swap cache folio that nothing maps and whose swap slots
> have no references. It can never be swapped back in, but it keeps its
> memory and its slots until LRU reclaim frees it. Each slot records the
> ID of its memcg, and the ID stays allocated while any slot records it,
> even after the cgroup is deleted.
>
> On these hosts, reclaim did not free the orphans for days. memory.low
> protects the parent cgroups, and since LRU reparenting (f1cf8d2f36dc)
> the deleted cgroups no longer hold the folios, so reclaim of those
> cgroups does not find them either. That makes orphans pile up faster on
> 7.1 than on 6.16, but both leak.
>
> On 7.1, the leak still shows up in nr_dying_subsys_memory in
> cgroup.stat, because a deleted memcg stays around while its ID is held.
> Since commit 8290f45995f5 ("memcg: move memcg private ID refcount to
> objcg") in 7.4, the memcg is freed and only its ID stays, so that count
> can be 0 while the IDs run out. Then the only sign the kernel gives is
> the warning from "memcg: warn when memory cgroup IDs run out", which is
> already in mm-unstable.
>
> The kernel normally removes such a folio from the swap cache when the
> last reference to its slots, or its last mapping, goes away. Each patch
> fixes a case where that does not happen:
>
> - Patch 1: the folio is locked or under writeback at that moment. Retry
>   from a delayed work, and sweep all swap clusters if the retry queue
>   overflows.
> - Patch 2: the process exits while the folio is unmapped for migration
>   or a split, or a split hands back an orphan.
> - Patch 3: do_swap_page() maps a KSM copy and drops the last swap
>   reference of the original.
> - Patch 4: reclaim gives swap to a folio whose process has already
>   exited. This was the largest source in a VM test.

Hmm, will this cover all paths that can leave orphaned swap cache?
Seem not and this is best-effort?

What about reclaiming from the swap-cluster side instead? The existing
per-device reclaim worker could be extended from full_clusters to sweep
in-use clusters with cache, just an idea though.

> Swap slots can also outlive their cgroup for reasons that are not bugs,
> for example a tmpfs file left behind. This series does not change that.
>
> The series is based on mm-everything-2026-12-09-17-42, which already has
> two related patches: "memcg: free the private ID of a memcg that never
> comes online" [1] and "memcg: warn when memory cgroup IDs run out" [2].
>
> Testing in a VM with 8 CPUs, 4 GB of memory and 8 GB of swap:
>
> - 1,200 short-lived cgroups, 8 at a time, that each swap under
>   memory.high and exit, under global memory pressure and with
>   memory.low on their parent. Dead memcg IDs left at the end:
>
>                                  without the series   with it
>     v7.4-rc3                     132, 27, 21, 39,     0 in 5 runs
>                                  15, 108
>     mm-everything-2026-11-30     51, 17               0 in 5 runs
>     mm-everything-2026-12-09     26, 62, 2            0 in 5 runs
>

Thanks, nice result! I'll take a deeper look later.

>
> Shakeel
>
> Shakeel Butt (4):
>   mm/swap: free orphaned swap cache instead of leaving it to reclaim
>   mm: free swap cache that migration or a split leaves unmapped
>   mm/memory: free the swap cache folio that a KSM copy leaves behind
>   mm/vmscan: don't give swap to an anon folio that nothing maps
>
>  mm/huge_memory.c |  10 +-
>  mm/memory.c      |   6 ++
>  mm/migrate.c     |   9 ++
>  mm/swap.h        |  17 +++
>  mm/swap_state.c  |  12 ++-
>  mm/swapfile.c    | 263 ++++++++++++++++++++++++++++++++++++++++++++++-
>  mm/vmscan.c      |  35 +++++++
>  7 files changed, 343 insertions(+), 9 deletions(-)
>
>
> base-commit: 19fa4df9d8ae762bdf939dae7c9aa72793a59737
> --
> 2.53.1-Meta
>
>
