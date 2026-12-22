Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942085;
	b=R+6QxVBq+1QQPjb9TBvFP1xSmu7O4WCAG0FeCwNqqtOAidMwqDi8FQBv78H5fKWx3PPY
	 3KMSg3VTmO+kN9/U7kTupzZGLYDJiGWmn3NqReBQ39ueS89gz3cdHhGy63sjlfUN+O7VX
	 0jlcXRRKS5anBHTH1V0ZmEaiSw0BV82Yar3k3uQudaYuyqXbjVeXLSKJD+qWyF16I0fO/
	 p8K3fOLwaoKbBc8FVTYjDVd8ai/Nc+sB40O/FAIMh4qtHIoftjfzaikmu2kHUmonYgvnU
	 NFrLlWTWsnUhmdtmnF95wWwJSY0Uopo/hs7EOmWse3cOgZnKS0RaKK1Xt4AaH0LqeFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3LOakSI20TDVreOB1IiR2kuLdwEKMGJKsD+JrqdDTRY=;
	b=X/baq6IyiaVUfMZH6hTkxLrHnkpJhd6GnGCjmilTcmpmvY23BGSa3zzORYXkqVRiPldS
	 2vtJQV9KtuzF9B8vGY9iQQR0dZL+NeXgqCclY4jtHU0YRrfao1d/5T2LeYLTsvInrQ9Qi
	 jaCWfds1uHO6vavl8WYXfBXs2FC78f38HQP7+S4eb3kiqKgBdV+S9ZFzALiWOrR6+IJZy
	 Joo27bqqhF0Dv1iiEwqI6F+pidGrMQPiehckxirWgmeAe1wHd88swbl4xsEkkOAxzkYk4
	 ipmUipwpzpZOo03Sd4GbdI9C8XyGCHhnWMiqMKfDbRjbmVQqRyDafuwRlW4Noy02Mgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ae7IB4kL;
	arc=none smtp.remote-ip=209.85.160.71
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FE2606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FE2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ae7IB4kL
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-49e5451d6a5so640940fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942084; x=1798546884; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3LOakSI20TDVreOB1IiR2kuLdwEKMGJKsD+JrqdDTRY=;
        b=ae7IB4kL/Oit1+dUJTAekaPOAwxLcKa9FJIeOWq9H6fUi2fsISlVzFi+6v4yoi9Ru9
         UR5rQPz4dvEPBMHH0CmzCGLT13psPBzhFmm5LTO2LNR43z/jGPc/Jryze0/heLdn/RAv
         NdWhmkF4uVoBNlSNDgb2fqgFePrUFueZP6RamL64dArOkWvGu6+vZqIqjQayLS0eMRQF
         qbGYBNhmlNoKgiAy8VVVhBCjgWSkSDTap9J7GuW6n7/tMs8GzQw3V+hEw0UTlBbaujXu
         usTueAwsfN02+x0RCCt8CdxEEufYK4Dvw/jpwCv2gh+wjmjuWtbGub0UhGDHCNIu6ztg
         r2kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942084; x=1798546884;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3LOakSI20TDVreOB1IiR2kuLdwEKMGJKsD+JrqdDTRY=;
        b=ZZYsCiQSCH4KfMM5ZDYmgrgPyXVvs/GpGOGecZaLORQwcLkP7VwzauKv8PrN9aoIpS
         pWf6Ei+4JuIQ1BD4o3STKNur5hD/xWIV4eFsXs2XCgPjcmSFlv34WDPs7o/Mw8ZZWRbz
         P815NFfumJpKWXgYaAqmtb1HIsvdRvP5hH2MOppIH/4MmK7pG2XLRXAGhpf9KGznozka
         r1Rz9WxXYS1GR4w9u+IIjRT+FzO5ezgxh4b0drl5pi9QEu5gK9D4tBqzifw/LEuJ6Rbl
         ntB9U4ICYfkcl5B5dBO4wImW2aaeHWGwq22K0VUkybt+woNml591bJdZVwTpMVtmCdLl
         Xn8w==
X-Forwarded-Encrypted: i=1; AL+hErEp6osnKWtogJ+9EA45qJUxYG8Uu0nJxErVxMWh4pU8+ITzuAeV1uHBPiWeLyrg90EMuAqMIKK6jpqjQVI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6WHSBh/vHK6oemoXV/q1FJsFUFUPJyz3J4zfrwO2Wl6iBQMTi
	GBUu3Akcgj5ICJO5X7mJQIcF8kmXYffYNZReRdol0YqAWvmQ3fKzzCLks8QfjbxddgIKJhhut6T
	RX2izZGzoJVeVEQ==
X-Received: from oall2.prod.google.com ([2002:a05:6870:40c2:b0:4ae:6ec3:fd95])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:a11a:b0:516:642d:1e90 with SMTP id 586e51a60fabf-51a76d24706mr1308099fac.10.1797942083915;
 Tue, 22 Dec 2026 04:21:23 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:53 +0800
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
Message-ID: <20261222122110.689729-2-powenkao@google.com>
Subject: [PATCH v2 1/9] scsi: ufs: core: Cancel flush recheck in PM error recovery
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Asutosh Das <quic_asutoshd@quicinc.com>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

When ufshcd_recover_pm_error() activates a suspended device via
pm_runtime_set_active(), it bypasses __ufshcd_wl_resume(). If the prior
runtime suspend set b_rpm_dev_flush_capable and scheduled
rpm_dev_flush_recheck_work, both remain stale:

- A later system suspend does not recompute b_rpm_dev_flush_capable
  (updated only for UFS_RUNTIME_PM) and skips ufshcd_set_dev_pwr_mode(),
  leaving the device active.
- A later clean runtime suspend can clear b_rpm_dev_flush_capable
  without cancelling the pending work, so __ufshcd_wl_resume() skips
  cancellation and the work can fire during ufshcd_remove() after
  hba->ufs_device_wlun is cleared.

Clear b_rpm_dev_flush_capable and call cancel_delayed_work() inside the
wlun_dev->power.runtime_error branch when pm_runtime_set_active()
succeeds, matching __ufshcd_wl_resume(). Anchoring cleanup directly to
pm_runtime_set_active() avoids a lockless runtime status snapshot race
and keeps the flag intact if activation fails. Cancel asynchronously so
error handling cannot deadlock waiting on a worker blocked in
ufshcd_rpm_get_sync().

Fixes: c72e79c0ad2b ("scsi: ufs: Recover HBA runtime PM error in error handler")
Cc: stable@vger.kernel.org # v5.10+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: On v7.3+ kernels (with commit eef1d74bf88f), failed W-LUN resumes
leave runtime_error == 0, so this cleanup covers those failures once
Patch 8 lands.

 drivers/ufs/core/ufshcd.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 50476ef31160..0b3f3cf5a9ab 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6926,6 +6926,7 @@ static inline bool ufshcd_err_handling_should_stop(struct ufs_hba *hba)
 static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 {
 	struct scsi_target *starget = hba->ufs_device_wlun->sdev_target;
+	struct device *wlun_dev = &hba->ufs_device_wlun->sdev_gendev;
 	struct Scsi_Host *shost = hba->host;
 	struct scsi_device *sdev;
 	struct request_queue *q;
@@ -6943,14 +6944,20 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 		resume_sdev_queues = true;
 	}
 
-	if (hba->ufs_device_wlun->sdev_gendev.power.runtime_error) {
+	if (wlun_dev->power.runtime_error) {
+		int ret;
+
 		/*
 		 * starget, parent of wlun, might be suspended if wlun resume failed.
 		 * Make sure parent is resumed before set child (wlun) active.
 		 */
 		pm_runtime_get_sync(&starget->dev);
-		pm_runtime_set_active(&hba->ufs_device_wlun->sdev_gendev);
+		ret = pm_runtime_set_active(wlun_dev);
 		pm_runtime_put_sync(&starget->dev);
+		if (!ret && hba->dev_info.b_rpm_dev_flush_capable) {
+			hba->dev_info.b_rpm_dev_flush_capable = false;
+			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
+		}
 		resume_sdev_queues = true;
 	}
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

