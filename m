Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511563;
	b=DU28CJED4c3DTt9hdDa2zhHIHmFPB7ogRJjGQGH2T+G83VYxolpWegtJ0T2O5xJpeOXz
	 51ZIi22Y1waqkCU1OWiq61XcDYj9WTCi4Gtc7IijcgTzMKT0y1uz8tdGIatx9pvJaNn9v
	 fKfULGU8WImaecZSnGEayKavbdkyHODAAO4I9HwvBubBXyQwl5Rm2HVUKGjkG4y8sKwyZ
	 S7pPCYPejeSkD9p0YTRXx5p/E/xzrS/etBvtyc4Xew6xCJCH8O7uxmvIFJbk8dOgrTDZa
	 qYr1XdQOUnfYW/ZejxikZYeKJF4cPIDCeEqty8yTWh5vdsV3+GbWfNJwiCc/pdwFDPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
	b=t3HzD0Jn47LEDPp+pWcniWlQKkGo8bZn37v7maYNTgeuOOUqh69SQZIFSz8w91y1/gL6
	 qDgnVvCf1zRmKUrqpqYkMEhRKiwbfOz0PSHKIfiO6kLoc8Do2ftGgv4siDyDP4B80P6Dz
	 5nDsTbjrT99Q6rQqxxszN+N8aI0jLcUQhgTDdHOLJV4nICcv9/VgQJYJEHaLQxMWW2kkU
	 0bl37f9kYC4VZsPC8eXRROX1c65CiyxgLHVhChSLbRfPqpyngStEklN91SBNesYYQ7ejs
	 s3597mb3OyvH3A+wG39U9AY9gjX0LYBn9KlKQL0OyQ/zp0DxGVWDzkiyVRGGjTzuhkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxS6hURx;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E75606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E75606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxS6hURx
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-949dcf80821so78286785a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511562; x=1798116362; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
        b=gxS6hURxgpD5tHHse13DW9e36IdZXt6ZU/CwxKabNCz/3n7KtxN6HeKGb24UvsG6y4
         webMeaHCUvmln+mewvtWrUKcn8bMEY7mBKFrNd4qxZtt4iuJynE6xqXEG4FpNTTMZ7mh
         KEXLZQLIS6N+sDifjPkPkfXOau/+74cyjpTkYH4Lvcvq9o/ENajkveVjSX5mIHNCyEBf
         tHOxOPQZLdTePm3/60Yp6LRPVaXWr7nUsfA/sMFTTtFXvuKOp0PgAYe79wDvy5kBPujz
         Wsf3ut3Y+6xUeNh+VhshdcgEAS5ZlXdnU3KVWvFlpMm9mnLTP7fXKrkcDIIUdQE3nmZ/
         4WxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511562; x=1798116362;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
        b=zMrV2nfUsKxVqRyfN96xbJiUvnEbuq70hVlFkFCkTlTK30nktJWErwOQUfr0KqtzkK
         9ey1xttCnI3QB0QDOB6fDwxj3Hl/XCNS4sBq3Zu3F/UdV1gMXg2L6zk+p5U6BAbABkN1
         aNqEYsTNFlDwvOFhgOeKXCfovNsjuOQZwWhKHAUlFg2Js4w11u0w0Srdv9KPM4aIHl2a
         JBa8Q8TxQsBxF/fmpseqknEvneZIrO42i5JBtYGIcB1Unusw1Rft40UITZ8finN7ucVT
         8xoqfsnno4lLiIWmV7ZfcFAsMGyLo2pKwReeNEqisBALvPSU7kKxepSyOhw12xwQWKv+
         E3LA==
X-Forwarded-Encrypted: i=1; AL+hErExyuroIfxqE/GnjEjDFJXGM87codGcgzyu7ZJxcIf9jTZQPVfpm2qfVa8vNjRdB/+Xfsm8bryTR5iaHuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjHEPBYI0hMI5GXHJFEOnoXQeohMBOgER4ENxs2sdoz5FQoPyq
	Du/6qXza1hPrGC5+fo8zJtUpKxXRIRQQ5nrQRAwEXfImJH92/vLBkmdU
X-Gm-Gg: AZFdTZchS7ZkCXcXxAVYFfPFMIABzpzwfqgV/NpvdHFn+3d/Y7iDINzuog0FP3JPGht
	gNHdvN+1L3wJwM5f4NQFhvJgskDypocoE64KaVoqBFlzOOVKGPH6afbYz8pjFV0BTzHvCMBVZAT
	IMFVmK9/6AQULajwsvc0IjELdXb3tNtZqi2VOb9IwKbClVUCnRSxYW6YIB8VbCZhotDEbQkSkwO
	s2MpCMKAoAYslVHotE7pMfOFIKegH6fbD66eZ62o9jCldx3IAtmMZ4azL8wSST8MXMY6lJT+B7s
	cwY+K7oq1/bvASjA/UjVTdL/t8BDk9cyX7RPesFEa0f7KvFGDSOlgQVhanBELc2XJn9shP+pLSt
	vsaemKN+b7ufqN9csfHV58qkuTJUTze9Dq+vTwtZWZUCIHXwEiSeeG6QX8m+MV7FiECkVkD19WJ
	BaR+F58/mgdnv3EONvNK4iwEzstG93MzpkKfqeeYn19ggCIeahlQBrjwUTJgzGBxngP9BZBC6E1
	SgFJhnsjqIJICsD5aHRJARAgwBHhKw/fy6OP8ZS3GQ7O+VrJm3DamKBjQfC36USswlkzF9IwTCb
	V+WUZAJaTPJVhQPnA2uZlGvTVKetgQK56cBXp/8Eb4z0tCF6/IiY/izfW7rWe1j6gnwisHJeLHV
	bCxhdTQ==
X-Received: by 2002:a05:620a:a705:b0:93e:f97f:f245 with SMTP id af79cd13be357-94f122e60ebmr191072985a.30.1797511561721;
        Thu, 17 Dec 2026 04:46:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm406375585a.24.2026.12.17.04.46.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:46:01 -0800 (PST)
Date: Thu, 17 Dec 2026 04:46:00 -0800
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
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 3/6] mm/memory-tiers: set the node bit after creating its
 tier
Message-ID: <20261217124417.500509-12-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:39AM -0500, Gregory Price (Meta) wrote:
> If tier creation fails during memory hot-add and that node is offlined,
> a tier created for another node of the same memory type includes the
> failed node in its sysfs nodelist. It remains registered after its last
> online node is offlined.
> 
> This requires a new tier and an allocation or registration failure.
> 
> Set the memory-type node bit only after tier creation succeeds, under
> memory_tier_lock and before publishing pgdat->memtier, so failure leaves
> no stale membership.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-c0ebdd0f-eb2d-480f-91e1-a7d5f1954223
> Fixes: 992bf77591cb ("mm/demotion: add support for explicit memory tiers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Reproduced this in a VM by creating a tier with two memoryless nodes
(but still giving them slower memory type the way dax/kmem does)
and failslab to fail the tier allocation. Without this patch the tier
created remained in the nodelist and the tier remained active when the
other successfully created tier went offline. The tier works as intended
with this fix.

Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/memory-tiers.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index 8eda313cf619..72a2e6841ff1 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c
> @@ -565,10 +565,12 @@ static struct memory_tier *set_node_memory_tier(int node)
>  	__init_node_memory_type(node, memtype);
>  
>  	memtype = node_memory_types[node].memtype;
> -	node_set(node, memtype->nodes);
>  	memtier = find_create_memory_tier(memtype);
> -	if (!IS_ERR(memtier))
> -		rcu_assign_pointer(pgdat->memtier, memtier);
> +	if (IS_ERR(memtier))
> +		return memtier;
> +
> +	node_set(node, memtype->nodes);
> +	rcu_assign_pointer(pgdat->memtier, memtier);
>  	return memtier;
>  }
>  
> 
> -- 
> 2.56.1
> 
