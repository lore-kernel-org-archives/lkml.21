Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981689;
	b=fC2+k9rFALTxssXIYl5cy/yns6B/eKXomACgJZnLcF2gSzbMJvs9sV4KF6eNrYlhFv+4
	 UhtNiEeppf+Zbcp9VJQ8pyVY8whHw8id3o3MStNwEBcflrlCI33Ne90kjP7Az4Lp/bUKS
	 z85UgBe1snYWlkQxo6mLusDWVE5+9AxogfB3vzuS5glbz34WM/y/LJ2ql4NqwzbAHHqag
	 wz+0hS/hiiEQAdcJkZoMDf7ywsrR09Jjt5TMDX3LOjJjGW17JWFvYXu8Gf58zNm1wPKje
	 RGrY8akCJ83SpylMVxKWbxdwilKKq4epbP75fni4TJ5IVYVHRwKs9fmYbHdsGBtrOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=iOOsLiRSSS2Qs48lwepFps9z2LZXvpbKf3So2DbdmGo=;
	b=Tj/qHnSIgIHp4Guc3dfLryuBPaowaAySuD7vIpPBjA073i+6bepli1vjANZlXJ/aP72l
	 lSgyo6RE9SbM0TOjcaIuV3Xhqtyacv6ZClUqRwVUP97fH7vfwLjtos9H9MLpcwGeG1Tgl
	 P06uMy3A2+/SYDvGY2qmD3YzUxPGDMYT0MqIyPEvtn6jxETksOLFpxiRaVyB/OJvoso2i
	 A9GVjW1PqarUeDnfeUT0+1lMUKevfmVpwyYtYI0W6N3Bkjs0PrPCavcX5HA50rlmUyQ5t
	 WdMP5+sO1rNH/WomtyXowACqNRRO5HhGMqihabyndfOeD6MOXSHOAObSnhbzYbfGDgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KI5XH42e;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C4606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=KI5XH42e
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38ab8092b33so2094287eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797981687; x=1798586487; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iOOsLiRSSS2Qs48lwepFps9z2LZXvpbKf3So2DbdmGo=;
        b=KI5XH42eSUCY8gzSE5vpOh8I36Joo1wDxxOPSXD70R/Wn1bvNX8HHftJhRbPANFItC
         xj23fRl3n2vwoX4Lr69FhiASDUwBPaSTK2fiAqvTJ8n5yXpWqvXZxM6mGhbjKIKUdQkn
         zvLKn2goG4lhx4TU8wnHcQZPVgNd6lZlpQA8WZ0Q4jlBKBHNTG0YnY3tgL4l00M59H5M
         oSTZTUq1J3AZLY89ORrr1fsZqZ4O4SH8wQk6xgUALv4XkG4a8se0KJjtoUqfjdIkbWBG
         J+FuGgh+MRq9Cw2RJoWlJX3WVXXBz8zGN3cx2Lif+F2avHQaceo5PM07znyO/Z0FfaCX
         VZGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797981687; x=1798586487;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iOOsLiRSSS2Qs48lwepFps9z2LZXvpbKf3So2DbdmGo=;
        b=TP1Pgh+jgucwwMym67V8tXIO8nK5pUxuWBtAbRPhxOa73Pb+71ICB0ZRQwua/MtiOs
         t9wFs3x7uNoRwFS6IhtlEaqUDxPl24NU7OFfgVetXIY2l66dNvdAlKhLjEhwOKLD8B8Y
         ud/tH7mWM+CZu4LHsokSbxjkKHcWmorrAioIBmXuht7RV04FXuB4IMRLr71Bnd/4JO67
         V+xcdf/WYzAGJOt8q6554/gDrDgZjt3BS3wnQ23QiXKywt1MIyLwSVvR36IvlaKCKh48
         xWMnXRfJDOWBihQsmx90tqdR/bH6j69TUIU/8UiqXVl9srP7Ea5vTn/NqZpNLNGa7/19
         Vq/Q==
X-Forwarded-Encrypted: i=1; AL+hErGgJRSUdLQW5xBIwZA9sB0RQYKF5pZJDVvC4W7DWd5V6k5BfU4+qGk86dILham/jifjpsCJ+rdxWsJSuoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtOwRCB0aEPaceQNqy4pf1v3jFk8cptPYP9dZYmLcQPtGGZHPr
	RKCxMzUFA0Ebb0vzWKUHBh36wxKUUbeMuD1nPpM0B48g2ZHiLF6N9cAL001RYb92LoY=
X-Gm-Gg: AZFdTZfZi+GklU/u+9oFvSoqhkeqt8sfF95Devy2Xlir2di2IRTFReX8teNpi8iROXh
	QxLgdq30ZB/ZKNxdUi7Pg3mUdz56X+fgV/FEFdeR/m3sId9jbYrbtUXUiUuTStD7OmccIrjDELO
	1DSd82iImwv793Td3KvbIoa6Gtl2anM1PVyzal9SRdp8MbWUS2reAvw7Jg/2lcbnQOiigNgUxKN
	O8vujPJa1/jcmzKuEDt7K3Y8aamwYL8w/4G2LqK+B0NoGADLSSj0T2HgtwNj0FIJtbT9OTMwHr4
	7+cJJVMZFhNEovacKQs8DICsbukR7GKfUM6sg8raVa531uKbpTOAw/Fsmq7WpTpT99VN2QRq+9x
	dNlK1Rv1oudmjkS7+qcxLzM64tGT4cFjv8SsIi2r86rogTtPac67Cj6h7b72ZaqeMzCKv8cjqtF
	OUeRIgXCe+peSWQG0NGpklGSqlzgaC+Kis/HWPc9DX9rTssa0nZLs5oI7pqXIoGHGLCRKNxLPsr
	8Uozi/T6AprQbFOhZPIkAXupsWCtzml3ES/AXZAeMDK24oYzXtJ4dDhiBpcgS5z26dp30IN7Zwf
	FNsCXqh+aBp0yvpSW1400oA3RqMrHYblvAooCkqzw9o2+98abytTCER9+pvUIkAXKmEfCiA=
X-Received: by 2002:a05:7300:6da4:b0:38a:7abd:3c72 with SMTP id 5a478bee46e88-38b278b27b6mr4810095eec.13.1797981686532;
        Tue, 22 Dec 2026 15:21:26 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm30678320eec.4.2026.12.22.15.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:21:25 -0800 (PST)
Date: Tue, 22 Dec 2026 15:21:24 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Hannes Reinecke <hare@suse.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 15/17] nvme-fc: Hold inflight requests while in
 FENCING state
Message-ID: <20261222232124.GF724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-16-mkhalfella@purestorage.com>
 <508eed68-2633-45dd-b503-65c62b5fe16c@suse.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <508eed68-2633-45dd-b503-65c62b5fe16c@suse.de>

On Mon 2026-11-16 08:52:37 +0100, Hannes Reinecke wrote:
> On 11/14/26 4:04 AM, Mohamed Khalfella wrote:
> > When a controller enters FENCING, its inflight requests must not be
> > completed until CCR or CQT guarantees that the target can no longer
> > execute them. Completing them earlier lets multipath resubmit them on
> > another path while the original command may still run on this one.
> > 
> > nvme-fc currently cannot hold requests across the fence.
> > nvme_fc_fencing_work() tears the association down first, so the LLDD
> > can finish unregistering the remoteport/localport, and
> > nvme_fc_delete_association() completes all requests as part of the
> > teardown. nvme_fc_fcpio_done() also completes requests that finish with
> > an error, which happens to every request aborted by the teardown.
> > 
> > Split nvme_fc_delete_association() in two:
> > 
> >   - __nvme_fc_teardown_association() aborts outstanding ios, waits for
> >     the aborts to drain, sends Disconnect, deletes the hw queues and
> >     marks the controller inactive on the rport. It completes no
> >     requests.
> > 
> >   - nvme_fc_flush_held_requests() completes the held requests and
> >     unquiesces the queues.
> > 
> > nvme_fc_delete_association() calls both, as before.
> > nvme_fc_fencing_work() calls the teardown up front and the flush only
> > after nvme_fence_ctrl() returns, before moving to FENCED. The queues
> > stay quiesced in between, so nothing new reaches the dead association.
> > 
> > In nvme_fc_fcpio_done(), start recovery first and hold the request
> > only if the controller is FENCING afterwards, since a held request is
> > completed only by the flush that fencing_work runs. If the claim fails
> > because a reset, a delete, or a connect in progress owns the controller,
> > the request is completed at once and that owner finishes the teardown.
> > A held request cannot be completed behind the fence's back because
> > nvme_fc_timeout() returns BLK_EH_RESET_TIMER while FENCING, and
> > nvme_fc_start_ioerr_recovery() does nothing in FENCING.
> > 
> > Track held requests explicitly in op->state with a new
> > FCPOP_STATE_HELD, and have the flush complete only those. An op enters
> > HELD only through cmpxchg(COMPLETE -> HELD) in nvme_fc_fcpio_done().
> > For each busy request, the flush does cmpxchg(COMPLETE -> IDLE) and
> > cancels the request only if it saw HELD. This settles the race with an
> > nvme_fc_fcpio_done() that has already moved its op to COMPLETE but has
> > not yet decided whether to hold it. Teardown does not wait for such an
> > op, since it was no longer ACTIVE when the aborts were issued:
> > 
> >   - nvme_fc_fcpio_done() wins: the op is HELD and the flush cancels it.
> >   - The flush wins: the op is IDLE, the hold cmpxchg fails and
> >     nvme_fc_fcpio_done() completes the request itself.
> > 
> > The flush must use a single cmpxchg. Reading the state and then acting
> > on it would let the op become HELD in between and leave the request
> > with nothing to complete it.
> > 
> > Both cases rely on the flush being the only thing that can move an op
> > out of COMPLETE behind nvme_fc_fcpio_done(), so make
> > __nvme_fc_abort_op() use cmpxchg(ACTIVE -> ABORTED). It used
> > xchg(ABORTED) and then restored the old value if the op was not ACTIVE,
> > so for a moment such an op read as ABORTED. A hold cmpxchg that ran in
> > that moment would fail and complete the request in the middle of the
> > fence.
> > 
> > Count an aborted op down only after nvme_fc_fcpio_done() has completed
> > or held its request, so that teardown, once it stops waiting, knows
> > every aborted request has been decided. The count-down now runs outside
> > ctrl->lock, so make ctrl->iocnt an atomic_t and wait for it with
> > wait_event().
> > 
> > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > ---
> >   drivers/nvme/host/fc.c | 171 +++++++++++++++++++++++++++++++++--------
> >   1 file changed, 139 insertions(+), 32 deletions(-)
> > 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 095adc9011cc..5e8977ad51cf 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> > @@ -83,6 +83,7 @@ enum nvme_fcpop_state {
> >   	FCPOP_STATE_ACTIVE	= 2,
> >   	FCPOP_STATE_ABORTED	= 3,
> >   	FCPOP_STATE_COMPLETE	= 4,
> > +	FCPOP_STATE_HELD	= 5,
> >   };
> >   
> >   struct nvme_fc_fcp_op {
> > @@ -172,7 +173,7 @@ struct nvme_fc_ctrl {
> >   
> >   	struct kref		ref;
> >   	unsigned long		flags;
> > -	u32			iocnt;
> > +	atomic_t		iocnt;
> >   	wait_queue_head_t	ioabort_wait;
> >   
> >   	struct nvme_fc_fcp_op	aen_ops[NVME_NR_AEN_COMMANDS];
> > @@ -990,6 +991,8 @@ fc_dma_unmap_sg(struct device *dev, struct scatterlist *sg, int nents,
> >   static void nvme_fc_ctrl_put(struct nvme_fc_ctrl *);
> >   static int nvme_fc_ctrl_get(struct nvme_fc_ctrl *);
> >   
> > +static void __nvme_fc_teardown_association(struct nvme_fc_ctrl *ctrl);
> > +static void nvme_fc_flush_held_requests(struct nvme_fc_ctrl *ctrl);
> >   static void nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl);
> >   static void nvme_fc_reconnect_or_delete(struct nvme_fc_ctrl *ctrl, int status);
> >   
> > @@ -1828,12 +1831,11 @@ __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
> >   	 * path, must not still be in progress in the LLDD then.
> >   	 */
> >   	spin_lock_irqsave(&ctrl->lock, flags);
> > -	opstate = atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
> > -	if (opstate != FCPOP_STATE_ACTIVE) {
> > -		atomic_set(&op->state, opstate);
> > -	} else {
> > +	opstate = atomic_cmpxchg(&op->state, FCPOP_STATE_ACTIVE,
> > +				 FCPOP_STATE_ABORTED);
> > +	if (opstate == FCPOP_STATE_ACTIVE) {
> >   		op->flags |= FCOP_FLAGS_TERMIO;
> > -		ctrl->iocnt++;
> > +		atomic_inc(&ctrl->iocnt);
> >   	}
> >   	spin_unlock_irqrestore(&ctrl->lock, flags);
> >   
> 
> Nit: You could've moved the change from atomic_xchg() to 
> atomic_cmpxchg() to patch 12, to keep this change cleaner.

Good point. It makes the changes clearer like suggested, I moved it.

> 
> > @@ -1863,19 +1865,27 @@ nvme_fc_abort_aen_ops(struct nvme_fc_ctrl *ctrl)
> >   }
> >   
> >   static inline void
> > +__nvme_fc_fcpop_count_one_down(struct nvme_fc_ctrl *ctrl)
> > +{
> > +	if (atomic_dec_return(&ctrl->iocnt) == 0)
> > +		wake_up(&ctrl->ioabort_wait);
> > +}
> > +
> > +static inline bool
> >   __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
> >   		struct nvme_fc_fcp_op *op, int opstate)
> >   {
> >   	unsigned long flags;
> > +	bool ret = false;
> >   
> >   	if (opstate == FCPOP_STATE_ABORTED) {
> >   		spin_lock_irqsave(&ctrl->lock, flags);
> > -		if (op->flags & FCOP_FLAGS_TERMIO) {
> > -			if (!--ctrl->iocnt)
> > -				wake_up(&ctrl->ioabort_wait);
> > -		}
> > +		if (op->flags & FCOP_FLAGS_TERMIO)
> > +			ret = true;
> >   		spin_unlock_irqrestore(&ctrl->lock, flags);
> >   	}
> > +
> > +	return ret;
> >   }
> >   
> >   static void nvme_fc_fencing_work(struct work_struct *work)
> > @@ -1894,12 +1904,14 @@ static void nvme_fc_fencing_work(struct work_struct *work)
> >   	 */
> >   	nvme_stop_keep_alive(ctrl);
> >   	cancel_work_sync(&ctrl->async_event_work);
> > -	nvme_fc_delete_association(fc_ctrl);
> > +	if (test_and_clear_bit(ASSOC_ACTIVE, &fc_ctrl->flags))
> > +		__nvme_fc_teardown_association(fc_ctrl);
> >   
> >   	rem = nvme_fence_ctrl(ctrl);
> >   	if (rem)
> >   		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
> >   
> > +	nvme_fc_flush_held_requests(fc_ctrl);
> >   	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
> >   	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
> >   		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
> > @@ -1982,7 +1994,7 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >   	struct nvme_command *sqe = &op->cmd_iu.sqe;
> >   	__le16 status = cpu_to_le16(NVME_SC_SUCCESS << 1);
> >   	union nvme_result result;
> > -	bool terminate_assoc = true;
> > +	bool op_term, hold = false, terminate_assoc = true;
> >   	int opstate;
> >   
> >   	/*
> > @@ -2113,22 +2125,58 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >   	terminate_assoc = false;
> >   
> >   done:
> > +	/*
> > +	 * Start recovery before completing or holding anything. A held
> > +	 * request is only completed by nvme_fc_flush_held_requests(), which
> > +	 * fencing_work runs once the fence is over, so a request may only be
> > +	 * held once FENCING has been claimed and fencing_work is guaranteed
> > +	 * to run. If the claim fails because a reset or a delete already owns
> > +	 * the controller, the request is completed below and that owner
> > +	 * tears the association down.
> > +	 */
> > +	if (terminate_assoc) {
> > +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> > +		hold = nvme_ctrl_state(&ctrl->ctrl) == NVME_CTRL_FENCING;
> > +	}
> > +
> >   	if (op->flags & FCOP_FLAGS_AEN) {
> >   		nvme_complete_async_event(&queue->ctrl->ctrl, status, &result);
> > -		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +		if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
> > +			__nvme_fc_fcpop_count_one_down(ctrl);
> >   		atomic_set(&op->state, FCPOP_STATE_IDLE);
> >   		op->flags = FCOP_FLAGS_AEN;	/* clear other flags */
> >   		nvme_fc_ctrl_put(ctrl);
> > -		goto check_error;
> > +		return;
> >   	}
> >   
> > -	__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +	/*
> > +	 * We can not access op after the request is completed because it can
> > +	 * be reused immediately. At the same time we want to wakeup the thread
> > +	 * waiting for ongoing IOs _after_ requests are completed. This is
> > +	 * necessary because that thread will start canceling inflight IOs
> > +	 * and we want to avoid request completion racing with cancellation.
> > +	 */
> > +	op_term = __nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +
> > +	/*
> > +	 * If the controller is FENCING, do not complete this request now.
> > +	 * Move the op to HELD and let nvme_fc_cancel_held_requests() cancel
> > +	 * it when it is safe to do so. HELD is only reachable from COMPLETE
> > +	 * through this cmpxchg: if the cancellation has already walked the
> > +	 * tagset it moved the op out of COMPLETE, the cmpxchg fails and the
> > +	 * request is completed here instead. Either way exactly one path
> > +	 * completes it.
> > +	 */
> > +	if (hold && atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> > +				   FCPOP_STATE_HELD) == FCPOP_STATE_COMPLETE)
> > +		goto check_op_term;
> > +
> >   	if (!nvme_try_complete_req(rq, status, result))
> >   		nvme_fc_complete_rq(rq);
> >   
> > -check_error:
> > -	if (terminate_assoc)
> > -		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> > +check_op_term:
> > +	if (op_term)
> > +		__nvme_fc_fcpop_count_one_down(ctrl);
> >   }
> >   
> >   static int
> > @@ -2803,7 +2851,8 @@ nvme_fc_start_fcp_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_queue *queue,
> >   		 * cmd with the csn was supposed to arrive.
> >   		 */
> >   		opstate = atomic_xchg(&op->state, FCPOP_STATE_COMPLETE);
> > -		__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate);
> > +		if (__nvme_fc_fcpop_chk_teardowns(ctrl, op, opstate))
> > +			__nvme_fc_fcpop_count_one_down(ctrl);
> >   
> >   		if (!(op->flags & FCOP_FLAGS_AEN)) {
> >   			nvme_fc_unmap_data(ctrl, op->rq, op);
> > @@ -3261,22 +3310,22 @@ nvme_fc_create_association(struct nvme_fc_ctrl *ctrl)
> >   	return ret;
> >   }
> >   
> > -
> >   /*
> > - * This routine stops operation of the controller on the host side.
> > - * On the host os stack side: Admin and IO queues are stopped,
> > - *   outstanding ios on them terminated via FC ABTS.
> > - * On the link side: the association is terminated.
> > + * This routine tears down the association on the link side and releases
> > + * all LLDD resources: outstanding ios are terminated via FC ABTS, hw
> > + * queues are deleted and the controller is marked inactive on the
> > + * rport. Requests that nvme_fc_fcpio_done() decided to hold are NOT
> > + * completed here, the caller must follow up with
> > + * nvme_fc_flush_held_requests() once it is safe to release them.
> > + *
> > + * The caller must own the ASSOC_ACTIVE bit (test_and_clear_bit()).
> >    */
> >   static void
> > -nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
> > +__nvme_fc_teardown_association(struct nvme_fc_ctrl *ctrl)
> >   {
> >   	struct nvmefc_ls_rcv_op *disls = NULL;
> >   	unsigned long flags;
> >   
> > -	if (!test_and_clear_bit(ASSOC_ACTIVE, &ctrl->flags))
> > -		return;
> > -
> >   	spin_lock_irqsave(&ctrl->lock, flags);
> >   	set_bit(FCCTRL_TERMIO, &ctrl->flags);
> >   	spin_unlock_irqrestore(&ctrl->lock, flags);
> > @@ -3287,8 +3336,8 @@ nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
> >   	nvme_fc_abort_aen_ops(ctrl);
> >   
> >   	/* wait for all io that had to be aborted */
> > +	wait_event(ctrl->ioabort_wait, atomic_read(&ctrl->iocnt) == 0);
> >   	spin_lock_irq(&ctrl->lock);
> > -	wait_event_lock_irq(ctrl->ioabort_wait, ctrl->iocnt == 0, ctrl->lock);
> >   	clear_bit(FCCTRL_TERMIO, &ctrl->flags);
> >   	spin_unlock_irq(&ctrl->lock);
> >   
> 
> But this makes the spin_lock() here a bit pointless, protecting as it is
> only a single 'flags' value.

Yep. Looking at it closer, FCCTRL_TERMIO is no longer needed.

- FCCTRL_TERMIO is set and cleared in __nvme_fc_teardown_association()
  which does not run in LIVE state.
- nvme_async_event_work() does not call submit_async_event() if the
  controller is not in LIVE state.
- All codepath that transition the controller out of LIVE state flush
  async_event_work.
  - nvme_fc_ctrl_ioerr_work() runs in RESETTING state and it does
    flush(&ctrl->ctrl.async_event_work)
  - nvme_fc_fencing_work() runs in FENCING state has
    cancel_work_sync(&ctrl->async_event_work)
  - nvme_fc_reset_ctrl_work() in RESETTING state has nvme_stop_ctrl()
    which has flush_work(&ctrl->async_event_work)
  - nvme_do_delete_ctrl() in DELETING state has nvme_stop_ctrl()
    which calls flush_work(&ctrl->async_event_work).

I went a head and deleted FCCTRL_TERMIO altogether.

> 
> > @@ -3323,13 +3372,71 @@ nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
> >   	__nvme_fc_delete_hw_queue(ctrl, &ctrl->queues[0], 0);
> >   	nvme_fc_free_queue(&ctrl->queues[0]);
> >   
> > +	nvme_fc_ctlr_inactive_on_rport(ctrl);
> > +}
> > +
> > +static bool
> > +nvme_fc_cancel_held_request(struct request *req, void *data)
> > +{
> > +	struct nvme_fc_fcp_op *op = blk_mq_rq_to_pdu(req);
> > +	struct nvme_ctrl *ctrl = data;
> > +
> > +	/*
> > +	 * A single cmpxchg decides who completes this request. If the op is
> > +	 * HELD, nvme_fc_fcpio_done() is done with it and we cancel it. If it
> > +	 * is still COMPLETE, nvme_fc_fcpio_done() has not decided yet: move
> > +	 * it to IDLE so its own cmpxchg to HELD fails and it completes the
> > +	 * request itself (nvme_fc_complete_rq() sets IDLE anyway). Doing this
> > +	 * as read-then-cmpxchg would let the op become HELD in between and
> > +	 * leave it with no one to complete it.
> > +	 */
> > +	if (atomic_cmpxchg(&op->state, FCPOP_STATE_COMPLETE,
> > +			   FCPOP_STATE_IDLE) == FCPOP_STATE_HELD)
> > +		nvme_cancel_request(req, ctrl);
> 
> That is _soo_ odd. So you're doing a compare-exchange, but decode to act 
> on it only if the compare-exchange fails for one specific reason.
> What happens if 'op-state' has any other value?
> Is it still okay to move on?

Agreed, this is not common cmpxch() pattern where we act when it
succeeds. @req is a request we want to cancel, but we do not want to
race with nvme_fc_fcpio_done() that could be completing the request at
the same time. We could have missed aborting this request because it
op->state has been changed to COMPLETED before we aborted all ACTIVE
ops. [v6] had synchronize_rcu() which made sure we do not race with
cancellation code.

Here we care about two op states:

- COMPLETE: It tells us that nvme_fc_fcpio_done() might be working on
  the request now. Attempt moving op->state to IDLE, if that succeeds
  then nvme_fc_fcpio_done() will see it and complete the request now.
- HELD: cmpxch() failed because the op is held. It is on this codepath
  to cancel it so we go ahead and do that. It is likely this is a
  request we ABORTED earlier or the first request that triggered error
  recovery from LIVE state.

Other states:

- UNINIT: Do not care about.
- IDLE: Here the @req->state is in MQ_RQ_IN_FLIGHT. op->state of IDLE
  tells us request has been completed and we no longer care about it.
- ABORTED: We should not see this state. We already accounted and waited
  for this op to be completed.
- ACTIVE: We should not see this because we must have aborted all active
  requests earlier.

v6 - https://lore.kernel.org/all/20260920182936.2317916-16-mkhalfella@purestorage.com/

> 
> > +
> > +	return true;
> > +}
> > +
> > +static void
> > +nvme_fc_cancel_held_requests(struct nvme_ctrl *ctrl, struct blk_mq_tag_set *set)
> > +{
> > +	if (!set)
> > +		return;
> > +
> > +	blk_mq_tagset_busy_iter(set, nvme_fc_cancel_held_request, ctrl);
> > +	blk_mq_tagset_wait_completed_request(set);
> > +}
> > +
> > +/* Complete the requests nvme_fc_fcpio_done() held during the fence */
> > +static void
> > +nvme_fc_flush_held_requests(struct nvme_fc_ctrl *fc_ctrl)
> > +{
> > +	struct nvme_ctrl *ctrl = &fc_ctrl->ctrl;
> > +
> > +	nvme_fc_cancel_held_requests(ctrl, ctrl->tagset);
> > +	nvme_fc_cancel_held_requests(ctrl, ctrl->admin_tagset);
> > +
> >   	/* re-enable the admin_q so anything new can fast fail */
> > -	nvme_unquiesce_admin_queue(&ctrl->ctrl);
> > +	nvme_unquiesce_admin_queue(ctrl);
> >   
> >   	/* resume the io queues so that things will fast fail */
> > -	nvme_unquiesce_io_queues(&ctrl->ctrl);
> > +	nvme_unquiesce_io_queues(ctrl);
> > +}
> >   
> > -	nvme_fc_ctlr_inactive_on_rport(ctrl);
> > +/*
> > + * This routine stops operation of the controller on the host side.
> > + * On the host os stack side: Admin and IO queues are stopped,
> > + *   outstanding ios on them terminated via FC ABTS.
> > + * On the link side: the association is terminated.
> > + */
> > +static void
> > +nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
> > +{
> > +	if (!test_and_clear_bit(ASSOC_ACTIVE, &ctrl->flags))
> > +		return;
> > +
> > +	__nvme_fc_teardown_association(ctrl);
> > +	nvme_fc_flush_held_requests(ctrl);
> >   }
> >   
> >   static void
> 
> Cheers,
> 
> Hannes
> -- 
> Dr. Hannes Reinecke                  Kernel Storage Architect
> hare@suse.de                                +49 911 74053 688
> SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
> HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
