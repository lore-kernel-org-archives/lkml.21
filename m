Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888523;
	b=iJY0hS1cnzuSWDvBRE7ZIDWCJItfUVAtZipc0Y1mfEczxNGxkMWRqHiuLb++G8br1sqO
	 4HRti8ykcNW6WJ3m12X1RhOS9vanG/zCFWL2DgIxpPGPFEo1b2eigE4n2nwdcjXB2MuwZ
	 UXHdANiRvl/cTn84sFW2v/gPKvWSQJ7s/6HjDyVbnAQjkNztmXMJHF+gn6o9faGzAlkeQ
	 FmgKhazRG5d6vloG1IhO4rQ2VuedShl76VvWjfukWyrcE0/VU5H6BKy4sXtlveMOXRucR
	 8OT6sSgJPuuImmbYaX5SGky9kslzKYMh/0pI3o8FYXEzDL8py5yzN8lxDBVV9Czevhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=BCRNt+Di6uu8LRa3wagMkyiinliAHy3MwZWT9qqE3h8=;
	b=XMuFrCpc+b4SqOXI7/UQ2tv2zBd48ukTRK54O9+L3sCYdMfU5zrJ6shH8YzwjUKO0l9a
	 vXXWn3/RrUYJOumCQJTsr60bpIjeSb+RqZg1fE675IK4C3fP88DCevVmOiyMXPowELYIg
	 j9qaHJgtZRNCri/FlxmEoF9KmEIHkB+Z2o2WJNVsmjKgZ5yFwjIcPUAausP4U6qJbVI4z
	 5/ZNrBsclFFrHnkuoHQoQIy55pYSbBSbvtsdXGkGQ7lvbhOupFBU8WfA9fM5wMaAd9t1T
	 hPvHm2p5aeKsvLRDyAweyK9Cncep48OJ/tvQjjFh2WdFI2Paa/hGq+U1MdHY/gehehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=MiVpGqgM;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B18606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 21:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94B18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=MiVpGqgM
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1c00498b961so225192c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797888522; x=1798493322; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCRNt+Di6uu8LRa3wagMkyiinliAHy3MwZWT9qqE3h8=;
        b=MiVpGqgMGvp1mB0TfZQ0Il3NEx8kxQKBs8awy0ZpcimyXVrMvlTNUGhHF6xKDli4Px
         Pk+/6O/NnOAif7o5LWWZ7GZK69ZqejRBP3hM3KSGnGcRT1Cl+qPE+Q1jjXjieHyoPdkn
         pgO5PPNhrv0mMBaseFh6l6ELkWzuR6zEakLOao2/MUEvVIIaobBEcmwsXpBrJUi5CGNK
         fkt80+XGEiOs4j9v478HEbw7qrUbjJd/BY1Kq4MqcvLiY0Cc4+5G7LO0cf5vjrSocK2P
         2ZShq34FcNWbGKvPqaof9mdEQRq9IZCStFjgUe+9s9rbOV+8AfQ5Zo0ZVk4TGbjhQmHT
         xfzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797888522; x=1798493322;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BCRNt+Di6uu8LRa3wagMkyiinliAHy3MwZWT9qqE3h8=;
        b=o5lm/jmeze41hFhR3JxKEtTocxr2jOTiJ0Mxmgi5NQo9PWwD3Qqmfp2/jssPJcy4RR
         kOD2TfH0zOciSNfD83zO4TTsUa3ejB3qhokOLiAsSXchIft01NqX3fu50uWn9r5QIUhK
         iDIIWzn9b8D0yLBV1a/fBLhaJhYM4iGsyXjSGQph0wKCkSXVTYgGYLX+NmJpoOYnPPr2
         wgDGLxWmVOgmxzBjER8an5y8PWnFby2Mpeg6gjrMskUqEj5qzRrN/WYLmiWxjh/HyPoc
         DBMW8svqgSJfQoZrL5eCWroCW8zR/EtfZ4eYEp6Zzhu/KiCCcYkh33i2VrJqecfoTkrm
         nOXg==
X-Forwarded-Encrypted: i=1; AL+hErGt+y6mr0fVq8QSWoP+62DbtIYIe4ZBJ+yFLRzyedmUIub/XrOPYmGyFouomlDaJkkzeWg4AGFBW+B9Wm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7luX+8buENO79N8eAXCmCKg2l2ErSKnekBw5eVMAshpLmJngA
	18Lm/aJZZYjCk1KULR0eL/rCrAnLbEspqP7sn9VsiRCsk74MDj2FZmqqysLExUdQvUw=
X-Gm-Gg: AZFdTZeIOWlx374NH0u7yrV9YSuHOOe2FX7LCEXbQiB8pJ9zW0nGFVgEL8vTby23/V4
	wt6nK0xfxMr5HVZ7hlKI2JJ6YH+QzngZVqJKiJHj2L0ZK76sP1+6cHm6YhF9QjUdOeV9nOSeF2f
	IvffmTcEOMPKlNQRIj6SUFsIfxMpcOML52Er5KEiIL/uyR8Re9hyTzPtAhsGQf9WEvj0Fxu4q8O
	3j/8Qbxq+KfgZ5FTzWwywwQOKnVvdjSmqV4ZJFDOAds7ukvS9gSINcNXsdfVVdcYQ/9FG4DSy3j
	ILpmA1bNA2oGTMoAgYyPEk1JBqbMQHS0m02Qw6eMq2R5d4KDcNFzOv1Oe85tziokmTKLpK9cFjE
	IBfnRPIHYURonkSphU5Zw8OBx7Yry33wCxpYoQ2y0gKekwK/ufYe0XB3OyjFtVGj7fQ1h/b0ZfB
	dxvinikzg8L4X4K4pkwws2qkw0vQsEq6eO0zdrPwAWhF7iC9NIZbR0tmRVKlSmefY83A94IjWhF
	8B5GsMjYd9jL2fSRf5X1JRddGvuGuW/iniV0zH/AnnNM1Fa/BckP/U4o3JVe6vDiChTwJk2dkAj
	OV7gpd4bT+iZv4/5FHxJMtujjeBna/6PIVND35gP5FB2KaieEuU42++MgM0TG5hnR8O/pEE=
X-Received: by 2002:a05:701a:cb90:20b0:1b0:4272:4282 with SMTP id a92af1059eb24-1c1c25a5719mr8616724c88.17.1797888521212;
        Mon, 21 Dec 2026 13:28:41 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm26208165c88.9.2026.12.21.13.28.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:28:40 -0800 (PST)
Date: Mon, 21 Dec 2026 13:28:39 -0800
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
Subject: Re: [PATCH v7 12/17] nvme-fc: start error recovery instead of
 aborting timed out IOs
Message-ID: <20261221212839.GA724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-13-mkhalfella@purestorage.com>
 <fbaf5c21-51c4-4935-b001-989ba79091b3@suse.de>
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
In-Reply-To: <fbaf5c21-51c4-4935-b001-989ba79091b3@suse.de>

On Mon 2026-11-16 08:31:20 +0100, Hannes Reinecke wrote:
> On 11/14/26 4:04 AM, Mohamed Khalfella wrote:
> > Aborts issued from the timeout handler run outside the FCCTRL_TERMIO
> > window, so they are not counted in ctrl->iocnt and
> > nvme_fc_delete_association() does not wait for them. The association
> > can be torn down while the LLDD is still working on the abort.
> > 
> > Instead of aborting the timed out command, reset the controller like
> > the other fabrics transports do. The association teardown aborts the
> > outstanding IOs, counts the aborts and waits for them to complete.
> > 
> > Count every abort in ctrl->iocnt, not only the ones issued while
> > FCCTRL_TERMIO is set, and do not reset the count when the teardown
> > starts. An abort issued before the teardown is then waited for as well.
> > 
> > Only a LIVE controller starts error recovery. In every other state the
> > association is being set up, being torn down or already gone, so abort
> > the timed out command from the timeout handler instead and return
> > BLK_EH_DONE. The command completes through nvme_fc_fcpio_done() once
> > the LLDD has finished the abort, and the abort is counted so a teardown
> > that follows waits for it. This matters for a controller being deleted.
> > The delete path drains the IOs itself and tears the association down in
> > nvme_fc_delete_ctrl() once the drain is done, and DELETING cannot move
> > to RESETTING, so without the abort a timed out IO would hang the drain
> > against a dead target.
> > 
> > The new nvme_fc_start_ioerr_recovery() is the common entry point for IO
> > timeouts, transport errors reported by nvme_fc_fcpio_done(), Disconnect
> > LS and connectivity loss. It moves the controller to RESETTING and
> > queues ioerr_work only if that succeeds, so nothing is ever queued on a
> > controller that is CONNECTING or being deleted. A Disconnect LS or a
> > transport error received while CONNECTING is resolved when the inflight
> > request fails, or times out and is aborted.
> > 
> > ioerr_work still calls nvme_fc_error_recovery(), which returns without
> > doing anything for a controller that is not LIVE. With the controller
> > already in RESETTING when the work runs, no recovery takes place yet
> > and the controller stays in RESETTING. The next patch moves the
> > recovery into ioerr_work itself and completes the change.
> > 
> > Link: https://lore.kernel.org/all/20250529214928.2112990-1-mkhalfella@purestorage.com/
> > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > ---
> >   drivers/nvme/host/fc.c | 66 ++++++++++++++++++++++++++++++------------
> >   1 file changed, 47 insertions(+), 19 deletions(-)
> > 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index 0b9ff50d26ff..c4603be38144 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> > @@ -227,6 +227,8 @@ static DEFINE_IDA(nvme_fc_ctrl_cnt);
> >   static struct device *fc_udev_device;
> >   
> >   static void nvme_fc_complete_rq(struct request *rq);
> > +static void nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl,
> > +					 char *errmsg);
> >   
> >   /* *********************** FC-NVME Port Management ************************ */
> >   
> > @@ -788,7 +790,7 @@ nvme_fc_ctrl_connectivity_loss(struct nvme_fc_ctrl *ctrl)
> >   		"Reconnect", ctrl->cnum);
> >   
> >   	set_bit(ASSOC_FAILED, &ctrl->flags);
> > -	nvme_reset_ctrl(&ctrl->ctrl);
> > +	nvme_fc_start_ioerr_recovery(ctrl, "Connectivity Loss");
> >   }
> >   
> >   /**
> > @@ -1569,7 +1571,8 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
> >   	 */
> >   
> >   	/* fail the association */
> > -	nvme_fc_error_recovery(ctrl, "Disconnect Association LS received");
> > +	nvme_fc_start_ioerr_recovery(ctrl,
> > +				     "Disconnect Association LS received");
> >   
> >   	/* release the reference taken by nvme_fc_match_disconn_ls() */
> >   	nvme_fc_ctrl_put(ctrl);
> > @@ -1813,11 +1816,18 @@ __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
> >   	unsigned long flags;
> >   	int opstate;
> >   
> > +	/*
> > +	 * Every abort is counted, not only those issued by the association
> > +	 * teardown: the teardown waits for iocnt to drop to zero before it
> > +	 * deletes the hw queues, and an abort issued earlier, by
> > +	 * nvme_fc_timeout() while deleting or by the CONNECTING recovery
> > +	 * path, must not still be in progress in the LLDD then.
> > +	 */
> >   	spin_lock_irqsave(&ctrl->lock, flags);
> >   	opstate = atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
> > -	if (opstate != FCPOP_STATE_ACTIVE)
> > +	if (opstate != FCPOP_STATE_ACTIVE) {
> >   		atomic_set(&op->state, opstate);
> > -	else if (test_bit(FCCTRL_TERMIO, &ctrl->flags)) {
> > +	} else {
> >   		op->flags |= FCOP_FLAGS_TERMIO;
> >   		ctrl->iocnt++;
> >   	}
> > @@ -1856,8 +1866,7 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
> >   
> >   	if (opstate == FCPOP_STATE_ABORTED) {
> >   		spin_lock_irqsave(&ctrl->lock, flags);
> > -		if (test_bit(FCCTRL_TERMIO, &ctrl->flags) &&
> > -		    op->flags & FCOP_FLAGS_TERMIO) {
> > +		if (op->flags & FCOP_FLAGS_TERMIO) {
> >   			if (!--ctrl->iocnt)
> >   				wake_up(&ctrl->ioabort_wait);
> >   		}
> > @@ -1892,6 +1901,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
> >   }
> >   EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
> >   
> > +/*
> > + * Start recovery only if this caller can claim it with a state change.
> > + */
> > +static void
> > +nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> > +{
> > +	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
> > +		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
> > +			 ctrl->cnum, errmsg);
> > +		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +	}
> > +}
> > +
> >   static void
> >   nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >   {
> > @@ -2049,9 +2071,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
> >   		nvme_fc_complete_rq(rq);
> >   
> >   check_error:
> > -	if (terminate_assoc &&
> > -	    nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_RESETTING)
> > -		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
> > +	if (terminate_assoc)
> > +		nvme_fc_start_ioerr_recovery(ctrl, "io error");
> >   }
> >   
> >   static int
> > @@ -2548,24 +2569,32 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
> >   	struct nvme_fc_cmd_iu *cmdiu = &op->cmd_iu;
> >   	struct nvme_command *sqe = &cmdiu->sqe;
> >   
> > -	/*
> > -	 * Attempt to abort the offending command. Command completion
> > -	 * will detect the aborted io and will fail the connection.
> > -	 */
> >   	dev_info(ctrl->ctrl.device,
> >   		"NVME-FC{%d.%d}: io timeout: opcode %d fctype %d (%s) w10/11: "
> >   		"x%08x/x%08x\n",
> >   		ctrl->cnum, qnum, sqe->common.opcode, sqe->fabrics.fctype,
> >   		nvme_fabrics_opcode_str(qnum, sqe),
> >   		sqe->common.cdw10, sqe->common.cdw11);
> > -	if (__nvme_fc_abort_op(ctrl, op))
> > -		nvme_fc_error_recovery(ctrl, "io timeout abort failed");
> > +
> > +	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
> > +		/*
> > +		 * The association is being set up, being torn down or is
> > +		 * already gone, so recovery cannot be started from here.
> > +		 * Abort the command so the connect or teardown it would
> > +		 * block can make progress. It completes through
> > +		 * nvme_fc_fcpio_done() once the LLDD has finished the
> > +		 * abort, and the abort is counted so a teardown that
> > +		 * follows waits for it.
> > +		 */
> > +		__nvme_fc_abort_op(ctrl, op);
> > +		return BLK_EH_DONE;
> > +	}
> 
> Nit: With this change __nvme_fc_abort_op() can be made a void function
> as every caller is ignoring the return value.

Good point. I updated __nvme_fc_abort_op() to be void function.

> 
> >   
> >   	/*
> > -	 * the io abort has been initiated. Have the reset timer
> > -	 * restarted and the abort completion will complete the io
> > -	 * shortly. Avoids a synchronous wait while the abort finishes.
> > +	 * A LIVE controller starts error recovery, which tears the
> > +	 * association down and completes this request.
> >   	 */
> > +	nvme_fc_start_ioerr_recovery(ctrl, "io timeout");
> >   	return BLK_EH_RESET_TIMER;
> >   }
> >   
> > @@ -3217,7 +3246,6 @@ nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
> >   
> >   	spin_lock_irqsave(&ctrl->lock, flags);
> >   	set_bit(FCCTRL_TERMIO, &ctrl->flags);
> > -	ctrl->iocnt = 0;
> >   	spin_unlock_irqrestore(&ctrl->lock, flags);
> >   
> >   	__nvme_fc_abort_outstanding_ios(ctrl, false);
> 
> Otherwise looks good.
> 
> Reviewed-by: Hannes Reinecke <hare@kernel.org>
> 
> Cheers,
> 
> Hannes
> -- 
> Dr. Hannes Reinecke                  Kernel Storage Architect
> hare@suse.de                                +49 911 74053 688
> SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
> HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
