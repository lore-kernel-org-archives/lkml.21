Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796088257;
	b=IMP7LZthd7WrV6JbBBLJpPtBieBdndCk+4FDEMk1Y3bGDbNv8GxMBsDUeWHDl9C/WJd4
	 obU2p47ONWYTmwRUCMpplD6aIk85ZJ4RKn+deKn+SKzD5U8fl3JhKATk0GudjS9Po+kPn
	 blNwZtjuMeKJSjEP/OWmZIAjppi3uXnluA7L2CHrG9cxEvT7MfM7ywa0U9Ft56ohKoVeq
	 1ydCK+5ch/LHS1p6U9AJZywFPLB8dwpYFmK2wNyyb3Fqnt0ZxccMjxpB+hg+iwp897kiw
	 i3MPvLZ7Ul7T/RBI7rd3bRX2+WcWPnozW2pPnGsfo08+z6BJGEiyMMBz51T0mP861IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796088257;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=zqtUQroA4E8TXAzbl8ZdxM1+GzPn7tLnvmTuTTpmAyo=;
	b=brmEneZDZt40uDmrYcnI/vY7m09ZGZHDzep6kJ4hX7ND2vLxAOJ2kNmIx6d/2Jw7yf/V
	 y1SmJIpZwxVKf/HNacCte6q4Ija7QR3UWlFGsoph6uMOeTf9nLVWA2Rof6yP/+N5c6I0h
	 zxHFeXkGLgQW2WNhuyNVHBXNTIEmNR01T49fJsaJOyMWGTkxhmCi09kE1eVK5tSQXL6Zg
	 EiOaKkLcrH5z2BGor0YheDRAW6gef7SZcKYgrH+Ted4SgXtWnDUdjvr6LXgv/c/YRzh66
	 s4RwwNNAs8HMMFeed2XAT0Ur71m02HjoO3EeO75XwmWS8vOBX2ITQ1ID96761cU9ftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mkbNbX54;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA35606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 01:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CA35606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mkbNbX54
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BxQlWd/F2BQhMn3VrKHEV6XDgyZT9ZYgDtNRnDv86As=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796088252; v=1; x=1796693052;
 b=mkbNbX547cScCp7awWxt5wy/1Xo90SHCAgsgxE9L26hU7O5vRdcJhBGZ5aeREar/COA26oQQ
 u1ABK9Zqv6MEipkSRY/NHBS3cmZk/OXLdK+kk/i+p5upy6R3yy52qe+IF0G+/sxKAk44uHnJufS
 p8ow5aUm6xbshDtwfeLmjJa8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1c0912320ef521cc;
	Tue, 01 Dec 2026 01:24:11 +0000
X-Mizu-Trace-ID: 1c0912320ef521cc
X-Migadu-Flow: FLOW_OUT
Message-ID: <60542c18-0231-4473-aa3f-067477f2e945@linux.dev>
Date: Tue, 1 Dec 2026 09:24:04 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] cgroup/cpuset: Drop cpusets_overlap()
To: Chuyi Zhou <zhouchuyi@bytedance.com>, longman@redhat.com, tj@kernel.org,
 hannes@cmpxchg.org, mkoutny@suse.com
Cc: linux-kernel@vger.kernel.org
References: <cover.1796039668.git.zhouchuyi@bytedance.com>
 <ccdf18901e44c405ff5f42475dd901688ecf6f17.1796039668.git.zhouchuyi@bytedance.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <ccdf18901e44c405ff5f42475dd901688ecf6f17.1796039668.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/30/2026 8:04 PM, Chuyi Zhou wrote:
> cpuset1_generate_sched_domains() is the only caller of cpusets_overlap().
> Call cpumask_intersects() directly on the two effective CPU masks and
> remove the wrapper from the shared cpuset header.
> 
> Suggested-by: Ridong Chen <ridong.chen@linux.dev>
> Signed-off-by: Chuyi Zhou <zhouchuyi@bytedance.com>
> ---
>   kernel/cgroup/cpuset-internal.h | 9 ---------
>   kernel/cgroup/cpuset-v1.c       | 3 ++-
>   2 files changed, 2 insertions(+), 10 deletions(-)
> 
> diff --git a/kernel/cgroup/cpuset-internal.h b/kernel/cgroup/cpuset-internal.h
> index 5c80f2798825..b1c8f8fc2edf 100644
> --- a/kernel/cgroup/cpuset-internal.h
> +++ b/kernel/cgroup/cpuset-internal.h
> @@ -257,15 +257,6 @@ static inline int is_spread_slab(const struct cpuset *cs)
>   	return test_bit(CS_SPREAD_SLAB, &cs->flags);
>   }
>   
> -/*
> - * Helper routine for cpuset1_generate_sched_domains().
> - * Do cpusets a, b have overlapping effective cpus_allowed masks?
> - */
> -static inline int cpusets_overlap(struct cpuset *a, struct cpuset *b)
> -{
> -	return cpumask_intersects(a->effective_cpus, b->effective_cpus);
> -}
> -
>   static inline int nr_cpusets(void)
>   {
>   	/* jump label reference count + the top-level cpuset */
> diff --git a/kernel/cgroup/cpuset-v1.c b/kernel/cgroup/cpuset-v1.c
> index 7c7f2887dfaf..e64bbf181faf 100644
> --- a/kernel/cgroup/cpuset-v1.c
> +++ b/kernel/cgroup/cpuset-v1.c
> @@ -756,7 +756,8 @@ int cpuset1_generate_sched_domains(cpumask_var_t **domains,
>   	/* Merge overlapping cpusets */
>   	for (i = 0; i < csn; i++) {
>   		for (j = i + 1; j < csn; j++) {
> -			if (cpusets_overlap(csa[i], csa[j]))
> +			if (cpumask_intersects(csa[i]->effective_cpus,
> +					       csa[j]->effective_cpus))
>   				uf_union(&csa[i]->node, &csa[j]->node);
>   		}
>   	}

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong

