Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681106;
	b=CXOPR1EC3Lc0OMW71I8QKWwnkIIFOv0ArVdVXXM25UtU6E5VTuqoX6c+pq+y6L/+Nuz0
	 Mzb4iZpp1b9wokgwyrYqhEPz+QlBkvasHhcnIIzOvLiZm0gDOqObePBhaXUElbRW/AkIY
	 jnrKCTuiRV5qsD0alUnztU/Y6zRqCobnrjqsNtFQ2mJ9HFyEvTAqU/Kf0wLKwvmGSLeOe
	 QmNXgEKeaQeqdp8F4+ERljjTHesShClyrYdgnbXTzg+aDhcwL1cZkjYQgQ5+GkB/OP4wA
	 PwjRUD4TfwITC1JFa7w8fKOmIm+R0ko6cqmKtGdAxQHqQSKDnJHNXxDBksHdiCeQirA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681106;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:In-Reply-To:
	 References:Subject;
	bh=EzEu5EmvkAEcWZCwV2bpKeAYm0UrnDj5CgPglN3jILs=;
	b=Wo1WiwzqCxD4UAabJA/ztTepg+aiIIU/YzKk8YaoOWPbUqLIBpzprhS78Vzeg+CyFgxS
	 Z5YukwbnOtMtlxKTl5eScSxciO/j3b3s0zUFT813dYQ/w3xndslF7/wIEJQSrrI+ixjf3
	 qkAPjPzTtVIRT0OYvVsLtWMkenIzt4eyFmamkl2q+MG3nC4cjwzWU84N9mEbrHKI+pZW7
	 x2+T9z9DMSn2RUEqh17wrRTVb3F4CXSwM5TltptrTBepUu/kT0q+bFOH7I3xFTAgNUxr2
	 Eromg5oDkurZwg7Wsep16kvWUCDwng1xs1ZkhyAD1RXUbuRcgBFHLqc860g7/HJEMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mE7lDTSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD10606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=mE7lDTSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43EA51F000E7;
	Thu, 31 Dec 2026 01:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681106;
	bh=EzEu5EmvkAEcWZCwV2bpKeAYm0UrnDj5CgPglN3jILs=;
	h=Date:To:Cc:From:In-Reply-To:References:Subject;
	b=mE7lDTSOsN6WB8/L7cm02JwOXgAKC0Iia8rJYGk6+w/YOXG3GJfEbR1m+3cApyjmE
	 cVpqOT73wSwrEeXvX2m7uEA3T+ttcq8QmI3d0LYqhI/0gADXPMlo5MIOaMAMlq2NDc
	 DUQEswrGFgj3WlbNaHUUfy0x4+Bia6JoVG1HX2lM=
Date: Wed, 30 Dec 2026 17:38:25 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Muchun Song <muchun.song@linux.dev>, Roman Gushchin <roman@kernel.org>,
 Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.2@linux-foundation.org>
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 2/4] memcg: make memcg_wq WQ_MEM_RECLAIM
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

From: Michal Hocko <mhocko@suse.com>

memcg_wq is used to drain pcp cache charges. This is called also from
the charge path which is a deep callpath of memory allocation and we
are going to wait that draining work so we shouldn't go through a system
wide WQ but rather use WQ_MEM_RECLAIM to avoid any dependencies.

Link: https://patch.msgid.link/20261230095927.237372-2-mhocko@kernel.org
Signed-off-by: Michal Hocko <mhocko@suse.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Roman Gushchin <roman@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>

 mm/memcontrol.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/memcontrol.c~memcg-make-memcg_wq-wq_mem_reclaim
+++ a/mm/memcontrol.c
@@ -6033,7 +6033,7 @@ int __init mem_cgroup_init(void)
 	cpuhp_setup_state_nocalls(CPUHP_MM_MEMCQ_DEAD, "mm/memctrl:dead", NULL,
 				  memcg_hotplug_cpu_dead);
 
-	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU, 0);
+	memcg_wq = alloc_workqueue("memcg", WQ_PERCPU|WQ_MEM_RECLAIM, 0);
 	WARN_ON(!memcg_wq);
 
 	for_each_possible_cpu(cpu) {
_
