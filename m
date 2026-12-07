Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632709;
	b=KpaUY8SQr6RgvZKkAQblFNkAYg7fcZpwLZX7k15fXdTWzmv+qm2GO4L2K1MPUH4DHDA5
	 /vrxHvOFgXbZgdRJdK16jHG/qcEMme5nxGpHffSbclruyT5OjVXEsWLcIEZdZuU83ql9P
	 u0lqu37quKG9QDWFhZOrImYMhKxU7HFFi21IXgVQ/3jscJJlEeKTNQRX/MhvZX6T0Gu3Y
	 wJH0lvEhZX5PbMx7cW9YSOnBIZVghvCFGtMbtQRaZGuZcfUPrHV1EMrD30MK81/brKcIP
	 kK4e5j9EbpaU+fOXBtJ+6400gzGkwvlcfPuTIplXpVIKoLCd7f9O7X1Ey9LIBxn2M7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632709;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nDck784xEtlI5chd5ttHBkrJl1FG0j4yzKWCV0TacaA=;
	b=OPMGrdMbQC+zw7MSVSqHo4wiocHWxw+8t3sytf2gnDhTisOtOsOL0pja1ZCT1pc5sMcW
	 mg+u5n3WKgGtj365SCcGr49kG/hapPbzefk/u2AZyffnUPHlfT+UCW7+sQ3tpYa+cHqRJ
	 yzFIr0VTsLttpMPaJYe6NAn0dAgeaz/Ty/0Kev7ydp/ms4ygoJ8RaCHXDsI85TQDZViza
	 p3nsSzbJ0frm/xO4sLkPJhM6yqRFidJhmFKkwXoNPsEj0pm15+aOyg2LyUuGlQM5inBrv
	 PXMlyONmJB2p9dcHlMPsU4XBtMd9ISzBxJLLpgCV0QcQaJcMFdrMNKX3N70zcx2hIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VrWntTDG;
	arc=none smtp.remote-ip=95.215.58.126
Received: from mta1.migadu.com (out-126.mta1.migadu.com [95.215.58.126])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A8D606A687
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A8D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VrWntTDG
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=JIfN+E31/qpowAWFTtuX7rhpOvuZ7ZxMuYcsZPk/sXU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632706; v=1; x=1797237506;
 b=VrWntTDGWCVr2LnGyeAakeoZ4WocgBIZ6Xi04DNB9puvhTVX5fcbZY4ym3WM31Z3rYGP0zRr
 pGp+xNfOu3bs87Mqj7WEoQG7Tc0prjQt9MQDq7j0gDk/6CnSKlLHs/IlRYHPvgUInsvNjMMbbYV
 F59dilcHEGl49MPpJiOeTPKU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id dc486c61dbe89b1d;
	Mon, 07 Dec 2026 08:38:26 +0000
X-Mizu-Trace-ID: dc486c61dbe89b1d
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 16:38:16 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>, Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH] mm/mglru: prefetch the previous folio in scan_folios()
Message-ID: <axZweKmW_SibQgp9@fedora>
References: <20261207071321.3788560-1-ridong.chen@linux.dev>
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
In-Reply-To: <20261207071321.3788560-1-ridong.chen@linux.dev>

On 12/07/26 at 03:13pm, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> isolate_lru_folios() and inc_min_seq() prefetch the next folio on the
> list while walking it, but scan_folios() does not. scan_folios() runs
> under the lruvec lock, so the cache miss on each folio's flags and lru
> fields is paid while the lock is held.
> 
> Prefetch the next folio, like isolate_lru_folios() does. scan_folios()
> takes folios from the tail, so the next one is the previous entry on
> the list.
> 
> When many tasks reclaim from the same memcg, they serialize on the
> lruvec lock, so shortening the critical section also shortens the wait
> of the other reclaimers. That is why the gain grows with the number of
> threads.
> 
> Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
> all threads in one memcg, base and patched interleaved in one boot.
> 
> On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):
> 
>   threads    base     prefetch
>      1     180688      +1.5%
>      2     189663      +2.0%
>      4     181787      +3.2%
>      6     168018      +3.8%
>      8     146523      +6.1%
> 
> On x86 (i7-13700HX), 3 rounds:
> 
> 1. Single thread, toplev:
> 
>                   base    prefetch
>   Memory_Bound    37.0%   35.8%
>     DRAM_Bound    14.1%   13.6%
> 
> The difference is within noise. perf stat shows the prefetch does cut
> misses, per 1000 reads:
> 
>                       base      prefetch
>   L2 miss loads        9621       9151    -4.9%
>   L3 miss loads        3512       3201    -8.8%
>   stalls_l2_miss    1005849     949796    -5.6%
>   stalls_l3_miss     721517     671991    -6.9%
>   cycles            5171345    5155932    -0.3%
> 
> The saved cycles are only about 1% of the total, so single-thread
> throughput doesn't change.
> 
> 2. Multiple threads, perf lock contention on the lruvec lock:
> 
>   threads   avg wait            max wait
>      8      17.7 -> 15.7us      76 ->  68us
>     16      52.0 -> 39.5us     200 -> 163us
>     24     116.4 -> 87.9us     332 -> 252us
> 
> The number of contentions stays about the same, but each wait gets
> shorter, so the gain comes from the lock being held for less time.
> 
> 3. Throughput:
> 
>   threads     1      8      16      24
>             +0.6%  +1.9%  +8.4%  +15.5%
> 
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
> This was patch 2/2 of the RFC series "mm/mglru: shorten the lru_lock
> hold time in scan_folios()" [1]. As Barry suggested, it is now sent on
> its own, with the topdown and lock contention data added.
> 
> [1] https://lore.kernel.org/linux-mm/ac71b91d-22ed-4209-abcf-1476dd0837d6@linux.dev/
> 
>  mm/vmscan.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 3db55735b862..9ab20368df2d 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -5146,6 +5146,8 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
>  			struct folio *folio = lru_to_folio(head);
>  			int delta = folio_nr_pages(folio);
>  
> +			prefetchw_prev_lru_folio(folio, head);
> +

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  			VM_WARN_ON_ONCE_FOLIO(folio_test_unevictable(folio), folio);
>  			VM_WARN_ON_ONCE_FOLIO(folio_test_active(folio), folio);
>  			VM_WARN_ON_ONCE_FOLIO(folio_is_file_lru(folio) != type, folio);
> 
> base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
> -- 
> 2.34.1
> 
