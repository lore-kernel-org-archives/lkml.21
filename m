Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085666;
	b=nkLZd6Ktb0s+DfLUkgCx7uaNqacWz240XXqgSuWtDled91D+qJ2Ap4VacrWcFhbUmGWs
	 0U481fhSYR3m3z+Hw1g7b2xG8IMkvTsaXR6InuLHA4jh8bPcxzgQhAS1hAQIfy8wAoCbG
	 ksHRYsXXBV0ECNVSCFmnSJQlpMW9vSFMNI7RMMyTqUI6GWJqRRJ6SGUR7WBT+f9eX/c+j
	 boC1LHezP5HbmKfgOJssTk8fMY0ZHtV6dYqlYrG4rvuvSr9kzGaNoRGcYm0r+TL8azmfE
	 gqGaE6p/qI5aMBNVH/lFfD/Yr3ybzRc6b422cvquqBKbstNrO5Js/bE3fE8uCPQnUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XkMcIyrjIoHrcRVECcO1bcDir+70ye25aSdt30xEJ0o=;
	b=Fa7O0pGdj+bgJ+A39s9wnuMtfzknVrjpToEutbDqLM04efE0mj7o+pUWgLpOlspfqfG8
	 9HylRchSpVSm1/A5nLJrBmHA0t5ZqJzpO5qUSpy9bODmJAFdnq4MDJPmH36bf8TH4P1tl
	 JLl5Oi/9OJglsRtKztwG/3jfPC1fVDGp4yWTpnlmOPP3eXs+izzyil6rxacvztuIoYSrC
	 sEQQXx3lOK+yAE35DflneX3LiZLRYFZeCyua1a2PKYWbR3ZrmcQEQgbLxOY677eGxF3zk
	 vurtBx5K+26C8vk2Xr/fTi6se1sTNzp3ryJ52yOeSRD2Z304xANCXjBwKGw4Rhw/vlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GNDxatMT;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98F3F606A6A7
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98F3F606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GNDxatMT
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so3979084eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085665; x=1798690465; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XkMcIyrjIoHrcRVECcO1bcDir+70ye25aSdt30xEJ0o=;
        b=GNDxatMT8tT84sYa8P9nxuQkDN59ggftp5ZGFXS8urb/r2llo4Y2wyWi/xcqPixnQ4
         eHjIfmqDLUwkK7h6PHG5AnV3xog8nwYgUmQBVa5XHcmZOLPMNvYI7Ku8zimSS2Nfh9NO
         P5l0Q+SCHrM4ufHmE+mB6sIbGatpRzJ/k/cmkZsWTfTauoFFg19NGRL8oZ3OCsQjO6pg
         e8YsTSRglNYclNgcWYFd51HLSb6bsh0BZOkpBeI+G+xjiN01WZaVHhqkNuBNQ5JsRz33
         7skH3dpqkhfZ4o3Y/iZtL2JizxrWNhGjHvCWka1f5zwrBqugGMrJobbNVQbKWiLBgrXP
         m9Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085665; x=1798690465;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XkMcIyrjIoHrcRVECcO1bcDir+70ye25aSdt30xEJ0o=;
        b=mzSWMhYUgv0SrGcG34d5ZDGr3nMR0RQOw5IU/112dP+lSkT2uaHKhE0CChpkhYt5tZ
         VeuFqDV67j7gQ5+KFcmlfiBlRRSjFTUGPjNVBu1SkN0dFI3/wywDOy6RTcb8TNBYRSOL
         Gaj/he4HRumFOsgaidy1ffGBPUcX7/Un3y+VleqnPm9AyYZbYs5X1HdnHODqWukeFkvK
         X4SPlWt/85ixHsZZe7NP7rZNgbsrY5UuRJD/393v5u+dmzPgfXWuTC78Dppbd6wzIMms
         CqULgUCqNqE/jIGgpoNw9HPuKCzpw3z+vzxJH0syEp5V3s9QetUmNxXSBAaDH3bhqySI
         dpKg==
X-Forwarded-Encrypted: i=1; AL+hErGfIYEZOIxg+r9ay9DvS119P8ze43vXOTfyJ7Uf1lZxY/U2RbGmZwnEyLmHjKXh/xRMCY8iw5L+9hTffco=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3DyfABYRpfpEwvke/v8/oroRYLqST1vEWRlNVhQpCHhjEHvs8
	qxFEep3+i9e7Z90zJfxeRwfWCtC62CIZIRktjEAkrelehpOnYqtiCAcOKZoTS/t/ciE=
X-Gm-Gg: AZFdTZeWZQ4LQgJl+oPnjFAmyyTo+DJbyhmndkWi7AMmuoQkYP/oomWdDbaQnEcU+vD
	K1cDl20wGrsuMf4ApLAxG921WhdwnFIdpnNwOa9c4XNzDlqk6tkGkATDSg0gGOmXSohJYRJJd2V
	GsAjBiAEo7DTGv2Fve/slnvoCxi1Jl5AyytP4uaFapVP4azbsApmqHja4Z0jgQbbmlIQ6hlqJH3
	pwEWdLjEzAf5UJWLXl9taLUuY1/Eld/tGSotefwKYHLC9ksMBfErDjrdg/Xd7yR4++lCEc8s4EO
	usSbA8nPWXZb6ztLgVDB7nO+zeR/fKVmnf7T/61EGXiN4eBZZ+YUHuFLg8AY2fJ67UZldX9w0RU
	odsXrYxyfrXh2ubBl5nXat2V0NxUg39oRNjxtJ5JrkU+Pyf4ycxd7CGg8YWDxnoTGkMNqgHy2rT
	zUwmWGa95SCmop4SfQjC3hPB0qxl2SvGC3kG/CckfhmNYFJUMI7wHReE5Nrsi0FmQjgj8i665mv
	JnaULQOKj0YmVD8l4Ste81S3npq3tdA1krpS0+0bljlJ2J4SME28etpthwP0DRvYqVYZ3Fo9QiW
	94z7JFvMTeWzJHV/ltjiR2qhJAy3GRI3p1qRF43qhD6MeYZWEI2WJtwr9INoH3JooVIL9JUFmTf
	//KY=
X-Received: by 2002:a05:7301:1691:b0:38a:a854:b6fb with SMTP id 5a478bee46e88-38b2787ec1bmr10255135eec.10.1798085664353;
        Wed, 23 Dec 2026 20:14:24 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.23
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
Subject: [PATCH v8 10/17] nvme-tcp: Use CCR to recover controller that hits an error
Date: Wed, 23 Dec 2026 21:12:57 -0700
Message-ID: <20261224041350.4091690-11-mkhalfella@purestorage.com>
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
retried before the fence is over. nvme_tcp_stop_ctrl() flushes
fencing_work, so deleting a controller that is fencing waits for the
fence to finish.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/tcp.c | 44 +++++++++++++++++++++++++++++++++--------
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 66adac880817..3ae6bad7b49e 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -199,6 +199,7 @@ struct nvme_tcp_ctrl {
 	struct sockaddr_storage src_addr;
 	struct nvme_ctrl	ctrl;
 
+	struct work_struct	fencing_work;
 	struct work_struct	err_work;
 	struct delayed_work	connect_work;
 	struct nvme_tcp_request async_req;
@@ -672,11 +673,11 @@ static void nvme_tcp_init_recv_ctx(struct nvme_tcp_queue *queue)
 
 static void nvme_tcp_error_recovery(struct nvme_ctrl *ctrl)
 {
-	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
+	if (!nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCING))
 		return;
 
-	dev_warn(ctrl->device, "starting error recovery\n");
-	queue_work(nvme_reset_wq, &to_tcp_ctrl(ctrl)->err_work);
+	dev_warn(ctrl->device, "starting controller fencing\n");
+	queue_work(nvme_wq, &to_tcp_ctrl(ctrl)->fencing_work);
 }
 
 /*
@@ -3005,6 +3006,26 @@ static void nvme_tcp_reconnect_ctrl_work(struct work_struct *work)
 	nvme_tcp_reconnect_or_remove(ctrl, ret);
 }
 
+static void nvme_tcp_fencing_work(struct work_struct *work)
+{
+	struct nvme_tcp_ctrl *tcp_ctrl = container_of(work,
+			struct nvme_tcp_ctrl, fencing_work);
+	struct nvme_ctrl *ctrl = &tcp_ctrl->ctrl;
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
+		queue_work(nvme_reset_wq, &tcp_ctrl->err_work);
+}
+
 static void nvme_tcp_error_recovery_work(struct work_struct *work)
 {
 	struct nvme_tcp_ctrl *tcp_ctrl = container_of(work,
@@ -3045,6 +3066,7 @@ static void nvme_tcp_teardown_ctrl(struct nvme_ctrl *ctrl, bool shutdown)
 static void nvme_tcp_delete_ctrl(struct nvme_ctrl *ctrl)
 {
 	nvme_tcp_teardown_ctrl(ctrl, true);
+	cancel_work_sync(&to_tcp_ctrl(ctrl)->fencing_work);
 }
 
 static void nvme_reset_ctrl_work(struct work_struct *work)
@@ -3080,6 +3102,7 @@ static void nvme_reset_ctrl_work(struct work_struct *work)
 
 static void nvme_tcp_stop_ctrl(struct nvme_ctrl *ctrl)
 {
+	flush_work(&to_tcp_ctrl(ctrl)->fencing_work);
 	flush_work(&to_tcp_ctrl(ctrl)->err_work);
 	cancel_delayed_work_sync(&to_tcp_ctrl(ctrl)->connect_work);
 }
@@ -3182,17 +3205,19 @@ static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
 	struct nvme_tcp_cmd_pdu *pdu = nvme_tcp_req_cmd_pdu(req);
 	struct nvme_command *cmd = &pdu->cmd;
 	int qid = nvme_tcp_queue_id(req->queue);
+	enum nvme_ctrl_state state;
 
 	dev_warn(ctrl->device,
 		 "I/O tag %d (%04x) type %d opcode %#x (%s) QID %d timeout\n",
 		 rq->tag, nvme_cid(rq), pdu->hdr.type, cmd->common.opcode,
 		 nvme_fabrics_opcode_str(qid, cmd), qid);
 
-	if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE) {
+	state = nvme_ctrl_state(ctrl);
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
@@ -3208,7 +3233,9 @@ static enum blk_eh_timer_return nvme_tcp_timeout(struct request *rq)
 
 	/*
 	 * LIVE state should trigger the normal error recovery which will
-	 * handle completing this request.
+	 * handle completing this request. In FENCING state the request must
+	 * not be completed before fencing has finished, so just rearm the
+	 * timer and let the error recovery pick it up.
 	 */
 	nvme_tcp_error_recovery(ctrl);
 	return BLK_EH_RESET_TIMER;
@@ -3459,6 +3486,7 @@ static struct nvme_tcp_ctrl *nvme_tcp_alloc_ctrl(struct device *dev,
 
 	INIT_DELAYED_WORK(&ctrl->connect_work,
 			nvme_tcp_reconnect_ctrl_work);
+	INIT_WORK(&ctrl->fencing_work, nvme_tcp_fencing_work);
 	INIT_WORK(&ctrl->err_work, nvme_tcp_error_recovery_work);
 	INIT_WORK(&ctrl->ctrl.reset_work, nvme_reset_ctrl_work);
 
-- 
2.56.1

