Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796655362;
	b=O2unbtX/OPYoGLlbCGOtXIwZeCN3SuxmcnReCzX8SXToJu4ynxqDsetMV9I+9fUkpZ8v
	 HY6Jr3conS8+vSXGN9yptVeZfVgYtbdgz9UJpQH+P682qPQ06othVaSZcMZh+Xvek0A2l
	 UJKEDOpq3t/ZvOgYmuDWqsdzFWvnyLxADaFpgvK5sloSuqIMjvH+a7eH/+9yS8PWtfsCN
	 vkHARKB1OZzGK7HajdjfX/PFZ/U9yESLFlyh5x/2so9+/Lo9by7CX151GD+NW4x2/s3zb
	 NLNnKBspRieSCjt6H7nY8AKbyQLVLEapVS1d8FSjGFcBQaldW7O40lNmvwKM5kHe0Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
	b=wyrFnTmOtzoU91TmVjUcD2NHIlvrt9kOHB/KBUNfrrkKQfRRSOtcoHByFQi2nlkyd02h
	 pzQLGQPa7Idtj5t/2dD3SIq79Egu9/dMBJRuOEqlIQ8DR64Nl7XRkHBFDdB9c+2XlS5EQ
	 gdgx8vE7vBc7sNKxk16KKwHhJ0uH3jjo/ZNdYFyPuz4tEZQz4ohdX9wJH/4t3fBAlgI/4
	 ZDocfX2CeA6w/2IbGoXupPrwP8qwcy+OBZuBCTTHJv0HEOwRbS26V/HwAKuniRpZxhBDn
	 NPSYlDz0dO4JQ8zRYTuBjFeKlPrCnvZc/tEc/gXtFk1gCHjJXmSqgIWtiuCO+1ml7Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MXRVIqed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A89D606A69B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A89D606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MXRVIqed
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55c7445cf85so420771cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:56:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796655361; cv=none;
        d=google.com; s=arc-20260327;
        b=dp2qMGwqN+aZFkr9LS5V9NLYaMxLsXJlUYZO0Hh9XI+1F4Oz6yRJ+BTu9RpUiifJ0P
         zhbze1CoTff0L926twY1hIT6mJfdTqDAa93Y6UGDKaWmVX0nOi1DjAT7C0Vzqon5360n
         OUV5mWRVIkce27qk0jGlrZILd75wlxTclLxirmP+e/Dm+PkBhrjgL8A660g8r1YBesXQ
         Wr2WtzrRcTeZ6rTTPWM6uhep6WOfaOsG51Eqx8+X1YD8XU+A5ZkbTqgGNC2gZW9+0zH+
         gtdGpD5Ld4TGs1Pp95aSGMfz1hQUIMAnX426+QIkGiNCxL/v2vHJNsJ+cg+A4/2vpTNY
         5/yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        fh=V8lUblvI9WBJBbIHwoAOQiggipGG1uXj5N1wTQ+AXhU=;
        b=om/shA7qFDl60r+a1JGjKcYw0N/GJu2jwga1gzvMLxqsxI9UxLVbPZ9Y9x04fjiVLk
         4NfoCKDSWTM79Ht61LEqlzRXsuFYdcpalLInjVNXIaGeBqPr/MXG/utCVL54rQhu8Gcr
         lsb6fXRBleOur1E79QMaeg2WEDvRn8PH9qGd3wupJ+Dys7Z4A02AZOUyD3NFZ5jib/hs
         e7MWzsO/uB6wfbCo+pZQ8khyNJI5xVT1arZkB2zj4uHBP8sKFQEKGltMh20fzCSJnJ1n
         Sao465T7ZhwHtYwd87J8+7kLwOCzEmCMBay4onSQaMx4GEh4wtPbwERqkzk1rUtiWEAO
         td5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796655361; x=1797260161; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=MXRVIqedZuqedTvf3hOeIGA5sw582znfjhti+Dz0m27e8fdZNZulBmlt0MNNtDtqd5
         kroQp8C1APPOURmDIuqEjwDJv5oxT6xROWOCzzmhOzvcPk6J7c8GNi1p1daRNMERJt4K
         lmdL8vcdr8mjDSFBn4vEDyv5Re66oVTCJdNsUoq5Nu0okmfJR+b3zHOJ6giwlLXpInj+
         /dqZVx+Upsndfaf20dvBbIIeLiJn4O9wAAM/qPWuEWv32/cvQRqejNey00qs3rYFzHhE
         O1ZmjnX6pTSoz7Om3hgiWWyNcJ0Qch3aPa0Sze9uRwMnfQxLFWnYC45d144irj7yFi3B
         voiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655361; x=1797260161;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yFBjUmejLCLvLU3jJalpfO9lX0WF5KOGmCOssY6ej4k=;
        b=DQejECSR/eCkyBJz2keEbd+gv+3l3zYxOUsC5zZ8bmzHBML77jZmLwMWEtKY150PMH
         6f8YsLN8qWJPyhNPRzO2TkL/GjNvAHLFMvJs5/x2bhlSh+L1WK486VKLq0z1/C/zNYkp
         xJI/ET3c40UyVabf1ZGZZz/1RP7AlzwIQOtyO7VvIfUgE0mMhTEheyBnLrGotb971Myq
         gdoMEX7C5Y13HRgnoK6FqmPMSWlKZF7i74QiYL58eMWnDzRJMw81TPC4IBzH/uqY5F3o
         J0OMgKbgEIXNtFw8Jw7J4yl6Thc8Xq4n5qrQ2yt9zPPvHpNiAHOGpWiw3Yd5iQ/2ZaU6
         djlQ==
X-Forwarded-Encrypted: i=1; AL+hErEFAEXz4tOtNATBu0ztogR7oaCnxW3h5TBd3V7wiTTXrbhhhEHfKsMGI7/ylW0aSuI2+rTzLy1749SlIGE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Uq8QO8QfsVUuy8mLv7hMiSU5M1TJg56AT1AwU4DL+KAPl77+z
	TtPqy09Kua7HZSLrH4L/e7cCox9lutwYhW7YfJ8zgn6YGafH/cVNvZfz08relCzEIHEGj0gpykJ
	2mgU6277KFC/BZQlX27F3xi2AYQkrL50kY9c15rPk
X-Gm-Gg: AZFdTZdHp93wKuk1H7jlko6mnOLTTgYB9L63/DtsvHwOglisW45Q4WFJGTml4yDzTbL
	9TpsVZ1IZWrzSKD0+3fwCj50OAb6EhaVu9J9sanvAoF7281+BMRldj18H3z2AjGEOOYRdX2HFqR
	29SYtdRY4DddpAd5Q7oIMHauJIQD86xH49EU8suuPMiRbXSSTF4YWeSuSOX2UHMZy4U08d4DKOs
	K3jNGoGMNoar3+fEFnDA+e81SJSlXe9T7QhauDSx9qYSPSlMFGSHlk2hNQ1Cg2jAG1YO5mf2rbl
	a5QuSqjKZQE3Eatgbw4nr//cYzY3Otf7UQCBGqGUrqkI9NQJ3/64Hm2S+9Lt34hue38YkKtH3hx
	wosEHgbhv9KRdRVUOFmQs0yrdPlak9saGYCSqsbZC9wYs1kMg1bxhKJhpBkJFo+B2019iaCYz
X-Received: by 2002:a05:622a:2512:b0:55e:36f7:edc3 with SMTP id
 d75a77b69052e-55e4879699emr18714411cf.30.1796655360715; Mon, 07 Dec 2026
 06:56:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205100518.687948-1-arighi@nvidia.com>
In-Reply-To: <20261205100518.687948-1-arighi@nvidia.com>
From: Vineeth Pillai <vineethrp@google.com>
Date: Mon, 7 Dec 2026 09:55:49 -0500
X-Gm-Features: Aa3M54p_UXV-Vaz7pJjuNAoo_c2ZOuK3gjcQ7NElnwenGr1ep5kDYPXMPDpX1d0
Message-ID: <CA+HDTgT=oVU41n17bZtP0ksB-0e4-tJ6CPm3PqN=qTRLyym=pg@mail.gmail.com>
Subject: Re: [PATCH v4 bpf-next 0/5] bpf: Import external pages into an arena
To: Andrea Righi <arighi@nvidia.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	Matthew Wilcox <willy@infradead.org>, Jan Kara <jack@suse.cz>, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Changwoo Min <changwoo@igalia.com>, Josh Don <joshdon@google.com>, 
	Peilin Ye <yepeilin@google.com>, Zhi Wang <zhiw@nvidia.com>, Lee Trager <ltrager@nvidia.com>, 
	Balbir Singh <balbirs@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Himadri Chhaya-Shailesh <himadrics@protonmail.com>, NchangRoy <royfru44@gmail.com>, bpf@vger.kernel.org, 
	sched-ext@lists.linux.dev, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Andrea,

Apologies for the delayed reply to your v2 response [6]. Replying here
on v4 so we don't reopen the v2 thread, and pulling in your v2
questions alongside feedback on v4.

Thanks for adding Patch 3 (bpf_arena_map_ext_pages() /
bpf_arena_unmap_ext_pages()).

From your v2 reply [6]:
> I'd still like to keep the device-dax import as an optional supplier,
> since it works with existing VMMs and lets people experiment with shared
> arenas right now. It may be deprecated in the future in favor of a
> paravirt transport like pvsched/pvshm once that is available. Does that
> sound reasonable?

Yes, that sounds completely reasonable. Keeping bpf_arena_import_dax()
as an optional supplier lets people use shared arenas on stock VMMs
today while pvshm/pvsched matures.

On Sat, Dec 05, 2026 at 11:03:56AM +0100, Andrea Righi wrote:
> The third one is a kernel API, for suppliers that own the pages, such as a
> paravirt transport:
>
>   int bpf_arena_map_ext_pages(struct bpf_map *map, u64 addr,
>                               struct page **pages, u32 page_cnt,
>                               void (*release)(struct page **pages,
>                                               u32 page_cnt, void *priv),
>                               void *priv);
>   int bpf_arena_unmap_ext_pages(struct bpf_map *map, u64 addr, void *priv);
>
> The arena calls release() once it no longer maps the pages, whatever the
> reason. bpf_arena_unmap_ext_pages() revokes them synchronously: when it
> returns, BPF programs can no longer access the pages and release() has run.
> release() is called under a mutex of the arena, so it must not take a lock
> that is held across bpf_arena_unmap_ext_pages(). The only user in this series
> is bpf_testmod: the API is meant for transports like pvsched, see the
> discussion on v2 [4][5]. Once one is available, bpf_arena_import_dax() may be
> deprecated in favor of it.

To answer your v2 question: yes, this API and release() model fit our
/dev/pvsched (and future pvshm) detach path well. We can invoke
bpf_arena_unmap_ext_pages() from our sleepable teardown path right
before unpinning the guest pages, without taking any transport lock
inside release().

Two small observations while looking at Patch 3 and Patch 5 (no API
changes needed based on my observation below):

1. Map refcount cycle if a supplier holds bpf_map_inc(map):
   Patch 3's kernel-doc notes "@map: the arena, which the caller holds a
   reference to", and bpf_testmod.c takes bpf_map_inc(map) on map and
   drops it only on explicit unmap (or module exit). For a real
   transport, holding bpf_map_inc(map) across the lifetime of an import
   would prevent map->refcnt from reaching 0 if the BPF scheduler exits
   or reloads while VMs are still attached. So arena_map_destroy()
   and release() would never run and the old arena would stay pinned
   until every VM detaches.

   I am thinking of an option like:
   Without changing the API, a supplier can avoid this by storing a weak
   pointer priv->map protected by a leaf spinlock (never held across
   unmap) plus a completion: release() (which arena_map_destroy() runs
   before freeing the arena) clears priv->map under the spinlock and
   signals the completion, while detach grabs rcu_read_lock() + the
   spinlock, tries bpf_map_inc_not_zero(priv->map), drops both locks,
   and either calls bpf_arena_unmap_ext_pages() + bpf_map_put() or waits
   on the completion if refcnt already hit 0. If you spin a v5, it might
   be worth clarifying this in the kernel-doc and adding an "arena
   destroyed before unmap" case to test_kernel() in Patch 5.

2. @pages array lifetime in Patch 3 kernel-doc:
   arena_map_ext_pages() stores the caller's struct page **pages pointer
   directly (without copying it) and hands it back to release(), so it
   may help to note that the pages array itself (not only the
   underlying struct pages) must remain valid until release().

>  - On x86 and arm64, a BPF program that accesses pages after their release is
>    cancelled, as with any free page of the arena, and sched_ext disables the
>    scheduler. Whoever releases them has to stop the programs from using them
>    and wait for the ones that are running first, e.g. for an RCU grace period.

Good catch documenting this after the bpf-next rebase (in v2 I had
assumed zero-on-fault). This works cleanly for pvshm: on VM detach, the
transport can stop exposing the VM's arena pointer / notify consumers
and wait an RCU grace period (synchronize_rcu()) before calling
bpf_arena_unmap_ext_pages(). Cancelling a consumer that ignores that
contract and dereferences a detached slot seems like the right
behavior.

I haven't had a chance to finish the pvsched/arena PoC yet, but I plan
to build it on top of v4's Patch 3 API and share it early next year.

[6] https://lore.kernel.org/bpf/awIR5y9x9sK8j7dB@gpd4/

Thanks,
Vineeth
