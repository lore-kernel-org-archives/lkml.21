Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434250;
	b=HEsd1VPZhPSo+I87dMka0WQZq8d/1L4qXB9Q+A7vYJj+jNSbQMQjxhACui4hr8u9/2pA
	 lpiFXxhAqFTH/AUpT0WoxayQggvKnY8IM4tXM8X+LdTHVG3M0BKneCBnpjg62qjVyvGQd
	 /6g0DieQX01dh4rPOaUN24OC70J0ZKn7wt4qDlgl3PC5lGZFAJTtnBofku0cHezDQwmCZ
	 O4N2NXQg9ew6BoO9QeDiVsz8c2E1x1teUZ3baalN42g2syytM7gpWxxQ8e8/Z+9CPg5eG
	 aNhP/g460D7/zMeYDozwmsqTIukV1oSlm9sO69BX5mDSAeTQEi1c7BW7JDcvZ7rY1xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434250;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KuuQCa2xdpJ+5kCW3bNWTYFJJwboRToUtKdkdNSq4XU=;
	b=bWh1oAI+Qez5CgDTv6hE7NFTybzfTalkuNwoxIyDcp3SJFLrDOnCEEGE88BE9/fdFp58
	 eoLoWSn51qrqqifzcUumct0y9UbT1OIhzz36vTlQ2nesPPwIfz/20wAfC77s/LGxYBhWc
	 n2l+ww8+v5/k1Jy180oKljUVtOWRpVfD5yjb24SRkKHdu0UTkc4H45+9OE4GYDiIo1nVz
	 /zabNijC6P95A5Z5LF8CQdMrzCMqVv4YtBqOJX39ZKacC9kDQU8aUbzA8cs7GPXoIHQuP
	 a9d3UlVlAqA97dfjZ0x6yZI66Q/IHbZIzvxaZkIhQhjAOP5SWNoNny858P5u08qtL1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="RSLu/HSz";
	arc=none smtp.remote-ip=95.215.58.243
Received: from mta1.migadu.com (out-243.mta1.migadu.com [95.215.58.243])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16445606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16445606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=RSLu/HSz
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eC069WzIYnQ6x1Y9IdHLnENP3R/7smRA9gELSpg2hSI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797434246; v=1; x=1798039046;
 b=RSLu/HSzZpqYIRgyh/VvADW+BW/ERan2tgrehaQ7kItG68biUdQpNAdHZTs3EUtauMqI69Yb
 5OUYToqp06g4D1//8jjJMkChis26EthxSWI5OhF3AFJIJiHypvdV8WKoKEzgCJQsHlxRn2G8Edj
 duIsQ+LfWsW8/6Ldr/AUVK1k=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f96e16f31eb99941;
	Wed, 16 Dec 2026 15:17:26 +0000
X-Mizu-Trace-ID: f96e16f31eb99941
X-Migadu-Flow: FLOW_OUT
Date: Wed, 16 Dec 2026 07:17:25 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Kairui Song <kasong@tencent.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	kernel-team@meta.com
Subject: Re: [PATCH v2 1/2] mm/swap: make swap table allocation more reliable
 for defrag_mode
Message-ID: <ayKrbJhFCHuKVS8i@linux.dev>
References: <20261216133440.3663947-1-joshua.hahnjy@gmail.com>
 <20261216133440.3663947-2-joshua.hahnjy@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216133440.3663947-2-joshua.hahnjy@gmail.com>

On Wed, Dec 16, 2026 at 05:34:38AM -0800, Joshua Hahn wrote:
> Since commit 4c0ed883e051 ("mm/page_alloc: fix defrag_mode for
> non-reclaimable allocations"), allocations under vm.defrag_mode=1
> that can't reclaim can only fall back to other migratetypes if they pass
> __GFP_KSWAPD_RECLAIM. Because swap_cluster_populate() doesn't pass the
> flag in its atomic attempt, it just fails whenever there are no free
> unmovable pages and no free pageblock to claim, even when there is
> plenty of free memory that can serve the allocation request.
> 
> Use GFP_ATOMIC instead of __GFP_HIGH for the atomic attempt, so that it
> wakes kswapd and can fall back to other migratetypes under defrag_mode.
> Keep __GFP_NOMEMALLOC though, so its watermark doesn't change.
> 
> In a VM with vm.defrag_mode=1, atomic attempt failure rate across 6M
> attempts was 99.7% without this patch, and was 0.005% across 20k
> attempts with this patch.
> 
> Fixes: 07adc4cf1ecd ("mm, swap: implement dynamic allocation of swap table")
> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
