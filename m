Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.90
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296598;
	b=pB5d9+ROqewHCAO9Db4DWIfP1eeGbK3UV+q0Z8xBpYceaQPd6dK2zS5v15OsZwxR1Qlk
	 kniTYP3Vid3x/12BjxDJqn0zXN98zl26WBN+K09j8nXbWIlc6QHyGQ7LZnwf9045cRH/q
	 0gdFAD3a3mAZcvsoXbrTUU/VjvlveWOvGthEDWLwbUQuw3hyiXVBLHSkkJV65YeeH61+b
	 GRkWzs4uXWlhU4lf3DsLXBmAwAtxbCiskEaKV5dJiG+sAsedrzW5AOMJ8Z7UvOJLRJ1+0
	 I/f6Pakg44Lc57aT1REj65kPHyeK1Grflj1HXpbQBLXz8ah1b0vRxkg7xP3aFdbPJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296598;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jVV+IOezuoaQtfzyRfqtBgIK0qx4wrelyX1cH4oAngU=;
	b=VL7UW2gzL+/9XdUPhO1GUH3VpjePusK+7BWDx/szUXNufIwRoFyxNIjA3HtFvhjQCyhu
	 K7/POsnAyCQSXXc0yyu9B1gcvbTV6gARvL4llL9DjL/l+MXpTZTu/mpOKv5a/bDr4Ol/G
	 AgDPlcnA59sVXjlEzfrJrbb/qGjphrvD/4tiNp1L4Wtf0hbg2GMlFxOwUaE/qsV50eZaY
	 GRc9ihWZBfNoIedAJ+jZ7MWYq2RXdkHmHHK8L9inwZ9fk/P1OZ5wWL7i5X974Le1ss5Ml
	 cuqEDD4F4YM5fNL9JHIUyziwM2n8VUFdncyLDXXPrhMNIid8KCMs/M0Pq0NSRhO0nPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aBWKgrP0;
	arc=none smtp.remote-ip=95.215.58.90
Received: from mta1.migadu.com (out-90.mta1.migadu.com [95.215.58.90])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89B95606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89B95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aBWKgrP0
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=tk9EBBP6VI0kCDFLCQpnC2sOgnRqwZm5U9WFJbYo8BM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797296595; v=1; x=1797901395;
 b=aBWKgrP0g23Tsm3MA+NB+o5CMlBbmtph/N1R0VrVZ13+UbpmWqNApLOWqcgbKhAIcf+YRVev
 6PZ4nJ0a0qDerTsKCAIqAg6KReo5e8iUDHEckK9ONyaiz2J4nXgnkp33yizTD63CaywyUG0wLg4
 mJakWGbXfYueGc/YiV8Dl5Z8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id e4f2b508015ea547;
	Tue, 15 Dec 2026 01:03:15 +0000
X-Mizu-Trace-ID: e4f2b508015ea547
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 09:03:08 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Ridong Chen <ridong.chen@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>, Kalesh Singh <kaleshsingh@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Charan Teja Kalla <quic_charante@quicinc.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org, Ridong Chen <chenridong@xiaomi.com>
Subject: Re: [PATCH] mm/mglru: account refaults regardless of the evicting
 memcg
Message-ID: <ayCRzKhQSJS8WeHm@fedora>
References: <20261211073611.3162162-1-ridong.chen@linux.dev>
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
In-Reply-To: <20261211073611.3162162-1-ridong.chen@linux.dev>

On 12/11/26 at 03:36pm, Ridong Chen wrote:
> From: Ridong Chen <chenridong@xiaomi.com>
> 
> lru_gen_refault() only counts WORKINGSET_REFAULT when the lruvec
> decoded from the shadow entry matches the lruvec of the refaulting
> folio.  When a folio is evicted from one memcg and faulted back in from
> another, the refault is dropped from the statistics entirely.  This
> happens whenever file pages are shared between memcgs, and also when
> the evicting memcg has been removed in the meantime: its private ID is
> gone, so the shadow resolves to the root lruvec.
> 
> The classic LRU accounts the refault to the memcg that owns the folio
> now and only uses the shadow's memcg for the activation decision.
> Reading a 200M file in memcg A, reclaiming it, then reading it again
> from a sibling memcg B gives:
> 
>                               workingset_refault_file
>                            classic   MGLRU   MGLRU, patched
>   A kept                    +48648      +0          +48643
>   A removed                 +48648      +0          +48643
>   read back in A            +48648  +48643          +48643
> 
> Userspace that watches refaults to detect thrashing, such as Android's
> LMKD, does not see these refaults.
> 
> Account the refault to the folio's lruvec before looking at the shadow,
> like workingset_refault() does.  The per-tier refault stats and the
> workingset handling still require the lruvec the folio was evicted
> from, since they feed that lruvec's PID controller together with its
> eviction stats.
> 
> Fixes: 3af0191a594d ("Multi-gen LRU: fix workingset accounting")
> Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
> ---
>  mm/workingset.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/workingset.c b/mm/workingset.c
> index 1504f91cdca5..475b390977f2 100644
> --- a/mm/workingset.c
> +++ b/mm/workingset.c
> @@ -302,12 +302,12 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
>  
>  	rcu_read_lock();
>  
> +	mod_lruvec_state(folio_lruvec(folio), WORKINGSET_REFAULT_BASE + type, delta);
> +
>  	recent = lru_gen_test_recent(shadow, &lruvec, &token, &workingset, type);
>  	if (lruvec != folio_lruvec(folio))
>  		goto unlock;
>  
> -	mod_lruvec_state(lruvec, WORKINGSET_REFAULT_BASE + type, delta);
> -
>  	if (!recent)

LGTM,

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

>  		goto unlock;
>  
> -- 
> 2.34.1
> 
