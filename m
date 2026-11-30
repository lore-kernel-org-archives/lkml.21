Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061801;
	b=umb4Tqvqvjb7y+Kh+Dq+nayE/I9wDTgZETrxnQKH/5M1EiQVZo0+BYvdWOBXTYZkRKI9
	 DF8gda2ZKULLOwTfzkm2iPvS+5wSeMAytpMirjZUbyTQfvqzpB7ai9dd+VGliYvCjWn29
	 TUhAcwiqj9J4DjSiI3ezADCVm6YHahIWWBtOyd6ezqZUUTPYGHswVmFb1I0cNH00N6ome
	 IkKZvnXUQQJEOt7k7rcBzT1VudgGV81ZN4dWCkL2vkzqpEyVNbplDnBnzF2eTudW+16Zx
	 C6wUxWSpS5xcrshIWHoJ2H4skFlMOhDwWZEzWhqz9eiH6DnSAnf2eCelhHm0lPvlL6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061801;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=tQwZpiuqAwS5lrpnhBB4RO8qs6lajUfkikWhOgvtVEM=;
	b=Tv2S3thaoud+z3gtG5TfDLaJChk0bpk3SKXqMo5WCwAhEfmSLf10MHkwVORuQ1/pFX+Q
	 1GuIJLYpL70j47hXH4jF1wsL2utyxw5sAyQ56kNCK97wXslilN2fs73nsFPgF2y2nyq4p
	 zjLrUV1ppjcICKiC12scWo5VEDq5wPUHGT5gZlSqxPhbUKpvggiy3CyZ8zDbHYeKLDkXR
	 qKjawYxH3Q4L+4rwsZMF0qYZW2L8HiRO9ChSUDg8y6sakD6sUcIqP3KVWNTgxXojpKTja
	 r/x7VHCr8sjefCC4LV2/QkZrdRijGRfKI1BC+3NnQw9i5jzsrwOBwqmjpqwvU00wQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bDDkOLpK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE48606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CE48606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bDDkOLpK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061799;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tQwZpiuqAwS5lrpnhBB4RO8qs6lajUfkikWhOgvtVEM=;
	b=bDDkOLpKuWYF95uc0iWBIXRwQ8hyjfd+m8M+WGSplIoJdmR2jYKeDQ4iUWzgiFBf1WBFFX
	vPVYX0I8Gs6q4GrseLi4V5UDIB2jDOI/zvP1jQD60HF5fUF4wOLR4+Lrona9afi8MRHge+
	dO1CjPOIahAupgYc2hH1mu5HwSdak/I=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-240-rSOe62ygMIyGMaMtKG7jbg-1; Mon,
 30 Nov 2026 18:03:13 +0000
X-MC-Unique: rSOe62ygMIyGMaMtKG7jbg-1
X-Mimecast-MFC-AGG-ID: rSOe62ygMIyGMaMtKG7jbg_1796061791
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 727281802895;
	Mon, 30 Nov 2026 18:03:11 +0000 (UTC)
Received: from [100.91.18.181] (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 6DD4930002D1;
	Mon, 30 Nov 2026 18:03:10 +0000 (UTC)
Message-ID: <9309294e-50f4-41d8-9814-2e3aae0602fd@redhat.com>
Date: Mon, 30 Nov 2026 13:03:09 -0500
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
To: Chuyi Zhou <zhouchuyi@bytedance.com>, tj@kernel.org, hannes@cmpxchg.org,
 mkoutny@suse.com, ridong.chen@linux.dev
Cc: linux-kernel@vger.kernel.org
References: <cover.1796039668.git.zhouchuyi@bytedance.com>
 <ccdf18901e44c405ff5f42475dd901688ecf6f17.1796039668.git.zhouchuyi@bytedance.com>
Content-Language: en-US
From: Waiman Long <longman@redhat.com>
In-Reply-To: <ccdf18901e44c405ff5f42475dd901688ecf6f17.1796039668.git.zhouchuyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4


On 11/30/26 7:04 AM, Chuyi Zhou wrote:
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
Waiman Long <longman@redhat.com>

