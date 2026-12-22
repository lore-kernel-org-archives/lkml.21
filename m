Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942162;
	b=X9vqDKse6gcl64/7xnbiw4ruk2SInANrd1Cc9g687ibDVSlVPOifuKYvj5+QK6oVI0O0
	 US/Sw3PGrOQHhiyGg2Pma2kMbc+LRwcCle8nYL5XwGDop1jByUnfup3lAn8ObfRGy9+yZ
	 /0BUwiioWRHmJa/4WGMrfT37PN9VBUhormRyDuyEfjvKT0XP+MUb2wo1kt8nb82wB5azK
	 PuaItKtNg60HsKCCXyzpmV0dM4oCU0p0rKeps9v9pShEMio4mSqN1fwYHwsNu5kjf9hw5
	 Gxrd0MbK/zqzaqSeOrx8+bjpKTBiOj8ymqFDl3qlGDi44quHDNMUFV1eRueHQOgsZlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8lX2adKOs+cQYEc7lgmCCZ9KjuYGdjxtXJCYRg9iqSo=;
	b=TrYvtkpqzUw3awkp1kx0es3wMHpbWis25EeipNVeIIKAhluUie3MwmLtuQ+OCQXX5PXH
	 KxshLX1ljOfvEy0msmrIB3Hyp7wLlrD77X6f4wdlVOlw5yShOn/9c2qGrISC0/9k0l2Z9
	 MOmH7XLchAnGjHNfUwFOH3ApZFjxIDy4keFnbmfQha/YAiJqhdSeZ9plNhXHqm6f6F/Ai
	 f93iiix2jMPY1Nmp/tB3ERQlZdt5qWawBjtTDVvV0EcCJX7rdoLaam/uz83WELJkGcAaM
	 e5VLW8tOkxuB9Ot97u1WAMwmzGSgUWHNTBCyVsYOo+k9tC/3oI7rZ67W4UpVso3xiTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PGma+fR4;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFD0606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFD0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PGma+fR4
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbb2d6174aso1042029a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942162; x=1798546962; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8lX2adKOs+cQYEc7lgmCCZ9KjuYGdjxtXJCYRg9iqSo=;
        b=PGma+fR46xn+9tcMPjlDdPAiDvkzzGiEfKoWxAUsgK80hyTMedcIi3pNRo9v2tTUVn
         z3svOqQ5BLuZbaEq2jXeuiLnXkETO+sPqe7l0dTRCh6sIaS8v3A94ZQPKPX4rjncwbgk
         /+djAkMlkwzvD8KUYNuM2JZq/VbTZmu9kSTvJCGzhfMYsU7CxcKeJxe7608YagrXQrUB
         vMLL/gDuvxUX5edlpeoWbX+/KuuiDx7SXSHF3yrwSetGyI4nhUBrM/kROS8GT83NmwRH
         9/QnWgqdQ0FUp7P7LusKZ5MasrIXC6IauSbEA9dp97um86Luqw99nE9TmXSESI+N90jN
         ppjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942162; x=1798546962;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8lX2adKOs+cQYEc7lgmCCZ9KjuYGdjxtXJCYRg9iqSo=;
        b=XGLJTEHcchImy3fStAXUGL1aCk6Y0EXoH6dFAh1Jdig4u797g9c4mmGcZXzrdSoyT1
         Ar5b2tvmJa1GgDdf2JrQaWuC76OfFiA3w8ItQMSZcdbw3p4J3NlzwmyiI8rXRTLW4vGx
         eoUASbNL4Li5oncwmjnHj+F2OdTW/5t9FhfDRN7l6pv3kOlheHXCTptpx7VN/NScGFwX
         H31Fha8E2oqm13DRMTsf+8v+h6Xc6NxCSwNwE1a9TmeT+RTjXKIhCd87QuHWJEZD5Vsn
         EV+YuMopO3VSO+XnA23qw3UTFdRFcEFLiBGFSmMAaygq5YeUMiywAiL2VDAUDwYqIgRt
         G64A==
X-Forwarded-Encrypted: i=1; AL+hErFYvBz3GAHuemBovGfHDg5hrTEYqfGqacBOuNTPQTXF2qWdOuhVGxXvujpBv+cRyyyxiU4wZBFu5rnASqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjvsE5VOvP+r3ypL4MiDhTzvWiZU7iS6dh0V6/vmNC3wmMYlKr
	rWXiWlG/mXIXxGrncogL7xB1siZpP1i4ggGTb4CMQy2Y1/JGq3pZOgQTNxPy4BfYfCesNFO0IkN
	9mLkvbMa/1o9kng==
X-Received: from pjbfz23.prod.google.com ([2002:a17:90b:257:b0:3bb:70cd:c8ee])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:51c3:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3bbbb44e525mr1692417a91.22.1797942161483;
 Tue, 22 Dec 2026 04:22:41 -0800 (PST)
Date: Tue, 22 Dec 2026 20:20:00 +0800
In-Reply-To: <20261222122110.689729-1-powenkao@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222122110.689729-1-powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222122110.689729-9-powenkao@google.com>
Subject: [PATCH v2 8/9] scsi: ufs: core: Activate suspended devices in PM
 error recovery
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Praveen Talari <praveen.talari@oss.qualcomm.com>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Since commit eef1d74bf88f ("PM: runtime: Only set runtime_error on
suspend callback failures"), a failed runtime resume leaves hba->dev or
ufs_device_wlun in RPM_SUSPENDED with runtime_error == 0. Because
ufshcd_recover_pm_error() only checks power.runtime_error, it skips
activating both devices, leaving consumer LUNs stalled in
blk_queue_enter(). Leaving hba->dev suspended also causes
pm_runtime_get_sync(&starget->dev) to re-run hba->dev's resume callback
on an already-restored HBA and fail W-LUN activation with -EBUSY.

Activate hba->dev (preserving already-disabled runtime PM) and wlun_dev
whenever either is suspended or has runtime_error set, holding their
parents active meanwhile. When activating wlun_dev, also resume its
request queue with blk_pre_runtime_resume() and
blk_post_runtime_resume(), since pm_runtime_set_active() bypasses
sdev_runtime_resume() and leaves the queue pm_only.

Return an error from ufshcd_recover_pm_error() if either activation
fails, before clearing hba->is_sys_suspended, releasing clock gating, or
resuming consumer queues. In ufshcd_err_handler(), set
UFSHCD_STATE_ERROR on failure instead of leaving the host
UFSHCD_STATE_OPERATIONAL with a broken PM state.

This depends at runtime on disabling W-LUN runtime PM during error
handling (so pm_runtime_set_active(wlun_dev) succeeds with
disable_depth > 0).

Fixes: eef1d74bf88f ("PM: runtime: Only set runtime_error on suspend callback failures")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: Depends at runtime on Patch 7 in this series, and needs Patches 1
and 5 to build.

 drivers/ufs/core/ufshcd.c | 74 +++++++++++++++++++++++++++------------
 1 file changed, 52 insertions(+), 22 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index aa920939e1df..4df28d819ed1 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6956,7 +6956,7 @@ static inline bool ufshcd_err_handling_should_stop(struct ufs_hba *hba)
 }
 
 #ifdef CONFIG_PM
-static void ufshcd_recover_pm_error(struct ufs_hba *hba)
+static int ufshcd_recover_pm_error(struct ufs_hba *hba)
 {
 	struct scsi_target *starget = hba->ufs_device_wlun->sdev_target;
 	struct device *wlun_dev = &hba->ufs_device_wlun->sdev_gendev;
@@ -6964,44 +6964,65 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 	struct scsi_device *sdev;
 	struct request_queue *q;
 	bool resume_sdev_queues = false;
-
-	hba->is_sys_suspended = false;
+	int ret;
 
 	/*
-	 * Ensure the parent's error status is cleared before proceeding
-	 * to the child, as the parent must be active to activate the child.
+	 * Ensure the parent's error or suspended status is cleared before
+	 * proceeding to the child, as the parent must be active to activate
+	 * the child. A failed runtime resume leaves RPM_SUSPENDED with
+	 * runtime_error == 0.
 	 */
-	if (hba->dev->power.runtime_error) {
-		/* hba->dev has no functional parent thus simplily set RPM_ACTIVE */
-		pm_runtime_set_active(hba->dev);
+	if (hba->dev->power.runtime_error || !pm_runtime_active(hba->dev)) {
+		struct device *parent = hba->dev->parent;
+
+		if (parent)
+			pm_runtime_get_sync(parent);
+		__pm_runtime_disable(hba->dev, false);
+		ret = pm_runtime_set_active(hba->dev);
+		pm_runtime_enable(hba->dev);
+		if (parent)
+			pm_runtime_put_sync(parent);
+		if (ret)
+			return ret;
+
 		resume_sdev_queues = true;
 	}
 
-	if (wlun_dev->power.runtime_error) {
-		int ret;
-
+	if (wlun_dev->power.runtime_error ||
+	    pm_runtime_status_suspended(wlun_dev)) {
 		/*
 		 * starget, parent of wlun, might be suspended if wlun resume failed.
 		 * Make sure parent is resumed before set child (wlun) active.
+		 * W-LUN runtime PM is already disabled by
+		 * ufshcd_err_handling_prepare().
 		 */
 		pm_runtime_get_sync(&starget->dev);
 		ret = pm_runtime_set_active(wlun_dev);
 		pm_runtime_put_sync(&starget->dev);
-		if (!ret && hba->dev_info.b_rpm_dev_flush_capable) {
+		if (ret)
+			return ret;
+
+		q = hba->ufs_device_wlun->request_queue;
+		if (q->rpm_status != RPM_ACTIVE) {
+			blk_pre_runtime_resume(q);
+			blk_post_runtime_resume(q);
+		}
+		if (hba->dev_info.b_rpm_dev_flush_capable) {
 			hba->dev_info.b_rpm_dev_flush_capable = false;
 			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
 		}
 		resume_sdev_queues = true;
 	}
 
-	if (!pm_runtime_status_suspended(wlun_dev))
-		ufshcd_clk_gating_resume(hba);
+	hba->is_sys_suspended = false;
+	ufshcd_clk_gating_resume(hba);
 
 	/*
-	 * If wlun device had runtime error, we also need to resume those
-	 * consumer scsi devices in case any of them has failed to be
-	 * resumed due to supplier runtime resume failure. This is to unblock
-	 * blk_queue_enter in case there are bios waiting inside it.
+	 * If hba->dev or wlun_dev was recovered from a runtime error or
+	 * suspended state, we also need to resume those consumer scsi devices
+	 * in case any of them has failed to be resumed due to supplier runtime
+	 * resume failure. This is to unblock blk_queue_enter in case there are
+	 * bios waiting inside it.
 	 */
 	if (resume_sdev_queues) {
 		shost_for_each_device(sdev, shost) {
@@ -7011,10 +7032,13 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 				pm_request_resume(q->dev);
 		}
 	}
+
+	return 0;
 }
 #else
-static inline void ufshcd_recover_pm_error(struct ufs_hba *hba)
+static inline int ufshcd_recover_pm_error(struct ufs_hba *hba)
 {
+	return 0;
 }
 #endif
 
@@ -7275,12 +7299,18 @@ static void ufshcd_err_handler(struct work_struct *work)
 		hba->force_reset = false;
 		spin_unlock_irqrestore(&hba->host->host_lock, flags);
 		err = ufshcd_reset_and_restore(hba);
-		if (err)
+		if (err) {
 			dev_err(hba->dev, "%s: reset and restore failed with err %d\n",
 					__func__, err);
-		else
-			ufshcd_recover_pm_error(hba);
+		} else {
+			err = ufshcd_recover_pm_error(hba);
+			if (err)
+				dev_err(hba->dev, "%s: PM error recovery failed with err %d\n",
+					__func__, err);
+		}
 		spin_lock_irqsave(&hba->host->host_lock, flags);
+		if (err)
+			hba->ufshcd_state = UFSHCD_STATE_ERROR;
 	}
 
 skip_err_handling:
-- 
2.98.0.rc2.307.g244b56dba8-goog

