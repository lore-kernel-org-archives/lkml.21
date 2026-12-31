Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683801;
	b=2d87N2blur4LlZabd1jLCmhjpIiEH/VJ4QmxgZ3gbgDZxl2o8Xb460Wytdo4AmLCgEQs
	 27XGZSGSg5S3OmaQDoHZMRt51zA/SDMvXif+rlYNKMI5pSNDWIDVYMn3e39BVC7OodGh9
	 gTD86DAOWnS0rSTyewf38KNNCUycHZQL9kiB77c6TCjEIsFTQwgLM8f7FGWMNAnPssHFS
	 PQKjO7rY1zZSPg3UDHcHPycePZcVW22pDlQUXlc+25kcz98w6/WHcwoltXq5kYxT6SU2+
	 4rSPoqoNNJV87Jh66DAfB4HndHA4VgM/tlVnmjoiTte1nZuDrMylD+EdZkcRnf69FVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683801;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=n27KmBkSKyYZZV4LF097U+mOdp7GI0t0w43Iqelw0B8=;
	b=wb0erWM2cWrDzz0X7PrrgibMVV+Hrp61QCFQ1QnRhtTs8z+DCX0M9EX8UjDRyPGiOwpV
	 sgiEvMkpJqPIsh4wgN6iPpEpwfiniDzIsilj9g6m2lvrI/QZ9ltl8dXy6WMo7SUTnuG/H
	 AtHrzNmd6A11bd75fIpCzRCBWsrIcGnO/S73ikBDPnyAmJxwZQCdSGZy5wrDMSDLu4BQl
	 CtZ04QutIZrxQAxukeXXoQzwfLqr+8+XC8AXgeOz3yMIaNBYtjGXo97fm95kBmJC5u70V
	 0omd1FQInF5xygfyxPrzpHxU1spJYQX59dl1L2b3PPFIgCP7CRqTp0XkA2R2pNTv0xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="LB/GwYC1";
	arc=none smtp.remote-ip=91.218.175.124
Received: from out-124.mta0.migadu.com (out-124.mta0.migadu.com [91.218.175.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7843C606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7843C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=LB/GwYC1
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=C3PXiQBU+AwQsF/D+m1Q7KkHeNDkk+O5u22+A8ucYjE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798683798; v=1; x=1799288598;
 b=LB/GwYC1WHUBPMrFHZZVzQ1oXJKm9rJBgwm+piGFxS8spGLP3shSoCgeG+4XFNFNv2ieQ8I0
 piZBu4cF7L1dCTljG1SGG1ncOZ8Kn314gOb/bs7P1mno33esfKJwcBRBRyPfQUcGg/x4X8nPE02
 v9Jxej804RQHgPbpMKQw6B/g=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e9fb05587dc2daf4;
	Thu, 31 Dec 2026 02:23:18 +0000
X-Mizu-Trace-ID: e9fb05587dc2daf4
X-Migadu-Flow: FLOW_OUT
Message-ID: <72dbba7a-ba5b-4b7d-84c6-3ac277ede157@linux.dev>
Date: Thu, 31 Dec 2026 10:23:12 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH 0/2] mm/compaction: optimize fast search freelist handling
To: Cao Kai <ck@hitmux.com>, Vlastimil Babka <vbabka@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>,
 Harry Yoo <harry@kernel.org>, Hui Zhu <zhuhui@kylinos.cn>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261230123826.288731-1-ck@hitmux.com>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <20261230123826.288731-1-ck@hitmux.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Cao Kai,

2026/12/30 20:38, Cao Kai:

> This two-patch series improves the list-reordering and lockless freelist
> pre-check paths in fast_isolate_freepages() and fast_find_migrateblock():
>
>    1. Guard move_freelist_head() in fast_isolate_freepages() against
>       being called with the list head sentinel after a reverse scan
>       exhausts a non-empty freelist without finding a candidate. This
>       eliminates redundant list_cut_before() + list_splice_tail() writes
>       under zone->lock and closes the transient false-empty window on
>       the freelist head visible to lockless free_area_empty() readers.
>
>    2. Replace the lockless !data_race(area->nr_free) pre-check in both
>       fast_isolate_freepages() and fast_find_migrateblock() with
>       data_race(free_area_empty(area, MIGRATE_MOVABLE)), preserving the
>       KCSAN annotation while skipping orders whose MIGRATE_MOVABLE
>       freelist is empty even when other migrate types hold free pages.
>
> Verified on linux-next (next-20261221) with W=1 builds (including
> CONFIG_KCSAN=y), pahole layout inspection, and 1 GB 4-vCPU KVM
> fragmented order-9 THP direct compaction tests: 30-run interleaved
> non-debug SMP regression checks (baseline vs patch 1 vs patch 1+2,
> 0 kernel splats in dmesg, no THP success-rate or latency regression),
> plus custom instrumentation showing 28.0-56.7% lock avoidance in
> fast_find_migrateblock(), 1.9-4.5% in fast_isolate_freepages(), and
> redundant move_freelist_head() reorders eliminated on 1.8-7.6% of
> locked order scans by patch 1.
>
> Cao Kai (2):
>    mm/compaction: skip no-op move_freelist_head() in fast_isolate_freepages()
>    mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock
>
>   mm/compaction.c | 15 ++++++++-------
>   1 file changed, 8 insertions(+), 7 deletions(-)
>
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54

The lock-avoidance numbers are helpful, but I didn't see any end-to-end
performance results -- only "no THP success-rate or latency regression."
Do you have throughput/latency measurements showing the actual
improvement, ideally on a higher-core setup where zone->lock contention
is visible?

Best,
Hui

