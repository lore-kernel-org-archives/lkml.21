Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497273;
	b=D5h9GF73l/JQb482StSkaM8WQwXnbwUmQwyQc+1MEzwGjotvXHfuld2/XJ2DZzGs5Zle
	 KIW3uij1J/MxyCF08xskwtmkieaKpeiz/Ow5FN9JQPq0SpaxkSjZ+y9yJNi9H3JNuqd13
	 xTgb2eMPKP864A/KTjqgwLFV9IB01vuTcYT7n2c2kieZGMmXoJV+GVxzCT7/ALqjUXUXv
	 tkYzwLr/TZ4PgVppDFrEMMQYoFahBGH27eW/DNcLqmGQpbaz/3nqNezrjCBQPDk8gI2iS
	 Aj20blf/GNWZeaeuy/mRq1SWiH0VgDwlXV95C7Xh/dBsLGyFZ6p9yFTo0f0v2U4OImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
	b=WkPQEcHDModEwc9ydPVpwexqMPNRGVpZI6sSAQaPMNdw3UVylWPW6BghmSjTr0t9UY+g
	 THk0JElMN8NjO+ZqbgQyJ3iC76mgwE/TJnneXDnQBzcRmRPJA8/Vece+l/yjA7go4NLcI
	 oJSZoLIJEVxwlXNoECJ1NeXi8aZybv6UHYl3g5/zap1CB/aLDdslwqP11HADgzDZkSV1s
	 ytbRP0seCaDK9jsP4uevX1L06vbJz/qHFuZOeFjP5ak6Mxc2D+FbBB/mavKbh9LBL+5oV
	 BuO1lwuR6YCrHWctsFg+Uis35GNwIauJuBWnjv68VNgeYYYjm7ECMrjP8CaqprqD8eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QHxUA81I;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B57E9606A339
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B57E9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QHxUA81I
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso430806b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:47:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497270; x=1798102070; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
        b=QHxUA81IoDegOh/wBmp7U+WivEApxhZ+MB4Ez9mPUz2GmruoQX+qxptCg53lAlFu0Z
         H0WMzwICwncCw9jInH1bt/w7AY3w7+BDN3ukP9MeaC7qom2Zs//sN9dE8kFrc9X8iwOp
         4KPNiBYTOplUBsIi6joiYqep3rikhihg+ikreJt00V7qeTdz+0tFplCXiKfdO/pReGq9
         /eU7hxhsA0xexHb394m+0A7rvgBd+H3HO1ZoSkyPnSyXXu97gyYGzrlRcaKOOFwHn5EE
         JK5ADTOlnM+UJiVDnanCAQKG5hvJKVs/TuV4nvKzr4ygDlBfCii+Baw86GZ3MQZbQD9u
         fvIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497270; x=1798102070;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MakI1RhT1GFkggwZKeM5N+NrI9hMqHeYiNUbAGaaxcQ=;
        b=VL9YE3e0JF8hqcK4DzCokirnISA/U9NEpzn6lxVFdgQCjHGNgZh6kxO0epUmsrwxWG
         6Nj0RnEDWCMAIECIeCGFsECepcn2pW+V7hgjQUZUO71GpHxDb1HOYaX8/azTBClEeq6S
         +q810pZ48SwTzQmntukPifj70UsaCEiCWcuVDUBWBuqmr8Zc9LHjb852E6l0+DnlP3Ko
         T/HQzbUM1TN1VGDOyY6AJFSRoWe5uWzNk7YaFD/lNY15F4py3P2kNFrh69B3xh/rpkYk
         NGndwDOpCHgUCawW6RdJ16fbvZT5Ld5tK870xUcDh1/TrWvPAidbXzrv7dLvFIYNhLne
         BT0A==
X-Forwarded-Encrypted: i=1; AL+hErGAwD8t9ImpJUMb5tqvYumdHoU+3bFLfIZTqXgutaNIPQjPT1alG4n7Yw5DIw7D1TJSDsWKiP41IAg7FvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5ESicaK4fNSUBtsACce8qOojVAPUmiy84KTPDCiURcsWMx39c
	eUx5S2gNpVWMSE6/WD7oEL1YrDYwOPj5OpfG8fqfqHo9HPA46Z+LyVXKrnXfkIxniR67YCqmtq3
	udBL15fcfGaAmOA==
X-Received: from pfbfu15.prod.google.com ([2002:a05:6a00:610f:b0:8a0:ecf:f0fa])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5247:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b96fe83523mr848398a91.1.1797497269841;
 Thu, 17 Dec 2026 00:47:49 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:01 +0800
In-Reply-To: <cover.1797408126.git.powenkao@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1797408126.git.powenkao@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <628677859a671cde550a479fdad27e8a99df5801.1797408126.git.powenkao@google.com>
Subject: [PATCH 1/5] scsi: ufs: core: Cancel flush recheck in PM error recovery
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, open list <linux-kernel@vger.kernel.org>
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

Clear b_rpm_dev_flush_capable and call cancel_delayed_work() in
ufshcd_recover_pm_error() when the W-LUN is not suspended, matching
__ufshcd_wl_resume(). Cancel asynchronously so error handling cannot
deadlock waiting on a worker blocked in ufshcd_rpm_get_sync().

Fixes: c72e79c0ad2b ("scsi: ufs: Recover HBA runtime PM error in error handler")
Cc: stable@vger.kernel.org # v5.10+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Note: On v7.3+, failed runtime resumes leave runtime_error == 0, so this
triggers on pre-v7.3 kernels and again once patch 5 lands.

 drivers/ufs/core/ufshcd.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 50476ef31160..ea5454b2eaf6 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6954,6 +6954,13 @@ static void ufshcd_recover_pm_error(struct ufs_hba *hba)
 		resume_sdev_queues = true;
 	}
 
+	if (!pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev)) {
+		if (hba->dev_info.b_rpm_dev_flush_capable) {
+			hba->dev_info.b_rpm_dev_flush_capable = false;
+			cancel_delayed_work(&hba->rpm_dev_flush_recheck_work);
+		}
+	}
+
 	/*
 	 * If wlun device had runtime error, we also need to resume those
 	 * consumer scsi devices in case any of them has failed to be
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

