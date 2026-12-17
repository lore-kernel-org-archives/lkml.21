Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513905;
	b=oDPA6OoYeH22DmO3syl28uwdfVIRCjSG8BXzRvnD4utCzlmTxTjykBmZtvJYnWINey75
	 JE+RXud51cm2/N8JvJb56P0P09O+hweCrwrzkzsrX9se3j8KeuNhixmATs9YcVo+38TME
	 /NsrgWoevEqpqO8S06M1bFLaxR2Mm610phUQpKgIPrMkOw8pABA/5V+YEevGDOrS0Xdsp
	 zMbZLLuFv6eO/Mk2SctM8osXczoU/U1RN90M2ZNw+Ea4UUDdz+RvUoGWJx97k7wQHYO2C
	 X4Flx468Pz4sCgZiIVPI7Ome4e5ten7LbMhb0A6++CBouGuQ1kzWVINAp0upLaiDVKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vC+ds6zmEF+htweMHlLTMM6DEB5ACNHjwU4xbM8uobg=;
	b=5dsc5SK5VVsvTaLDqLbLgd02oJPd5RslTLLXMncJCXRcDJQ/Q8+NlF8PamJoEo93jbqk
	 QSf93qF7nD9ckWURI6jS4FFgYcRyS7oSfT/k8oOAGvwSEF0JB6bNRgUc4I/d1Heizaar5
	 TatJopFx7SkYmQjgehkgcgFuf2nF8NUwHdbfo2fETRkqO1bU2wX5Rmz+NWFfHFPOL7+BY
	 3CaC0lrpDtoUomIBI3/Cr3FSG6ssBPYDQ7g7ExBhSiL5OD3O0CPngNaNNiymwVnsUefiz
	 zlrB2C4wE8HQXDJQ+Lj44qwBgxztzXkWwNhNJNnbc5wul4puM8DjGu0YKWbp/W/kFtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AO2XuVmb;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48870606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48870606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AO2XuVmb
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94960131b30so76039285a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797513904; x=1798118704; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vC+ds6zmEF+htweMHlLTMM6DEB5ACNHjwU4xbM8uobg=;
        b=AO2XuVmbek4lPcipp5uCSOWRjMzDjyiSZPwtMKaZ76vn/SsmVroX7t465W5wjOCh9/
         P01roGfkbwv+/zYMeJmjNpgpp/omMWUiSTs3bdZwwnxtlHuC7AcpAWP6XClLrzEPoNqN
         QWXWfwg8UCf3vaxn8Bm7Tm/qIHLt1SQr08BuhRSnVZ0NBLx9VvfAm7yZsRP4SHScVQJv
         IU7yGsXAuh3VVPMCsk4+QBfnRQXl3UuCzAwOuDjoPT/gR/zBsUhlfB+3hmcNCUUf2ADs
         BaPIeTu7EbfDK4uZzgda7ajBM425LSnjhagNRAJcqlIliimopLh2giWNl4ms1OF5d4TQ
         yxEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797513904; x=1798118704;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vC+ds6zmEF+htweMHlLTMM6DEB5ACNHjwU4xbM8uobg=;
        b=GkYNsPBp6cWDxEva1XXCB8X6JAnWKKl6WxKQfzMecf6SDYW3hb7pZrMlhOLPvsexM4
         zPLjlJLA3QYw8x/6WOgOpxULq8ZpGuUnfOAPKyR84AFVqpmVciAUI3wv86qbXPaomq4m
         jhlShHnny7AWQDnx/CYoE1U4S+nnDOzyYBjSSRNqhSQqJwKnGn0elOCl97aztjab4G8X
         dw92HLuNl/Q+yZUnF6eNhBqcBdpsw/Pwi44rzFdhGXGQjIk0c+inRsF8CsaO/8HhHdQc
         wxE/OjkgMhWNeo+cZh7N1RE5Fv190ZlpT61lfzXEbB2rq/hVOg4aP7jWfcpEIGdOIL8u
         JvMw==
X-Forwarded-Encrypted: i=1; AL+hErFX1pAjRnyRM+L8BVcrIC/Ng1QIi8DikMe2MeRE7ldaW/EDd6k0BHg55krSjUevHS8TCtbb7sk0B/GpMzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWkjiNb9R8FFgi6O0L83jqAGcj6OCRV9qRxPOkANypNziHILRM
	TLnekD0Dwxoc6sIrZtKGomjNUucMRK622sV6YOrDFrz8xwg6OgrETlqh
X-Gm-Gg: AZFdTZdSt6O5bRTkSne/n01XX4zPUoDuuJHICbl1I1tOtQVGz9VuK8AUl4dqzw0ejBb
	brOBjNeVY5ieV/9duHj0U1ef0Org7/dbKoFv+viBm+rv/rWTWsFn0i7+uA+rr7D6mibqhhgBfl6
	HwQfdFFIcU03OD93b/FcrCOq2a9SIT+fgN2sDU0hvVcY14SqBNsCg2D2i3fRRED64bw/G8YbGCx
	P6ifk2LiaxfBPIRvBtzSm1ZxGZiURsAf8vrDzpM6v9eRsjION0O0epo1BCHIsw0fwsQl64WSCIg
	kWgpUhOGihns4dSdeG/MlCm0XWUVheLwxp01AtbXS4Dp/Q3FYQwT6h1011xZnmTgk4pjyC+wfJd
	3V2MyC5X7LHl2ruoQ5sEXB4KYswBToDk7PuQfZ6Z283kvTdYYe8smrdMT1y//f6/lpLaed/Edq0
	yc1sb8DvKMrOpPK+/90TCmJut525EhhVpdnbp6//5WEYE8UcskulZ/4miqR5Vw3cAD+/HstJLsr
	rfCouYD5tekDx+4bn+ZlPen0ffvnTeqnUqBGZU4DZFGLoz6aj8JbuBU5UCDwJYy2SkYVLXO9zQb
	+/EOkzej4+Uen/jPud9Yz9W1xtUv/s0hYNI5Njn+ueH4H3c9n409pFjGozoa8ExG6dvGAXiTHy5
	cY0ZDHqE=
X-Received: by 2002:a05:620a:1b9b:b0:93f:735:6c83 with SMTP id af79cd13be357-94f120f3f50mr271913685a.56.1797513902582;
        Thu, 17 Dec 2026 05:25:02 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:70::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f7a35b1sm410190585a.43.2026.12.17.05.25.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:25:02 -0800 (PST)
Date: Thu, 17 Dec 2026 05:25:01 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH 5/6] mm/memory-tiers: mark the access-time mode read
Message-ID: <20261217124932.500509-14-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-5-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:41AM -0500, Gregory Price (Meta) wrote:
> Toggling kernel.numa_balancing while a task takes NUMA hint faults lets
> folio_use_access_time() race with the sysctl update:
> 
>     CPU 1                           CPU 2
>     numa_migrate_check()            sysctl_numa_balancing()
>       folio_use_access_time()         write mode
>         read mode
> 
> KCSAN reports:
> 
>     BUG: KCSAN: data-race in folio_use_access_time+0x28/0x110
> 
>      folio_use_access_time+0x28/0x110
>      numa_migrate_check+0x1a0/0x300
>      __handle_mm_fault+0x958/0x1ec0
>      handle_mm_fault+0x178/0x3f0
>      do_user_addr_fault+0x216/0x680
>      exc_page_fault+0x6c/0x150
>      asm_exc_page_fault+0x26/0x30
> 
>     value changed: 0x00000003 -> 0x00000001

I was able to reproduce this in a VM by flipping kernel.numa_balancing
between 1 and 3 in a tight loop while another process took NUMA hint
faults with fast scanning, which gave 10 reports in folio_use_acces_time
in a 60-second window. With this patch the reports disappeared.

> Use READ_ONCE() for the mode test and WRITE_ONCE() for the sysctl store.
> The test needs a single mode value, not ordering against another field.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-1857714f-15f3-4df1-94d1-d4bc147052ca
> Fixes: 33024536bafd ("memory tiering: hot page selection with hint page fault latency")
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Not to be all "this isn't caused by your patch but I found
another bug"... but  I did run into the same data race in
folio_can_map_prot_numa() with the same value changed: 0x3 -> 0x1
warning as well. Maybe we can fold that into here as well?

Thanks!

> ---
>  kernel/sched/core.c | 2 +-
>  mm/memory-tiers.c   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 514c4b529024..d263c35bac59 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -4762,7 +4762,7 @@ static int sysctl_numa_balancing(const struct ctl_table *table, int write,
>  		if (!(sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
>  		    (state & NUMA_BALANCING_MEMORY_TIERING))
>  			reset_memory_tiering();
> -		sysctl_numa_balancing_mode = state;
> +		WRITE_ONCE(sysctl_numa_balancing_mode, state);
>  		__set_numabalancing_state(state);
>  	}
>  	return err;
> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index 72a2e6841ff1..227c5053e515 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c
> @@ -64,7 +64,7 @@ static const struct bus_type memory_tier_subsys = {
>   */
>  bool folio_use_access_time(struct folio *folio)
>  {
> -	return (sysctl_numa_balancing_mode & NUMA_BALANCING_MEMORY_TIERING) &&
> +	return (READ_ONCE(sysctl_numa_balancing_mode) & NUMA_BALANCING_MEMORY_TIERING) &&
>  	       !node_is_toptier(folio_nid(folio));
>  }
>  #endif
> 
> -- 
> 2.56.1
> 
