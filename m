Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.127
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247976;
	b=N3xCKcEm/3NJ5q2afTMs27ub5BB0+lGmxpc2nujv7/hSrTlgm61dEGhn/LwhWeuUgnO+
	 T7rU6FD1Vhpuhc5GYWXu4Yai3grQAuJgSyAGRWeGfmoOsNDNNunngt3/vdQOsrPHY90pK
	 6yyspcEqwnBLSI8tdQsTUmSioK4kIPBDZL7+0WQ0T2Km4fR8RM9to4pZG3e7z7y9+A1N+
	 o+2pJLOpnQY9Ct2zU26bFovMc8fWmNiycZDj/n+2uwkb/ykUaWOm3CI3vOvmF2edhbKEN
	 6598CZhzd6vucI9/J1mWS5jiMp9z8h2RPGwSN8EOsT/Ojb4S7KHHGFE25l65d4lWpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247976;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=T6yQVevPpAvg+/Z/2rJ2OPGwk8QbnKrQEssrNmUASsk=;
	b=2Efm1FEAOSJuT+MUazc+EHDhJ+2q6ntFYXgV68CClwP38SwaH3UoQDbrAtgu7KnUzvTN
	 FNDC6+qL25OE8oV6pb/6y7vcjf2xU8c7XUK/gUbX7mcNucs2bd26m/faFaSoh14Hs/Wen
	 aGKjxOKfdJEB7+NfloDminzcSiz/TGcd3blyAoRFECNoIW9Z0aELih8eGQJjkVZbsI+eI
	 NrZ8aSRHUB+0D3sCaexR0Jv/5DnlXgzrOk1ZiAEVH3P/v7TipXv9zysd9NtCkTDr0O3z7
	 Rswnw13ekrGYWUjOHJ4ER4SwS2qMuz6E1ZUCJL2YUMfbfmEgMc9WhoTCkhewaV9ls9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OK5pXsIa;
	arc=none smtp.remote-ip=95.215.58.127
Received: from mta1.migadu.com (out-127.mta1.migadu.com [95.215.58.127])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29789606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29789606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OK5pXsIa
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6zNEQ5gVpB/Xni+wYt8auh5+/TxN3kL1IdiY+mSoXQI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797247973; v=1; x=1797852773;
 b=OK5pXsIaVSLWhnwbiAb9tQ7KqbaBeCAhAOWzVXSCHGwvPqJ/t26R9W5k0eZnrvj1OqJzXUGY
 zlgWfT1vnwRuNyuwa55OkH6I3DZq6faK1zue18CU3PVwvIShUMnPasNLWvV0PoKo6KbKzR0RkWv
 HBFUC8OVejLk20e2tVo/mBtw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 198ec249696e5e7c;
	Mon, 14 Dec 2026 11:32:52 +0000
X-Mizu-Trace-ID: 198ec249696e5e7c
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Date: Mon, 14 Dec 2026 19:32:36 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>,
 "Harry Yoo (Meta)" <harry@kernel.org>,
 cgroups@vger.kernel.org,
 linux-mm@kvack.org,
 linux-kernel@vger.kernel.org,
 Tejun Heo <tj@kernel.org>,
 =?utf-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
 Hui Zhu <hui.zhu@linux.dev>,
 kernel-team@meta.com
Content-Transfer-Encoding: 7bit
Message-Id: <1F3CA818-1503-41CC-A85F-61298CAA0AA8@linux.dev>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
To: Chris Down <chris@chrisdown.name>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Dec 14, 2026, at 03:26, Chris Down <chris@chrisdown.name> wrote:
> 
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
> 
>    BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
> 
>    write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>     css_killed_work_fn+0x76/0x320
>     process_one_work+0x59c/0xc50
> 
>    read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>     mod_memcg_state.part.0+0x66/0x460
>     uncharge_batch+0x17d/0x2d0
>     __mem_cgroup_uncharge+0x64/0x90
>     __folio_put+0x12f/0x220
>     anon_pipe_put_page+0x15e/0x170
>     anon_pipe_read+0x2b6/0x6c0
> 
>    value changed: 0x00000012 -> 0x00000014
> 
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
> 
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

