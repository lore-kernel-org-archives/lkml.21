Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085665;
	b=eJGiuV6wN7Z6GsomP7vvQETplu2Q0Oagw3RPnOkkux2jqcNS17cGwesE9N/2l7HqWNL7
	 is5kMAQZWu9Gh2But3p+DiCNqFAzDv5EleT5kSWPWL5g/e39yyg0q7BCuA3yZawkfn51h
	 7W5FdUKyYNKht3v9hgrRf3SRU1QVsyDJLF0gCOX1NZH/Sn+PY4KqFBa0a6H2sK1i0Lv6v
	 xvSDDQrR0NqRwCl9h0XwiR8RW0zbqJWsbkvKKAfU4a8cTN+6t+Pg3NflcJP6yt1zDkBjE
	 qytAD0bAohN3ouAA5YyktUn1lqmMODmElEKWw8pJT4PuFJUiAGA5w67JI2r6EXSx/NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=enawzDcPLzxL7AS4/pSy+A+KayM0fUYDc1i2qS9VfJw=;
	b=ExYx5co3QRRSw5JLLTNXTrInJu5dRqeluVdYBtoO49IfIdE8T7ITUF0DctnCjevlPHOv
	 mzvNRDqPvh8j+E4SdtFb0NxMj+2P7xWb84jlgRIsLEtuieTq+3QnwHaw714u9cOsjYFK1
	 c6LpjDKwRktuILofUBhc4jyAZazfH/7QTbQFF2MoZt+qPMg4FBxZkr5gdw56sWZHJdWYj
	 AVLP/ebc1h3ynrki6EcCQjbjwAQzmEjJHWfyKd+n01dYNZAyK37+7tGT6pSi38TYkcT4S
	 Z5Ew351VedNKIyu+8PWsL+NKknJlbg6CKmm7VQtU54p2XJatPn/pC7x56YAM6MiY+hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=XCDtQIv6;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E33606A68C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E33606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=XCDtQIv6
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso4465058eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085664; x=1798690464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=enawzDcPLzxL7AS4/pSy+A+KayM0fUYDc1i2qS9VfJw=;
        b=XCDtQIv6UJqL/F9PafsSHE5ku7VVVP3vZ4FKwLmNWkC0DNhLCNeKADT0L6EOtmVq00
         jrsKg90TxYsa/jX5rG6VzsTSUW9jC48TQvf4m3H4mjhtMpJfzUEZ2DM8Z4wLevfCeLy6
         l1fJh4iwQo0z7zCkAlp1Ao9q+UZ1snFwHGOnXPgr3ApnNccgu2pgcQE67BuZKjyjw1QU
         F+eD66A5m6vl0nPoKNtrZgrS4m+qjHgg4pVlspHnLnC6EKkM8U/bOl2bErjlQ1Mdar48
         9vHxsBUhNMO34o57wNIpsZgOXlvbCjcFs1we+IJuI3AuifgoHEKdlSw8Ug2wv6JvuBNk
         8PIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085664; x=1798690464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=enawzDcPLzxL7AS4/pSy+A+KayM0fUYDc1i2qS9VfJw=;
        b=rRcwAP6Hv7T3SVnw5ALszaod3zd5fb22ARTjYo5hDy5R65kr4mLhvOwygQJT4Ia1CU
         YuUX6A4aOIzbOdgYeMhssG49wBFilFpxUwiaZ4PpsJLmaF+gk/WgSUgyc5DHsMAccdyc
         jMBpn4m0n/8BDwrJHOAkplhMVZeqms/E5t6s4zPApxo0GL7iXoYoShrcftyatp8Ikh0k
         DBgUaf5yJ8tnCyi2Qrz7twazwKLwR5huBB/U6OhlBEgEiMxcq/w3XJQn/lvJq7ws9Ebw
         NtwEI0EQe5kJoe22Vvv+XmWAdwy7Uh6PzJ1fNZKdKNT3mh4eU7NfXpIDJBHG0AOkUsdI
         apxg==
X-Forwarded-Encrypted: i=1; AL+hErHZNWoLwuDksaLUwPD13CA4NuVHhI1kVNwDjMicJIps8ShqzmQkTBcXadShE2uz24XyKzT723IRBDvYCtc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPKMbcfdNgpuER8aT+xo95U2hhGr+2pg3Pta0Iip52LeLNgIuS
	vfjRRhlcRTpH0t/iebP95fYF2RTP16H+gfIIQFM90Krk/g9clplwDkWsAYHB/xunOHc=
X-Gm-Gg: AZFdTZcv06rUY8cGkx0sFd/RPZvmj6EEcGKtILjycn9AVqT2IzHMXtFuYFtqdRyDigW
	tsJhLlkp/yqltxqm0deU+PzvRQS/2oyTR8rgCaw6wKFFKtRu6i5Y/lWabSMWB6Nzd1wW8vMKY8T
	NGK8419lnfEACQolxrtOoir2hq8QLOgwqqyKzoCYAFGgwWA5689T1GUjOGmZTXPpWtXEsnYC+X5
	QM2W2+CC9xau7a2HpLRVDnbTu8oScADpmjJBqBz8mv6OxZVA71+uRlIMqHDp4KO8PJQXLXYDIUG
	24qhyE2OF+Ows4kvqmttXNZu7pbmPva3fPiadtKKj3KYM/dPOqnMTnc4Oa+sBPbL2FYO0FfBZEz
	iSOwDXkCqGvRu/Zh6y2XUvXTPn+bayIkQdBUGQdEht+Dt0BJKEEs0HYP/7Xwe1BWdnDKDQfopOU
	oeDYej/L1sAEkDApoX3ofT+ShuGXxhPM0251W2hOFoA1WZHs0d0QXG3XSq56+w2PGIiXFQ7AepC
	LKcNsiHEaXiuN3HRvdyGgRnY4B3Bt2a4PS/6TLCIAF+tfItk/HXhr6OW9hEJL+/BUXKNGn2yeWN
	T/tpvWPIDZQSFECOuYdaxqpq3fOLQlYGXXvollJhIrWYKZlCsPKss5Ef6zhxUcQUXyWYtMjnV8v
	cnrA=
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr11432323eec.3.1798085663461;
        Wed, 23 Dec 2026 20:14:23 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:23 -0800 (PST)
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
Subject: [PATCH v8 09/17] nvme: Implement cross-controller reset completion
Date: Wed, 23 Dec 2026 21:12:56 -0700
Message-ID: <20261224041350.4091690-10-mkhalfella@purestorage.com>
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

An nvme source controller that issues CCR command expects to receive an
NVME_AER_NOTICE_CCR_COMPLETED when pending CCR succeeds or fails. Add
ctrl->ccr_work to read NVME_LOG_CCR logpage and wake up threads waiting
on CCR completion.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 drivers/nvme/host/core.c | 54 +++++++++++++++++++++++++++++++++++++++-
 drivers/nvme/host/nvme.h |  1 +
 2 files changed, 54 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f6fa30c696f1..4cfb95922d8c 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -1967,7 +1967,8 @@ EXPORT_SYMBOL_GPL(nvme_set_queue_count);
 
 #define NVME_AEN_SUPPORTED \
 	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_FW_ACT | \
-	 NVME_AEN_CFG_ANA_CHANGE | NVME_AEN_CFG_DISC_CHANGE)
+	 NVME_AEN_CFG_ANA_CHANGE | NVME_AEN_CFG_CCR_COMPLETE | \
+	 NVME_AEN_CFG_DISC_CHANGE)
 
 static void nvme_enable_aen(struct nvme_ctrl *ctrl)
 {
@@ -5111,6 +5112,51 @@ static void nvme_get_fw_slot_info(struct nvme_ctrl *ctrl)
 	kfree(log);
 }
 
+static void nvme_ccr_work(struct work_struct *work)
+{
+	struct nvme_ctrl *ctrl = container_of(work, struct nvme_ctrl, ccr_work);
+	struct nvme_ccr_entry *ccr;
+	struct nvme_ccr_log_entry *entry;
+	struct nvme_ccr_log *log;
+	int num_entries, ret, i;
+	unsigned long flags;
+
+	if (nvme_ctrl_state(ctrl) != NVME_CTRL_LIVE)
+		return;
+
+	log = kmalloc_obj(*log);
+	if (!log)
+		return;
+
+	ret = nvme_get_log(ctrl, 0, NVME_LOG_CCR, 0x01,
+			   0x00, log, sizeof(*log), 0);
+	if (ret)
+		goto out;
+
+	spin_lock_irqsave(&ctrl->lock, flags);
+	num_entries = min(le16_to_cpu(log->ne), NVMF_CCR_PER_PAGE);
+	for (i = 0; i < num_entries; i++) {
+		entry = &log->entries[i];
+		if (entry->ccrs == NVME_CCR_STATUS_IN_PROGRESS)
+			continue;
+
+		list_for_each_entry(ccr, &ctrl->ccr_list, list) {
+			struct nvme_ctrl *ictrl = ccr->ictrl;
+
+			if (ictrl->cntlid != le16_to_cpu(entry->icid) ||
+			    ictrl->ciu != entry->ciu)
+				continue;
+
+			/* Complete matching entry */
+			ccr->ccrs = entry->ccrs;
+			complete(&ccr->complete);
+		}
+	}
+	spin_unlock_irqrestore(&ctrl->lock, flags);
+out:
+	kfree(log);
+}
+
 static void nvme_fw_act_work(struct work_struct *work)
 {
 	struct nvme_ctrl *ctrl = container_of(work,
@@ -5187,6 +5233,9 @@ static bool nvme_handle_aen_notice(struct nvme_ctrl *ctrl, u32 result)
 	case NVME_AER_NOTICE_DISC_CHANGED:
 		ctrl->aen_result = result;
 		break;
+	case NVME_AER_NOTICE_CCR_COMPLETED:
+		queue_work(nvme_wq, &ctrl->ccr_work);
+		break;
 	default:
 		dev_warn(ctrl->device, "async event result %08x\n", result);
 	}
@@ -5381,6 +5430,7 @@ void nvme_stop_ctrl(struct nvme_ctrl *ctrl)
 	nvme_stop_failfast_work(ctrl);
 	flush_work(&ctrl->async_event_work);
 	cancel_work_sync(&ctrl->fw_act_work);
+	cancel_work_sync(&ctrl->ccr_work);
 	if (ctrl->ops->stop_ctrl)
 		ctrl->ops->stop_ctrl(ctrl);
 }
@@ -5419,6 +5469,7 @@ EXPORT_SYMBOL_GPL(nvme_start_ctrl);
 
 void nvme_uninit_ctrl(struct nvme_ctrl *ctrl)
 {
+	cancel_work_sync(&ctrl->ccr_work);
 	nvme_stop_keep_alive(ctrl);
 	nvme_hwmon_exit(ctrl);
 	/* transports remove their queue directories before this point */
@@ -5493,6 +5544,7 @@ int nvme_init_ctrl(struct nvme_ctrl *ctrl, struct device *dev,
 	ctrl->quirks = quirks;
 	ctrl->numa_node = NUMA_NO_NODE;
 	INIT_WORK(&ctrl->scan_work, nvme_scan_work);
+	INIT_WORK(&ctrl->ccr_work, nvme_ccr_work);
 	INIT_WORK(&ctrl->async_event_work, nvme_async_event_work);
 	INIT_WORK(&ctrl->fw_act_work, nvme_fw_act_work);
 	INIT_WORK(&ctrl->delete_work, nvme_delete_ctrl_work);
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index a517041c88e7..b27a099ce115 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -468,6 +468,7 @@ struct nvme_ctrl {
 	struct nvme_id_power_state psd[32];
 	struct nvme_effects_log *effects;
 	struct work_struct scan_work;
+	struct work_struct ccr_work;
 	struct work_struct async_event_work;
 	struct delayed_work ka_work;
 	struct delayed_work failfast_work;
-- 
2.56.1

