Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681112;
	b=FPF7RkWpJnRdSkTv+WzIs49r+CAReHvnIblZjm2qdklxX2lqF8jXhKQ3DenQZW5IskJL
	 R6ceZWZl0fuLLbWxNwW/eIWhGJRaPefrmoMTXrSaQx8s+k6X5Gfp83k0HrbKM0gDQLIfv
	 XU5bySPwzU5WP89k13ZZrXA9TX23e3n5C7nwnIAOWrecpbdDkwy5OeWzciDatyRsaXA/m
	 53mb5NHZOHPR7vf08mWAV8Tg9i6jhXdJraNBXa8GBav+HScaiBJIIhIKrJL6u+1yoONZi
	 MQ7KUkL3GKpKEsjhAABrPJbeKsH6I+P9iuzuR5NzgtqUMJI7D+RcLi69lhKoFAZO38w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681112;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:In-Reply-To:
	 References:Subject;
	bh=qCCMYJoCxpf0W0u6aHzXZ3Aziqg1HDG7jE1argGHAuA=;
	b=iFckOSLRsNtLPIEsWBsjrdplWETmvt3+vV7wBM9vrrH5m+4rdnHXbW7542+h1YSqgK4M
	 fP+0Q1XavJb7z2YoOvYVlOt+LgNIGWdfN7pJ4p3FJ6f+A6cxu/l/nV3VIjbb+URTLoVFf
	 6JQcb/jqnK014D4az+99KQDVAiRYe1LFwTMXjGjINr3o1cVL1PhyClYj3ap77dwuSlnsM
	 /TFVbbYRxqBIY7qlYt5mv2ohJjuVarnTsrrtD9lr6uj8kKo/qwrqP5361ialuPEMYbwiS
	 Qd5Fx0UiLVLU745UWndj70CBWykXDh22TyDhizNXMNrKwiCIu+XjtESuEtlsB+72nEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xjKo0G9v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E902606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=xjKo0G9v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5791F008B5;
	Thu, 31 Dec 2026 01:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681111;
	bh=qCCMYJoCxpf0W0u6aHzXZ3Aziqg1HDG7jE1argGHAuA=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=xjKo0G9vIVrbbGJYFf3h0Ts2r8kT0OLrLthLJaEfMgRX2IC4HMKMXjF+g6a/1OZxk
	 ugXHtM/roogza6jexWFPTm5D/uzGx1794HqHlr4eP7dqvzbPumrpVNS7uaBI+EIFPU
	 YYFiyc10YjlxBk3EIFf+/GIj7T8+DOx5Il9DGWMQ=
Date: Wed, 30 Dec 2026 17:38:31 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 Robert Kolchmeyer <rkolchmeyer@google.com>, Roman Gushchin <roman@kernel.org>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.4@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 4/4] mm/memcontrol: scale the memory.high delay cap with the charge size
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On a 64K kernel a task faulting in 16MB of anonymous memory took 45
seconds with four-page charge batches, up from eight seconds with 64-page
batches.  The cgroup had memory.high=8M, memory.max=50M and no swap.  With
memory.high=max both runs took about 13ms.

calculate_high_delay() scales the delay by the number of pages charged,
but the two-second cap applies to each sleep.  Once the task is far enough
over memory.high, it can sleep for two seconds every four pages instead of
every 64 pages.  The task can return to userspace and be throttled after
each fault that refills the stock.

Scale the cap in proportion to the number of pages charged, up to the
existing two seconds for 64 pages.  Use a full stock batch as the minimum
when the charge succeeds only after retrying with the exact page count. 
This preserves the existing cap on 4K kernels.

This also applies to the combined memory.high and memory.swap.high delay. 
It leaves the threshold for skipping short sleeps alone.

Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Roman Gushchin <roman@kernel.org>
---
Testing on 72-CPU emulated arm64 with 64K pages:
The intermediate kernel differed from the complete kernel only by
this patch.  With memory.high=8M, memory.max=50M, swap.max=0 and
16 MiB of anonymous faults, elapsed time was 39,256 ms before
this patch and 3,928 ms after it.  The longest fault fell from
2016 ms to 133 ms; these were single uninstrumented runs.
With memory.high and memory.swap.high active, elapsed time fell
from 133,448 ms to 8,863 ms.  The 9 MiB modest-overage test was
235 ms on both kernels.  An exact-charge fallback completed on
both.  On 4K-page x86 controls, the high-limit run was 65,085 ms
before the stack and 63,033 ms after it.

The minimum sleep threshold remains unchanged.  This patch does
not repair insufficient throttling at small overages.

 mm/memcontrol.c |   14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

--- a/mm/memcontrol.c~mm-memcontrol-scale-the-memoryhigh-delay-cap-with-the-charge-size
+++ a/mm/memcontrol.c
@@ -2673,6 +2673,7 @@ static u64 calculate_high_delay(unsigned
 void __mem_cgroup_handle_over_high(gfp_t gfp_mask)
 {
 	u64 penalty_jiffies;
+	unsigned int batch;
 	unsigned long pflags;
 	unsigned long nr_reclaimed;
 	unsigned int nr_pages = current->memcg_nr_pages_over_high;
@@ -2719,11 +2720,16 @@ retry_reclaim:
 						swap_find_max_overage(memcg));
 
 	/*
-	 * Clamp the max delay per usermode return so as to still keep the
-	 * application moving forwards and also permit diagnostics, albeit
-	 * extremely slowly.
+	 * A task can sleep on each stock refill.  With smaller stocks,
+	 * charging MEMCG_CHARGE_BATCH pages can incur several sleeps.
+	 * Scale their cap just as we scale the delay, allowing at least
+	 * one stock refill for a charge that bypassed batching.
 	 */
-	penalty_jiffies = min(penalty_jiffies, MEMCG_MAX_HIGH_DELAY_JIFFIES);
+	batch = clamp_t(unsigned int, nr_pages, MEMCG_STOCK_HIGH,
+			MEMCG_CHARGE_BATCH);
+	penalty_jiffies = min_t(u64, penalty_jiffies,
+				DIV_ROUND_UP(MEMCG_MAX_HIGH_DELAY_JIFFIES * batch,
+					     MEMCG_CHARGE_BATCH));
 
 	/*
 	 * Don't sleep if the amount of jiffies this memcg owes us is so low
_
