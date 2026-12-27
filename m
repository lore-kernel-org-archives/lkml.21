Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798412616;
	b=DhK7RlNEdjfc+cnEi8n83i4cteyMg0dtYCWyrSdpTJHvh+gp7kxa1ofSroqqq6SLVuUl
	 uotLXxb5Lzp7dvHCviD9eBpBr+xeGGjwwY0TSAsfIfyj8rmTd8Ap/vkbCaYkhNuxsB/zM
	 Cpf9tjCvEIC/2QY/tP+xQJuabMcQ2FPwtODndodIIN8YKSFg6l2lxDdt8JN0Bq+7nYP+p
	 1KClL0Tnx/F5aGuLTh4HUkHLsGpJgPiWvuD5J1leiEyzdN/8Z+KBHJlrh31NVt9tIRBun
	 aE2pmekUmoOLUcksTHFaPGb+ojRLz05H4BYXH6JCcxy9vK+Xx1+TvtRlMXskg0lRvtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798412616;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8sywhDhCcXdd6UI3FqGHyzb+lSMe1gXXDuhdUOWKSKI=;
	b=I5+NnUq82gYct614ZxxtF7ZIU7J5YvYcfJBnbbgFKBQHFssOsTm2NCVpGByuuEIlwiFM
	 axhc7UQdSOEa/6nxdHsSzHfVsqHO3QGC6R/wslIvGyFMDWuLTfzk1hE5URlGa36bFdslq
	 YBD0TqrPVfhPLGTVX0OteYJHrJfDhISR6bGxB1QNhcJrtpRSiHMeR+6LlV/nk7+vxnLmv
	 iahag16na3tbsdcNTpA6Pli2dEp0Hz4ti6YTeE3unjBdlWKF+freM+YGCk3f2B+mCIyXu
	 KLDuGjcy+kA7NaW1lfUDbJaWAXNQJeGmiaKLx3BNDDOTCK6Dl2/AUYHNHumNDRJUlWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=dy6fKmU4;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=WOpnHOlf;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8BD606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 23:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=dy6fKmU4;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=WOpnHOlf
DKIM-Signature: a=rsa-sha256; b=dy6fKmU4AbCZNwSdt/BdPrRGEc3VHXZrHylxdSAzBH5UeTVltMDqduYu8NenCCJQyW42pwiVl3JfQThG8fA77NchKOcBmoXuF99uESFCg0wlW/T94Zdaowjl2ceMCd8A2/Cy7l7XkCFSYVZdO1TOYA47D5ToQo0mrVDtnDPtlfz+RiSJ0l0Lsmy/yTae2ah77JJyyxQc3xZ0ORbbn9XMCcZ0Ekyq5/MRYvTHdpm3A67+OIBX+rT6/V9ySUCxvyZRsAIaGf/wfFVvuADXv1LXEkNX4299ILTuPAuFdZJdYa9vyLQqGIDFKBhGOIBd8/6a9pP+L5OMygTVFTtKuvK7AA==; s=purelymail1; d=atomlin.com; v=1; bh=t9/EvD96Vob5zWnyAas/xe3u44NXhtKcax8tDstQ0+I=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=WOpnHOlfMaD/czcJmu6Z10sf3PXlUHTJ6pO+R4eOdRlfEPBjz2l5OowKtY60dd89kWzPg9dliLIUlgZDBQBUJBUjuBL/Rr9lmqoITW9BVrTvtv+0Wd42zNzLhRdvbeQ3F49VIypf9Q8GDPdwZGDbmy4NdHnj3yFx6VzcXmhs7sl5Iu150q4f9c0jaDUb7le6gI9g1OZrdOdj2RhoJPbnsFsfQg6Fi4Fp0ksreBfole9d3jZALcXLvqim2U8l4Go0iyuFkTqDELXXLINqDmKF6YDptr3s6j9I9NT1oKzv41n/S8le4NWoI+jFHbtpV1zcr4+Jo2ZcBiqLvVtnMTMCZA==; s=purelymail1; d=purelymail.com; v=1; bh=t9/EvD96Vob5zWnyAas/xe3u44NXhtKcax8tDstQ0+I=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1775089666;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sun, 27 Dec 2026 23:03:03 +0000 (UTC)
Date: Sun, 27 Dec 2026 18:03:02 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: tom.leiming@gmail.com, hare@suse.de, dwagner@suse.de, 
	emilne@redhat.com, frederic@kernel.org, marco.crivellari@suse.com, tj@kernel.org, 
	sean@ashe.io, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v6] blk-mq: dispatch kworker to housekeeping CPU when
 hctx cpumask is empty
Message-ID: <dvdgg6dwagi7b34bdunkxnkit57ladf2k4vccyhgomvecrgaeu@2v2vjslimzno>
References: <20261226172701.1185552-1-atomlin@atomlin.com>
 <878e9ff8-3bfa-47c2-b35f-3a765580b06f@kernel.dk>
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
In-Reply-To: <878e9ff8-3bfa-47c2-b35f-3a765580b06f@kernel.dk>

On Sat, Dec 26, 2026 at 11:57:48AM -0700, Jens Axboe wrote:
> What follows below is an LLM review of the patch.

Hi Jens, Ming,

> Applied to axboe/block-7.5 (09c6a57ac580). Build is clean, with and
> without CONFIG_CPU_ISOLATION. The code is correct and does what it
> says in a VM; the open points are in the commit message, and one
> unanswered comment from Ming on v3. Has issues, minor; no respin of
> the code needed.
> 
> Tested in a VM (8 CPUs, isolcpus=domain,4-7, PROVE_LOCKING, null_blk
> with mq-deadline and queue depth 2), tracing where blk_mq_run_work_fn
> is queued and run. Script and output are attached:
> attach/isol-test.sh, attach/test-base.txt, attach/test-patched.txt.
> 
>   reads from isolated CPU 6        base            patched
>   8 queues (empty hctx cpumask)    all on CPU 6    CPUs 0-3
>   1 queue                          all on CPU 6    CPUs 0-3
>   reads from housekeeping CPU 1    CPU 1           CPU 1
> 
> No lockdep or RCU splats on either kernel.

Thank you for testing.

> Ming replied to v3 that the current code follows what schedule_work()
> and the other workqueue APIs do for work queued from an isolated CPU,
> and asked for that to be handled there if it is considered wrong:
> 
> https://lore.kernel.org/all/20261016052203.489760-1-atomlin@atomlin.com/
> 
> I don't see an answer to that in the thread, and the v4..v6 change
> logs don't take it up. The commit message still describes the local
> run as an unintended result of a46c27026da1, which is not how the
> author of that commit reads it. Can you answer that, and say in the
> commit message why blk-mq should differ from the rest here?

Apologies to Ming for leaving that point unanswered on-list.

Unlike generic schedule_work() callers, blk-mq has two specific properties
here:

    1.  So kblockd_workqueue has to remain WQ_PERCPU for normal multi-queue
        dispatch (commit 28747fcd2211 ("block: remove WQ_POWER_EFFICIENT
        from kblockd")). So, it cannot simply move to an unbound workqueue
        the way most schedule_work() users can, and changing WQ_PERCPU
        globally would break callers that genuinely require local-CPU
        execution. As Frederic noted on v4, opt-in workqueue support
        (WQ_PREFER_PERCPU) is still separate and not backportable to stable
        trees.

    2.  Commit a46c27026da1 cleared isolated CPUs from hctx->cpumask.
        Since blk_mq_run_hw_queue() checks:

           if (async || !cpumask_test_cpu(raw_smp_processor_id(), hctx->cpumask))

        Even synchronous submissions (i.e. async == false) from an isolated
        CPU are now redirected into blk_mq_delay_run_hw_queue(hctx, 0)
        instead of dispatching inline in the submitting task's context.
        When blk_mq_hctx_next_cpu() then returns WORK_CPU_UNBOUND,
        zero-delay queueing on per-CPU kblockd_workqueue lands right back
        on the local isolated CPU as a SCHED_NORMAL kworker, which a
        SCHED_FIFO workload can starve.

I will update the commit message to explain this directly instead of
framing it as defeating a46c27026da1's intent.

> It matters for the Fixes: and stable tags as well. The
> nr_hw_queues == 1 case returned WORK_CPU_UNBOUND long before
> a46c27026da1, so for single queue devices this is a change in
> behaviour for IO submitted from an isolated CPU rather than a fix
> for that commit.

While the nr_hw_queues == 1 branch itself predates a46c27026da1,
blk_mq_map_swqueue() strips isolated CPUs from hctx->cpumask for
single-queue devices too. So, a46c27026da1 likewise redirected synchronous
blk_mq_run_hw_queue(hctx, false) calls from isolated CPUs into zero-delay
WORK_CPU_UNBOUND dispatch on the local kworker. Offloading explicitly async
single-queue dispatches from isolated CPUs to a housekeeping CPU aligns
with a46c27026da1 and leaves housekeeping CPUs and non-isolation configs
unchanged. With that clarified in the commit log, keeping "Fixes:
a46c27026da1" and "Cc: stable" makes sense to me, though I am fine dropping
"Cc: stable" if you prefer.

> The isolated cpuset partition case is only covered for queues that
> were mapped after the partition was made. hctx->cpumask has the
> isolated CPUs removed in blk_mq_map_swqueue() only, and nothing
> remaps the queues when the HK_TYPE_DOMAIN mask changes. For a queue
> that was mapped before, blk_mq_hctx_empty_cpumask() is false, so
> blk_mq_hctx_next_cpu() never gets to the new helper and returns the
> isolated CPU from hctx->cpumask.

Understood. That matches the existing "FIXME:" in blk_mq_map_swqueue() for
propagating dynamic cpuset isolation changes to hctx->cpumask. I will
narrow the commit message to state that isolated cpuset partitions are
covered for queues mapped after the partition is created (and for
single-queue devices), leaving dynamic hctx->cpumask remapping to a
separate change.

> Two smaller things. This picks a new CPU on every call, where the
> regular path stays on one CPU for BLK_MQ_CPU_WORK_BATCH runs, so
> hctx->run_work moves between all housekeeping CPUs under load (it
> was spread over CPUs 0-3 in the test above).

So blk_mq_hctx_empty_cpumask() relies on hctx->next_cpu >= nr_cpu_ids to
indicate an empty cpumask, so we cannot store a housekeeping CPU in
hctx->next_cpu without changing that check or adding state to
blk_mq_hw_ctx, and nr_hw_queues == 1 did not batch on next_cpu_batch
previously either. Per-call round-robin matches wq_select_unbound_cpu() for
unbound work queued from isolated CPUs, __queue_work() still pins active
work to last_pool for non-reentrancy, and re-queues from the housekeeping
worker itself stay local via WORK_CPU_UNBOUND.

> And q->requeue_work is still queued with WORK_CPU_UNBOUND by
> blk_mq_kick_requeue_list() and blk_mq_delay_kick_requeue_list(), so a
> requeue from an isolated CPU runs the kblockd worker there like before. I
> did not test that one.

Agreed. Since q->requeue_work was untouched by a46c27026da1, I would prefer
to keep this fix minimal for backporting and address q->requeue_work in a
small follow-up patch or leave it for WQ_PREFER_PERCPU, if you would like.

Kind regards,
-- 
Aaron Tomlin
