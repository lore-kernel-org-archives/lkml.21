Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202665;
	b=DWwJ77UBZhXGquf3TR0D+ogHdHHD9Cb5mGAM4JINYLSPWohxElDUGl+3c6wXGxKYYIRP
	 +EqYM0PJhKN8cJzztacWEMwNtpG2Tjyf4voG5OpcWHWpqNDRxnIGEaW3hUdQn/Bi2gGqL
	 KZ6DerSQHughh+t7I8FKx5E8RP5/MLvp61Noy7H74n4YypDFeHa1YapdhtJCTgTEIzjMC
	 kTfvu3iW3og02cx5g6VXmQFjoFaEt0Rxi8vuA3qihsrngCKte4RcASJ48JUPPFArkmZB3
	 JW1alBK33CKUdVdhkOM3q2jIBAlO5igBU+FJy4iNVzTTfcJetFb9pjQ9S+yi7Q7e71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BcqdIRcFQmGO3ivPf/H4oWqUwBi0uSxTYy0rM/eMXMo=;
	b=tnK3ACf57DS5HwLebrcckxa4Bpuo9Kmaa+MWpBWKhJeF5yGTrMvfjpO1+sVn3IgtK6Vb
	 ROqJ/HEKROnavvbn5A/nS6R7Jo/6O/yhwaszHyll8qUL9fKMacd1OW4mt/cCUY3VC1Fn6
	 N1btKvkoaXMv4F2W03Cx8rx8e8AYcNArobDkUliQ3jmz1YVvFTwV69/eFLBkodxg5cY4A
	 4TMWiE2rOzOB4SrVskIKhgflu7Y8d8R2i7JcspQyEJfuVMmovvm2th6mXf6rhSnmsetKt
	 45sRFksKIDIxvUV2Syw6T4KfJ+0YKQZ8BnhbetXwZVOMclThJ3qSe631N4UcEiCEJfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ursulin.net;
	spf=pass smtp.mailfrom=ursulin.net;
	dkim=pass header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b="CMY/NDhA";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F158B606A32C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F158B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ursulin.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ursulin.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ursulin.net header.i=@ursulin.net header.a=rsa-sha256 header.s=google header.b=CMY/NDhA
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7576653f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ursulin.net; s=google; t=1796202663; x=1796807463; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BcqdIRcFQmGO3ivPf/H4oWqUwBi0uSxTYy0rM/eMXMo=;
        b=CMY/NDhA7e2KNnMQaKG9wCZT87P2002cO78oCFH4rrSv0KvShlsXeccK+fhApPzdzp
         nJmuTCeM/Mdbg+cHSEUCUYhnf+7yvYYvVRKBtxO5tTGklEKeh+s30wy6yB7x1l36xMYB
         nrZzPHGDzjiawdIbNSVFSSJ3N0prwPzNMSBidaA3XODY6mzIEvKegKpNiGGXhIig+Gsi
         GpzqSQVZld5Pukzs37ElupfYmikmSDinpGakcXb7zVM7RO9dqDkUjWkmpLFme2TcjugI
         nRNbFrxYfc833uPwJ4CNVswndGqV8Pf3AFG0i+iLIYpGPjt3ybfGSsq4SYsjhZIQwQM0
         oOYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202663; x=1796807463;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BcqdIRcFQmGO3ivPf/H4oWqUwBi0uSxTYy0rM/eMXMo=;
        b=geiK83i3BZS7ZWW+rE0QHz2XhFfUz0dbtwovdtTw8PsdB96FSPr4eSvJQDJGlsfXwa
         SbP2OJdmUVMmGFaqkyY1iaeIDw1ml6vzCHLvWrotk8Acox+1s+v+MHpuC8xcUjP4qIwu
         3Wj15P+fVOOosIdemgBgmWDMrQes9+6yGNjx/Qw9mBB7kKcfDob3swgX0M4+EBzODAnL
         kWnnojZh8tg251obuvLBIs95fOjg0xPoYWQTgP7b64LKn9yFGu67dKVgTHqfYDBGCN9D
         c4ISL9ElgHOF9Fm+yrziGIyLvWFi/6M3Zivxf5J29m852nY/FnoLSXn7WHtxaf92Ftdr
         SgEA==
X-Forwarded-Encrypted: i=1; AL+hErFdQpFquZ/pgntQ1wZ26WX+DkqmkKpmelfLRa+ZhTwzobMSCMkmU0nclW0SgkJI8JJEt5Hl+vJ+v1HsLwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qP/Z8RLV0IFQxBpuC4erz+8E1MsXNKYwl3yM2tDR1s4PeOGlG
	y+0nV9yUzonDGIwK+CZKMZMIVeO01PZw4qe0TVpZ1PMy112PPqKuOZTilgjeemJs/x0=
X-Gm-Gg: AZFdTZdaJ5LCHeGPyypOl1LP57nob67ibEYLPI6tuex1eNa9DhRUx0GVAwPSLogK/V5
	QL5ZGSfC+bqSM5gM/pXoDGUuXyZFF6prJDq5wDp6RplNa2/FYKhOvp3rqzevNycGJUcLXXhioSu
	+6BOSgPaMRnajN3uaeSX/wuY/wZNofRs0MCJpBYfxPeEku4jQbQRR38CMT+oSznrY57cW4Ejb0s
	zeumGGBfEUf81U1lJPvxKxVA4LwXPEeC7TQ/SJC6iGNwJFHt+3mB2fygu0JIT/nU07E9jmQu/3l
	xbh26vH7VP3uIwof5+0kw5Quys0tIcBK/jDVfH2xwbYIEeubYHGwbZ0DcuWj/f5ziXPdENGSrQd
	WzslQSLy3LvcRXcNF1Spo4lFf26+aXbeHP56vPIaXmGHtH1fcaposFf2iElxecTWjVmbAybnAvs
	0BGrpxgzONj9lKCnCBBzwHj54ZIhTHOmLAoWmyeLmA3jgESrNP45P6Q6rJO3mT6ud79zT+Inklr
	YatPiZ3nOfao97MckC0lO0cu1rnDzGAQLao13csyVIdQay/oE5o5sUZ/taykWgbVruH3Mvm7omj
	x/q2Vbw5tEl8bd1B1Vtew7tGiTSbW2FGssPKOwTNX5qq
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr839297545e9.28.1796202663100;
        Wed, 02 Dec 2026 01:11:03 -0800 (PST)
Received: from [192.168.0.116] ([81.79.79.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm737736515e9.2.2026.12.02.01.11.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:11:02 -0800 (PST)
Message-ID: <0efbca00-a2d6-4602-9e97-ee3d1573cb73@ursulin.net>
Date: Wed, 2 Dec 2026 09:11:02 +0000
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
Subject: Re: [PATCH v3 2/2] drm/sched: Eliminate NOP dependencies at insertion
 time
To: Boris Brezillon <boris.brezillon@collabora.com>,
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>,
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>,
 Lukas Zapolskas <lukas.zapolskas@arm.com>,
 Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, Xianzhong Li <xianzhong.li@nxp.com>
References: <20261202-panhtor-dep-skip-v3-0-81c141ee0461@collabora.com>
 <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tursulin@ursulin.net>
In-Reply-To: <20261202-panhtor-dep-skip-v3-2-81c141ee0461@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 02/12/2026 09:00, Boris Brezillon wrote:
> All dependencies get added through drm_sched_job_add_dependency() or
> variants that call drm_sched_job_add_dependency() internally. At this
> point, the job is already attached an entity, and we can do the
> same-entity check there, so we don't insert the fence in the XArray in
> the first place.
> 
> Note that we keep the elimination logic in
> drm_sched_entity_add_dependency_cb() too, because dependencies returned
> by ::prepare_job() could also potentially be coming from the same
> entity.
> 
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
> ---
>   drivers/gpu/drm/scheduler/sched_entity.c |  8 +-------
>   drivers/gpu/drm/scheduler/sched_main.c   |  5 +++++
>   include/drm/gpu_scheduler.h              | 20 ++++++++++++++++++++
>   3 files changed, 26 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index 03e68b4102d5..39419b3ac552 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -473,13 +473,7 @@ static bool drm_sched_entity_add_dependency_cb(struct drm_sched_entity *entity,
>   	struct dma_fence *fence = entity->dependency;
>   	struct drm_sched_fence *s_fence;
>   
> -	if (fence->context == entity->fence_context ||
> -	    fence->context == entity->fence_context + 1) {
> -		/*
> -		 * Fence is a scheduled/finished fence from a job
> -		 * which belongs to the same entity, we can ignore
> -		 * fences from ourself
> -		 */
> +	if (drm_sched_entity_can_skip_dependency(entity, fence)) {
>   		dma_fence_put(entity->dependency);
>   		return false;
>   	}
> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
> index 85a49e219837..5f123a5e39ff 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c
> @@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_job *job,
>   	if (!fence)
>   		return 0;
>   
> +	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
> +		dma_fence_put(fence);
> +		return 0;

I thought we could be braver and unwrap, snipping at the root much more 
than just the plain fences. As written it is not super exciting, but I 
am also not saying the two have to come together. It can be considered 
as a follow up.

> +	}
> +
>   	/* Deduplicate if we already depend on a fence from the same context.
>   	 * This lets the size of the array of deps scale with the number of
>   	 * engines involved, rather than the number of BOs.
> diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
> index 3b0978fa8cf0..b2e9f6df68e6 100644
> --- a/include/drm/gpu_scheduler.h
> +++ b/include/drm/gpu_scheduler.h
> @@ -734,6 +734,26 @@ void drm_sched_entity_modify_sched(struct drm_sched_entity *entity,
>   				   struct drm_gpu_scheduler **sched_list,
>   				   unsigned int num_sched_list);
>   
> +/**
> + * drm_sched_entity_can_skip_dependency() - Check if a dependency can be skipped.
> + * @entity: entity the dependency will be waited on
> + * @fence: fence representing the dependency
> + *
> + * Returns true if the dependency can be skipped, false if it can't.
> + */
> +static inline bool
> +drm_sched_entity_can_skip_dependency(struct drm_sched_entity *entity,
> +				     struct dma_fence *fence)
> +{
> +	/*
> +	 * Fence is a scheduled/finished fence from a job
> +	 * which belongs to the same entity, we can ignore
> +	 * fences from ourself
> +	 */
> +	return fence->context == entity->fence_context ||
> +	       fence->context == entity->fence_context + 1;
> +}

I'd put this into sched_internal.h unless we know someone really wants 
to use it and has a good enough reason.

Regards,

Tvrtko

> +
>   /**
>    * struct drm_sched_pending_job_iter - DRM scheduler pending job iterator state
>    * @sched: DRM scheduler associated with pending job iterator
> 

