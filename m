Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085666;
	b=AWdFZYWCkzjsuyKoJuvR7jhLAR5sn591eGPPqjPIEZ3+pG0Ip28tiKgCgxbCPERlcZnO
	 x5XjJUPnsRvYLy9kJwINCkqwucFjmaYEH4XFQVbAFivA2rL7R9Hd2y/XeD+LveBgvuJwa
	 VB/qcsJhp38ZHD09BgCui0QrWTFE6Fw6mOsFxAugSZVH6r8pHqOg7QVT4rp+QE6Z4zrNj
	 CZpt/esfaQsgyoxxlkSDmDUry6x17QcWYfCO1Uoi8HKt4gz40oc32IGHN5XuArrEGTZIR
	 ZzlMEIiXqAhxvuloOuP7TUkgkGaMpwZdvym+s2vAe3R9hgS/Jdi+V4OBQrbWzFphh5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4y5grQu1ZW9JGgoU/gQCHWfqdMWyMtNR2lCyHQYzvTY=;
	b=N4aTYzgCCeZ0Fr6A7RHkY1Ns4PFpMc1t3ajGimkxoDHiP54vpmc7V2iADskFQIcPWi8E
	 e7lBCBzcG2hL7Gh56whqyss3oHRo7a5puikc189shbWo4xdfR2abuxicyYZVH3u5JPjV6
	 oylz/i0TawH592kF77RoDJUQybzF9W5MqOOQMHBU4EtKR4Ivyl+8hyftJ3bNQzMwtyRJi
	 PkcOhdD2v3DLJNj7Q2HBSZPNiUik7K6mx7F7Ty1jKNH9yR6mtOgGjhaWVRqjaAeXzpCj/
	 5LlXi0iM/DEdO8rffInM5YafFMUpDy6IwN10gfou3kWcOBMiVCS9ovYQ6Fv75Hc+U8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IoZjj3Ag;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D8A606A687
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67D8A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=IoZjj3Ag
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3282db206d3so1545757eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085666; x=1798690466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4y5grQu1ZW9JGgoU/gQCHWfqdMWyMtNR2lCyHQYzvTY=;
        b=IoZjj3AglMMgTach6lEBo5WX6K0QAHXYV8cEDVz4NSfmyhDyHQVGDyT7RNB27jrOk4
         XByEYqONZ9pM2GpVjyBHth3YQFXrsX9KXzZEJRRu1KstS59SjZkZNLtoYg0F2PvOuYPu
         F7GtIktEtw4B0iw24Z7jpJQK5UxcP1Xl522OKZXVXF4Qt1kHhuBJSdtvp/Nivusx3N8w
         pUfda1u80PumiVIsJ17u79FFZSxuMrReyhGJc/4f1L0UtI+kKCWCmVSO46GdSXIEN/F5
         72t+8GVX5iv2F4kcnuRLSc1l17Vg2vTNUIf26mi0A4dKpOc0i6yhWN7jel2LlmYfpiV+
         jSqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085666; x=1798690466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4y5grQu1ZW9JGgoU/gQCHWfqdMWyMtNR2lCyHQYzvTY=;
        b=uVibMhJloXbvtDWeIBIccvm5j5VRl8JknlGT3E/66/SolU75Q6G57lmzQ3QgSwLqeM
         kjQb7F6WMNDXI2IJqSyPg9KRE+zAJMTyWNmlVTmhF3/vq231X1Xh0UhfpxZ6G8JFQoLd
         bALBHsHAJIGhK0jUkXqcyiB+YGLL+4LZEDL1/2NDgz3bmvvOMk6/mnFs6z8P931LU1ph
         Ez2pvwkFsTnTGI9oWRmP/MwwRwSgwfhhERklWb8JzIoCkz8dL9f2yxNSLDEdHh0zfsBU
         Yo0j3b+Um2f0FkO35FaMgR1PywpaxNbDrLvNFaIJaXAdmCBLjmoRF5l3dhgscmyGdqRh
         XRRQ==
X-Forwarded-Encrypted: i=1; AL+hErEI+q0b8a0Sbq8Z1lSB0g+r2J+DsRBAk4saua8nP/ZftGltgtLP+TWcdsj9OkRICautdjnB6qDv5LPvs/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfHd0pdGJMP8gIW8lrXJR+Cbcb0vZWOJPb4f9E2FyfaOn7oIeD
	DAupEuYzs/Q5/DaehtDrxMJ32BspF+lCgUutjqLG+i7BqkGpYaDGGwxos/NX/md/OAY=
X-Gm-Gg: AZFdTZetSpA4lINyXjc5oZo0cinJeKZtdh6OoVAVXn6twWKYUKxTbfRcyTFyBqrPXBQ
	u4OcORkJLEqu45QbeeOGnva/BTA7VrcqS22n80yooN8GmAOq+p5ZpbuQ5r+/XZQz5QLbcwkKb2F
	jmYi6LPV9WPd2VnGyiY7sJLKQOK+Edc59wrgIpZvqIFVygdFxKIWPdDjCLi06daSP2Fj1Fams1o
	+tFAiIIKmGgyPI23onxtJZfpvkzSknAUEdMyNzqANOP9Ed6P+ry7ItVkyPvpRxEU0+IVeg7pLRZ
	RWb6mwLWuh9asmdsUiT8kzkse2lGqGeX7Xcx8/Ge9o7xN1ozbR2qMpbEtDjbXBSK2oIWoY3Jgfe
	+nLqJcS2dvkLSGdW0o1/mJrZq++1fY6AvusSWCpOjEHLhaqeLiCnvPyDkirkDej1vdgb3lOZkTE
	RtyyX0DSN3O+lzzCT8Ec2Lgdyu0oss2vu4ocegoNPnnpuKdy2ltDKTi4KzcWxsr44Y125J5lLSG
	Ttf0j4XP4Rq0xKNnXuxhHiGZsQrwkhZvdhhLjlsV0urWtX/0qNZAiqsuSaW4GPlRbMOt7+g+aIE
	3WqhkKAO6nQWHO/DNNTIshfxH0105YXM/QRqQ8MgU0W5AG7bnQZO9BozYvop03xd/cOmuubsRcz
	d55ZYYzi99GDdGFiptD5RT/CO
X-Received: by 2002:a05:7300:d505:b0:38a:45de:f6d6 with SMTP id 5a478bee46e88-38b279671a5mr9885199eec.19.1798085665425;
        Wed, 23 Dec 2026 20:14:25 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:24 -0800 (PST)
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
Subject: [PATCH v8 11/17] nvme-rdma: Use CCR to recover controller that hits an error
Date: Wed, 23 Dec 2026 21:12:58 -0700
Message-ID: <20261224041350.4091690-12-mkhalfella@purestorage.com>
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

A LIVE controller that hits an error now moves to FENCING instead of
RESETTING. ctrl->fencing_work attempts CCR to terminate inflight IOs.
Regardless of the success or failure of the CCR operation, the
controller then moves to RESETTING to continue error recovery.

A request that times out while the controller is FENCING is not
completed. Its timer is rearmed, since inflight requests must not be
retried before the fence is over. nvme_rdma_stop_ctrl() flushes
fencing_work, so deleting a controller that is fencing waits for the
fence to finish.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/rdma.c | 44 ++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/host/rdma.c b/drivers/nvme/host/rdma.c
index c45e45dec287..66988c17755c 100644
--- a/drivers/nvme/host/rdma.c
+++ b/drivers/nvme/host/rdma.c
@@ -119,6 +119,7 @@ struct nvme_rdma_ctrl {
 
 	/* other member variables */
 	struct blk_mq_tag_set	tag_set;
+	struct work_struct	fencing_work;
 	struct work_struct	err_work;
 
 	struct nvme_rdma_qe	async_event_sqe;
@@ -986,6 +987,7 @@ static void nvme_rdma_stop_ctrl(struct nvme_ctrl *nctrl)
 {
 	struct nvme_rdma_ctrl *ctrl = to_rdma_ctrl(nctrl);
 
+	flush_work(&ctrl->fencing_work);
 	flush_work(&ctrl->err_work);
 	cancel_delayed_work_sync(&ctrl->reconnect_work);
 }
@@ -1147,6 +1149,26 @@ static void nvme_rdma_reconnect_ctrl_work(struct work_struct *work)
 	nvme_rdma_reconnect_or_remove(ctrl, ret);
 }
 
+static void nvme_rdma_fencing_work(struct work_struct *work)
+{
+	struct nvme_rdma_ctrl *rdma_ctrl = container_of(work,
+			struct nvme_rdma_ctrl, fencing_work);
+	struct nvme_ctrl *ctrl = &rdma_ctrl->ctrl;
+	unsigned long rem;
+
+	/* Skip fencing if the controller has been deleted */
+	if (nvme_ctrl_state(ctrl) != NVME_CTRL_FENCING)
+		return;
+
+	rem = nvme_fence_ctrl(ctrl);
+	if (rem)
+		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
+
+	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
+	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
+		queue_work(nvme_reset_wq, &rdma_ctrl->err_work);
+}
+
 static void nvme_rdma_error_recovery_work(struct work_struct *work)
 {
 	struct nvme_rdma_ctrl *ctrl = container_of(work,
@@ -1174,11 +1196,11 @@ static void nvme_rdma_error_recovery_work(struct work_struct *work)
 
 static void nvme_rdma_error_recovery(struct nvme_rdma_ctrl *ctrl)
 {
-	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING))
+	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
 		return;
 
-	dev_warn(ctrl->ctrl.device, "starting error recovery\n");
-	queue_work(nvme_reset_wq, &ctrl->err_work);
+	dev_warn(ctrl->ctrl.device, "starting controller fencing\n");
+	queue_work(nvme_wq, &ctrl->fencing_work);
 }
 
 static void nvme_rdma_end_request(struct nvme_rdma_request *req)
@@ -1985,17 +2007,19 @@ static enum blk_eh_timer_return nvme_rdma_timeout(struct request *rq)
 	struct nvme_rdma_ctrl *ctrl = queue->ctrl;
 	struct nvme_command *cmd = req->req.cmd;
 	int qid = nvme_rdma_queue_idx(queue);
+	enum nvme_ctrl_state state;
 
 	dev_warn(ctrl->ctrl.device,
 		 "I/O tag %d (%04x) opcode %#x (%s) QID %d timeout\n",
 		 rq->tag, nvme_cid(rq), cmd->common.opcode,
 		 nvme_fabrics_opcode_str(qid, cmd), qid);
 
-	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
+	state = nvme_ctrl_state(&ctrl->ctrl);
+	if (state != NVME_CTRL_LIVE && state != NVME_CTRL_FENCING) {
 		/*
-		 * If we are resetting, connecting or deleting we should
-		 * complete immediately because we may block controller
-		 * teardown or setup sequence
+		 * If fencing has finished or we are resetting, connecting,
+		 * or deleting we should complete immediately because we may
+		 * block controller teardown or setup sequence
 		 * - ctrl disable/shutdown fabrics requests
 		 * - connect requests
 		 * - initialization admin requests
@@ -2011,7 +2035,9 @@ static enum blk_eh_timer_return nvme_rdma_timeout(struct request *rq)
 
 	/*
 	 * LIVE state should trigger the normal error recovery which will
-	 * handle completing this request.
+	 * handle completing this request. In FENCING state the request must
+	 * not be completed before fencing has finished, so just rearm the
+	 * timer and let the error recovery pick it up.
 	 */
 	nvme_rdma_error_recovery(ctrl);
 	return BLK_EH_RESET_TIMER;
@@ -2191,6 +2217,7 @@ static void nvme_rdma_shutdown_ctrl(struct nvme_rdma_ctrl *ctrl, bool shutdown)
 static void nvme_rdma_delete_ctrl(struct nvme_ctrl *ctrl)
 {
 	nvme_rdma_shutdown_ctrl(to_rdma_ctrl(ctrl), true);
+	cancel_work_sync(&to_rdma_ctrl(ctrl)->fencing_work);
 }
 
 static void nvme_rdma_reset_ctrl_work(struct work_struct *work)
@@ -2322,6 +2349,7 @@ static struct nvme_rdma_ctrl *nvme_rdma_alloc_ctrl(struct device *dev,
 
 	INIT_DELAYED_WORK(&ctrl->reconnect_work,
 			nvme_rdma_reconnect_ctrl_work);
+	INIT_WORK(&ctrl->fencing_work, nvme_rdma_fencing_work);
 	INIT_WORK(&ctrl->err_work, nvme_rdma_error_recovery_work);
 	INIT_WORK(&ctrl->ctrl.reset_work, nvme_rdma_reset_ctrl_work);
 
-- 
2.56.1

