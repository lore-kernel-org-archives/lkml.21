Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797249512;
	b=jkJrvgsfg3NpHWaZfpFxD7N3RiuWo86DXU9JhMjFdrTUdTK19m/7UsdCGNDvm93jRJIM
	 RnIRxHGwjDnDqE65NTpEcEo2w/QVcTiapm3dpqkzL3UYLN9873jLipxtzIcsivyXAs2MF
	 8L/BkVAjuTjPodLH991v9kHNJ0PTCSrbkYjMa6HMo+KajRUzboPO3bt09yqo68ocilPXW
	 JGM8tSQCxGQTogdGSvO2ll5Q8LDbHeBU3eOnClXMl8EA9O8VmRR0e7v7tTXWwhgeypFA2
	 PP4ekhC/s4jjce4Kqe0DFPPGyP7PPl+L2m5TmIDQQRn6HjlCL67UeBTqbOEZfZeXpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249512;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cajPuOExQmeF+7FEsJYP3FOUdsle+J5Rxb3+UW/T3MM=;
	b=1Ttch225Uo299Zf29UUmUY9lBjkMJHZNpWgs11pzwwGI6Ob7LM4U7+YtOwZnDyD1A5RS
	 W7hCOu0iu5IWzXfm1dCl2VX0X9ciam15BrtGdM745f/709K+VNEBsi7kgjhV4ancnbjFg
	 5/JFUX+4g5I3PO2CWYL5Bx0tLlzEt4xVPwuNJnzl8cThMAWBwXuigl3rUI4dj99maaMT4
	 1vHx/NJ67kRB/BpOsPnwPC3eBjC4rmxSuSkNQJwowxKVe2ykeBhCAQyhrbDAxtKRirL8u
	 xZGceuvN5lkhG38FfPff8ak5Gkme6vS5Quo9dHgyNtbul3WqofzKkRrNN6s6yKtwnwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SaU0emuq;
	arc=none smtp.remote-ip=91.218.175.237
Received: from mta0.migadu.com (out-237.mta0.migadu.com [91.218.175.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F62606A331
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F62606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SaU0emuq
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7mflA0nPhBUrJoQBr1vMdP5Si/DJ9KK7atRo4OeTgWc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797249508; v=1; x=1797854308;
 b=SaU0emuq84Dbo3vZJihUwaHNwCzZtU/fErae6T4d8LjAiF0d6FEXHRwaDqrd2s75VVeZ44Q/
 uVrYV9HppX2+OCxFfHXCa2vX0JJMddl9ocL1E0D9wPyAvbG0JDzT5hZVDC2YAFFOyxRiMzPMvbp
 +FKdHapHgvyOH1i1d8rEta5A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ff17543c1cbb7540;
	Mon, 14 Dec 2026 11:58:28 +0000
X-Mizu-Trace-ID: ff17543c1cbb7540
X-Migadu-Flow: FLOW_OUT
Message-ID: <a2c87ad1-7efc-41ee-8587-7cfbc01befce@linux.dev>
Date: Mon, 14 Dec 2026 19:58:20 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (macOS/Intel)
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
To: Chris Down <chris@chrisdown.name>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman.gushchin@linux.dev>,
 Shakeel Butt <shakeel.butt@linux.dev>, Muchun Song <muchun.song@linux.dev>,
 "Harry Yoo (Meta)" <harry@kernel.org>, cgroups@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Tejun Heo <tj@kernel.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, kernel-team@meta.com
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Content-Language: en-US
From: Hui Zhu <hui.zhu@linux.dev>
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


2026/12/14 03:26, Chris Down:
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
>
>      BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
>
>      write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>       css_killed_work_fn+0x76/0x320
>       process_one_work+0x59c/0xc50
>
>      read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>       mod_memcg_state.part.0+0x66/0x460
>       uncharge_batch+0x17d/0x2d0
>       __mem_cgroup_uncharge+0x64/0x90
>       __folio_put+0x12f/0x220
>       anon_pipe_put_page+0x15e/0x170
>       anon_pipe_read+0x2b6/0x6c0
>
>      value changed: 0x00000012 -> 0x00000014
>
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
>
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>   include/linux/memcontrol.h | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 968789451035..e58506977552 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
>   
>   static inline bool memcg_is_dying(struct mem_cgroup *memcg)
>   {
> -	return memcg ? css_is_dying(&memcg->css) : false;
> +	/* lockless, callers must be able to cope with seeing CSS_DYING late */
> +	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
>   }
>   
>   static inline void mem_cgroup_protection(const struct mem_cgroup *root,
>
> base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72

Reviewed-by: Hui Zhu <zhuhu@kylinos.cn>

Thanks.
Hui

