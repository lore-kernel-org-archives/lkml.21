Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966810;
	b=FIjPvW1oLPI3i5L4Ug/T6U9CDAAlHb9eCf76vNVA+9HGaHOVMWh8kav1zgItz/Q0V5Wd
	 fsAsIReA2R2NSO8P+cbcBHeu/LTzuDqIbAdvh37xxxUAqYjZo07EaH2PVLZrBiFxlJ3/N
	 IKlqOQIIgcJdOzuyRtxp7iOmHYRlQafEt21YRAU28vlBXLpqB0eeFSebHzTSxMj/7JD0a
	 SpbOwAvp2ESjKTgWd4zgSewINYShfL7r4VK7s+HY3DHM3lNQFfSO2eS0/54dHH9BWylN1
	 /rWgF12Fo3cbPdZ11ywgVAI5G5uO9UazLoh2DGN/GO+jTf2v9hnxbR4qU4c3aXjs3Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=gEgqpmrw5aVsexpvrEH6v9JG2FLkSOsolSeDkSLF4GQ=;
	b=rPIPgT7rCsyftk/MHFPYpPdHBXYtQ4rs0Cw6VozJTGCikX0EubhGo6Vcx8bDw5UNysMW
	 eEUTBRsH3phW9o2f3v+sqHlNVzzUiujf2W9R4EuLtTwUpB7928qVYRqFpW8SB+joxOEUp
	 HnMEuaT8cb8IrtDiM2yNu7UhWf61mkyIY5V+4sJ6ckNGbKPjMVGEMxHnoWua20by+kiTP
	 icD69zIam2kqOZKxPuszZv/IDVEku3kIyD4sGShFnrgoDhJU9RcQRyIEW1A5yVfXMw868
	 rZ5aczs6wV4JbzqSdva9iLYhGbwwc7kjh/wuqocpfBRtW6AutTykPqAZZ3Owxtte8Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BOuoTDOC;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A73606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54A73606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=BOuoTDOC
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa699ce1cso2044066eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1797966808; x=1798571608; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gEgqpmrw5aVsexpvrEH6v9JG2FLkSOsolSeDkSLF4GQ=;
        b=BOuoTDOCwN84dS+Uy5RRMdIEdNYms14i7ctyF6RVm1D2kjdFuLDPvu4uMFdseqEGn/
         JGczbRLY0uUIK+eFwI7rpFGdI+t1nwbKrWeXdvdThZbB/1Xi84YDmkoYucw9XUl4mPn+
         ssWOWyUoFQqOIoJUAUkJw3D214v4Ez6cj09bEKsOZaX7ATnvfEIzus8ANw81QYarR+qC
         rE4o/71VBh0AT66a3vusuTezXNaqQ05ihMbTYIriOIV+u0LIAg19YNNaD9yPdpy9rpIq
         WjGZ9RlZeqp3MZ01IAWQKUhxPk+/IFtvTlhRt03LzW5SuCrZ+eqDpIIQsd5UhblOlMK3
         D/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966808; x=1798571608;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gEgqpmrw5aVsexpvrEH6v9JG2FLkSOsolSeDkSLF4GQ=;
        b=gG9DE2e1ArrBULeUsQ/hhz9B3u8j1ZnkiZH+tG7U6mMTbfNULQT9N53xnBqVrOredc
         D2/AEHgClQoFvYhZgKOFxSQkw0/fS8qPLZYOtS9OQpgTgHC9QkkF2rysPF6Py2JpvOXO
         N5JngxXZ0BZlY9UbT2qih8bZC/CFFGxK0nE4vIxTroAiZh1jKiwuZSxNBterRC0rwB2C
         Gz3kEcB2wEKo5f78/7vZHBRXzCLEGynroE6v7mwOVdwzbjCg9h7R0wkjPuJ0ItkklBUT
         V03TJh0P6tAHM8A3hx7R8SHkPUPS9dc+92TOh4i9PdM8sUr62j23p1Ab1V55g5ymgQdy
         J+Cg==
X-Forwarded-Encrypted: i=1; AL+hErGXwMumrreR8P8XpRs6U6jSpZ49CnJFKTY9zygnnLMiRtBke89HfARSeNwpvxaZBN0ROQY0l9Hspk5IlvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYPpqkDOjDi/D2E080GbW9rly7V+HzVZJlNGSDjeUK+zlAaQ1U
	0dH7ERcufnwnqcWyxaoxMMOf0RO3P8yWQZ7X930E8IQjtkT1tFLPjpaB6mTbdPdC8bQ=
X-Gm-Gg: AZFdTZce86ywXARvAjqHkK1fkCpnRWIRPATQh6SWHZjBSUKGx8+Uzadpiv2syo+PECS
	xK0ojpakLPB0NFtpyWtfnlGF2FQK4cCTSSW8m02JsvmqHfrzXSZN3bTELsWU5hU8RQSapElnIjI
	2GrdsfxdY6FfYIIKRpD7YsTqwOrCINgAXWOjMN8wxYdn4wxnJAn9CPFVUG4mAqMtSuNwypIUzOi
	toY+ToMm4KT9RKk351ZE/RFcm8k430bINJOG1Lw7gY/teVMQC3zA5n5sKRMjo8hIN7oUcrdmt/t
	7YOTH0gsn5gJQm/DMcke0cclvX6IFgQBLspuDo/OO7MrlQhedVt9zLH3HMaU0NCPNGBYCi9vKlM
	qWTFlSc+g0IkUrH/wCwPKlorq9LfiBjA9DVgV4T2KLF6Inw63xxGaZAIaRZXY13mT/GqftjxILn
	gxPkjO92e/SeJ/bAtxSRVAgg+0FRLh4ryJyUfoIFJ9k5IOk4qqgVh0jRnPgAjQi/U3a4cAD3bi2
	MIB2RSFXE9zOI8z39gosSveWE0V7o0ZOM+ED5SE/nITpvF1tpNEmGTU+jF1Eltp3TmW7JHUv9PO
	hOisBrVI8cpq2nI9KiG5X0V1vuboam3eq/da+tCzJIq/vup8IKegMmmmEFb6DLkgqfu4sQ8=
X-Received: by 2002:a05:7300:4349:b0:389:9662:df38 with SMTP id 5a478bee46e88-38b27839c6bmr4300180eec.5.1797966808007;
        Tue, 22 Dec 2026 11:13:28 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm44476281eec.24.2026.12.22.11.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:13:27 -0800 (PST)
Date: Tue, 22 Dec 2026 11:13:26 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Hannes Reinecke <hare@suse.de>
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>, Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>, linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 13/17] nvme-fc: perform error recovery directly from
 ioerr_work
Message-ID: <20261222191326.GC724369-mkhalfella@purestorage.com>
References: <20261114030454.2836543-1-mkhalfella@purestorage.com>
 <20261114030454.2836543-14-mkhalfella@purestorage.com>
 <0cec2aa3-62c2-411f-a51b-9a3f3d25820b@suse.de>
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
In-Reply-To: <0cec2aa3-62c2-411f-a51b-9a3f3d25820b@suse.de>

On Mon 2026-11-16 08:37:27 +0100, Hannes Reinecke wrote:
> On 11/14/26 4:04 AM, Mohamed Khalfella wrote:
> > Now that nvme_fc_start_ioerr_recovery() moves the controller to
> > RESETTING before queueing ioerr_work, the nvme_reset_ctrl() call in
> > nvme_fc_error_recovery() fails with -EBUSY and no recovery runs.
> > 
> > Do the recovery in the work itself instead: stop the keep-alive and
> > the AEN submission, tear down the association so that any command a
> > core work item is waiting on is aborted at once, stop the controller,
> > move to CONNECTING and schedule a reconnect. If the CONNECTING
> > transition fails the controller is being deleted and the delete path
> > finishes the job. This is how rdma and tcp structure their error
> > recovery too.
> > 
> > The work is only ever queued right after a successful transition to
> > RESETTING, so when it runs it owns the controller: a reset or a
> > firmware activation holding RESETTING cannot be in progress at the
> > same time, and the work does not need to re-check the state.
> > 
> > Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
> > ---
> >   drivers/nvme/host/fc.c | 57 ++++++++++++++++--------------------------
> >   1 file changed, 21 insertions(+), 36 deletions(-)
> > 
> > diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
> > index c4603be38144..0ba621649afe 100644
> > --- a/drivers/nvme/host/fc.c
> > +++ b/drivers/nvme/host/fc.c
> > @@ -229,6 +229,8 @@ static struct device *fc_udev_device;
> >   static void nvme_fc_complete_rq(struct request *rq);
> >   static void nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl,
> >   					 char *errmsg);
> > +static void __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl,
> > +					    bool start_queues);
> >   
> >   /* *********************** FC-NVME Port Management ************************ */
> >   
> > @@ -987,7 +989,8 @@ fc_dma_unmap_sg(struct device *dev, struct scatterlist *sg, int nents,
> >   static void nvme_fc_ctrl_put(struct nvme_fc_ctrl *);
> >   static int nvme_fc_ctrl_get(struct nvme_fc_ctrl *);
> >   
> > -static void nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg);
> > +static void nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl);
> > +static void nvme_fc_reconnect_or_delete(struct nvme_fc_ctrl *ctrl, int status);
> >   
> >   static void
> >   __nvme_fc_finish_ls_req(struct nvmefc_ls_req_op *lsop)
> > @@ -1880,7 +1883,23 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
> >   	struct nvme_fc_ctrl *ctrl =
> >   			container_of(work, struct nvme_fc_ctrl, ioerr_work);
> >   
> > -	nvme_fc_error_recovery(ctrl, "transport detected io error");
> 
> Hmm. _Some_ message would be nice here.

The reason is still logged when recovery starts in
nvme_fc_start_ioerr_recovery(). It logs "starting error recovery
<reason>" just before ctrl->ioerr_work is queued. The work function
nvme_fc_ctrl_ioerr_work() itself does not log things. This is to match
nvme-tcp and nvme-rdma.

> 
> > +	nvme_stop_keep_alive(&ctrl->ctrl);
> > +	flush_work(&ctrl->ctrl.async_event_work);
> > +
> > +	/* will block while waiting for io to terminate */
> > +	nvme_fc_delete_association(ctrl);
> > +	nvme_stop_ctrl(&ctrl->ctrl);
> > +
> > +	/* Do not reconnect if controller is being deleted */
> > +	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_CONNECTING))
> > +		return;
> Same here; it's the same condition than the original 
> nvme_fc_error_recovery() checked for, so we should keep the
> logging message.

Agreed, I will copy the dev_err() from nvme_fc_reset_ctrl_work().

> 
> > +
> > +	if (ctrl->rport->remoteport.port_state == FC_OBJSTATE_ONLINE) {
> > +		queue_delayed_work(nvme_wq, &ctrl->connect_work, 0);
> > +		return;
> > +	}
> > +
> > +	nvme_fc_reconnect_or_delete(ctrl, -ENOTCONN);
> 
> And you can move this under the 'else' condition from the above
> if-clause.

Done.

> 
> >   }
> >   
> >   /*
> > @@ -2528,39 +2547,6 @@ __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl, bool start_queues)
> >   		nvme_unquiesce_admin_queue(&ctrl->ctrl);
> >   }
> >   
> > -static void
> > -nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
> > -{
> > -	enum nvme_ctrl_state state = nvme_ctrl_state(&ctrl->ctrl);
> > -
> > -	/*
> > -	 * if an error (io timeout, etc) while (re)connecting, the remote
> > -	 * port requested terminating of the association (disconnect_ls)
> > -	 * or an error (timeout or abort) occurred on an io while creating
> > -	 * the controller.  Abort any ios on the association and let the
> > -	 * create_association error path resolve things.
> > -	 */
> > -	if (state == NVME_CTRL_CONNECTING) {
> > -		__nvme_fc_abort_outstanding_ios(ctrl, true);
> > -		dev_warn(ctrl->ctrl.device,
> > -			"NVME-FC{%d}: transport error during (re)connect\n",
> > -			ctrl->cnum);
> > -		return;
> > -	}
> > -
> > -	/* Otherwise, only proceed if in LIVE state - e.g. on first error */
> > -	if (state != NVME_CTRL_LIVE)
> > -		return;
> > -
> > -	dev_warn(ctrl->ctrl.device,
> > -		"NVME-FC{%d}: transport association event: %s\n",
> > -		ctrl->cnum, errmsg);
> > -	dev_warn(ctrl->ctrl.device,
> > -		"NVME-FC{%d}: resetting controller\n", ctrl->cnum);
> > -
> > -	nvme_reset_ctrl(&ctrl->ctrl);
> > -}
> > -
> >   static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
> >   {
> >   	struct nvme_fc_fcp_op *op = blk_mq_rq_to_pdu(rq);
> > @@ -3399,7 +3385,6 @@ nvme_fc_reset_ctrl_work(struct work_struct *work)
> >   	}
> >   }
> >   
> > -
> >   static const struct nvme_ctrl_ops nvme_fc_ctrl_ops = {
> >   	.name			= "fc",
> >   	.module			= THIS_MODULE,
> 
> Cheers,
> 
> Hannes
> -- 
> Dr. Hannes Reinecke                  Kernel Storage Architect
> hare@suse.de                                +49 911 74053 688
> SUSE Software Solutions GmbH, Frankenstr. 146, 90461 Nürnberg
> HRB 36809 (AG Nürnberg), GF: I. Totev, A. McDonald, W. Knoblich
