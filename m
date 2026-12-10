Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872599;
	b=dTY4u4wmSVfzKd1G4ZaCkjgq25polu0j8M1XzRh+TZ7sw9hIeave8sxQ1EQM0KSIto6L
	 233xla6b920OO6Z94eZUNV5vDyYlV8Azo4RjpqGpyBdOEDxOqbzf06LZmEKLMLXELuTES
	 K4OP8AU6la+9wgJKC/O1PcCF42CqzOaMZA1x6F+RBVW/upR0UJslsMzN5W6zIqXJI+ktl
	 RO+sz+b9k7BTf9NH0l+fWMLDLUaVtoKPgUWGpEPUNJNOV6YFb1D1PPgTI43tJgormVxw/
	 8yxXxbFkyJBF14snYRFucjgCrV32CNKkPY46230NUNUj8o3ee2LsZLOQUu6eabpHXmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872599;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:User-Agent:
	 MIME-Version:Content-Type;
	bh=yNXqPAxKuMziKxx8tZvoFgKvAA+p085Mj5p2xu8reJ4=;
	b=ijQOcah1XhJyQNTZuUzmeZumOTx9gQ4xWk7ewvJ3C5VLVv7SE8pCnS/PaNKK0V0p01Vj
	 qYvQPjPZh/jRnv4rdIr95+Nm+qpv7wTsprcowcE+IE/TijvTgPR4F8PRzTAekwFKcl0eU
	 MLq9jmCFFN69p9p7Vrsb89zQUcpo5oSLNzkfMii4naiw42YkZ/uJAKRKJMC5U25hwKDjz
	 c9Im4HP71J4r3ZPgYWFhvjo/6bwU7L+GyCC1SSoN0Asr1j6peijgjLLqW5lj1gVNnvFLL
	 W6Bs3ybt0Y9RvQ//VqikIms8DY4e6sQJ1PKLraxKeD29wMuK25jlDMy3e7iED+tZ1QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NQT+SVJK;
	arc=none smtp.remote-ip=115.124.30.101
Received: from out30-101.freemail.mail.aliyun.com (out30-101.freemail.mail.aliyun.com [115.124.30.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87895606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87895606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=NQT+SVJK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796872590; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=yNXqPAxKuMziKxx8tZvoFgKvAA+p085Mj5p2xu8reJ4=;
	b=NQT+SVJKgN0xSTFiM5efibNa2tHDWmGfxAywwVtLjylIYUqsi8VJZ5bvjTiXiFhpE0/Tg8OcMnSv/oVNibkMdoNVIzW1YPvpqF/1WHZOUfnA2r1QDMM4KJt3sB0wkREB10qOCkUtJaVwT2k0xUcNIhXPZtZ4wwMn9UEDKy9jZI8=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=ying.huang@linux.alibaba.com;NM=1;PH=DS;RN=21;SR=0;TI=SMTPD_---0XGvM2JH_1796872587;
Received: from DESKTOP-5N7EMDA(mailfrom:ying.huang@linux.alibaba.com fp:SMTPD_---0XGvM2JH_1796872587 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 11:16:28 +0800
From: "Huang, Ying" <ying.huang@linux.alibaba.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>,  Johannes Weiner
 <hannes@cmpxchg.org>,  Dave Hansen <dave.hansen@linux.intel.com>,  Andrew
 Morton <akpm@linux-foundation.org>,  Michal Hocko <mhocko@kernel.org>,
  Shakeel Butt <shakeel.butt@linux.dev>,  Qi Zheng <qi.zheng@linux.dev>,
  David Hildenbrand <david@kernel.org>,  Zi Yan <ziy@nvidia.com>,  Rakie
 Kim <rakie.kim@sk.com>,  Kairui Song <kasong@tencent.com>,  Barry Song
 <baohua@kernel.org>,  Axel Rasmussen <axelrasmussen@google.com>,  Yuanchu
 Xie <yuanchu@google.com>,  Wei Xu <weixugc@google.com>,  Baoquan He
 <baoquan.he@linux.dev>,  Baolin Wang <baolin.wang@linux.alibaba.com>,
  linux-mm@kvack.org,  linux-kernel@vger.kernel.org,  kernel-team@meta.com
Subject: Re: [RFC PATCH 1/2] mm/memory-tiers: move pgdat_free_space_enough()
 out of the scheduler
In-Reply-To: <179685702971.3270528.10469465011601788209.b4-reply@b4> (Gregory
	Price's message of "Wed, 09 Dec 2026 17:57:09 -0500")
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
	<20261130215258.2202513-2-joshua.hahnjy@gmail.com>
	<179685702971.3270528.10469465011601788209.b4-reply@b4>
Date: Thu, 10 Dec 2026 11:16:25 +0800
Message-ID: <87o6at7rli.fsf@DESKTOP-5N7EMDA>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ascii

"Gregory Price (Meta)" <gourry@gourry.net> writes:

> On 2026-11-30 13:52 -0800, Joshua Hahn wrote:
>> pgdat_free_space_enough() decides when a top tier node has enough free
>> memory that NUMA balancing promotes slow memory pages without applying
>> the hot threshold. It is a memory tiering policy, but it lives in
>> kernel/sched/fair.c as a static helper, so mm cannot use it.
>> 
>> Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
>> next to node_is_toptier(), with a stub that returns false when
>> !CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATION,
>> so its caller always gets the real function.
>> 
>> The next patch uses it in reclaim, so that memcg limit reclaim and
>> promotion share one definition of a top tier node with room.
>> 
>> No functional changes intended.
>> 
>> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
>
>
> Debating whether we should just rename this to something like
>
>   node_above_promo_wmark()
>
> or something.  "free space enough" is not very descriptive

Or something like should_skip_rate_limit()?

---
Best Regards,
Huang, Ying
