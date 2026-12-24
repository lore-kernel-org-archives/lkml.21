Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085664;
	b=FB+P0lqyvK5PACaDQJ+lldUSPQfoHmDTYVGuXpoWbf6hHa8DyQR26jLsesqDZ8IuXon3
	 CMZCUcZIzaDFQuaGNWg325sqm7hTjG8ef0NuVKc7q6BWuFKyhG4i/SVRCvgKvjAXwUsBc
	 L2ZZ98qS7uBkSciUhC9mcP62GKPbjLm9ta3yXCqlNl6DXIpsuu3OMxVQtph3gw+NQlEt2
	 KNrjOj2jjR5R6rRA+LW72Cb62wRiquyjQPiD0O92T5YLR0ARhankD3qJGcPAmt06it6rh
	 Vjm5BksK25WZCAX3iGNsAFySO85SXUG9w52sS4im6UodG88w8QJJm0Bknb50l4ZLbYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/5vxLkrVsN9dr3+0ZqzOaUIiYTpDLiunrYJzQhtWZ+A=;
	b=C9EhxcqDcWrb0wKmPBIJVaGmmiVvtoOUBqMDrkIvLrTtHia68vMWgkbdyKzttucTRNZO
	 79jsldAi8jAIPg0smo5Iwl/D5wHyaA/pXxjR2qBCzpNTeNkCRUhn/rXOjWUsKim+rse3o
	 vutlZfNiqIx0YtDScmJ2ttlrPj2IhQ3EK08WqY6qdDB14iQOOc1MFJ7qRFshQVCTiV6OE
	 pcFmEBs2aJu9Z+OqjGTfnbixN5O1h4nXhq3aCNQjXWc/NgFwvUQNkeyFfU0vNdWL8gzD2
	 FQhx19D6BTn8//mu1bP6BCNfitxfZOZzil20NPh3+/g5NlwnMt7hKR1bZv17IUVMRBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b="fDA0OxV/";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E80606A692
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E80606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=fDA0OxV/
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38af265f23cso4930592eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085663; x=1798690463; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/5vxLkrVsN9dr3+0ZqzOaUIiYTpDLiunrYJzQhtWZ+A=;
        b=fDA0OxV/syiMrEpd9mptssB9dqyieFkl1vXcxuri7krMw9+l4QEsy8UT1aMxdlowSw
         68a69z2p31M2n7bKUwR8BYgtOYNAaSfIUcz+VxTS0k2raPZzic2nWgKKpWpFnQmO5rOZ
         auIP/Lep64HgxBorbjSAJYlRdmbJQs0UfOW2B3eY3N03wvLXRzUvlF9ICAICnAXg4CjO
         Dk5QApkMDue6NVX2Vu4etd5Hh45H/kRiUvIP+sDT7aRSgxDo/8KVk2GCg7w9OHEv1wIK
         EltykxNytnLzui80KZHGYG9SL+dbgv0FJST20/Oi7xkgi5dbAAfKIHBJxiXvKD8ozmSM
         rQkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085663; x=1798690463;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/5vxLkrVsN9dr3+0ZqzOaUIiYTpDLiunrYJzQhtWZ+A=;
        b=0uYSyH+xokUrvNFHDVlpW/NZT9cehPVw8kjQpcI8Bgi+CciI9TRN1mTvaSnTKaQ4Gl
         RH0Ka+Xtieg6O72Oia/7JzrdFDKlxd98HbXssctyj4ycBvUGS4w1tBfbeYF2ME6ua22R
         mjFFieELryFpDiTuy+QMmBAM9GdL801plByHG7jNQcJ2eSn5uoAfNoQJNFJDmeDOam+U
         ENSnEonmmuBKLjgOfnfk1680Dc6LeI78czoNsw4xVsBXm1GDpkPA4YpnFpM24qc83bHK
         EfGaYfaW7PXNe6Ppio5pz5a0vW2fXKqMQ6N/7numYT9AqnIPbshaIkbZXEqWzaagC1MM
         LgcA==
X-Forwarded-Encrypted: i=1; AL+hErFwJKAFFVw//QqPHhU7wGHn2CjnQZf1zGV+wvR3UIXHsdqzdEZqlwvY3T6Ay7mGeYqsMtAxiCwparRNUB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs5gzVQnNMMKuW4YCFzSU+6H8nQh7COEVwWjtLFv2A7JlXh6Rk
	EB7iTDTSM6HerAX0R9oRi311pedZ/s5rCjG+647ev61ugFbrbkM3b+9iCa68uVtla08=
X-Gm-Gg: AZFdTZdB8NmSkZztWEmmq/4CXGs+59OIIcYCCgWoVfkmNDPMIEQ5X/8Rz5trF7rYZ/8
	EJIpoiPJIB//2d2Q/Gwjhrgr7zUQxfLAD//l1QsYEUCYTfYmX1xNHkyC8JqN7L5tVvNInxSzE9Y
	ukkECU0o25+Mksgm+to1di739zGpHOvhwntA57RHAOMSvvWVZV4ep/gLWUhdL+Zscz5TPSfznhw
	otgiGP41R6xRF0uBD/dSAGc+MJmefeM6YW/aCduh1c41qrVGgZAN7B6aKU4JMlxgRA4aR+Op624
	ziPY4GZc/QRY/hX0HrDjVQ3JBm6PiQi7NB0qKEh7TrM8l7dRlV9sAQgKy6STtnnUYzLNUHPXh4/
	DeZvIGd2RA4Gebwmx8lE2qgwx/1G/CeZT1Qo3sTNOPnyDiwDuqv9kgPgssPt50bu6Ou/vm6ip+w
	tmPYPM5DVzwneOd4T3/gLJfkjqOYNFG8UmFRgaP8KSy35QHCqaCTib185ggZr7bLR4ezqgc6H1/
	K0ni0fVDS502mG/mCpIpCX2cpf3BpRroE3WZied7ZcsbeLZbVtVeI2btzvTQHpOplpwi72N2uCy
	KEo9szdLrnCWZi/sE5a/tgSfL1micmga4qQAlg5q3Qb9vJdEZo0rExDTTIcwmAMQS2oCTHfl5cH
	muI3U
X-Received: by 2002:a05:7300:4315:b0:387:db0:ed7d with SMTP id 5a478bee46e88-38b1835871emr10659749eec.15.1798085662414;
        Wed, 23 Dec 2026 20:14:22 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:22 -0800 (PST)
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
Subject: [PATCH v8 08/17] nvme: Implement cross-controller reset recovery
Date: Wed, 23 Dec 2026 21:12:55 -0700
Message-ID: <20261224041350.4091690-9-mkhalfella@purestorage.com>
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

A host that has more than one path connecting to an nvme subsystem
typically has an nvme controller associated with every path. This is
mostly applicable to nvmeof. If one path goes down, inflight IOs on that
path should not be retried immediately on another path because this
could lead to data corruption as described in TP4129. TP8028 defines
cross-controller reset mechanism that can be used by host to terminate
IOs on the failed path using one of the remaining healthy paths. Only
after IOs are terminated, or long enough time passes as defined by
TP4129, inflight IOs should be retried on another path. Implement core
cross-controller reset shared logic to be used by the transports.

nvme_fence_ctrl() picks a LIVE controller in the same subsystem that
has CCR capacity left, sends CCR for the impacted controller and waits
for the completion AEN. If CCR fails, it tries the next controller
until the fence timeout expires. It returns 0 on success and the time
left otherwise, which the caller can spend on time-based recovery.

Add nvme_fence_timeout_ms(), which bounds the time spent fencing a
controller. It is derived from the keep-alive timeout: 2 * KATO, or
3 * KATO if traffic based keep-alive is enabled.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/constants.c |   1 +
 drivers/nvme/host/core.c      | 152 ++++++++++++++++++++++++++++++++++
 drivers/nvme/host/nvme.h      |  17 ++++
 3 files changed, 170 insertions(+)

diff --git a/drivers/nvme/host/constants.c b/drivers/nvme/host/constants.c
index dc90df9e13a2..f679efd5110e 100644
--- a/drivers/nvme/host/constants.c
+++ b/drivers/nvme/host/constants.c
@@ -46,6 +46,7 @@ static const char * const nvme_admin_ops[] = {
 	[nvme_admin_virtual_mgmt] = "Virtual Management",
 	[nvme_admin_nvme_mi_send] = "NVMe Send MI",
 	[nvme_admin_nvme_mi_recv] = "NVMe Receive MI",
+	[nvme_admin_cross_ctrl_reset] = "Cross Controller Reset",
 	[nvme_admin_dbbuf] = "Doorbell Buffer Config",
 	[nvme_admin_format_nvm] = "Format NVM",
 	[nvme_admin_security_send] = "Security Send",
diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index b613a8e1689d..f6fa30c696f1 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -583,6 +583,157 @@ void nvme_cancel_admin_tagset(struct nvme_ctrl *ctrl)
 }
 EXPORT_SYMBOL_GPL(nvme_cancel_admin_tagset);
 
+static struct nvme_ctrl *nvme_find_ctrl_ccr(struct nvme_ctrl *ictrl,
+					    u32 min_cntlid)
+{
+	struct nvme_subsystem *subsys = ictrl->subsys;
+	struct nvme_ctrl *ctrl, *sctrl = NULL;
+	unsigned long flags;
+	int ccr_used;
+
+	mutex_lock(&nvme_subsystems_lock);
+	list_for_each_entry(ctrl, &subsys->ctrls, subsys_entry) {
+		if (ctrl->cntlid < min_cntlid)
+			continue;
+
+		spin_lock_irqsave(&ctrl->lock, flags);
+		if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE) {
+			spin_unlock_irqrestore(&ctrl->lock, flags);
+			continue;
+		}
+
+		ccr_used = atomic_inc_return(&ctrl->ccr_used);
+		if (ccr_used > ctrl->ccrl) {
+			atomic_dec(&ctrl->ccr_used);
+			spin_unlock_irqrestore(&ctrl->lock, flags);
+			continue;
+		}
+
+		/*
+		 * We got a good candidate source controller that is locked and
+		 * LIVE. However, no guarantee ctrl will not be deleted after
+		 * ctrl->lock is released. Get a ref of both ctrl and admin_q
+		 * so they do not disappear until we are done with them.
+		 */
+		WARN_ON_ONCE(!blk_get_queue(ctrl->admin_q));
+		nvme_get_ctrl(ctrl);
+		spin_unlock_irqrestore(&ctrl->lock, flags);
+		sctrl = ctrl;
+		break;
+	}
+	mutex_unlock(&nvme_subsystems_lock);
+	return sctrl;
+}
+
+static void nvme_put_ctrl_ccr(struct nvme_ctrl *sctrl)
+{
+	atomic_dec(&sctrl->ccr_used);
+	blk_put_queue(sctrl->admin_q);
+	nvme_put_ctrl(sctrl);
+}
+
+static int nvme_issue_wait_ccr(struct nvme_ctrl *sctrl, struct nvme_ctrl *ictrl,
+			       unsigned long deadline)
+{
+	struct nvme_ccr_entry ccr = { };
+	union nvme_result res = { 0 };
+	struct nvme_command c = { };
+	unsigned long flags, now, tmo = 0;
+	bool completed = false;
+	int ret = 0;
+	u32 result;
+
+	init_completion(&ccr.complete);
+	ccr.ictrl = ictrl;
+
+	spin_lock_irqsave(&sctrl->lock, flags);
+	list_add_tail(&ccr.list, &sctrl->ccr_list);
+	spin_unlock_irqrestore(&sctrl->lock, flags);
+
+	c.ccr.opcode = nvme_admin_cross_ctrl_reset;
+	c.ccr.ciu = ictrl->ciu;
+	c.ccr.icid = cpu_to_le16(ictrl->cntlid);
+	c.ccr.cirn = cpu_to_le64(ictrl->cirn);
+	ret = __nvme_submit_sync_cmd(sctrl->admin_q, &c, &res,
+				     NULL, 0, NVME_QID_ANY, 0);
+	if (ret) {
+		ret = -EIO;
+		goto out;
+	}
+
+	result = le32_to_cpu(res.u32);
+	if (result & 0x01) /* Immediate Reset Successful */
+		goto out;
+
+	now = jiffies;
+	if (time_before(now, deadline))
+		tmo = min_t(unsigned long,
+			    secs_to_jiffies(ictrl->kato), deadline - now);
+
+	if (!wait_for_completion_timeout(&ccr.complete, tmo)) {
+		ret = -ETIMEDOUT;
+		goto out;
+	}
+
+	completed = true;
+
+out:
+	spin_lock_irqsave(&sctrl->lock, flags);
+	list_del(&ccr.list);
+	spin_unlock_irqrestore(&sctrl->lock, flags);
+	if (completed) {
+		if (ccr.ccrs == NVME_CCR_STATUS_SUCCESS)
+			return 0;
+		return -EREMOTEIO;
+	}
+	return ret;
+}
+
+unsigned long nvme_fence_ctrl(struct nvme_ctrl *ictrl)
+{
+	unsigned long now, deadline, timeout;
+	struct nvme_ctrl *sctrl;
+	u32 min_cntlid = 0;
+	int ret;
+
+	timeout = nvme_fence_timeout_ms(ictrl);
+	dev_info(ictrl->device, "attempting CCR, timeout %lums\n", timeout);
+
+	now = jiffies;
+	deadline = jiffies + msecs_to_jiffies(timeout);
+	while (time_before(now, deadline)) {
+		sctrl = nvme_find_ctrl_ccr(ictrl, min_cntlid);
+		if (!sctrl) {
+			dev_dbg(ictrl->device,
+				"failed to find source controller\n");
+			return deadline - now;
+		}
+
+		ret = nvme_issue_wait_ccr(sctrl, ictrl, deadline);
+		if (!ret) {
+			dev_info(ictrl->device, "CCR succeeded using %s\n",
+				 dev_name(sctrl->device));
+			nvme_put_ctrl_ccr(sctrl);
+			return 0;
+		}
+
+		/*
+		 * CCR command or CCR operation failed on this path.
+		 * Try another path as long as we have time.
+		 */
+		dev_err(ictrl->device, "CCR failed using %s, ret = %d\n",
+			dev_name(sctrl->device), ret);
+		min_cntlid = sctrl->cntlid + 1;
+		nvme_put_ctrl_ccr(sctrl);
+		now = jiffies;
+	}
+
+	/* Fencing timed out call it done */
+	dev_info(ictrl->device, "fencing timeout\n");
+	return 0;
+}
+EXPORT_SYMBOL_GPL(nvme_fence_ctrl);
+
 bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 		enum nvme_ctrl_state new_state)
 {
@@ -5336,6 +5487,7 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 
 	mutex_init(&ctrl->scan_lock);
 	INIT_LIST_HEAD(&ctrl->namespaces);
+	INIT_LIST_HEAD(&ctrl->ccr_list);
 	ctrl->dev = dev;
 	ctrl->ops = ops;
 	ctrl->quirks = quirks;
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index e1619d41da28..a517041c88e7 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -377,6 +377,13 @@ struct nvme_queue_info *
 nvme_add_queue_info(struct nvme_ctrl *ctrl, unsigned int qid, void *data);
 void nvme_remove_queue_info(struct nvme_queue_info *qinfo);
 
+struct nvme_ccr_entry {
+	struct list_head list;
+	struct completion complete;
+	struct nvme_ctrl *ictrl;
+	u8 ccrs;
+};
+
 struct nvme_ctrl {
 	bool comp_seen;
 	bool identified;
@@ -394,6 +401,7 @@ struct nvme_ctrl {
 	struct blk_mq_tag_set *tagset;
 	struct blk_mq_tag_set *admin_tagset;
 	struct list_head namespaces;
+	struct list_head ccr_list;
 	struct mutex namespaces_lock;
 	struct srcu_struct srcu;
 	struct device ctrl_device;
@@ -440,6 +448,7 @@ struct nvme_ctrl {
 	u16 sqsize;
 	u32 max_namespaces;
 	atomic_t abort_limit;
+	atomic_t ccr_used;
 	u8 ccrl;
 	u8 vwc;
 	u32 vs;
@@ -946,6 +955,7 @@ blk_status_t nvme_host_path_error(struct request *req);
 bool nvme_cancel_request(struct request *req, void *data);
 void nvme_cancel_tagset(struct nvme_ctrl *ctrl);
 void nvme_cancel_admin_tagset(struct nvme_ctrl *ctrl);
+unsigned long nvme_fence_ctrl(struct nvme_ctrl *ctrl);
 bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 		enum nvme_ctrl_state new_state);
 int nvme_disable_ctrl(struct nvme_ctrl *ctrl, bool shutdown);
@@ -1409,4 +1419,11 @@ static inline bool nvme_multi_css(struct nvme_ctrl *ctrl)
 	return (ctrl->ctrl_config & NVME_CC_CSS_MASK) == NVME_CC_CSS_CSI;
 }
 
+static inline unsigned long nvme_fence_timeout_ms(struct nvme_ctrl *ctrl)
+{
+	if (ctrl->ctratt & NVME_CTRL_ATTR_TBKAS)
+		return 3 * ctrl->kato * 1000;
+	return 2 * ctrl->kato * 1000;
+}
+
 #endif /* _NVME_H */
-- 
2.56.1

