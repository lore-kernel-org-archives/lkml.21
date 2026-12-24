Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085668;
	b=ffZnz4ByoQ1AUxQK3c1csNLtbKexcw67uRkTMGGI0JOKn7oo0cJ3w/NWMwlslRjn3LaV
	 Y2piF4T2YDtaN1fgOm01eo+hpRhruWvnu5jJgq9jZZoUvLPBi+rv4LuXhZ4tfrDYg8DmY
	 RLmbgGV4ij4vDiqSy/6Bw3nfQGHj/Ra7aatgzEUygRHn0Vil1vOf5nBQsUIrFidEj+QhP
	 QOIs+8jNmXrPKJxQWmMMJfq4NPdg9Z8MT+Cwdthz2ti4lBJUWkDZBS3RPbLROTf2irETl
	 8MrbIHCuxW+zfP3eGRtAVIqWx2kQdkVbAh2YOB8jE1mvoBMYs7b3gJkv0Xr4F/2M8Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vyHRDyr58YDi67gWXaHRDUcVcP8L7a8c+u5rKBfavhA=;
	b=Lbf1fWkMvkNelC7hpWHTiI20wXuBM9OKillzh8nSw935wBUBoY4rAQQI1yzxTb+9tmnG
	 zxa7jfW9I6c7lcIq3/Veoi3m/ZRev8O5GWCso4/k6pQF4mcsqOZDKHF0jlCDRWeFJlZ0W
	 mxAAqoMe6HUIpkF+qxD2s1OzMEU8yAsdvMCuNGzEEdW3WkSHIEXu8L+sjF5ticKaamSFM
	 SDuGN+YvAp5eA0xK4nMf0OQOfn0W1txy6VIV8gOAJ6RGaVSuin+z2+81nIM2eqdYkMxIs
	 6XyLVYnI7pnS9ORf1IuJwKuwGr+hyvRr7JhFpRL4pqYm/vVZn+5FYx+JT9G2dwcl/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=DvfLyw6N;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729C9606A337
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729C9606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=DvfLyw6N
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso4320684eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085667; x=1798690467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vyHRDyr58YDi67gWXaHRDUcVcP8L7a8c+u5rKBfavhA=;
        b=DvfLyw6Nv296j7IV1i4+9dJohqv5q+4FdqQwGkDZN8DbIHZ24iKKc1paPaZ7XsNGef
         c3P+erf7Fu+B4i442ipbugLYsBLenqCnBKFaaGKWk9Hpf4QnTpbd+8jr/fNjAINszBtu
         XSAy+ATMwCCbaxoDEj8Nno8xVP8RLEZwzkBSgUZ5VukEaCiAPVKi1Fr2ukTEOWPs786T
         3Oa0W8DizSv2a/6QcaUt3almxex63lZJBzM3TI4BV8VrquVAaL9ODhG1nMVJrfOGOBtl
         u9rSv0tNzfECFxrAqE0TmnkMa9S7Fckci9CZypjOV4FfvPV8mHf7UN8bE2ijpKCNilEh
         ohOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085667; x=1798690467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vyHRDyr58YDi67gWXaHRDUcVcP8L7a8c+u5rKBfavhA=;
        b=J+RTswOVbcV3Z3S7vjj065Ts5b4oXdU+urFO2om5HnWj+/YNDqLPFF5KeJr/C6wDCn
         EsPIRYeszkh5I/JekGF3dq+svF46X/waoVc2BZ3285/V7nug4eiNPstratO7uock3dar
         SDfJKHBio18+ujEUQI6r21dc1n/b3E4GbsdQmwILtQhauArTcGDlq9H8SG6OpIYiJtxh
         KTcfeh4uyekWtu8CSQ8IL0nTEYXlsNamKfHGeu9PtElI32Lsl78fo0Dhk9IDa0jbA9jm
         sO85qATNnEFYD3q8pNCGexKswIn2q1Na4kh0SQdcXSbfjswQ4Rt4aQ+4wh7UtIoymayi
         0Whg==
X-Forwarded-Encrypted: i=1; AL+hErHz2LXSrWyHQaxLWe1jLQW6pmiNXQDstsd0kAn0Ozo9B0xhXcXdI77cQvgYsGpqhxiZZLsk5G3mIFA/LjQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkCH4Rq7NhKcLrBlma5rosJlg7H+d9zvGabP/7VRjxlXRWlsNJ
	r3u8YwtIGOSYrb2Mun+iuEMEQpynrXhgNyIGLlPJwQcS4nEuDaunWQZlo4lZFb3wDio=
X-Gm-Gg: AZFdTZdVDL1DrYLVvxD616ET9XoVWrBCpjth2T734sxofF6q7+AzNwrRPjV79Ap7B6q
	qTq1e1LIsCjp94C9gv1D43dUj/0ETF4F3XuIFzmfAav58rzlkqrFrL9aaknZ74wCiz6WACQmgXY
	ZIT/GpACLIBnjpT0jKLh4oOTtIelQtpv6ntPGW9058wTlx+mfJSiPMRcZcdfeif1YcCxgX+wB8Z
	BLMqHlv8+HW0Ao/PGAKfmCQD765ZJREtUNgT2ccDVp/V0kzVoi95v+uE0+rFjoqR4ant6zcH/3d
	U+7l2ZhFcX+L8s8GjkHCcGDEJkWSKXfCTlgeJVpQHJxJ24lf8+3c9VspVk1cXP2YfOBagCXtFYj
	MBNz2zaiKRzoxgCCyaAabIgSbKZmm9QBcSZVYuzLWY9Ad6Zba0YdA5r+YbNc3u/Coi9MGB1Rvj1
	+dBOZXH5TWt22y9u0sgIjOMgvsdMdA4xQmMUyfWXFWOuqH3N/FLdn4Ck7M2k9GaXyfjcHjO87JJ
	CjzOnfuSivaMN9xy99a+WGO0CG+VMg8/7WZkHE+hiUsgCDlR/QFaKuEwZfpn/aE8NJZbnRXVj9s
	yZYrciN0VQJhor6DwXueTMBFIbtvtEnm1Ol3TRPyEgkigCjCLWqbprInfp+BJV2wy1wraUhH4FB
	/NLw=
X-Received: by 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38b181e7552mr10789548eec.3.1798085667146;
        Wed, 23 Dec 2026 20:14:27 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:26 -0800 (PST)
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
Subject: [PATCH v8 13/17] nvme-fc: perform error recovery directly from ioerr_work
Date: Wed, 23 Dec 2026 21:13:00 -0700
Message-ID: <20261224041350.4091690-14-mkhalfella@purestorage.com>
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

Now that nvme_fc_start_ioerr_recovery() moves the controller to
RESETTING before queueing ioerr_work, the nvme_reset_ctrl() call in
nvme_fc_error_recovery() fails with -EBUSY and no recovery runs.

Do the recovery in the work itself instead: stop the keep-alive and
the AEN submission, tear down the association so that any command a
core work item is waiting on is aborted at once, move to CONNECTING
and schedule a reconnect. If the CONNECTING transition fails the
controller is being deleted; the failure is logged and the delete path
finishes the job. This is how rdma and tcp structure their error
recovery too.

The work is only ever queued right after a successful transition to
RESETTING, so when it runs it owns the controller: a reset or a
firmware activation holding RESETTING cannot be in progress at the
same time, and the work does not need to re-check the state.

The reset used to run in reset_work, which nvme_do_delete_ctrl()
flushes before it tears the controller down. ioerr_work is not covered
by that, so add a ->stop_ctrl that flushes ioerr_work and then cancels
connect_work, as rdma and tcp do. nvme_stop_ctrl() runs before the
namespaces are removed, so a delete waits for the recovery to finish,
and a reconnect queued by it cannot run on a controller that is being
torn down. ioerr_work does not call nvme_stop_ctrl() itself, as that
would now make it flush itself; like the rdma and tcp error recovery
work it only stops the keep-alive and the AEN work.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
---
 drivers/nvme/host/fc.c | 64 ++++++++++++++++++------------------------
 1 file changed, 28 insertions(+), 36 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 2f2bd6371b3c..002a0f8d46a6 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -987,7 +987,8 @@ fc_dma_unmap_sg(struct device *dev, struct scatterlist *sg, int nents,
 static void nvme_fc_ctrl_put(struct nvme_fc_ctrl *);
 static int nvme_fc_ctrl_get(struct nvme_fc_ctrl *);
 
-static void nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg);
+static void nvme_fc_delete_association(struct nvme_fc_ctrl *ctrl);
+static void nvme_fc_reconnect_or_delete(struct nvme_fc_ctrl *ctrl, int status);
 
 static void
 __nvme_fc_finish_ls_req(struct nvmefc_ls_req_op *lsop)
@@ -1878,7 +1879,24 @@ nvme_fc_ctrl_ioerr_work(struct work_struct *work)
 	struct nvme_fc_ctrl *ctrl =
 			container_of(work, struct nvme_fc_ctrl, ioerr_work);
 
-	nvme_fc_error_recovery(ctrl, "transport detected io error");
+	nvme_stop_keep_alive(&ctrl->ctrl);
+	flush_work(&ctrl->ctrl.async_event_work);
+
+	/* will block while waiting for io to terminate */
+	nvme_fc_delete_association(ctrl);
+
+	/* Do not reconnect if controller is being deleted */
+	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_CONNECTING)) {
+		dev_err(ctrl->ctrl.device,
+			"NVME-FC{%d}: error_recovery: Couldn't change state "
+			"to CONNECTING\n", ctrl->cnum);
+		return;
+	}
+
+	if (ctrl->rport->remoteport.port_state == FC_OBJSTATE_ONLINE)
+		queue_delayed_work(nvme_wq, &ctrl->connect_work, 0);
+	else
+		nvme_fc_reconnect_or_delete(ctrl, -ENOTCONN);
 }
 
 /*
@@ -2418,6 +2436,13 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
 	return kref_get_unless_zero(&ctrl->ref);
 }
 
+static void
+nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
+{
+	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
+	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
+}
+
 /*
  * All accesses from nvme core layer done - can now free the
  * controller. Called after last nvme_put_ctrl() call
@@ -2526,39 +2551,6 @@ __nvme_fc_abort_outstanding_ios(struct nvme_fc_ctrl *ctrl, bool start_queues)
 		nvme_unquiesce_admin_queue(&ctrl->ctrl);
 }
 
-static void
-nvme_fc_error_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
-{
-	enum nvme_ctrl_state state = nvme_ctrl_state(&ctrl->ctrl);
-
-	/*
-	 * if an error (io timeout, etc) while (re)connecting, the remote
-	 * port requested terminating of the association (disconnect_ls)
-	 * or an error (timeout or abort) occurred on an io while creating
-	 * the controller.  Abort any ios on the association and let the
-	 * create_association error path resolve things.
-	 */
-	if (state == NVME_CTRL_CONNECTING) {
-		__nvme_fc_abort_outstanding_ios(ctrl, true);
-		dev_warn(ctrl->ctrl.device,
-			"NVME-FC{%d}: transport error during (re)connect\n",
-			ctrl->cnum);
-		return;
-	}
-
-	/* Otherwise, only proceed if in LIVE state - e.g. on first error */
-	if (state != NVME_CTRL_LIVE)
-		return;
-
-	dev_warn(ctrl->ctrl.device,
-		"NVME-FC{%d}: transport association event: %s\n",
-		ctrl->cnum, errmsg);
-	dev_warn(ctrl->ctrl.device,
-		"NVME-FC{%d}: resetting controller\n", ctrl->cnum);
-
-	nvme_reset_ctrl(&ctrl->ctrl);
-}
-
 static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 {
 	struct nvme_fc_fcp_op *op = blk_mq_rq_to_pdu(rq);
@@ -3406,7 +3398,6 @@ nvme_fc_reset_ctrl_work(struct work_struct *work)
 	}
 }
 
-
 static const struct nvme_ctrl_ops nvme_fc_ctrl_ops = {
 	.name			= "fc",
 	.module			= THIS_MODULE,
@@ -3419,6 +3410,7 @@ static const struct nvme_ctrl_ops nvme_fc_ctrl_ops = {
 	.submit_async_event	= nvme_fc_submit_async_event,
 	.delete_ctrl		= nvme_fc_delete_ctrl,
 	.get_address		= nvmf_get_address,
+	.stop_ctrl		= nvme_fc_stop_ctrl,
 	.get_virt_boundary	= nvmf_get_virt_boundary,
 };
 
-- 
2.56.1

