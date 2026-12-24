Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085669;
	b=UjYuA7WPOQXJzrNHoQJ2alqNIg+zSIHXsA7FTZAz3dpIqtmneaFKqNJZLGBiPkjEkmgT
	 oSET01R2Nywu3rbOrccZWZtlk0gGqg28kBCWCB58dTR/HWy9MdpfuQTjqRTu2/BgVfH3/
	 ILlq4fS0DLIqK7SCL6d30+YFg+04vn8Iw7xwb5Mx+5e+75CDcBUHhMtxWX1/OeZf7/ImO
	 cTfwDJb2j/frKLD89gjKIBtZWy2/WF2WdhGbo6pFKH/GHCdlkRqHecZUcekOSILKwEkEa
	 DXVyKjKjpmpW/2HXZEJpU4gc4aCudyOh+LASGsXaW9v3xfigxcy8/Doo/idg0ttxFZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9oDrtjhlimvwUnK5RmarohwF/PHRVaZCIw77+I8xagw=;
	b=EpHdjbeiYdSoHA6njSISwIdtRY1W6cr8+zax68iZK+W2esRKALFI/6wjwLOJ/iwd5oqq
	 iNe7Djjt8F4HXgWeXUS64a8ttFGlB5yoyRO6/KQ059SioE/NShOBozMgI4G+KJziaxkGm
	 GDAGjH3dINvlo9BuQpiDx5HovB77UvpjUXK55mw6feX4sJnK1A3zC8rgGtSq3DUJSs8ZD
	 PZZNeQRYc1FrqnpFQiuaklg+OedMpHVtXDpCq8+pdDNUXgVfM7pumny8Ifnw8YMZVyOuS
	 sVOjzPojU913MCezT/ITHkFg4UuXM/XlfV09eEj3VKHUf7fqRIQDNAHqUnnX24WkC6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QKMpH8Xe;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797D7606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 797D7606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QKMpH8Xe
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so3910670eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085668; x=1798690468; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oDrtjhlimvwUnK5RmarohwF/PHRVaZCIw77+I8xagw=;
        b=QKMpH8XeyYaQtj7BzUl5j3hG+Z2MBUjxsIn1oq1UG59Zvz0L6ogNWFyQ/Wt7SSyw/1
         GTOOqUBcrp77GWJrosrNiYYA9ogRfar3t72SZoWDTCHBRbTR9xh9Yq5ifyscu5Nh79Ai
         +e2ImwLft+CI+FpbxrNY3ENPuFwMBZFtB4EQ23m8F4wzpM+gsXAzqhfSUi72ysZms1qX
         OqhGbBJUqLiX9nYAHjgLwmjBHMDrJVWB295jUwYf/YpdHJC/LWJsY+bBWeAf1TjMjiit
         OfuOpavkU9mKKen4LUefsqu0n0M2IL2LqUYpamaxT4s2Iet/ssermoZFVMXkPlZaLhO+
         ZDFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085668; x=1798690468;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9oDrtjhlimvwUnK5RmarohwF/PHRVaZCIw77+I8xagw=;
        b=DLgnqhe6vB0AqgdeOensSkFF2Ipeoy3PrdtNTJ3A/Sh4aU62e2s0BZpdnyrABoVL+v
         /YUGlZ4g8GoNDEBriX7N2VEx1Nxuj6E8svSvNdNjN4lyXPM1By6eVH5vQTNI8mqYXYi8
         BQm++7BvrITtVU7gAAB20jzN5O67FOgZWjLt2+Te3YsTBs3L/nKpKdzZpvQVBzzW5IL/
         K0QiKFwP49bfgzpHCGAPtJmBM2xnCrZjyqbqiA5gt/p5YiKPXXFKcNZM0VqondvuQceK
         FdVqwdqfX1FJ6BI5qXPubIrI8G+e3EkFJK8mNaxboqkrlIuNq/hd5SsuZ7MikVs1u/dg
         gCuw==
X-Forwarded-Encrypted: i=1; AL+hErGrdwcTNQSi0qt/x/bKBPS/DeN5UP6nJ1Jt+eNqbQKghgoCNoFo0CsqbNkgJAyAXMFvsAc1nSbPK6CuiW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS0UodAbpab0sDNTxul+jaOTdJ2U/LNfIdKHOZxERs8j1+r9kM
	nyQ4qKXpHEouzGXumjTtObNTRIgomqM5EyvXLlpFwCWDmzJrTJTaMhfcGt1cfL+b7u8=
X-Gm-Gg: AZFdTZcYlOoMbIK5XtRVbn8pBSQfpNEO0fosvlQSMPzYD5jGOU54kd0c4bE432Klc5c
	0moUrA7fG7aduxUKCU0KLqNurFDWSWUvdePI+ZUH4coiilgc0dDIsvYuqi2/yf19qAuoa78wwyS
	NX7e2WcvCqPuJ4kwj8SiTf6qy74/fox3lOiLvKA0ExertDuk10rc1VOTvU3Zb88dTeqNP1fQxfb
	YRmq2EhbrRL0m35jPNPLjjSitoGya4LbgDe7+m6ZOR4PTb/gLjUIfGBEpN8a6UHzvFcBh7vC+U7
	1tHR2ku7ZXcMVlnlsAWvIYBW/mI8ZuYfoaEJ7MQfb+1mBQ7UciemkWWgajKOwF1zgYlsXqx52Ku
	NHMA1OpC5e6Uvjb9BrPwqrlTyZSbQ2DXrGflfrOUkIBR5XCedKVQZqCmHdyXkAb0ena5qSnDjw6
	tAHgx/dF5k8k46My15sCwJT5rZiBhbQZco4oQtD5Cqtm/Oq/b9VgwWQwrotAidUkxTZP6NEXb+d
	9KAgy4cpZcgJtGOftIchh68HL5sq88nKls/TWlDSyzizI1fvb1zwcBVocngEcjPIi/XLqs/HxQE
	WegpOaxGmBzuJx01VusLTO6xtofyohY2RVZ3IRGhUP3kgu/A8MIlOfqDgBjNWLFb8n7EbIZEgsS
	IM3E=
X-Received: by 2002:a05:693c:228a:b0:386:a728:6c11 with SMTP id 5a478bee46e88-38b27887b1amr10492354eec.17.1798085668062;
        Wed, 23 Dec 2026 20:14:28 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:27 -0800 (PST)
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
Subject: [PATCH v8 14/17] nvme-fc: Use CCR to recover controller that hits an error
Date: Wed, 23 Dec 2026 21:13:01 -0700
Message-ID: <20261224041350.4091690-15-mkhalfella@purestorage.com>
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

nvme_fc_fencing_work() tears down the association before fencing so
the LLDD can finish unregistering the remoteport/localport. With this
patch alone that still completes the inflight requests at the start of
the fence, which matches the behavior before this series. The next
patch holds them until fencing has finished.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/fc.c | 67 ++++++++++++++++++++++++++++++++----------
 1 file changed, 52 insertions(+), 15 deletions(-)

diff --git a/drivers/nvme/host/fc.c b/drivers/nvme/host/fc.c
index 002a0f8d46a6..dba0dbb062c9 100644
--- a/drivers/nvme/host/fc.c
+++ b/drivers/nvme/host/fc.c
@@ -166,6 +166,7 @@ struct nvme_fc_ctrl {
 	struct blk_mq_tag_set	admin_tag_set;
 	struct blk_mq_tag_set	tag_set;
 
+	struct work_struct	fencing_work;
 	struct work_struct	ioerr_work;
 	struct delayed_work	connect_work;
 
@@ -1873,6 +1874,33 @@ __nvme_fc_fcpop_chk_teardowns(struct nvme_fc_ctrl *ctrl,
 	}
 }
 
+static void nvme_fc_fencing_work(struct work_struct *work)
+{
+	struct nvme_fc_ctrl *fc_ctrl =
+			container_of(work, struct nvme_fc_ctrl, fencing_work);
+	struct nvme_ctrl *ctrl = &fc_ctrl->ctrl;
+	unsigned long rem;
+
+	/*
+	 * Tear down the association before fencing starts. Fencing can take
+	 * a long time and the LLDD can't finish unregistering the
+	 * remoteport/localport until all associations on it are gone.
+	 * Inflight requests are held and only completed once fencing has
+	 * finished.
+	 */
+	nvme_stop_keep_alive(ctrl);
+	cancel_work_sync(&ctrl->async_event_work);
+	nvme_fc_delete_association(fc_ctrl);
+
+	rem = nvme_fence_ctrl(ctrl);
+	if (rem)
+		dev_info(ctrl->device, "CCR failed, starting error recovery\n");
+
+	nvme_change_ctrl_state(ctrl, NVME_CTRL_FENCED);
+	if (nvme_change_ctrl_state(ctrl, NVME_CTRL_RESETTING))
+		queue_work(nvme_reset_wq, &fc_ctrl->ioerr_work);
+}
+
 static void
 nvme_fc_ctrl_ioerr_work(struct work_struct *work)
 {
@@ -1918,16 +1946,19 @@ char *nvme_fc_io_getuuid(struct nvmefc_fcp_req *req)
 EXPORT_SYMBOL_GPL(nvme_fc_io_getuuid);
 
 /*
- * Start recovery only if this caller can claim it with a state change.
+ * Start recovery only if this caller can claim it by moving the controller
+ * from LIVE to FENCING.
  */
 static void
 nvme_fc_start_ioerr_recovery(struct nvme_fc_ctrl *ctrl, char *errmsg)
 {
-	if (nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_RESETTING)) {
-		dev_warn(ctrl->ctrl.device, "NVME-FC{%d}: starting error recovery %s\n",
-			 ctrl->cnum, errmsg);
-		queue_work(nvme_reset_wq, &ctrl->ioerr_work);
-	}
+	if (!nvme_change_ctrl_state(&ctrl->ctrl, NVME_CTRL_FENCING))
+		return;
+
+	dev_warn(ctrl->ctrl.device,
+		 "NVME-FC{%d}: starting controller fencing %s\n",
+		 ctrl->cnum, errmsg);
+	queue_work(nvme_wq, &ctrl->fencing_work);
 }
 
 static void
@@ -2439,6 +2470,7 @@ nvme_fc_ctrl_get(struct nvme_fc_ctrl *ctrl)
 static void
 nvme_fc_stop_ctrl(struct nvme_ctrl *nctrl)
 {
+	flush_work(&to_fc_ctrl(nctrl)->fencing_work);
 	flush_work(&to_fc_ctrl(nctrl)->ioerr_work);
 	cancel_delayed_work_sync(&to_fc_ctrl(nctrl)->connect_work);
 }
@@ -2558,6 +2590,7 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 	u16 qnum = op->queue->qnum;
 	struct nvme_fc_cmd_iu *cmdiu = &op->cmd_iu;
 	struct nvme_command *sqe = &cmdiu->sqe;
+	enum nvme_ctrl_state state;
 
 	dev_info(ctrl->ctrl.device,
 		"NVME-FC{%d.%d}: io timeout: opcode %d fctype %d (%s) w10/11: "
@@ -2566,15 +2599,16 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 		nvme_fabrics_opcode_str(qnum, sqe),
 		sqe->common.cdw10, sqe->common.cdw11);
 
-	if (nvme_ctrl_state(&ctrl->ctrl) != NVME_CTRL_LIVE) {
+	state = nvme_ctrl_state(&ctrl->ctrl);
+	if (state != NVME_CTRL_LIVE && state != NVME_CTRL_FENCING) {
 		/*
-		 * The association is being set up, being torn down or is
-		 * already gone, so recovery cannot be started from here.
-		 * Abort the command so the connect or teardown it would
-		 * block can make progress. It completes through
-		 * nvme_fc_fcpio_done() once the LLDD has finished the
-		 * abort, and the abort is counted so a teardown that
-		 * follows waits for it.
+		 * The fence is over or the association is being set up,
+		 * being torn down or is already gone, so recovery cannot
+		 * be started from here. Abort the command so the connect
+		 * or teardown it would block can make progress. It
+		 * completes through nvme_fc_fcpio_done() once the LLDD has
+		 * finished the abort, and the abort is counted so a
+		 * teardown that follows waits for it.
 		 */
 		__nvme_fc_abort_op(ctrl, op);
 		return BLK_EH_DONE;
@@ -2582,7 +2616,9 @@ static enum blk_eh_timer_return nvme_fc_timeout(struct request *rq)
 
 	/*
 	 * A LIVE controller starts error recovery, which tears the
-	 * association down and completes this request.
+	 * association down and completes this request. While FENCING the
+	 * request must not be completed before the fence is over, so only
+	 * rearm the timer; the fence completes it.
 	 */
 	nvme_fc_start_ioerr_recovery(ctrl, "io timeout");
 	return BLK_EH_RESET_TIMER;
@@ -3530,6 +3566,7 @@ nvme_fc_alloc_ctrl(struct device *dev, struct nvmf_ctrl_options *opts,
 
 	INIT_WORK(&ctrl->ctrl.reset_work, nvme_fc_reset_ctrl_work);
 	INIT_DELAYED_WORK(&ctrl->connect_work, nvme_fc_connect_ctrl_work);
+	INIT_WORK(&ctrl->fencing_work, nvme_fc_fencing_work);
 	INIT_WORK(&ctrl->ioerr_work, nvme_fc_ctrl_ioerr_work);
 	spin_lock_init(&ctrl->lock);
 
-- 
2.56.1

