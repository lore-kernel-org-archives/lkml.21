Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533759;
	b=PAhj7gdmnxZd3DHrnN96kZWOroZ2NYR7vrBevxkHHOdMqBihVfrmrIpCiE9SAtdGX8jQ
	 XY6XKfnifsP1h+a1wmf8KCm81wBeQTEJyCs4zXHG4OhhI1gz71s8ir4bIrnuaOGzBtG6O
	 XVyHh03ZEBrwseMi1O2OKzEJbPAzC7cuyraOpR9+vwUyGYjwJrab0r4j9aPlU46RJsKul
	 TXzN6JblRUafsCiPKyuMKlguPGMtH60smiY55FNKd2TiRZiYitBiUZ92nFM0Pqh9QLAWJ
	 RSCaOVAYu4oJAhVV9FaGv3BKwYkaGz9+N8uYiS2vCshI6lPOUTWDmvmFEbxGK97rgIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
	b=iaiIXR3E1E3kqpDWHrQ+JHPD6ULwdy53wwP/VIyNtcAiavS9KovSmTFJIXY6qQjXx16a
	 DBnAna3An9WO4sQF4vmK4PTUXwX2G8BQJEuaVC+xtwxzR1ANHO9Hqepo7YSa34Fb5f12S
	 nxA8gRDsLBtx5WXdCYGgBnhR5HUfOqv8Z8MiTUuptHMpznSntOChH3/lnYAEp/2Q3M6z1
	 /yMSFYX+Z1EPnrQtQqYqMm4oUnQGdB72l1keJNJMcJNtYuFvf4/xbayPfTlrwNh8c7v4L
	 A2yaqZmpOMvc1ZYkiYs5PCcretGOBwbnnRUrIEjhmPhTaMIaLdQJqKFOCPf3cn8qPvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="H/QL6qB2";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970DE606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 970DE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=H/QL6qB2
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso11023715e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:42:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798533757; x=1799138557; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
        b=H/QL6qB2rxDqogwUaRykIshPIOBsiB2F1oLJVVhaYyp/i7ns5JSAll91NDHHmfGlhc
         xqzdV1XLRdGTHgMjmeXzyj6olT3hklbVVty+A6XCXrp2DlfaaK/mlZ//tnb73JAnSsHT
         652TW9FCPBzNQxE4rXF4nJxjEOMzJpyXBUhPsxJGIEm6ZrQzSnuG5OlAr+rpeBk78pKu
         Q77UTu2iHrsmQ7ozfk6bXdAsRvI5LbUfH18blo0iac1B3hUMdHhy3+EGjTrhLGPPMwBw
         xBcnrTf+igAN8059kE+hMb85TLlScFIQM89CPh4Td5sDpt++qJyUdbls3ri6Zh6CjjXo
         XRAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533757; x=1799138557;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H3x2DKv2LM0MRMSrVGStqt2GmcBvzo4j6OPgXiJRAUU=;
        b=J87Lk5z33iL+7P2ieqzREEPx0xzmqImY72WLLUy6Zd5/xZUxBWpGJaD+VGG2vNL0FQ
         NMK+MYdRXB/v3qNy19GiSaSqj4epUxE2p7e6uI4rq7YOT5GbmvD8j3qvWERqUMmtGdzx
         gbHfW/Cocb//ZnP4yKXtbevm8YPk7AB76bmBsJzDSVMQYbH5b7eRTHYIobGyo0v9bLo/
         R+VTus0wJFxbiwnC/1TqJwE6Z63fiikGi3SS1ElzNzRArghK1IEBmYFQywlbLf/N8LDp
         DbOsJQIFZRqGj9bAbRfPpDs6Dp4jQObYfic7vBWVufQIF5x78AHSt4C6Dp3qvbE0ZeH/
         JOkg==
X-Forwarded-Encrypted: i=1; AL+hErFtN8Z9m4ClDRP7fqs0B/jipZRxA15oBtc39iLw86BoZJrZnb9mRRVMMJjgrFudRK7MRPFHVtePdzOzcOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uElASU7kTopQp6HbdYkaBhLJ3U/WvReN8L6UV9+XyHTJG0lVdk6
	O3yS1x5kaqqrqWW+hbzaAorkUZPxcPHN7HVXFm7rRU26XdqqjkNgfY2jJD9YZ4HFgFFZ8OT03Wl
	tw0N47bk=
X-Gm-Gg: AZFdTZf9K/ACiz8Z/bQr9Mcxih/xnrprXX0bjAC70afI5NleL6HtJqKPRSyV87rDK1j
	LykjbunBOzpWG7So7jjfzsl80502rLx4nbthcqk+mBqOM9IysQCgbGZGG8XmS1SijCHLJBLmOiv
	QKquZf04ZijAYoegv5OIDOHIi4jg/mETX1+fBz5dLwL5+r84u+QLUzg0LLg8qCv+Pfzf0u2Vqys
	fcCjABLCk2UvNp+DvrOoUaLZBB19kaBEZKtm0KqgwZVn2ETnqXuKPOkptAYbKoJNW4a699HEvQK
	SvZbL+2vBhIkn4FuarBKNhyunSGKDaKUh6kW59aOav2jw2ZtKzlM78hy+/HANJolB7pFoPd/krg
	P/OJkUYwSZOnUxanrhwi+tMADrmQ3e8RksuFk3aHqaNZMtaKBdwoclKTRfnZg1jMnUTQd0ZhEnw
	dmoXBpZHTwKFFDvgQU5xDmQG96oC40ipx9wQ1orgywDnDSTi1PWwLEz4YtBuv8cF2EZ9CX347V4
	MEfL3BJ0tuqhKnzx7UVcxZiBxAJwhQzPrwDS6QITniCyirlu1Xcap8+iqGKXyOJMHfAjailysch
	e2GfIL82Ri1fYN6u8ZCGvltk218/+DhYN6Yy/NRKMniPCzL+GiLviDMLUGGVNg==
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr359305455e9.28.1798533756928;
        Tue, 29 Dec 2026 00:42:36 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc9667de5sm409627575e9.3.2026.12.29.00.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:36 -0800 (PST)
Date: Tue, 29 Dec 2026 09:42:35 +0100
From: Michal Hocko <mhocko@suse.com>
To: Roman Gushchin <roman@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	David Rientjes <rientjes@google.com>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/memcontrol: cap mem_cgroup_get_max() and fix v1
 underflow
Message-ID: <azNye9WykvCsSPzI@tiehlicka>
References: <20261228233155.4193992-1-roman@kernel.org>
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
In-Reply-To: <20261228233155.4193992-1-roman@kernel.org>

On Mon 28-12-26 23:31:49, Roman Gushchin wrote:
> A concurrent memory_max_write() setting memory.max to "max" without
> oom_lock lets mem_cgroup_get_max() return PAGE_COUNTER_MAX plus swap.
> On 32-bit, PAGE_COUNTER_MAX is LONG_MAX, so totalpages exceeds
> LONG_MAX and oom_badness() can overflow signed long or wrap negative.
> On cgroup v1, READ_ONCE(memcg->memsw.max) - max can also underflow if
> memory.max and memsw.max are concurrently lowered.
> 
> Clamp memory.max to totalram_pages() upfront and use
> min(memsw.max, max + total_swap_pages) for memsw accounting, matching
> constrained_alloc() without counting unusable host swap.
> 
> Fixes: 8d387a5f172f ("mm/memcg: simplify mem_cgroup_get_max()")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/r/sashiko-outbox-290723@kernel.org
> Signed-off-by: Roman Gushchin <roman@kernel.org>

LGTM
Acked-by: Michal Hocko <mhocko@suse.com>

I will push it to the memcg tree in comming days.
Thanks!

> ---
>  mm/memcontrol.c | 16 ++++++----------
>  1 file changed, 6 insertions(+), 10 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index d2f747b0c561..def1a3e93376 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -1930,17 +1930,13 @@ void mem_cgroup_print_oom_meminfo(struct mem_cgroup *memcg)
>   */
>  unsigned long mem_cgroup_get_max(const struct mem_cgroup *memcg)
>  {
> -	unsigned long max = READ_ONCE(memcg->memory.max);
> +	unsigned long max = min(READ_ONCE(memcg->memory.max), totalram_pages());
>  
> -	if (do_memsw_account()) {
> -		if (mem_cgroup_swappiness(memcg)) {
> -			/* Calculate swap excess capacity from memsw limit */
> -			unsigned long swap = READ_ONCE(memcg->memsw.max) - max;
> -
> -			max += min(swap, (unsigned long)total_swap_pages);
> -		}
> -	} else {
> -		if (mem_cgroup_swappiness(memcg))
> +	if (mem_cgroup_swappiness(memcg)) {
> +		if (do_memsw_account())
> +			max = min(READ_ONCE(memcg->memsw.max),
> +				  max + (unsigned long)total_swap_pages);
> +		else
>  			max += min(READ_ONCE(memcg->swap.max),
>  				   (unsigned long)total_swap_pages);
>  	}
> 
> base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
> -- 
> 2.98.0.rc2.307.g244b56dba8-goog

-- 
Michal Hocko
SUSE Labs
