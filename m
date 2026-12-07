Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647750;
	b=rH2rLt/qL6TNQ8JhPh3jAfmyns6rWfKquTTC0C46jOZJKBmP2PVqc0lwxS4TNbZe+lb5
	 aExNQAJOQh5eR314Wz7Syq05bVfDzSGmvXiXl+6tzEfvfPqBwyVoP8BnwzMyvnDiXphz5
	 uqveXIkXfC9pWYhZTA7L9K7l9CW4oH87gUaNt1ZMH+n0JftnmP2+sPkQDEtvCCIK62vdD
	 DGwqUwjBfnznsMr2DAuk0yMXnntxw6bjZ+B4KPaaZpYeiiEEEIhJ1qk9DBQReki9EFM3J
	 r/n2aPnAaOzvCunEipu3x66gK7au5NtLtVKm1Z0EX5Fz+RPxf1kGL7JiESE9Jb9pzXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647750;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=6sgqBPqfqsbihuCUZXhzVG648XgtJ3hUO7kgYZWrvmE=;
	b=vhFshls/bnLBMXWC2V4bROhYefsl8S84hMp+crBeSvBptOHGz7gSic7PofuNr2IWs3ap
	 ZJiEwIBmTUmsSnePOrWERt2PKFXL0wtUfieaqR2k9lA6D42B8hESCM0Fo1Ym+fdgG+SB+
	 Uaurf/2OXu9GVyhfuWjHOPeZ3634hTUv8aJLGBpJqS0noiDsE1AdRdoa17lRTEEQgtvb5
	 lYI/r80Op377rnx1L+C431K7weKrCExwNKOxm5jUv/N4yyNvL7pXY7bB8QwNcI+umg8sK
	 Ek6G5RNCykLFS1zTkA9LYTjnGPh9rPywp4PPOPBtCF9UQHrzV9WexejW0PQJ4cYZnzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=K+MUmeXp;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E56606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=K+MUmeXp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=6sgqBPqfqsbihuCUZXhzVG648XgtJ3hUO7kgYZWrvmE=; t=1796647749; x=2112007749; 
	b=K+MUmeXpWMPY7CczBXmXG1L8MEQqRdIGuUXRf8LcXsknecnsp3SixId+M09ypz+QOsfCUA2/e3z
	Pab2aLXslDRjh2NqSxffZta4JH9t+OSw1U611kHNdt0B8TDc5LKm8DJk0F0DfTHbs22ZlV4aE3EEi
	hbUvWE8X+W+BH/+2neUAWpndLpZQR7mpO+OWhCCr2liKnpmYYw2DsRcXD5e6a40VWLuSbsFTAhRN0
	fWKAYIArRQ2c4nQoAAn8VxMxz/2ZMsWwQNxKBxdXkRO7wRG7CCCSWLEqsB7QQMb2UZ4LEaC4Rom0T
	iG8JBxa5oGPB6cTqerKLHFecn6lAD0sZnAzw==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xaY9N-000000032Oo-1orD;
	Mon, 07 Dec 2026 13:49:01 +0100
Message-ID: <dec331d0-b893-4be8-acdb-a80abf72ba0c@igalia.com>
Date: Mon, 7 Dec 2026 12:49:00 +0000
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
Subject: Re: [PATCH v4] drm/sched: Preserve entity->rq when no schedulers are
 ready
To: Li Sheng <wirsbf@gmail.com>, Philipp Stanner <phasta@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>, Danilo Krummrich <dakr@kernel.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261207112959.1981265-1-wirsbf@gmail.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261207112959.1981265-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 07/12/2026 11:29, Li Sheng wrote:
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
> Keep the existing entity->rq (and entity->sched_list) when
> drm_sched_pick_best() returns NULL, preserving the entity->rq != NULL
> invariant and ensuring that a pending single-scheduler switch via
> drm_sched_entity_modify_sched() can still take effect once the target
> scheduler becomes ready.
> 
> Fixes: 6d602e031103 ("drm/sched: move calling drm_sched_entity_select_rq")
> Fixes: 2df5efb45425 ("drm/sched: Remove redundant entity->rq initialization and checks")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
> ---
> Changes in v4:
> - Simplify drm_sched_entity_select_rq() as suggested by Tvrtko: drop the
>    fallback loop and only update entity->rq and clear entity->sched_list
>    when rq is non-NULL.
> 
> Changes in v3:
> - Guard drm_sched_rq_remove_entity() against a NULL entity->rq and scan
>    all entries in entity->sched_list for a valid fallback.
> 
> Changes in v2:
> - Add Fixes: 6d602e031103 ("drm/sched: move calling
>    drm_sched_entity_select_rq") for older stable trees.
> - Drop the drm_sched_job_init() kernel-doc removal so the fix
>    backports cleanly to stable kernels that still return -ENOENT.
> 
>   drivers/gpu/drm/scheduler/sched_entity.c | 14 ++++++++------
>   1 file changed, 8 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
> index 03e68b410..326f6a4cd 100644
> --- a/drivers/gpu/drm/scheduler/sched_entity.c
> +++ b/drivers/gpu/drm/scheduler/sched_entity.c
> @@ -596,13 +596,15 @@ void drm_sched_entity_select_rq(struct drm_sched_entity *entity)
>   
>   	sched = drm_sched_pick_best(entity->sched_list, entity->num_sched_list);
>   	rq = sched ? sched->sched_rq[entity->rq_priority] : NULL;
> -	if (rq != entity->rq) {
> -		drm_sched_rq_remove_entity(entity->rq, entity);
> -		entity->rq = rq;
> -	}
> +	if (rq) {
> +		if (rq != entity->rq) {
> +			drm_sched_rq_remove_entity(entity->rq, entity);
> +			entity->rq = rq;
> +		}
>   
> -	if (entity->num_sched_list == 1)
> -		entity->sched_list = NULL;
> +		if (entity->num_sched_list == 1)
> +			entity->sched_list = NULL;
> +	}
>   
>   	spin_unlock(&entity->lock);
>   }

I think this is fine.

Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

Sashiko has a complaint but I don't think it is a realistic one. It said 
this:

"""
[Severity: Medium]
Can keeping the existing entity->rq here leave it pointing to a scheduler
that is no longer in entity->sched_list after 
drm_sched_entity_modify_sched()?

drm_sched_entity_modify_sched() replaces entity->sched_list without updating
entity->rq, relying on drm_sched_entity_select_rq() to migrate the entity.
In amdgpu, vcn_v4_0_limit_sched() uses this to restrict AV1 jobs to VCN0 on
dual-instance GPUs.

If entity->rq was on VCN1 and VCN0 has !sched->ready (for example after a
failed ring test or via amdgpu_debugfs_vcn_sched_mask_set()), entity->rq
stays on VCN1 and drm_sched_job_arm() dispatches the AV1 job to VCN1 
hardware
that does not support it, risking GPU hangs or misexecution.

When drm_sched_pick_best() returns NULL and entity->rq->sched is no 
longer in
entity->sched_list, moving entity->rq to
entity->sched_list[0]->sched_rq[entity->rq_priority] (when sched_rq is
non-NULL, matching drm_sched_entity_init()) would preserve both invariants.
"""

AFAIU this would be about an in-progress hang/reset on VCN0 as userspace 
is submitting an AV1 job to the entity which was previously "bound" to 
VCN1. Which then would hang. But as the "limit sched" mechanism appears 
a one way street to me, meaning entity which once used AV1 can never use 
VCN1 again, I think that means entities either use only AV1 or don't use 
AV1 at all. Hence an entity which is about to use AV1 I don't think was 
ever bound to VCN1.

Regards,

Tvrtko

