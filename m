Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527745;
	b=tRNzqrKSedowRCJwz7nEXoBjccfEpT5GZrNCHgYM4FcTljAdBkq57s7BVy191dk5xIsg
	 i6AcBRUhZTHSY+lyaiWPT4nmHt3VwlKm4H2BVqoa8ymrI0D7KNBg8/x7GOazx+AFgn5Dk
	 yTfG14UCjTWy0ncYe5wLA77Xs9cdnV3ku+wJqnY6gdG/xvHtICVLqYtudTDmE1UR1e1Sg
	 NVSRaDK5f/Wh00vKGQ9QmbckmbLx5idbuiqHU/1tQ7+6ZOWD1RLMVFyOS4+Ur/HjvJIcN
	 VP8Aa3htSbzu4JFvaqoTldE2AEWthPcmxVsEliwlu+yEy5vPMIZu9cQOYY7H8ght1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527745;
	h=DMARC-Filter:DKIM-Signature:X-Mailer:Mime-Version:In-Reply-To:
	 References:X-Original-From:From:Subject:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Content-Type:Cc:Date:To:Message-Id;
	bh=KssMuTGC4HspKEsy7ANm0mDaU7/xt7S6TxpW/ENaL+U=;
	b=HUxF6g4d41V9qMl74HHgp+JpbwIR91yDoQRL8z+550BHfgtmE4aIIq/dJmo0qlnyCmLo
	 hPLmr0x/OpuE732iIrAzVSjpRVi6c/t6Tcz7Cci7HZlsSqUmAH2o4SmroWnXapA/+toR8
	 jJu3hDvEg5f4Sk+4LXhTcMrgTJ6donpP9MMPhwTd5eBCJLgBmNUw1pIALyUhnHvn6qJ8Z
	 lBuRZKeiExa7D4hanLe4RFcS9u+Fh0gLrDtWEOGd/FzPKc0qtkN4Wj3R+FMWOHEYWVddv
	 r1lpF1/I7vkd0KmdFUuAbCk/R5dKis7DL4c+MUGxhZwpIjgQo+BAYkCJkcdxOF1d4fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ISqhAQuE;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FBA606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=ISqhAQuE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798527735; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=KssMuTGC4HspKEsy7ANm0mDaU7/xt7S6TxpW/ENaL+U=;
 b=ISqhAQuEw75OOj/Q0W8jnm5Wle5dD1pTwC3BdBfFGZY7xU7QYY/yiOY7CAb8uOTDFeLRp2
 4Z9Yk7dPaIwqAuCl4wtDhhegbTI6MMEvWgEZwFbYJUnzDI97orOp479jua5kmLqB9sWJFY
 X7hvPJTrQLkpb0Z2g7toG9btn8OfE3zTyXm9W8rE47HGM6Wc/5hh1Egx2bqv5jSl4fKQaK
 c2FAbr4O7KYCiwfF0vnxTugk0Bd8Omh1iWZLJakcNoNqJG2JjiLT4GpGL4VTbpJTCFqjTu
 iYiuXWkoprNWzBaH5Agua3Yk95+e5oCTxeUlBmC1/BW+H7UoBhjWT8kj/5ihQA==
X-Mailer: git-send-email 2.20.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org>
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
X-Lms-Return-Path: <lba+26b335af6+d46ce0+vger.kernel.org+liuxiang.277@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Barry Song" <baohua@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, "Lian Wang" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Date: Tue, 29 Dec 2026 15:01:53 +0800
To: "Andrew Morton" <akpm@linux-foundation.org>
Message-Id: <20261229070153.2580621-1-liuxiang.277@bytedance.com>

On Sun, 27 Dec 2026 19:25:58 -0800 Andrew Morton <akpm@linux-foundation.org> wrote:

> Thanks.  I discussed this with LLM for a while:
>
> : The potential downside here is that a cold folio which is locked for
> : only a few more microseconds gets another trip through the inactive
> : list.  So we risk reintroducing some of the cold/hot inversion which
> : "mm: vmscan: put rotation-missed folios at the LRU tail" addressed.
> :
> : In particular, speculative file and swap readahead which is never
> : actually used could displace useful memory.  And the new test covers
> : folios which are locked for reasons other than read I/O.

Hi Andrew,

Thanks for the feedback.  As Barry pointed out, this patch isn't adding
a new promotion for under-I/O pages -- it's fixing an unintended
regression from commit 664208a30604 ("mm: vmscan: put rotation-missed
folios at the LRU tail").

Before 664208a30604, classic LRU always put folios that failed
folio_trylock() back to the inactive head.  664208a30604 only meant to
catch folios that missed folio_rotate_reclaimable() (which itself skips
locked folios), and its own changelog notes that a folio with an extra
reference is "left at the head because it cannot be reclaimed yet
anyway".  MGLRU's counterpart (commit 359a5e1416ca) also explicitly
excluded folio_test_locked(), and isolate_lru_folios() spells out the
same concern for putting skipped folios back at the tail:

  /*
   * Splice any skipped folios to the start of the LRU list. Note that
   * this disrupts the LRU order when reclaiming for lower zones but
   * we cannot splice to the tail. If we did then the SWAP_CLUSTER_MAX
   * scanning would soon rescan the same folios to skip and waste lots
   * of cpu cycles.
   */

As for folios locked for reasons other than read I/O: almost all other
paths holding folio_lock() also hold a folio reference, so they are
already excluded by folio_ref_count() == folio_expected_ref_count().
With temporary debug counters right before lruvec_add_folio_tail() in
our mixed NVMe swap + file test (256 MiB memcg), 2,499,745 of 2,499,746
locked tail placements were !uptodate reads, while async swap writeback
rotation stayed intact.

> : It would be interesting to test a frequently accessed file working
> : set competing with a streaming reader of a much larger file, both
> : within the same constrained memcg.  How are the working set's
> : throughput and refault rate affected?  Also reclaim CPU consumption
> : and the streaming reader's throughput.
> :
> : The reduction in pgrotate_file is encouraging, but what are the
> : effects on overall application performance?

I ran a few benchmarks along those lines (classic LRU, cgroup v2, no
swap).

When everything runs on a single fast NVMe disk with modest concurrency,
readahead finishes well before reaching the inactive tail, so locked
folios never hit the tail-rotation path and application performance
doesn't change.

Because all file cache in a memcg shares the same inactive LRU
regardless of backing device (for instance, local NVMe alongside a
slower HDD, cloud disk, or NFS mount), slower readahead can end up at
the inactive tail while fast cache turnover is driving reclaim --
similar to the delayed-I/O scenario Barry described.  When that happens,
the cost of keeping locked folios at the tail becomes very clear.  To
reproduce it, I ran a 256 MiB memcg containing a 128 MiB hot random-read
working set, two fast NVMe sequential readers (generating cold cache),
and two slow-disk readers (80 ms null_blk, 512 KiB readahead), testing
two patterns for the slow readers:

  - Normal sequential reads.
  - Mostly wasted readahead: requesting 512 KiB via POSIX_FADV_WILLNEED
    and reading only the first 16 KiB (~97% unused).

Below are the medians over 5 runs (30 s each, before -> after):

                          Normal seq reads         97% unused readahead
  Hot reads/s             55.6k -> 187.9k (+238%)  77.6k -> 174.5k (+125%)
  Hot p99 latency (us)    147 -> 106               127 -> 111
  Hot max latency (ms)    30.4 -> 1.05             39.8 -> 1.38
  Hot cache residency     33.3% -> 50.1%           40.8% -> 54.3%
  Fast stream (MiB/s)     2745 -> 3012 (+9.7%)     2530 -> 3013 (+19.1%)
  Slow stream (MiB/s)     1.22 -> 24.33            0.25 -> 0.39
  pgscan_file             105.3M -> 24.1M (-77%)   46.9M -> 23.9M (-49%)
  pgrotate_file           83.8M -> 200k (-99.8%)   26.8M -> 92k (-99.7%)
  Kernel CPU (s)          23.9 -> 20.4 (-15%)      32.8 -> 20.5 (-37%)

Even when 97% of the slow readahead is never used, moving those locked
folios back to the head helps the hot working set instead of hurting
it: reclaim gets past the locked batch and evicts the cold cache behind
it instead of spinning at the tail.  Raw workingset_refault_file went
up (+10% / +19%) only because the fast readers streamed that much more
data during the fixed 30 s window (workingset_refault_file /
pgsteal_file stayed flat at 0.96), while the hot working set kept much
higher residency and stopped seeing multi-millisecond stalls.  In the
normal sequential case, leaving locked readahead at the tail also
caused 3.74x read amplification on the slow disk because newly unlocked
pages were evicted before the reader could consume them.

To be transparent, I did also find a corner case where the patch
regressed.  In a heavily oversubscribed single-device 64 MiB memcg
(44 MiB hot working set plus 24-32 sequential readers with 1 MiB
readahead, or 8 readers keeping 8 MiB each in flight via
POSIX_FADV_WILLNEED), aggregate readahead filled the cgroup and
baseline hot residency had already collapsed below 5%.  There,
pgrotate_file still dropped by 51%-98%, but hot reads dropped by
25%-28%, and when backed by a 1 ms null_blk device (SSD-like latency)
sequential throughput fell by ~46% as unread readahead was evicted
early and refaulted (read amplification rose from 1.11x to 1.45x).  In
that setup, with almost no already-consumed cold cache left behind the
locked folios, stalling on locked tail folios happened to act as a
crude throttle.

> The promotion of currently-under-IO pages is most concerning.  I expect
> that the kernel will often perform readahead on pages which never
> actually get used.  Oh well, shucks, we tried.  But giving these pages
> another trip through the LRU makes the cost of incorrect readahead
> higher.

Yes, that oversubscribed corner case shows that keeping locked folios at
the tail can occasionally work in baseline's favor when the cgroup is
already thrashing with almost no clean cold cache left.  Still, that
feels like an extreme, non-representative case, whereas in normal
workloads with cold cache behind the locked folios, leaving locked
folios at the tail causes real stalls, read amplification, and wasted
reclaim CPU.  So I still lean toward restoring the pre-664208a30604
invariant here, and treating any special handling for readahead folios
as a separate topic as Barry suggested.

If this looks reasonable to you, I can fold a brief summary of these
results into the changelog and send a v2 with Barry, Ridong, and Qi's
Reviewed-by tags.

Thanks,
Xiang
