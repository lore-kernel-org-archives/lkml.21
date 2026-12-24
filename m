Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085667;
	b=xeGYOFOTw77Vr5ADD8basFBikLqlB3czfCmaIS37HdakyVkIX4WXnQpov6rieyoBzj31
	 vdpDs2y5HwKlcSidgb8neDm8TKixtzcm4DLnZtbEeEaYcZq+qWFjCA59z8tZXAD7uGSUO
	 5EY4imf16e3JZevv60+RAVSJshft80e+cbI2ldss9qZH35pwNG+j3nl+0jPwBwRaBeevs
	 VsmnZH71X/ByYqAaIGjeLVNfDgcZd4YVGXxvG5ZW2kZfIhB4L0zybo6gnE/mUWWsInwIR
	 +cg6ud/axUtudfwOTPpwME6UJpSAQ4IBrwYtZHUoa1QUz5IvVOZr6r+oxADcW4eSjow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VvuMO4u+kr2LaJj8AzqPyPGkySl4xfBzWRb2LMdhfw=;
	b=3yq5/PXKPQk9P/DECkC0x21rj1crlHJqWXbr+eA6p7QN0BJsPp30l+tsUuhgyBdm9m1S
	 IB2o0grbOdX9+PZrnOGzNGxPehPIeG9xyLEQhZiEhu/B+imnwkCai2emRg7efC/XdvjDS
	 GON878Vv0XcXkbv8DcG6bpYAAb0HHnMNujOHZlL80n6ZP/zahRwyMrOZqb0rjdl9PCKJn
	 GmUYoiqXRKVumhg0Cuff+we7rL18Mt4UEcUTXtZgFQWWcan7ZHPnQwaXycNoE4l4lTv2+
	 6IW9YEBsQpT7Ai5+PetJpitgX5fajzM/5PpGnqJbxiIdDe5BD90nN83bvtYGfGdAbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=agcs9nar;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75880606A698
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75880606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=agcs9nar
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so3547828eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085667; x=1798690467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VvuMO4u+kr2LaJj8AzqPyPGkySl4xfBzWRb2LMdhfw=;
        b=agcs9narHrEySsr4Ka9THC/fnNJVfVfVnz8RZgVwy7tx1mTHOln7GWq8an58zUn247
         uwmzLeqL6Pc253YdmPz3yHcoWCtiWVasAkDKVZr7n6Y+ZQMdy0tAdL8ejcBuvJFSbQQw
         l0tPPYl/ACU0D98BMS6nokZID4tt/tkHGsaE/V9BiTK982BxUXo1TROu8R7fSMuavHJO
         aR8eJfJtyeC+V7fTtJXR/v04cO1LoHAdRYBVqeOYfjXL20w1tjw4OWO510fhw+WnmnrH
         jqRrapT4+uVOECsgaY9SstGm4q3J0eyGTJRf1rdGT6yYepcRNdt4bz7PAl8blsWi0SC1
         9eJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085667; x=1798690467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VvuMO4u+kr2LaJj8AzqPyPGkySl4xfBzWRb2LMdhfw=;
        b=aMuEXOs5SmAoH+x60PGPdA3PjLMPiOCMyDDFtpPxRmcGY3g3g5z4Gq8zcrJsqg0HEa
         u5CBJxnLDsb5LKmc6cjkGCFaaPMeJ9GMESnbT/1PK1qhrtNFPgFdR4S/KbJiWv+zYHN+
         cJXWS+TZW4XyaGnsqjwcGsUKNpTJRseKMA/lSaPAPQUwJEkvpA8pZVxDL7vZwsKw0vgr
         rq0QALYn1L1Sx72bzIi4gRyBH3CHzYoW0lJ4zq6rdl49W4IvtsOedJwgk/K2OUNZKVwL
         EhJXPF1LSzOuGEJ/R5WWqctCwqsA81fPyAylRtshewhtk+ujaQFz8vvfCj2oZzVmRTwZ
         rZDQ==
X-Forwarded-Encrypted: i=1; AL+hErEXJ6jD6JKtHCHSMI7xZQG8q3BwtOMrUDCK/LpRL8hikXthuKzvpHrrE8jCGMycmQ5MVC4mC52gKgRDRbw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtn7PKmc22kbJ7FeEi0pTXZ7N2rYgZZv6AcFtay+7h8Pg3bQsn
	2237mWt3iiLVVhaPHasDoREfE02ftvI7EO3BbNzuwEYokRuiMKfpYfeE/dO6jD1F4KE=
X-Gm-Gg: AZFdTZcWkFlCuKMdO6c9azGHB4IL662KUEWc4kT49c6P1MUdT3MifurGPEgSuhMYkwC
	rIubRjwsiWX803aJQyB7ejo4x7e7+BI3TvhpyC0YSJEPtkllpto/gtuf8K2ER3/lFEWjhni1h3N
	siFBJrlPwH8nn/FIh8kufRU5+KYZnyu1VIdESEkLDsPWoJXYbMSK+W/JGprwwmjRPqxLCw/wkFt
	i1RYNBsdjCtgBIyOb+UpU199VXO13cBk98p6eH+cH2Ll6FAg78EBRykABE68QxyX2nJcOiHxHpT
	x0Et/pUD4OEVQvNX31aLkjs8KCtKxX0MTLVdRyzgpKnARkfrBJ83806iF4tiO/+ngYRgj2arJlm
	WKE6e8NY0CxpkWDKrwEdXzlJBYEWWW07I/hsTtWNyUqIw4908/EtdOy9M9zYPn8KTQXEzzEw8v8
	bLAcvSqgaAMde3zbj9WqawtBhYSIp4YxPj0to+S1OPhYE6x4fXNzva05FjMqFhdhYzrykf8B2EM
	9N6Nn+ujLOspVd43w5xYt8fU9W7UTPTPUGdX5Hfg+jyTafQ7vTCfH2m6kZFkecOWEgH80tttvrY
	s1Ndmc7tEEIOFXOyosjLUu15DN9BnArDsIx+DaJIq8FtryMOsAEYyERzRBdLOpC9gBPEhRK/iC6
	52cw=
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr10890634eec.3.1798085666301;
        Wed, 23 Dec 2026 20:14:26 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:25 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 12/17] nvme-fc: start error recovery instead of aborting timed out IOs
Date: Wed, 23 Dec 2026 21:12:59 -0700
Message-ID: <20261224041350.4091690-13-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Aborts issued from the timeout handler run outside the FCCTRL_TERMIO
window, so they are not counted in ctrl->iocnt and
nvme_fc_delete_association() does not wait for them. The association
can be torn down while the LLDD is still working on the abort.

Instead of aborting the timed out command, reset the controller like
the other fabrics transports do. The association teardown aborts the
outstanding IOs, counts the aborts and waits for them to complete.

Count every abort in ctrl->iocnt, not only the ones issued while
FCCTRL_TERMIO is set, and do not reset the count when the teardown
starts. An abort issued before the teardown is then waited for as well.
__nvme_fc_abort_op() now claims an op with a single
cmpxchg(ACTIVE -> ABORTED) instead of exchanging in ABORTED and
restoring the old state when the op was not ACTIVE, so an op that is
not being aborted never reads as ABORTED.

Only a LIVE controller starts error recovery. In every other state the
association is being set up, being torn down or already gone, so abort
the timed out command from the timeout handler instead and return
BLK_EH_DONE. The command completes through nvme_fc_fcpio_done() once
the LLDD has finished the abort, and the abort is counted so a teardown
that follows waits for it. This matters for a controller being deleted.
The delete path drains the IOs itself and tears the association down in
nvme_fc_delete_ctrl() once the drain is done, and DELETING cannot move
to RESETTING, so without the abort a timed out IO would hang the drain
against a dead target.

A command aborted this way completes with NVME_SC_HOST_ABORTED_CMD,
which some synchronous callers do not treat as fatal:
nvme_set_queue_count() would let the controller go LIVE without I/O
queues. Set NVME_REQ_CANCELLED on every request __nvme_fc_abort_op()
aborts, so such a caller gets -EINTR instead.

The new nvme_fc_start_ioerr_recovery() is the common entry point for IO
timeouts, transport errors reported by nvme_fc_fcpio_done(), Disconnect
LS and connectivity loss. It moves the controller to RESETTING and
queues ioerr_work only if that succeeds, so nothing is ever queued on a
controller that is CONNECTING or being deleted. A Disconnect LS or a
transport error received while CONNECTING is resolved when the inflight
request fails, or times out and is aborted.

Errors while CONNECTING therefore no longer abort the other outstanding
requests, so the nvme_fc_create_association() error path now aborts
them itself and waits for ctrl->iocnt to drop to zero before it sends
the Disconnect Association LS and deletes the hardware queues, as the
association teardown does. A request such as a keep-alive that is still
in the LLDD then cannot outlive the failed association.

ioerr_work still calls nvme_fc_error_recovery(), which returns without
doing anything for a controller that is not LIVE. With the controller
already in RESETTING when the work runs, no recovery takes place yet
and the controller stays in RESETTING. The next patch moves the
recovery into ioerr_work itself and completes the change.

Fixes: 52793d62a696 ("nvme-fc: fix io timeout to abort I/O")
Link: https://lore.kernel.org/all/20250529214928.2112990-1-mkhalfella@purestorage.com/
Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/fc.c | 85 +++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 25 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 0b9ff50d26ff..2f2bd6371b3c 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -227,6 +227,8 @@ static DEFINE_IDA(nvme_fc_ctrl_cnt);
 static struct device *fc_udev_device;
 
 static void nvme_fc_complete_rq(struct request *rq);
+static void nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl,
+					 char *errmsg);
 
 /* *********************** FC-NVME Port Management ************************ */
 
@@ -788,7 +790,7 @@ nvme_fc_ctrl_connectivity_loss(struct nvme_fc_ctrl *ctrl)
 		"Reconnect", ctrl->cnum);
 
 	set_bit(ASSOC_FAILED, &ctrl->flags);
-	nvme_reset_ctrl(&ctrl->ctrl);
+	nvme_fc_start_ioerr_recovery(ctrl, "Connectivity Loss");
 }
 
 /**
@@ -1569,7 +1571,8 @@ nvme_fc_ls_disconnect_assoc(struct nvmefc_ls_rcv_op *lsop)
 	 */
 
 	/* fail the association */
-	nvme_fc_error_recovery(ctrl, "Disconnect Association LS received");
+	nvme_fc_start_ioerr_recovery(ctrl,
+				     "Disconnect Association LS received");
 
 	/* release the reference taken by nvme_fc_match_disconn_ls() */
 	nvme_fc_ctrl_put(ctrl);
@@ -1807,31 +1810,36 @@ nvme_fc_exit_request(struct blk_mq_tag_set *set, struct request *rq,
 	return __nvme_fc_exit_request(to_fc_ctrl(set->driver_data), op);
 }
 
-static int
+static void
 __nvme_fc_abort_op(struct nvme_fc_ctrl *ctrl, struct nvme_fc_fcp_op *op)
 {
 	unsigned long flags;
 	int opstate;
 
+	/*
+	 * Every abort is counted, not only those issued by the association
+	 * teardown: the teardown waits for iocnt to drop to zero before it
+	 * deletes the hw queues, and an abort issued earlier, by
+	 * nvme_fc_timeout() while deleting or by the CONNECTING recovery
+	 * path, must not still be in progress in the LLDD then.
+	 */
 	spin_lock_irqsave(&ctrl->lock, flags);
-	opstate = atomic_xchg(&op->state, FCPOP_STATE_ABORTED);
-	if (opstate != FCPOP_STATE_ACTIVE)
-		atomic_set(&op->state, opstate);
-	else if (test_bit(FCCTRL_TERMIO, &ctrl->flags)) {
+	opstate = atomic_cmpxchg(&op->state, FCPOP_STATE_ACTIVE,
+				 FCPOP_STATE_ABORTED);
+	if (opstate == FCPOP_STATE_ACTIVE) {
 		op->flags |= FCOP_FLAGS_TERMIO;
+		op->nreq.flags |= NVME_REQ_CANCELLED;
 		ctrl->iocnt++;
 	}
 	spin_unlock_irqrestore(&ctrl->lock, flags);
 
 	if (opstate != FCPOP_STATE_ACTIVE)
-		return -ECANCELED;
+		return;
 
 	ctrl->lport->ops->fcp_abort(&ctrl->lport->localport,
 					&ctrl->rport->remoteport,
 					op->queue->lldd_handle,
 					&op->fcp_req);
-
-	return 0;
 }
 
 static void
@@ -1856,8 +1864,7 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
 
 	if (opstate == FCPOP_STATE_ABORTED) {
 		spin_lock_irqsave(&ctrl->lock, flags);
-		if (test_bit(FCCTRL_TERMIO, &ctrl->flags) &&
-		    op->flags & FCOP_FLAGS_TERMIO) {
+		if (op->flags & FCOP_FLAGS_TERMIO) {
 			if (!--ctrl->iocnt)
 				wake_up(&ctrl->ioabort_wait);
 		}
@@ -1892,6 +1899,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
 }
 EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
 
+/*
+ * Start recovery only if this caller can claim it with a state change.
+ */
+static void
+nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
+{
+	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
+		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
+			 ctrl->cnum, errmsg);
+		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
+	}
+}
+
 static void
 nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 {
@@ -2049,9 +2069,8 @@ nvme_fc_fcpio_done(struct nvmefc_fcp_req *req)
 		nvme_fc_complete_rq(rq);
 
 check_error:
-	if (terminate_assoc &&
-	    nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_RESETTING)
-		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
+	if (terminate_assoc)
+		nvme_fc_start_ioerr_recovery(ctrl, "io error");
 }
 
 static int
@@ -2548,24 +2567,32 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 	struct nvme_fc_cmd_iu *cmdiu = &op->cmd_iu;
 	struct nvme_command *sqe = &cmdiu->sqe;
 
-	/*
-	 * Attempt to abort the offending command. Command completion
-	 * will detect the aborted io and will fail the connection.
-	 */
 	dev_info(ctrl->ctrl.device,
 		"NVME-FC{%d.%d}: io timeout: opcode %d fctype %d (%s) w10/11: "
 		"x%08x/x%08x\n",
 		ctrl->cnum, qnum, sqe->common.opcode, sqe->fabrics.fctype,
 		nvme_fabrics_opcode_str(qnum, sqe),
 		sqe->common.cdw10, sqe->common.cdw11);
-	if (__nvme_fc_abort_op(ctrl, op))
-		nvme_fc_error_recovery(ctrl, "io timeout abort failed");
+
+	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
+		/*
+		 * The association is being set up, being torn down or is
+		 * already gone, so recovery cannot be started from here.
+		 * Abort the command so the connect or teardown it would
+		 * block can make progress. It completes through
+		 * nvme_fc_fcpio_done() once the LLDD has finished the
+		 * abort, and the abort is counted so a teardown that
+		 * follows waits for it.
+		 */
+		__nvme_fc_abort_op(ctrl, op);
+		return BLK_EH_DONE;
+	}
 
 	/*
-	 * the io abort has been initiated. Have the reset timer
-	 * restarted and the abort completion will complete the io
-	 * shortly. Avoids a synchronous wait while the abort finishes.
+	 * A LIVE controller starts error recovery, which tears the
+	 * association down and completes this request.
 	 */
+	nvme_fc_start_ioerr_recovery(ctrl, "io timeout");
 	return BLK_EH_RESET_TIMER;
 }
 
@@ -3180,6 +3207,15 @@ nvme_fc_create_association(struct nvme_fc_ctrl *ctrl)
 	dev_warn(ctrl->ctrl.device,
 		"NVME-FC{%d}: create_assoc failed, assoc_id %llx ret %d\n",
 		ctrl->cnum, ctrl->association_id, ret);
+	/*
+	 * A failed connect step has already completed its request, but
+	 * other requests, such as keep-alive, may still be outstanding in
+	 * LLDD. Abort these requests and wait for them.
+	 */
+	__nvme_fc_abort_outstanding_ios(ctrl, true);
+	spin_lock_irq(&ctrl->lock);
+	wait_event_lock_irq(ctrl->ioabort_wait, ctrl->iocnt == 0, ctrl->lock);
+	spin_unlock_irq(&ctrl->lock);
 	/* send a Disconnect(association) LS to fc-nvme target */
 	nvme_fc_xmt_disconnect_assoc(ctrl);
 	spin_lock_irqsave(&ctrl->lock, flags);
@@ -3217,7 +3253,6 @@ nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl)
 
 	spin_lock_irqsave(&ctrl->lock, flags);
 	set_bit(FCCTRL_TERMIO, &ctrl->flags);
-	ctrl->iocnt = 0;
 	spin_unlock_irqrestore(&ctrl->lock, flags);
 
 	__nvme_fc_abort_outstanding_ios(ctrl, false);
-- 
2.56.1

