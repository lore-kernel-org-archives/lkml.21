Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942127;
	b=UrvZ79jyGCJ2JRhTMlJTD8fAgWMdIuSTQXLc4Ld/9lg9LPBGWS5nCn73xE2LzPsz/3rC
	 +Rz/w7vukPuymksaEyYJOmBhm9jQDvHUzJqysUkwdkLCYpwt4w1A39zQXyAiPCSNnf+el
	 s2bipUcgJtL6IkwluXQT2GerTSJVWjyElx/wBdvFfsQ1t/Qo4tN921C/DrEYaeu5Vs4XJ
	 N9KIAZpdb95F50ZMtLyq7WL8vkVgWRx+obwEg1MYEByznIq6KC6miKcDq72arSyWkKpSq
	 BMnSbL56rVfrbgzK8qnZyy1PyTm4eM5KaYCg19GaaAb6ONejaU9IbLKMUCni9Tb98Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xFXVZD0MaBamXvL4n2Px1olicCOmDHSuqzmVsaNCDOY=;
	b=mdsKzDfBTd4Nh2qoDALjEkO5YnKcigE+df0zMbZvx4/Wa4SAA/8WRXpRvIcbiaHZtTE+
	 W/3D9Gfz4cktnNiQlVvzuBYk2eLDoJkY/IZFsJ25jRGTQizJEb2i+EuwlleryFjJsaZ+e
	 eJUA+uANZ1MsCoXYmo1KuPL/6PReLmdPOkZexWxRogaZB8wc5SnR/0ZDe+l+IOTD2fYe0
	 YY4aprhW77SbIeslYxCkCUHnfonhtS+ogs62YoU88a9onLilvUzzF+NqYojEW4ObZMzb2
	 WLC0zOMA/mh6PO+Hwl2mvuA54dQYfxO3ZkxG+0cCt0e4DkLxGWKDj2h1xW3jcdDQ1Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F8ZuYJtT;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7360606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7360606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F8ZuYJtT
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5804a635d4eso788691b6e.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942126; x=1798546926; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFXVZD0MaBamXvL4n2Px1olicCOmDHSuqzmVsaNCDOY=;
        b=F8ZuYJtTfoG8EBZ693y/eVp7ctVEIfgsvjLgbFjrSQBooDm4c2koexIa439nn8zAS8
         l+rLBek53VOW37b3SVXlINhhk+i0QFYpCpV7dcuH6JsgYsaVSNom2nAc3Xt2OwTeIKqS
         uh8xWYEFv6GCMqEt4CMALILUPCEoJwtsADEVFpo1gus6zklX+xLTNQizY+VgqeVNNzXO
         TSx88C2GoYQqZtzjKPXIHjMQjSRPLEyq87R8UujBDwTGMQHU7PReF3USCuHXeEQYvMeP
         Yp/iMMZuJCafRV6nz5mRxtCmwYcIqCzz6mRYk3gGQI9ayRwsKdLHKGG2LbXIESXGbyzE
         Inbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942126; x=1798546926;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFXVZD0MaBamXvL4n2Px1olicCOmDHSuqzmVsaNCDOY=;
        b=grxxHRp7F3uxSHa1yKLI3UWkJOtl81w3K38iXbpJVdm9zn+VIfLErI2majNCVST/we
         kd7X5iSgbJ8m5MxoxT8YwL6dCy7RzesTPmYzlgauZCRXBoTLwW/qDi0mEXaqZ16CpLCn
         aCr4uMjDIq6EysFf97zJy2JRPV0SSK0QHqoRY9FCkqJH7acWEC/3Pc24LIkTSUrVejQW
         8Y8RTfU0XpFFaWvVE+/0IC1gAx7SS+7cW69xZlIKlwJzDo3NNzZC2VyiP3px/xwgCf1W
         8ZDPyK0scLcLLwZT0Qk1R+v/+mkJMyMvCE3qv9ooVh0eydMoF4RrUA0Fb6CO94EktOuV
         p1Fg==
X-Forwarded-Encrypted: i=1; AL+hErEuj0tqzD7fApKy4/A+Mr29FkQb8g+I4qsZOuRkSftLZJ6kSGEkILCKOgDnwJAtBMSzMUUUyOR/4j2kIqI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPqv+jnbGs6ibWyaWBnkc+LaDEMvjctKze0/8EEQdC2HU2jlel
	+C518+rDgYpuVMw22XApwHoxSBUr42tb60XRfyfYCiQMCJ/nN9jqCaJbNxDVzUfiPngE0PNe8md
	vXZ7Kf6TOF8ditg==
X-Received: from ilec15-n1.prod.google.com ([2002:a05:6e02:614f:10b0:53d:4922:80ea])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:130a:b0:4f4:7dda:99bb with SMTP id 5614622812f47-589a452cc76mr1848666b6e.33.1797942125452;
 Tue, 22 Dec 2026 04:22:05 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:57 +0800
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
Message-ID: <20261222122110.689729-6-powenkao@google.com>
Subject: [PATCH v2 5/9] scsi: ufs: core: Fix clock gating suspend hold accounting
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Brian Norris <briannorris@chromium.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Commit 6da1bc55c060 ("scsi: ufs: core: Keep clock-gating hold on failed
W-LUN runtime resume") kept the suspend hold on failed runtime resumes,
but two accounting gaps remain: a failed system resume still drops the
hold while the link stays in hibern8, and ufshcd_recover_pm_error()
never releases a retained hold when it activates the W-LUN, leaking
clk_gating.active_reqs.

Move suspend-hold tracking into idempotent ufshcd_clk_gating_suspend()
and ufshcd_clk_gating_resume() helpers under clk_gating.lock. Pair
ufshcd_hold() and ufshcd_release() unconditionally across
__ufshcd_wl_suspend(), take the suspend hold only on success, and
release it only on successful resume or once ufshcd_recover_pm_error()
confirms the W-LUN is not suspended.

Dropping the early clk_gating.is_suspended = true at the start of
__ufshcd_wl_suspend() depends on the preceding ufshcd_hold() livelock
fix so a vops_suspend(POST_CHANGE) callback calling ufshcd_hold() while
the link is in hibern8 cannot spin forever (see commit 93b6c5db0602
("scsi: ufs: Fix possible infinite loop in ufshcd_hold")).

Fixes: 6da1bc55c060 ("scsi: ufs: core: Keep clock-gating hold on failed W-LUN runtime resume")
Cc: stable@vger.kernel.org # v7.3+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: Depends at runtime on Patches 3 and 4 in this series, and needs
Patch 1 to build (split from v1 Patch 4 per review feedback).

 drivers/ufs/core/ufshcd.c | 56 +++++++++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 605bff02526f..3d4b73039475 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2146,6 +2146,39 @@ void ufshcd_release(struct ufs_hba *hba)
 }
 EXPORT_SYMBOL_GPL(ufshcd_release);
 
+/*
+ * Caller must already hold ufshcd_hold() since this records the PM suspend
+ * hold by incrementing active_reqs without ungating clocks.
+ */
+static void ufshcd_clk_gating_suspend(struct ufs_hba *hba)
+{
+	if (!ufshcd_is_clkgating_allowed(hba) ||
+	    !hba->clk_gating.is_initialized)
+		return;
+
+	guard(spinlock_irqsave)(&hba->clk_gating.lock);
+	if (hba->clk_gating.is_suspended)
+		return;
+	WARN_ON_ONCE(!hba->clk_gating.active_reqs);
+	hba->clk_gating.is_suspended = true;
+	hba->clk_gating.active_reqs++;
+}
+
+#ifdef CONFIG_PM
+static void ufshcd_clk_gating_resume(struct ufs_hba *hba)
+{
+	if (!ufshcd_is_clkgating_allowed(hba) ||
+	    !hba->clk_gating.is_initialized)
+		return;
+
+	guard(spinlock_irqsave)(&hba->clk_gating.lock);
+	if (!hba->clk_gating.is_suspended)
+		return;
+	hba->clk_gating.is_suspended = false;
+	__ufshcd_release(hba);
+}
+#endif /* CONFIG_PM */
+
 static ssize_t ufshcd_clkgate_delay_show(struct device *dev,
 		struct device_attribute *attr, char *buf)
 {
@@ -6958,6 +6991,9 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 		resume_sdev_queues = true;
 	}
 
+	if (!pm_runtime_status_suspended(wlun_dev))
+		ufshcd_clk_gating_resume(hba);
+
 	/*
 	 * If wlun device had runtime error, we also need to resume those
 	 * consumer scsi devices in case any of them has failed to be
@@ -10412,7 +10448,6 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	 * just gate the clocks.
 	 */
 	ufshcd_hold(hba);
-	hba->clk_gating.is_suspended = true;
 
 	if (ufshcd_is_clkscaling_supported(hba))
 		ufshcd_clk_scaling_suspend(hba, true);
@@ -10564,11 +10599,11 @@ static int __ufshcd_wl_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 			msecs_to_jiffies(RPM_DEV_FLUSH_RECHECK_WORK_DELAY_MS));
 	}
 
-	if (ret) {
+	if (ret)
 		ufshcd_update_evt_hist(hba, UFS_EVT_WL_SUSP_ERR, (u32)ret);
-		hba->clk_gating.is_suspended = false;
-		ufshcd_release(hba);
-	}
+	else
+		ufshcd_clk_gating_suspend(hba);
+	ufshcd_release(hba);
 	WRITE_ONCE(hba->pm_op_in_progress, false);
 	return ret;
 }
@@ -10669,13 +10704,12 @@ static int __ufshcd_wl_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 	if (ret)
 		ufshcd_update_evt_hist(hba, UFS_EVT_WL_RES_ERR, (u32)ret);
 	/*
-	 * A failed runtime resume leaves the W-LUN RPM_SUSPENDED, so keep
-	 * is_suspended and the suspend hold for the next resume.
+	 * Keep clock gating suspended (and the suspend hold paired with the
+	 * suspended W-LUN) across any failed resume (both runtime and system
+	 * PM) until the next successful resume or ufshcd_recover_pm_error().
 	 */
-	if (!ret || pm_op != UFS_RUNTIME_PM) {
-		hba->clk_gating.is_suspended = false;
-		ufshcd_release(hba);
-	}
+	if (!ret)
+		ufshcd_clk_gating_resume(hba);
 	WRITE_ONCE(hba->pm_op_in_progress, false);
 
 	return ret;
-- 
2.98.0.rc2.307.g244b56dba8-goog

