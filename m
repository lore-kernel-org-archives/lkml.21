Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795951270;
	b=1yZGX5udyBVQ4UPJ81IYEx0KB27YFqyHWFSNfQc6xaiVakZwGbotHXNQzG0PlAkhxiu9
	 LA6fTFwNIpoGDFBhkj6Y8FB3Wh0sGmqblxeG5cyB4G+SSgu7YISkRYWwnJzYEqpprgVux
	 g0vjSki6Tjs/9D9XLqKC44z2BCH9go1McD5HObpyWnzn43gmetrR8fvlYFOcEyS5j+iqS
	 wgB6enqNRMSaiyQyKaekWSZ/QSxsmAbFfBiBU1jt3L+b9GLF1JRV427ZRlquxoCTk80Ee
	 HMWu05hwBAtdBpF+FWDH6eOmfXPKVNY1sg2MQfF3CrJBWtRBolAQ1FO9EHv+OlUwnOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795951270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
	b=40rhRqNBTLmWvLgG5thP8Ufgptp286FlnGbYpB8aYX1AR1GsrZhO7VbsNG+IpxBYMUFg
	 /hs3QYpPXqzDi+VGPjUL6cKJCfCLKAJk5wCxJmLLUANWguRqBIPXRepwUyLYL+82E2QB9
	 IWTF91fve3BAibpdGKFu1nQ1VG1Xve5Js7G4UV+9j8+PwfXZZ6O1KgxE014u8aUUEhw/3
	 lbRyDN7kyWJHox/v+PgI7bRbMQbZtXFh1jtp4/ZqMfTgUSTtqaPSgZyCSZaYwFfCNsNg/
	 AcTXKHSHa26VfP7DHdX/KRRJ78mGrSsrvFiNjkJUofnRzwK+5uLkKIGZLOecaVvmzFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeFQwAjD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA28606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 11:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA28606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeFQwAjD
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c51d016c75dso364415966b.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:21:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795951268; cv=none;
        d=google.com; s=arc-20260327;
        b=UsVrybWspptzq13XGOMMNLH7CtzMcoSfOLsRe6W3fMFrFTbDYkEZCgt1D4BQfI6ciK
         z1cbtn/Kggci2sGBwBH+Lbmw/TvPQCr3F3HzOzmyeJVvdsTxMbyMwHhzgS9Isu8i9kv4
         9onHsn16o4iHLHFk/TV+60+Y3CkZVmcYfwoxbLn3JnZvn6nkeJz1IujhYM5h4JuiDUM8
         ALxs8fVsnJSwX5ZjSEQ4ZeeMdGwECnFR7iDsq9FhGUjogk9Qh5XUtiiCCpHQQUahzowA
         P/0rq+ZQZJBa8TCcn+NU8xNKvXrFhg2oBnZxxfyW9yWYxgV0bfk9oIqpoJIFH9TFOWJ2
         WSrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        fh=Lh0gEDka+BQYrUtzBqtFalD0YpYYDCL1MICzQTMEco8=;
        b=B6/e0k1XfO9pAuh3eON2EqXecbFNqWGcJLLBdizIvhVWl07Pb1/O1xCLrv4CRw8rSZ
         LZEFwHfZMo8AxIY1uwkR1ykGM0ewtoNV4AKVffsuGF7BczODQtZxMzq2e6YCgG+E5/6Y
         7OsjTQfkd1TovZx4NfQFvrvC4glVZEKWzSsUPeEKf6wuM+qw1bxGm6YNRxfeCUS50e9Y
         gz2wzqcwzG2xjTpr1uwqXTQftHKNNRsa0PQUfbGBQbnT7b48wuXl1uVKjj2UQ2z/w3cd
         11gS1hJlkioNMSON7u1i0fide7nPQIBzzij/yR1D8XzhFJxcbiXAuQB/qN/Sc0bkOMMr
         RDhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795951268; x=1796556068; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        b=CeFQwAjDS3ENJ/aSNhmmVtCXfSLnGCiUyhlx4dhWpT+k3VK3iPuZ3vRrJYbwuJvjbK
         Q82qIKDWmSQRTz8ck+SzLDlxDJj0dz9iEpUgTrCliDjTgpyAVX9yCcccZgNPtIFlsMc/
         fjbI4XYshwNYiPmLUJxe2dCeUtOzuOLSuJXijnzLEJQdzfzlGI5Lck+K8W6n4HK9nZkU
         JwfQKwCjOvdW9yHtWIrp1y81sgPNlsZVfh1B/KF2EQLiqN+9lU++8Z+5FpknPeZCl/We
         7T+j/mS/4Eaov1IykNYwKYjd7htVT2JsJok5iGay4f1jo9Y6ATJnkKC3yPYNRwyzAMZo
         7htw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795951268; x=1796556068;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6rJGOtO2DiRVCVZajMikwxbr3wNBb+ema1W/MJyMpQM=;
        b=bkOI14vbZEpnkUo+zaAd6WBrL7Mx4PeFglOGkMzaTyfixS91eDoMiHxvsT/Fgnnxuy
         erV3Qj5MBqhYlxMb/cXMHEpg7SZlpC6+1mv60yWN5t+PUsKTXc36woNafMK7jeBVlV4s
         Mrt2F22N+EdcamRgwCVewKqNHtybHvixzjnCs0USIE7UkZNufeQaPJ6oe/1kkN+03u6v
         ZVSK0ox3OdpI84RdnUgkwUC8BumYnh6lg3kCFquhpWSWhTB+4xaIS1KjnTphVtsYnyI+
         zwpGLxZIvcpgTr1Si0MnzUyTmBAD4l8TGSN65UzmyobQBFIOWfMjKjE8ly2wzkZ2yP1b
         HoNA==
X-Forwarded-Encrypted: i=1; AL+hErHTCvtTxJfIIad5w4keCJYf2B/SSXGcDo6fs3d7sp3dYqIqQn+5C+aa67jfOlKrx4HuQRxZnlMb5/glwCo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yUjONYMifZg6bNl00EHPAnFM2yp4TS+6/Hb7Jj8ibXGGzcRLa
	riUlZe37fGnUxk6qS7ys3o09JGpnJCzaef1hxrUkXHJtiOGcadtYTMeXoyLz/sSnRMP56rgGA/9
	+NsYQRkXwTftkKdFNywHZTPoIjep55nM=
X-Gm-Gg: AZFdTZdFlh/qMVY3JZqDNcdsmuAyMVZeFAchWRdzGfX5utWZpeh37BQ31UMAk0aOUxK
	kSTZDkuYhqJzhg1ih3ZkMDuSjdtO8mCSZny6nJdHQCU8zfxVlA5j9gadnKPumiuow98TTSOOLev
	TeP3IGIzfhzZ9l0bGxGjpFN3yXg33HNGCqC76wYK5+kjoJbBsDU9/eFRddYKM6OJUJ/yzE+bn1H
	E2j4gAqvVBTQrvy+S8XWUgagHfu18QYgHIsi7QOxDW3nibpA6KAJMl/A7NDnF0XcyiO13ZxQvEg
	0JI4VYrj5Lgt2BiOS+V93eO+E1U0BuVWGh0LnHsJSPuL4J8X0vp+l3wer6ORqX3wVYh9DsEqjMu
	tuOZbbXEOFXh5WcTJeeSYkuRIYsVkSChZn/uOTnh21eh71+sRSHZyiS896V8paLM89+qOftY=
X-Received: by 2002:a17:907:7b92:b0:c51:df9b:8836 with SMTP id
 a640c23a62f3a-c51df9b8986mr536105166b.8.1795951268110; Sun, 29 Nov 2026
 03:21:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-file_folio_flush-v1-0-e9e739ed14e0@kernel.org> <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
In-Reply-To: <20261118-file_folio_flush-v1-4-e9e739ed14e0@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Sun, 29 Nov 2026 19:20:31 +0800
X-Gm-Features: Aa3M54q8v7ICUJhCcRSKG6_3jMsRFeCif4JhCNwJEx3cOyCqTLNS0Fx9tF7H7sQ
Message-ID: <CAMgjq7DWWCF_iB+GmTciuXr=m=uk7mMmidvY=8yg6MH98X4oPg@mail.gmail.com>
Subject: Re: [PATCH 4/4] RFC: mm/vmscan: unlock unmapped folios only after the
 deferred TLB flush
To: "David Hildenbrand (Arm)" <david@kernel.org>, Zhang Peng <zippermonkey@icloud.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	=?UTF-8?B?Q2VuayBZxLFsbWF6?= <cenk@deepfinresearch.com>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Mel Gorman <mgorman@suse.de>, 
	Sasha Levin <sasha.levin@oracle.com>, Rik van Riel <riel@redhat.com>, Ingo Molnar <mingo@kernel.org>, 
	Peter Xu <peterx@redhat.com>, Hugh Dickins <hughd@google.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrea Arcangeli <aarcange@redhat.com>, 
	Thomas Gleixner <tglx@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 18, 2026 at 5:22 PM David Hildenbrand (Arm)
<david@kernel.org> wrote:
> try_to_unmap() with TTU_BATCH_FLUSH zaps the PTEs, transfers the PTE
> dirty bit to the folio and defers the TLB flush. Until the TLB is
> flushed, other CPUs might still access the folio through stale TLB
> entries.

Thanks for taking care of this!

> Fix it by reclaiming folios in batches of up to 64 folios:
>
>  (a) Lock each folio, check whether we want to reclaim it, and unmap it.
>      Keep the folio locked if any deferred TLB flush is pending after
>      unmapping it, otherwise unlock it right away.

I'm not sure locking that many folios at once is safe under pressure.
Our first TLB batch flush series internally kept every folio locked,
but we found that unlock them improved performance further for
some workloads so we switched to the posted version from Peng.
But to fix the flush issue we do have to keep them locked though.

There is no deadlock, but seems fragile. e.g. shmem_get_folio_gfp()
takes a plain folio_lock(), so a thread faulting a parked folio waits for
the whole batch while holding mmap_lock, and the batch can be
blocked by any non-trylock part of rmap/splitting. The per-folio hold
time is much longer too. Maybe we can optimize other parts later
instead if there is any actual regression.

> Allocating swap space can otherwise only sleep when allocating memory
> for the swap table, which cannot enter direct reclaim or compaction,
> as reclaim runs with PF_MEMALLOC.

I'm trying to make the swap table allocation sleepless, so we no longer
need to worry about that :-D Lian and Chris are pushing on the swap
queue series and it should come after that.

> +               if (!may_sync_discard)
> +                       return -EBUSY;
>                 if (swap_sync_discard())
>                         goto again;

Hopefully the swap side can get rid of this too. The discard attempt is a
historical thing to avoid OOM on super slow discarding devices, reclaim
throttling (which is being unified for MGLRU) can handle that instead.

> +struct staged_folios {
> +       /* Locked folios, waiting for the TLB flush. */
> +       struct list_head unflushed;
> +       /* Unlocked folios, after the TLB flush (if required). */
> +       struct list_head flushed;
> +       /* Number of folios in the current batch. */
> +       unsigned int nr_folios;
> +};

Using a list is usually bad for performance IMO, Peng used a folio_batch,
which I'm also a bit concerned about stack usage-wise.. The overhead
could be trivial though, I tested this series and it's working

Ultimately I think we want just one or two unified batches for the whole
reclaim loop: from the very begiing of the call stack,
SWAP_CLUSTER_MAX is 32 which is the typical starting budget
under pressure, close to the folio_batch limit 31 already, and
we have a few of them already too.

> +       /* Collect more folios until we have enough or there are no more. */
> +       if (staged->nr_folios < MAX_STAGED_FOLIOS && !list_empty(folio_list))
> +               return NULL;
> +
> +       /* Flush the TLB and unlock the folios that waited for the flush. */
> +       staged_folios_flush(staged);

folio_list can get repopulated from shmem (pageout() passes it to
shmem_writeout()), so the loop can leave N already-flushed folios behind and
get NULL from it. Should be fine, but it blurs the two stages.

> +       while (!list_empty(folio_list) || !staged_folios_empty(&staged)) {
...
> +               folio = staged_folios_next(&staged, folio_list);
> +               if (folio) {
> +                       nr_pages = folio_nr_pages(folio);
> +                       goto reclaim_staged;
> +               }

This looks... really weird; it will be much cleaner with Peng's cleanup I
guess.

> +reclaim_staged:
> +               if (!folio_trylock(folio))
> +                       goto keep;
> +
> +               /*
> +                * We failed to unmap the folio, or it was mapped again while it
> +                * was unlocked.
> +                */
> +               if (folio_mapped(folio))
> +                       goto activate_locked;
> +               /*
> +                * While the folio was unlocked, writeback might have started, or
> +                * it might have been poisoned.
> +                */
> +               if (folio_test_writeback(folio) ||
> +                   folio_contain_hwpoisoned_page(folio))
> +                       goto keep_locked;

The writeback part may better at least have a folio_set_reclaim() so they
don't miss a rotation? Better if we can reuse the pre-stage checks by
splitting that part out properly.

I tested this on x86 under pressure (40 GiB in one process with
swap, 4 processes concurrently, and 4 memcg-limited cgroups reclaiming
concurrently): TLB shootdown IPIs dropped by 90%, wall time by 30%.
Clean page cache seems unchanged, and on arm64 nothing changes
either. Really nice result!

So it looks good to me, just a few nits and a lot of cleanup to be done.

Reviewed-by: Kairui Song <kasong@tencent.com>
