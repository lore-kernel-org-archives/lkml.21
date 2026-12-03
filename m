Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315536;
	b=jMwCopWME6YWH/xp1VrXiypSqXYY598FQiKResh2lEWu82ct7c0UqjuUp09kfLSPoNrp
	 yXyD7WmWTftZ/CFC6Gk7WxrF+3APS0TjXI1iOi5ICQdKBoYdZJLvWG7GjQoTm2TLFdlUI
	 N+rIMonuhEmlb1KmeMyuKcF6gNvsy4pdUwWqGeg7tV903Fs3BZE/NR1i+CMREbJOqhgsq
	 LJkVRzPux5bl4O0qAOBov6HjeO/W1DyF0bomZFMzxUMnOasLS6bQJR30cKsqm+/fl9Ar2
	 APVl7WUAyVMLdxcF1TNJx+wgTkF7KWZlbCMGGqyB/JjIcYqLaz/de2P5IygAj3EjZjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7SUzx3D7meoveTDVf90yOHv62F+8qbOcodwoKguj9+s=;
	b=JMZYI4EjqYC3KuzuPV5+ygkRh7+UdkkNFmR1PxuGeDoK57W56wcR9W9kEtDpxbX8wbU0
	 SDaFtbOlUtbw6o9aBLCJWG0wKPlFuky6iJbnbIKmXq0r6o2vXW3XfJ28qe4NcHvPLhVZU
	 GqviVzy75zuxJXKwjQO1P/sT7VdKeeNetHncw1VPOsXcB/1yYzBoSQY1HSBHMwi3S4Hkx
	 zBAToYguwCV5CVe7kwpDOHEkPUz4FmEkm7E+3rUyYA6zbDG/FZxFWYmyiSWgekdhzKdhj
	 tlSbqbjerw8DOKTrbl+WrkEl3KEyAg1I28qS7YHMKg3xYmPSs6BaKmJCrQoOFW9fm7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EmtNh/8M";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 860CD606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 860CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmtNh/8M
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c525857cddcso6052466b.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:32:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315535; cv=none;
        d=google.com; s=arc-20260327;
        b=p8ieLj+cYqExmjEe5P2mKbyz+S6cme1fFntSi/V3iiR+xYEAYTM+vUWUS0w7rOj9b+
         PqqbAziLsB0k4FwDJwSKzJTBGQKtJ3mluK8fZ2QC59jU1hdadWrAGpVwNxZaKtJR4kDh
         k45vOaNA7y8tdl6ZbaX/FJhn8dQ8dcldLCit7zBOBWAWKXzpOZvF+WToUu3prGOw8aYz
         9b7vDgflbS38OdunwRoZPNDPShGGkBmnNzhNdZNoSD57kjtg1RPc6PMFWQvWnwizTjHm
         HHkWRpstxMltRVeCE9J4usVRp8pGXximJdV2vfb2oOTISImsjUTvC7jJEnIdUPPkN48m
         lYyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7SUzx3D7meoveTDVf90yOHv62F+8qbOcodwoKguj9+s=;
        fh=SZuI5sh+XATiqNccxIDRMeMqi5SzGHf+rEPDhBIpr7Q=;
        b=jeSqhxCA/50wXGANYLmRIHlxwLFLJ/XlFlWxpa65SCu9Zfo6ZHpYpx9BYRraBQ66br
         VwTpsV2KVTDDDuKJBORtRabgIcN5xjic8kQIoHa2zUjn9tdwj2vcOJR5OpjD5ws0unqw
         mlt/45AY8zfbhIhlLP34bRbwEaYnnhpnm/fOCoVZOw4zw2jOGVehuAHTCYnbkWNI8Lte
         FRtk4Hwsopxq9SRdh2ZY1Lk32g2Qk7BeSoNjd50BT+bt1qFHC2/qF2LzbPbkTiQsTrZw
         nZCePXaeeNbk3iBvx++1h9qTqP6V/1V3Z0f7AnoYwtjdMw3TAl2W1L6VCFrm871Q3X3f
         kYIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315535; x=1796920335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7SUzx3D7meoveTDVf90yOHv62F+8qbOcodwoKguj9+s=;
        b=EmtNh/8MimohQhenzgZ3sOnJw1RVtdLDHwYODTQg9QAWOpglxTNTb1F8qn5d7FyvPT
         9/o/Wdu3MkHs84FfW377Km+STznTafV/2L63QGDoE/s5Oe0OPEzM6pWrH4GzmX3wWr4h
         h7lgOu9B/a7C3rV5edM5PiynrclUXbf6PHMNp9Lfy31hfCE4nOFkSybo4N2thf3XDolv
         6OzXwnYu6Rem9mUWQEuO6OjQ18Sgo9SgHUMFsapJ1sOIG2Rh3SkiCyvynfg0aFz+K7uc
         yl7jl+LNDL98ddDmKFrbkm2WTG3Jbe3E7+yhJh/KhxaV8VgnNA3rtIodYtoMv7Jp+hyz
         STvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315535; x=1796920335;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7SUzx3D7meoveTDVf90yOHv62F+8qbOcodwoKguj9+s=;
        b=d/O7h/IteoPozFEfUwjABuYtq2hygOBhkhXXRpKly8jhcMLQuZg1rRd8NNH8PnzEjz
         sQcF0r5nj2KQs5yvu0Rw3dJitwRJRG6BwXH8aVWaBoJKmwGyljUfZYj2vHEQs8vEjY/s
         rki2+SlH9lvN29a9FlP+fY1FGwO3Y8oe7jVqSuICuP65O/4q1la739LS1Z1GTStxhlcb
         vllF+LCRX8RrUoo9PWv74Rs7g/7bkqlwgvQbwmX3/wVvawXxoLx3GvVemB6oUtyvNR3R
         dWrXFFMZXR5XMrA/UB90DYyvTTB+d4sb+OnwXRBX9ZipJ5FN2cPfSbfseVpLAqCz+rGw
         LfLA==
X-Forwarded-Encrypted: i=1; AL+hErFMbJfs/wfLAx19IV7Z08YRZ3S9YbZkv35SEHQpaBFN5dRWmAS6o81p5Rpz1Xk4/hL7sKLWen/lkx5oJ5s=@vger.kernel.org
X-Gm-Message-State: APuU4Z87qauiu1Aln+HgN53gED9Rb4Pv31wi9qj09u8Il+ovoYvWs81+
	vCDxeGbE7Jc3pdwc8u9KWS2JMyurKwq+yiXewZ4/fFI64emZ9WdihHx2kxSi8bkQuw6zGm+YUkw
	ezZJrmOptlKyULRllFXBxkqWg5FYNpTk=
X-Gm-Gg: AZFdTZf9tlVoQUmtdbKzJ6/JkRYiv+uQYnA60x1IbWSPcBsUVtD/mtOPz9GTYbCBSry
	2KURtXl8DHc9YhjTiMPMqtbItwsqXjIq6bMdUcr+mbTrf92U21lG41fMZnykn2IOQ6ItUCUqj8e
	3ODv+96+pPHW92qeANfRtCinSKKwNt+/lPsvsD+zDUlCteJbkaxY3Orb8sqCTS4YoxaVeMhLAfm
	ploGpmI6TF0lsOy73hKkb5/XM1z1aPK17fKsoY1W9J75u8V+HumwiEuTV+zDK2ynfldwQxZVkjm
	ggcle+VrnvofyN9gtkJiE0NILEbhhnvNCiIN+OiGVd06AU2KWnTbwArkOCjkK9Dm52/rkFemrW6
	xTPkv4wo+GpbZO26O+RJItOYRZBvqa7Jh4gxIfCJ0pENBe5UuCuLB9MIIWWihHF9dHvP06vQ=
X-Received: by 2002:a17:907:d0c:b0:c51:a221:b0de with SMTP id
 a640c23a62f3a-c51a221b18dmr2435728566b.44.1796315534686; Thu, 03 Dec 2026
 08:32:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr>
In-Reply-To: <20261201175729.790028-1-alex@ghiti.fr>
From: Kairui Song <ryncsn@gmail.com>
Date: Fri, 4 Dec 2026 00:31:37 +0800
X-Gm-Features: Aa3M54oLah79xI34z0IJk1FknpUqiF66v0THOIoSjLJUSNYTm7YpznFxizWH2oY
Message-ID: <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:58=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wrot=
e:
>
> When an anonymous folio is reclaimed, workingset_eviction() stores a
> "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> can be recognised as a refault and, if the refault distance is short
> enough, the page can be re-activated. This is how anon workingset/refault
> detection has worked since commit aae466b0052e ("mm/swap: implement
> workingset detection for anonymous LRU").
>
> zswap writeback breaks this in two independent ways:
>
>   - Over-count at writeback: the shrinker allocates a buffer folio in the
>     swap cache, and the allocation path counts that folio as a refault.
>
>   - Lost eviction cookie at reclaim: adding the buffer to the swap cache
>     overwrites the slot's shadow, so the original cookie is lost; when th=
e
>     buffer folio is finally reclaimed a fresh, inaccurate cookie is minte=
d
>     in its place.
>
> This series preserves the shadow within zswap itself, without any new
> swap-table or swap-slot state. At writeback, instead of erasing the freed
> zswap entry, the captured shadow is parked in the zswap tree in its place=
,
> so it outlives the writeback buffer folio.
>
> Finally, the refault evaluation is moved out of the swap-cache allocator
> into the swap-in callers, so allocating the writeback buffer is no longer
> miscounted as a refault.
>
> Results
> -------
>
> Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup sized
> so the dataset and InnoDB buffer pool both overcommit it, with the zswap
> shrinker on so entries are continuously written back to an NVMe swap
> device (classic LRU; MGLRU off). Anon workingset counters over each run,
> baseline vs this series, mean +/- stddev over 6 and 8 runs (runs where
> mysqld aborted, which happened on both kernels, are left out):
>
>   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M   -29%
>   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M   -71%
>   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k   -79%
>
> Normalised per transaction, the reduction is -34%/-73%/-80%, while the
> swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so the
> reduction is not from doing less work. The run-to-run variance of these
> counters drops as well.
>
> Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- 94,
> within the run-to-run variance.
>

Hello Alexandre,

Sorry I joined the discussion late again :P. was busy with a few other
things. But as I took a look, this one is really not just a zswap problem.

Swap readhead also suffers similiar problem and about 3 years ago I
tried to implemeted something like hold the shadow in page->index
until the folio is added back to the VMA (actual fault) and it worked
internally. Because when the folio is still in swap cache and being
mappingless, it's folio->index is compeletly idle. And given the fact
that folio->index is suppose to mean the offset in the mapping, when
the folio is in swap cache mapping, it's offset is swap entry which is
in folio->private already, folio->index then can be used for something
else. IIRC that's not hard to implement, but it might be a bit ugly
unless we find good definitions for helpers and structs and need some
smart tricks to handle a few corner cases. We moved away from that
during the rebase because the gain was trivial for ZRAM, and since we
mostly use ZRAM, we tried pushing that upstream, but it's very
outdated. But will something like that work better? And maybe we can
work on a similar approach? So we can reuse it for both ZSWAP / common
SWAP readahead.

Oh and, we need to carefully handle the usage of folio_add_lru(),
refault evluation must be done before that. For readahead and folio to
be actually installed later, we need folio_mark_accessex(). (This is
somehow related to my recnent work with MGLRU-FG, but for now let's
just use folio_mark_access, later we can use a flag to tell LRU that
it's a mapped fault and not a common FD fault, LRU_REF_MAPPED there).
