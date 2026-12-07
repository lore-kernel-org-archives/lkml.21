Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638401;
	b=aQoSHLXu4OCIIe+umH8Z8XBAse4774aNCuzLhPFfJz3LRwKZwfnV+YI1wxJYB5ndQq5x
	 MOG/1cqsy26HCAzOVz93kwFBLpH4U9VOtADQryGl26xsosaC13qUeC3GKuFoOePE3CCED
	 mmUYln16wUnRnWjGA6Io+EzQaps0yMJaU75+3yOo074o41eOE2ZQ+P5X0DuHZjTn1eM16
	 a+lFhXCIEQKLiJogQhRNGeCxcBDpixke4mQ5jXUCLoU0H+eYHYBlQ21uSo41z+NG/ICLJ
	 XBVqeVtnsaADeXRcgndIvhEOUVX/u668gAIiHdjuxPOShRBG7uTan6UcIGfHLVKMwqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638401;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=e0ooANEeTdgOmey8SQGvXuTLgyIX9eeRlqj6NSKeDsI=;
	b=S0fvOnzyUsk934K3KAdf0OqmKfipGN1oCEKfsHb9r2IQ+xlfdtoTDzXibosGc3ZVk9uv
	 75hFjj+gc3qpIFIJIi+nj8Y69fgGjum4fvGktHOw1e3rZmV5kD/hIouaLjqWom2fy79+n
	 0UgZ0k0eSJZGIFiIWKbu4sn9sZxkj7dOhcYs3quo6W+dv9Dg2B3tSALwDR3FUdp9f5tSG
	 8t3dumfT//rGTnamydpqPjbnMFdm0NKzLMz3PojTq3O6Y7ok4fxkGIqf2WD5HfE31EfSj
	 8TL06rKJlj+1DvG7BPFPu/gilYCtAhabhu7fV/m/9yF1LuhKOFfzlqK+74pDtIx7IkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=nUcjEwvS;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88123606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88123606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=nUcjEwvS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=e0ooANEeTdgOmey8SQGvXuTLgyIX9eeRlqj6NSKeDsI=; t=1796638400; x=2111998400; 
	b=nUcjEwvSKmvH7MmWSVaoR7/ZmLM2Gl6qGEVdZyqi/lAAOi0eQ/Evf+FVCqCCDDExLUuZi9oBPfC
	Ghy3OqfIesEJYONdJ9S535SqCDTLjhe4fEwC5XPYPf767Y7qM6Fz5gsKt2IN3s4gougSmJDP+xqv4
	Hya7JtEvB/lzl9rT8dP+zTFP9NlBLA8tROabDR8piIkFnpkvkREwCaAQwI5OLNPZA/z/EBdXOB9Xt
	oAf46xfYEUSxz+uBZHr1q6goY30CevEotV+s0iztRNFMxNKp/CHVbYJmJ0bl1a878gUyUb0Ptk1Ys
	+DAf8rz69JSPxd3TMLo5TtizeKRERQv7cocA==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xaViQ-00000002z8N-2VVj;
	Mon, 07 Dec 2026 11:13:02 +0100
Message-ID: <e0705ab9-0647-4ce0-aad1-843560a65a12@igalia.com>
Date: Mon, 7 Dec 2026 10:13:01 +0000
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
Subject: Re: [PATCH v2] drm/sched: Preserve entity->rq when no schedulers are
 ready
To: Li Sheng <wirsbf@gmail.com>, dri-devel@lists.freedesktop.org
Cc: Philipp Stanner <phasta@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org
References: <20261206112958.929358-1-wirsbf@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261206112958.929358-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 06/12/2026 11:29, Li Sheng wrote:
> Commit 6d602e031103 ("drm/sched: move calling
> drm_sched_entity_select_rq") moved drm_sched_entity_select_rq() into
> drm_sched_job_arm() immediately before dereferencing entity->rq->sched.
> Later, commit 2df5efb45425 ("drm/sched: Remove redundant entity->rq
> initialization and checks") also removed the !entity->rq checks from
> drm_sched_entity_kill(), drm_sched_entity_flush(), and
> drm_sched_job_init() under the assumption that entity->rq can never be
> NULL once an entity is initialized.
> 
> However, when drm_sched_entity_select_rq() is called and all
> schedulers in entity->sched_list have !sched->ready (for example when
> amdgpu marks rings not ready during reset or teardown),
> drm_sched_pick_best() returns NULL and drm_sched_entity_select_rq()
> overwrites entity->rq with NULL. Immediately afterwards,
> drm_sched_job_arm() dereferences entity->rq->sched unconditionally, and
> drm_sched_entity_push_job(), drm_sched_entity_kill(),
> drm_sched_entity_flush(), and drm_sched_entity_wakeup() likewise assume
> entity->rq is non-NULL.
> 
> When drm_sched_pick_best() returns NULL, preserve the existing
> entity->rq if entity->rq->sched is still in entity->sched_list.
> Otherwise (for example after drm_sched_entity_modify_sched() replaces
> entity->sched_list to restrict jobs to a subset of engines), fall back
> to entity->sched_list[0]->sched_rq[entity->rq_priority] when sched_rq
> is non-NULL, matching drm_sched_entity_init().
> 
> Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
> Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> Changes in v2:
> - Handle the case where entity->rq->sched is no longer in
>    entity->sched_list after drm_sched_entity_modify_sched() by falling
>    back to entity->sched_list[0]->sched_rq[entity->rq_priority].
> - Add Fixes: 6d602e031103 ("drm/sched: move calling
>    drm_sched_entity_select_rq") for older stable trees.
> - Drop the drm_sched_job_init() kernel-doc removal so the fix
>    backports cleanly to stable kernels that still return -ENOENT.
> 
>   drivers/gpu/drm/scheduler/sched_entity.c | 31 +++++++++++++++++++-----
>   1 file changed, 25 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index 03e68b410..de9e1e75f 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -595,14 +595,33 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
>   	}
>   
>   	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
> -	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -	if (rq != entity->rq) {
> -		drm_sched_rq_remove_entity(entity->rq, entity);
> -		entity->rq = rq;
> +	if (!sched) {
> +		bool in_list = false;
> +		unsigned int i;
> +
> +		for (i = 0; i < entity->num_sched_list; ++i) {
> +			if (entity->rq &&

The logic is a bit difficult to follow, like why is entity->rq check in 
the loop?

But with a cleaned up implementation I think I like the general idea. 
Basically, if we cannot change the run-queue from to a valid one, don't.

The only net effect is a temporary submit to the old run-queue, if the 
driver has the racing potential (and only amdgpu does).

For example what if we simply did this instead of the revert:

diff --git a/drivers/gpu/drm/scheduler/sched_entity.c 
b/drivers/gpu/drm/scheduler/sched_entity.c
index fd59844cb989..8bf4a9847b5b 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -630,7 +630,7 @@ void drm_sched_entity_select_rq(struct 
drm_sched_entity *entity)
                 sched = drm_sched_pick_best(entity->sched_list,
                                             entity->num_sched_list);
         rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
-       if (rq != entity->rq) {
+       if (rq && rq != entity->rq) {
                 drm_sched_rq_remove_entity(entity->rq, entity);
                 entity->rq = rq;
         }

Doesn't that eliminate all the problems with runtime sched.ready games?

Sure it can end submitting a job to an unready scheduler, but it is a 
transient. And lets say we revert 2df5efb45425 *and* add an additional 
guard in drm_sched_entity_push_job() what do we do then? Drop the job 
silently?

Tvrtko

> +			    entity->sched_list[i] == entity->rq->sched) {
> +				in_list = true;
> +				break;
> +			}
> +		}
> +
> +		if (!in_list && entity->num_sched_list &&
> +		    entity->sched_list[0] && entity->sched_list[0]->sched_rq)
> +			sched = entity->sched_list[0];
>   	}
>   
> -	if (entity->num_sched_list == 1)
> -		entity->sched_list = NULL;
> +	if (sched) {
> +		rq = sched->sched_rq[entity->rq_priority];
> +		if (rq != entity->rq) {
> +			drm_sched_rq_remove_entity(entity->rq, entity);
> +			entity->rq = rq;
> +		}
> +
> +		if (entity->num_sched_list == 1)
> +			entity->sched_list = NULL;
> +	}
>   
>   	spin_unlock(&entity->lock);
>   }

