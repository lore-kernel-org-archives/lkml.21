Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594836;
	b=Ic/O699wWGHMktXw/4mCWmQckwwrBgbieeUBGSajpyRZXYSamA8dwn7qiGXcv7AC+VjP
	 tZNm1eulYrghK6+VZR7KgeYPwEJOyNqQxTcnvZYf2Bf4rcDm3qkW3LFBL3ComQNv6HdLX
	 p7IIsTnOJOQc+PI223lHEuMpCBxsOjHIcN7VSu+Xdz3IFX18fMIXKb8MhnznLGW4kWdkt
	 95hmB879hiSRhNoJEh6f5u1pyb2r9caTAyVt0tT1V+EkDl0TBTb5zSoDgDqf5P1ZgO84R
	 hb3u6H8qIyze5S5Ye2NGXFhwddcc/Wma60azaHx911LTaAVnGgyzrtUO8goLx+y1vOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594836;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=gmZIjmlZeytbhcttrIr5/KMIJu4YmrmZYRc38uz06MU=;
	b=cAeNMqXhLFo3UWbXV+66OBvxkaZMBf27pKLQSWIUuGEDM7CFcgCmwQVq+dWAB4HUoVb9
	 1/J+/rIJFgBVXDEOG4F7K0xyjSJ7A2ta7fAyaczJBkSFzoOFeuCi3SGdrNgH8H1QjUzb0
	 OQb4O/Y5QHaBbmIsyde5Hv+A48SW487F9g04cCiMlSCrJgTF0szHCrgoO3r4+oUv7lHZi
	 uhabjnexI7JWvNYhdhcFKwYIsiDN88JZabX1NApXeOJHIW/cV3xX8v07n7PmBvvA/aazb
	 TCW9EwjX5Ih9OoB+NWdddwx5abkAOCp3Sk5u8KYF2NNb+QDybkOV+fpbSfNKv7XpFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=F9vl5a8I;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C9EE606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=F9vl5a8I
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1221A1476
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:53:51 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 624393F632
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797594833; bh=mNfBuGx93BCbEv9PtRn+6KzPExzrmdhe3dsDeyXsrmk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=F9vl5a8ISJDya8pjlAjbzXnFB1n/B8etzV4ZOyREjHLhkr6MkdtAnfjyGTCqerZsy
	 uP77LMKxgiyN7eODbMXken0C80yPSPnYw/Uyo+CGm8KEcN71HtFay/JN2VtJ5z6K/r
	 xk4x9dS1ji5uNJKnIIW6dnOgUCyj+JFYoolpQvdU=
Date: Fri, 18 Dec 2026 11:53:40 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Ketil Johnsen <ketil.johnsen@arm.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	Akash Goel <akash.goel@arm.com>,
	Karunika Choo <karunika.choo@arm.com>,
	Lukas Zapolskas <lukas.zapolskas@arm.com>,
	Chris Diamand <chris.diamand@arm.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/panthor: Fix and improve CS_TILER_OOM handling
Message-ID: <ayUexMSUeFJ_AHWf@e142607>
References: <20261217153419.1070962-1-ketil.johnsen@arm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217153419.1070962-1-ketil.johnsen@arm.com>

Hello,

On Thu, Dec 17, 2026 at 04:34:17PM +0100, Ketil Johnsen wrote:
> This fixes a couple of issues with CS_TILER_OOM, all which are tied
> to suspension of groups with an unhandled CS_TILER_OOM event.
> 
> Issue 1: When a group was suspended with a pending CS_TILER_OOM, then
> this event could accidentally be acked on resumed, because the
                                            ^ resume
> CS_TILER_OOM is not explicitly set. In this case, the FW would pick
> up whatever random GPU VA values present in heap_start/end and try
> to access those.
> 
> Issue 2: Resuming a group with pending CS_TILER_OOM without acking it
> causes FW to first clear the event, then re-raise it.
> 
> During the temporary cleared state the req/ack field would indicate
> no pending CS_TILER_OOM, and the OOM fields, like heap_address,
> vt_start, heap_vt_start, heap_vt_end and heap_frag_end would
> also not be correct.
> 
> The OOM handler cs_slot_process_tiler_oom_event_locked() is not
> synchronized with group suspend and resume, so it can be running
> at any time. It is therefor important that this handler deals
                     ^ therefore
> with this temporary cleared state condition.
> 
> With the fixes for the above race conditions, it was quite trivial
> to also improve on the chunk allocation, by simply storing the
> allocated chunk along side the OOM data, so that the chunk was
> ready as soon as the group was resumed. And with that in place,
> it was even more trivial to ack the event directly on resume if
> a chunk was already allocated.
> 
> Signed-off-by: Ketil Johnsen <ketil.johnsen@arm.com>
> ---
>  drivers/gpu/drm/panthor/panthor_sched.c | 211 +++++++++++++++++-------
>  1 file changed, 152 insertions(+), 59 deletions(-)
> 
> diff --git a/drivers/gpu/drm/panthor/panthor_sched.c b/drivers/gpu/drm/panthor/panthor_sched.c
> index f1f171f636a82..8cd169f2c4d0c 100644
> --- a/drivers/gpu/drm/panthor/panthor_sched.c
> +++ b/drivers/gpu/drm/panthor/panthor_sched.c
> @@ -501,6 +501,24 @@ struct panthor_queue {
>  		/** @profiling.seqno: Index of the next available profiling information slot. */
>  		u32 seqno;
>  	} profiling;
> +
> +	/** @tiler_oom: Tiler OOM data. */
> +	struct {
> +		/** @tiler_oom.heap_address: heap_address value captured on CS_TILER_OOM. */
> +		u64 heap_address;
> +
> +		/** @tiler_oom.vt_start: heap_vt_start value captured on CS_TILER_OOM. */
> +		u32 vt_start;
> +
> +		/** @tiler_oom.vt_end: heap_vt_end value captured on CS_TILER_OOM. */
> +		u32 vt_end;
> +
> +		/** @tiler_oom.frag_end: heap_frag_end value captured on CS_TILER_OOM. */
> +		u32 frag_end;
> +
> +		/** @tiler_oom.new_chunk_va: New heap chunk, not yet handed off to GPU. */
> +		u64 new_chunk_va;
> +	} tiler_oom;
>  };
>  
>  /**
> @@ -588,7 +606,7 @@ struct panthor_group {
>  	atomic_t fatal_queues;
>  
>  	/** @tiler_oom: Mask of queues that have a tiler OOM event to process. */
> -	atomic_t tiler_oom;
> +	u32 tiler_oom;
>  
>  	/** @queue_count: Number of queues in this group. */
>  	u32 queue_count;
> @@ -1123,14 +1141,38 @@ queue_resume_timeout(struct panthor_queue *queue)
>  static void
>  cs_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
>  {
> -	struct panthor_queue *queue = ptdev->scheduler->csg_slots[csg_id].group->queues[cs_id];
> +	struct panthor_group *group = ptdev->scheduler->csg_slots[csg_id].group;
> +	struct panthor_queue *queue = group->queues[cs_id];
>  	struct panthor_fw_cs_iface *cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> +	u32 req_val = CS_IDLE_SYNC_WAIT | CS_IDLE_EMPTY | CS_STATE_START;
> +	u32 req_mask = CS_IDLE_SYNC_WAIT | CS_IDLE_EMPTY | CS_STATE_MASK |
> +		       CS_TILER_OOM;

Nit: you can probably fit req_mask into one line.

>  
>  	lockdep_assert_held(&ptdev->scheduler->lock);
>  
>  	queue->iface.input->extract = queue->iface.output->extract;
>  	drm_WARN_ON(&ptdev->base, queue->iface.input->insert < queue->iface.input->extract);
>  
> +	/* Make sure we don't accidentally ack any pending tiler OOM events */

I feel like this comment is superflous and (considering we touch the ACK register
on all branches) slightly misleading. Can be removed.

> +	if (group->tiler_oom & BIT(cs_id)) {
> +		if (queue->tiler_oom.new_chunk_va) {
> +			cs_iface->input->heap_start =
> +				queue->tiler_oom.new_chunk_va;
> +			cs_iface->input->heap_end =
> +				queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va = 0;
> +			group->tiler_oom &= ~BIT(cs_id);
> +			/* ACK */
> +			req_val |= cs_iface->output->ack & CS_TILER_OOM;
> +		} else {
> +			/* Leave as pending */
> +			req_val |= ~cs_iface->output->ack & CS_TILER_OOM;
> +		}
> +	} else {
> +		/* Clear potentially lingering event */
> +		req_val |= cs_iface->output->ack & CS_TILER_OOM;
> +	}
> +
>  	cs_iface->input->ringbuf_base = panthor_kernel_bo_gpuva(queue->ringbuf);
>  	cs_iface->input->ringbuf_size = panthor_kernel_bo_size(queue->ringbuf);
>  	cs_iface->input->ringbuf_input = queue->iface.input_fw_va;
> @@ -1138,13 +1180,7 @@ cs_slot_prog_locked(struct panthor_device *ptdev, u32 csg_id, u32 cs_id)
>  	cs_iface->input->config = CS_CONFIG_PRIORITY(queue->priority) |
>  				  CS_CONFIG_DOORBELL(queue->doorbell_id);
>  	cs_iface->input->ack_irq_mask = ~0;
> -	panthor_fw_update_reqs(cs_iface, req,
> -			       CS_IDLE_SYNC_WAIT |
> -			       CS_IDLE_EMPTY |
> -			       CS_STATE_START,
> -			       CS_IDLE_SYNC_WAIT |
> -			       CS_IDLE_EMPTY |
> -			       CS_STATE_MASK);
> +	panthor_fw_update_reqs(cs_iface, req, req_val, req_mask);
>  	if (queue->iface.input->insert != queue->iface.input->extract)
>  		queue_resume_timeout(queue);
>  }
> @@ -1512,43 +1548,42 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
>  {
>  	struct panthor_device *ptdev = group->ptdev;
>  	struct panthor_scheduler *sched = ptdev->scheduler;
> +	struct panthor_queue *queue;
>  	u32 renderpasses_in_flight, pending_frag_count;
>  	struct panthor_heap_pool *heaps = NULL;
> -	u64 heap_address, new_chunk_va = 0;
> -	u32 vt_start, vt_end, frag_end;
> -	int ret, csg_id;
> +	u64 heap_address, new_chunk_va = 0, return_chunk_va = 0;
> +	int ret = 0;

Not sure why you dislike having a csg_id temporary variable. It makes the
diff larger for no benefit.

> +
> +	queue = cs_id < group->queue_count ? group->queues[cs_id] : NULL;
> +	if (drm_WARN_ON(&ptdev->base, !queue)) {
> +		ret = -EINVAL;
> +		return ret;
> +	}
>  
>  	mutex_lock(&sched->lock);
> -	csg_id = group->csg_id;
> -	if (csg_id >= 0) {
> -		struct panthor_fw_cs_iface *cs_iface;
>  
> -		cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> -		heaps = panthor_vm_get_heap_pool(group->vm, false);
> -		heap_address = cs_iface->output->heap_address;
> -		vt_start = cs_iface->output->heap_vt_start;
> -		vt_end = cs_iface->output->heap_vt_end;
> -		frag_end = cs_iface->output->heap_frag_end;
> -		renderpasses_in_flight = vt_start - frag_end;
> -		pending_frag_count = vt_end - frag_end;
> +	/* Take a consistent snapshot of the in-flight status */
> +	spin_lock(&sched->events_lock);
> +	heap_address = queue->tiler_oom.heap_address;
> +	renderpasses_in_flight =
> +		queue->tiler_oom.vt_start - queue->tiler_oom.frag_end;
> +	pending_frag_count =
> +		queue->tiler_oom.vt_end - queue->tiler_oom.frag_end;
> +	spin_unlock(&sched->events_lock);
> +
> +	if (queue->tiler_oom.new_chunk_va) {
> +		/* We already have allocated a new chunk, use that */
> +		new_chunk_va = queue->tiler_oom.new_chunk_va;
> +		queue->tiler_oom.new_chunk_va = 0;
>  	}
> -	mutex_unlock(&sched->lock);
>  
> -	/* The group got scheduled out, we stop here. We will get a new tiler OOM event
> -	 * when it's scheduled again.
> -	 */
> -	if (unlikely(csg_id < 0))
> -		return 0;
> +	mutex_unlock(&sched->lock);
>  
> +	heaps = panthor_vm_get_heap_pool(group->vm, false);
>  	if (IS_ERR(heaps)) {
>  		ret = -EINVAL;
>  		heaps = NULL;
> -	} else if (frag_end > vt_end || vt_end >= vt_start) {
> -		ret = -EINVAL;
> -	} else {
> -		/* We do the allocation without holding the scheduler lock to avoid
> -		 * blocking the scheduling.
> -		 */
> +	} else if (!new_chunk_va) {
>  		ret = panthor_heap_grow(heaps, heap_address,
>  					renderpasses_in_flight,
>  					pending_frag_count, &new_chunk_va);
> @@ -1560,48 +1595,85 @@ static int group_process_tiler_oom(struct panthor_group *group, u32 cs_id)
>  	 * implement incremental rendering.
>  	 */
>  	if (ret && ret != -ENOMEM) {
> -		drm_warn(&ptdev->base, "Failed to extend the tiler heap\n");
> +		drm_warn(&ptdev->base, "Failed to extend the tiler heap");
>  		atomic_or(BIT(cs_id), &group->fatal_queues);
>  		sched_queue_delayed_work(sched, tick, 0);
> -		goto out_put_heap_pool;
> +		goto out;
>  	}
>  
>  	mutex_lock(&sched->lock);
> -	csg_id = group->csg_id;
> -	if (csg_id >= 0) {
> +
> +	drm_WARN_ON(&ptdev->base, queue->tiler_oom.new_chunk_va);
> +	queue->tiler_oom.new_chunk_va = new_chunk_va;
> +
> +	if (group->csg_id >= 0) {
>  		struct panthor_fw_csg_iface *csg_iface;
>  		struct panthor_fw_cs_iface *cs_iface;
>  
> -		csg_iface = panthor_fw_get_csg_iface(ptdev, csg_id);
> -		cs_iface = panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
> +		csg_iface = panthor_fw_get_csg_iface(ptdev, group->csg_id);
> +		cs_iface = panthor_fw_get_cs_iface(ptdev, group->csg_id, cs_id);
> +
> +		/* Sync with IRQ handler. Especially import to make acking of
                                                     ^ important
> +		 * CS_TILER_OOM and update of group->tiler_oom atomic
> +		 */
> +		spin_lock(&sched->events_lock);
> +
> +		/* The group could have been just resumed with a pending
> +		 * CS_TILER_OOM. In this case, the FW will clear the pending
> +		 * CS_TILER_OOM for a brief moment, before it re-raises the
> +		 * event. That is why we must check req^ack here, since we
> +		 * can't ack the event in that case. In this case, the event
> +		 * will re raised again, so we handle the event then.
> +		 */
> +		if ((cs_iface->input->req ^ cs_iface->output->ack) & CS_TILER_OOM) {
> +			cs_iface->input->heap_start =
> +				queue->tiler_oom.new_chunk_va;
> +			cs_iface->input->heap_end =
> +				queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va = 0;
> +
> +			panthor_fw_update_reqs(cs_iface, req,
> +					       cs_iface->output->ack,
> +					       CS_TILER_OOM);
> +			panthor_fw_toggle_reqs(csg_iface, doorbell_req,
> +					       doorbell_ack, BIT(cs_id));
> +			panthor_fw_ring_csg_doorbells(ptdev,
> +						      BIT(group->csg_id));

A comment that you removed earlier in group_process_timer_oom() states that we
want to run panthor_heap_grow() without holding the scheduler lock. However, here
when we ring the doorbells we could potentially get another OOM interrupt and
end up wanting to allocate again. I know the existing code was already doing that,
but I wonder if we should try to release the locks before we ring the doorbells.

> +		} else {
> +			/* It is possible that the cs_slot_prog_locked()
> +			 * privided a chunk and acked the event already.
> +			 * If that is the case, then we are holding on to a
> +			 * chunk which is potentially not needed. Free it!
> +			 * If that is not the case, then we will receive a
> +			 * new CS_TILER_OOM event and alloc a new anyway.
> +			 */
> +			return_chunk_va = queue->tiler_oom.new_chunk_va;
> +			queue->tiler_oom.new_chunk_va = 0;
> +		}
>  
> -		cs_iface->input->heap_start = new_chunk_va;
> -		cs_iface->input->heap_end = new_chunk_va;
> -		panthor_fw_update_reqs(cs_iface, req, cs_iface->output->ack, CS_TILER_OOM);
> -		panthor_fw_toggle_reqs(csg_iface, doorbell_req, doorbell_ack, BIT(cs_id));
> -		panthor_fw_ring_csg_doorbells(ptdev, BIT(csg_id));
> +		group->tiler_oom &= ~BIT(cs_id);
> +
> +		spin_unlock(&sched->events_lock);
>  	}
> -	mutex_unlock(&sched->lock);
>  
> -	/* We allocated a chunck, but couldn't link it to the heap
> -	 * context because the group was scheduled out while we were
> -	 * allocating memory. We need to return this chunk to the heap.
> -	 */
> -	if (unlikely(csg_id < 0 && new_chunk_va))
> -		panthor_heap_return_chunk(heaps, heap_address, new_chunk_va);
> +	mutex_unlock(&sched->lock);
>  
> -	ret = 0;
> +out:
> +	if (return_chunk_va)
> +		panthor_heap_return_chunk(heaps, heap_address, return_chunk_va);
>  
> -out_put_heap_pool:
>  	panthor_heap_pool_put(heaps);
>  	return ret;
>  }
>  
>  static void group_tiler_oom_work(struct work_struct *work)
>  {
> +	u32 tiler_oom;
>  	struct panthor_group *group =
>  		container_of(work, struct panthor_group, tiler_oom_work);
> -	u32 tiler_oom = atomic_xchg(&group->tiler_oom, 0);
> +
> +	scoped_guard(spinlock, &group->ptdev->scheduler->events_lock)
> +		tiler_oom = group->tiler_oom;
>  
>  	while (tiler_oom) {
>  		u32 cs_id = ffs(tiler_oom) - 1;
> @@ -1620,13 +1692,36 @@ cs_slot_process_tiler_oom_event_locked(struct panthor_device *ptdev,
>  	struct panthor_scheduler *sched = ptdev->scheduler;
>  	struct panthor_csg_slot *csg_slot = &sched->csg_slots[csg_id];
>  	struct panthor_group *group = csg_slot->group;
> +	struct panthor_queue *queue;
> +	struct panthor_fw_cs_iface *cs_iface =
> +		panthor_fw_get_cs_iface(ptdev, csg_id, cs_id);
>  
>  	lockdep_assert_held(&sched->events_lock);
>  
>  	if (drm_WARN_ON(&ptdev->base, !group))
>  		return;
>  
> -	atomic_or(BIT(cs_id), &group->tiler_oom);
> +	if (cs_iface->output->heap_frag_end > cs_iface->output->heap_vt_end ||
> +	    cs_iface->output->heap_vt_end >= cs_iface->output->heap_vt_start) {
> +		drm_err(&ptdev->base, "Heap data mismatch");
> +		atomic_or(BIT(cs_id), &group->fatal_queues);
> +		sched_queue_delayed_work(sched, tick, 0);
> +		return;
> +	}
> +
> +	queue = cs_id < group->queue_count ? group->queues[cs_id] : NULL;
> +	if (drm_WARN_ON(&ptdev->base, !queue))
> +		return;
> +
> +	/* Save the OOM data, this allows us to process the OOM even if the
> +	 * group is scheduled out.
> +	 */
> +	queue->tiler_oom.heap_address = cs_iface->output->heap_address;
> +	queue->tiler_oom.vt_start = cs_iface->output->heap_vt_start;
> +	queue->tiler_oom.vt_end = cs_iface->output->heap_vt_end;
> +	queue->tiler_oom.frag_end = cs_iface->output->heap_frag_end;
> +
> +	group->tiler_oom |= BIT(cs_id);
>  
>  	/* We don't use group_queue_work() here because we want to queue the
>  	 * work item to the heap_alloc_wq.
> @@ -1987,8 +2082,6 @@ group_unbind_locked(struct panthor_group *group)
>  
>  	panthor_vm_idle(group->vm);
>  
> -	/* Tiler OOM events will be re-issued next time the group is scheduled. */
> -	atomic_set(&group->tiler_oom, 0);
>  	if (cancel_work(&group->tiler_oom_work))
>  		group_put(group);
>  
> -- 
> 2.43.0
>

Otherwise the changes look good to me.

Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>

Best regards,
Liviu


-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
