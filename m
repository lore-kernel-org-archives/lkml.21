Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563547;
	b=jzDlEJgY3ywXVcS4HUzjywaglNwhJlZRDca7kGNHSY6FtlpjvXGVA4gbgmJAAFjlsD9K
	 4avK4+tHlEPWa7BJ13934UK3QDEMCPe4ZY3kU/B2R5pjEfN1pOiVpUbK4e47l93qDfbLf
	 JTCyGT4P93gPxxc4M6tWS85Bdpxf+UX/mTlw5uWKG2WsrICr1APMs0xttWmCneTagHG70
	 gE8r1rbQDgPbMydZFDPFed+a6VJbKAi1JLN+ghqHx16o41Jaxm7b6QQIBsMGvSozwFKSt
	 bNXQtGAQ+ZSv1G9eZjHAQi69vSc+kPxO9g3+SkspaizPCd6ptD/zmtThYqYPbMPGYaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563547;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Subject:
	 Content-Transfer-Encoding:In-Reply-To:X-Mailer:X-Original-From:
	 Message-Id:References:Mime-Version:To:Date:Content-Type:
	 X-Lms-Return-Path;
	bh=kGBJxrnLxfok1XRJ/c3SIH2VygH6aLsXcobIBFzp0SM=;
	b=PuOBuc4Ws8aW8m9dZD5MT5l7sjKTGaA92EI8DxOucs9Z1GxcCmlrPk0KIwYQkOVjZemN
	 7fXSgWdYWXNLkHJJm2YN9xB+kdfsjIQOjr9cYuWA0n6SD59yDThXTFAIUtDX/MsFOogMW
	 VfQUMVX19CRTMkES6u6JFpGFItG0y/X2VWWPPsgdIBkaq9FpE77tjbLht219omGUv9Eth
	 GP8In5sNVyzpDX/DdkQdXGTslnFHXzrXHk8DL6dFG5Wgv45bP+hoIyhuE2HHTKtZ+cWAQ
	 du+AfIfPV8Ttd7zPAk0j72LgiDxGJga1gNQUAiAvGviAvxxP7amiH8r05eR8dTbTnHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b="IukCu/Mk";
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA18B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA18B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=IukCu/Mk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798563541; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=kGBJxrnLxfok1XRJ/c3SIH2VygH6aLsXcobIBFzp0SM=;
 b=IukCu/MknSd782TqyJjPsewKWUF2FfVVtTWh1sNEITJfkZsHb2kKXJB/a5b7OTW6iZ+omU
 CbU8vgc1armurjmPBrLLpqNxHomfC7U5J+Hf8Tj4/0zoiHg3aIPSVIqN1mqn0Dor3vR3Ml
 pmdUA64u67YxXYxmU1UW/CRhnE6j5Z5SA5ZxVGbX1VOBInlDrIX5x2HTOTYaQhMpVnmdSm
 2Dhc64A2uKDqpfNDcWEDXrdZdu+Os2XmBo7G6at+yi5gsMRVe9Ev5CgW8nWypDmVe9SulT
 /M5NGlytlYc3MgaXPZejjCf0uBtiYLq35RLnFqI0pdTHMd2sRDdy0GO3mYewbw==
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, <linux-mm@kvack.org>, 
	<linux-kernel@vger.kernel.org>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Content-Transfer-Encoding: 7bit
In-Reply-To: <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com>
X-Mailer: git-send-email 2.20.1
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
Message-Id: <20261229165735.1336595-1-liuxiang.277@bytedance.com>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <CAGsJ_4yyy+8fhnujfsHJffwSJKqTKL66Gxe1KfwgSDxzpS28OA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: "Barry Song" <baohua@kernel.org>
Date: Wed, 30 Dec 2026 00:57:35 +0800
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b33e6d3+7d0c97+vger.kernel.org+liuxiang.277@bytedance.com>

On Mon, 28 Dec 2026 03:23:44 +0800 Barry Song <baohua@kernel.org> wrote:

> Reviewed-by: Barry Song <baohua@kernel.org>
>
> Does MGLRU have a similar issue, although less severe since it only
> retries once? Could you investigate this further?
>
> evict_folios():
>
>                 /* retry folios that may have missed
> folio_rotate_reclaimable() */
>                 if (!skip_retry && !folio_test_active(folio) &&
> !folio_mapped(folio) &&
>                     !folio_test_dirty(folio) && !folio_test_writeback(folio)) {
>                         list_move(&folio->lru, &clean);
>                         continue;
>                 }
>
> If MGLRU has the similar issue, namely an unnecessary retry for folios
> undergoing readahead, could you send a separate patch to fix MGLRU?

Hi Barry,

Thanks for the Reviewed-by!

Yes, MGLRU's evict_folios() does have a similar issue.

Looking at the git history, commit 359a5e1416ca ("mm: multi-gen LRU:
retry folios written back while isolated") introduced this retry path
with the intention:

  "After evict_folios() has finished an entire batch and before it puts
   back folios it cannot free immediately, it retries those that may
   have missed the rotation."

That commit explicitly excluded folio_test_locked(folio) from the retry
condition (and sort_folio() also skipped locked folios at the time).
Later, commit 4d5d14a01e2c ("mm/mglru: rework workingset protection")
inverted the retry check in evict_folios() and simplified sort_folio();
its changelog only discusses reworking PG_workingset and
PG_referenced/LRU_REFS_FLAGS and does not mention locked folios, so
dropping folio_test_locked(folio) looks unintended.

Today, cold file readahead folios and cold swap-in readahead folios land
directly in the oldest generation (min_seq) via lru_gen_folio_seq(), so
scan_folios() can isolate them while read I/O is still in flight.  In
pass 1 of shrink_folio_list(), folio_trylock() fails and leaves them on
the put-back list with !active, !mapped, !dirty, and !writeback.
Without !folio_test_locked(folio), evict_folios() moves them to the
clean list and runs a retry pass:

  1. If the read I/O is still in flight (the common case, since the
     window before goto retry is typically short, mainly
     move_folios_to_lru() on the remaining rejected folios), pass 2
     fails folio_trylock() again and wastes an extra
     shrink_folio_list() and move_folios_to_lru() round-trip (including
     another lruvec->lru_lock acquisition) while still putting the
     folio back to the LRU anyway -- even on a file batch that had no
     rotation-missed writeback folios.

  2. Even if the read I/O happens to complete between the two passes,
     when no reader or faulter has grabbed a reference yet (since
     readahead_folio() and swap readahead drop their temporary
     reference on submission), pass 2 may lock and immediately evict
     the freshly read-in folio before it is consumed, whereas skipping
     retry would simply put it back (e.g., into scanned_seq + 1 when
     scanned_seq < max_seq) instead of retrying it immediately.

Separately, while checking debug runs on unmodified MGLRU under NVMe
workloads, I also noticed another group of folios entering the clean
list and failing pass 2 -- unlocked, clean, unmapped folios holding an
extra reference (for example, concurrent filemap_read() copying out of
the page cache without PG_locked, or do_swap_page() after
swap_cache_get_folio() before mapping the PTE), which fail
__remove_mapping() (goto keep_locked) in pass 1 and again in pass 2:

  - Mixed async swap + concurrent ext4 file reads: 15,886 file pages
    were moved to the clean list, including 10,852 still-locked cold
    pages put back after retry and 5,037 pages with an extra reference
    (all 5,037 failed pass 2 as well).
  - Anonymous swap workload (no file reads): 4,213 swapcache pages with
    an extra reference were moved to the clean list and failed pass 2.

That said, I have not yet investigated all the extra-reference paths
thoroughly enough to evaluate the tradeoffs or potential regressions
(such as the cost of checking folio_expected_ref_count() or any corner
cases), so I cannot draw a firm conclusion on whether the
extra-reference part is worth changing yet.

For now, I'll focus on verifying the locked-folio case on MGLRU and
follow up with a separate patch to restore !folio_test_locked(folio)
first (while keeping in mind not to copy classic LRU's
!folio_test_referenced() check, since MGLRU uses PG_referenced as bit 0
of folio_lru_refs()).  I can look into the extra-reference cases
separately once I've studied them further.

Thanks,
Xiang
