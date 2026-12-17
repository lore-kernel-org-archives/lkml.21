Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497280;
	b=n4yRlBkBIoKXah/VoXkbTCvO/GrItDCTC2Qso2TDjsDMja0igOUt5PhDSE/hIuMAdawK
	 f3S8If9UIECG1Hy7dP+V5qN7N0OK7xcye5b20D+OzbN1TMr6eHieWslKOSotf0yQsuw5s
	 oJdqsKnlYT9NyjsYQJ2vByKn+fzyk4Q7vOoxeRawEhNI9pZPNr08M+lJpqrujkFrgRMnY
	 6ZTAq+G1Ket6ZuwxZUL1eJEtlcOrwR63apIoBbNRKjjikr6+zAJb+Bi/oQPIKqin1pLNC
	 3RvmeNd/5IVe9SOvnL+Z/6P8L+OZUq7tQGM4IlUO8YAsUueP1mznxVFMJkRW5KKuRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
	b=H3yjJCxgRLfBBO5c1wFS3pc4Mfwu6IU6G2ky2o+Evyfz2mBearogQb70+EbRuSZXnxt6
	 fOxUgxXgdqEZYoEont4YKIhsx4yqrjYlxGqPTqwJI4q/UBU82Qv9qta/EBwHZykxcQPcU
	 88yUvDcXEavn7XjLR0Y8SPBFl4BrxNA1SloRcEciXdQ0rDSN4e6V7X3whTED7EqqY/itJ
	 WpXziyP4bq+NYM5srFRjZ6G1C56Z/sOuzNn0yGp5s++kv657DbUTpUZn0xfMFYiqXElx2
	 q3ypnqsfOMoOnGClw8OSFM3LBAzMJY4+icNFb6A7xskb7qdxM+LPhyIK97/5vsxP3RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VtVIcNuG;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B07606A682
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B07606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VtVIcNuG
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so426242a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497279; x=1798102079; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
        b=VtVIcNuGCoRKVYS0nAU5EJT7+0BNru1TFdrXjWpfVN/LA3mch/tLbAV3MtWmV0daPR
         2TROfnIt+0xaRpEO4/xPlZll5TxvjXGXTvMCR5Gd/XaXDhchXVpDFkrYdsxj30JGiKI2
         zBU4novg4YBGHG5g4mcGECHdNyDZ5TvmwhjH8350asnNPcRKHTL1oViqnfpBM+qVrrUo
         SyHhO32zt20BotKqaduMGmpP93UsQ5k5hSZlSF7bgPbl5w7QsFjQUGFyeo5OCaEn2z38
         oxEcizwDRhCFGryCwrA1Gctr70noGL61ckWSlrjeXIFl4fwbcR26x0kau3POXd7ILUfk
         uEYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497279; x=1798102079;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrpoI+WHDJr+Jx1e5AFoWYnN018tPsMczw2U7v+eoK0=;
        b=tAsj0ferIgRadqSI1o/7QRX6mnkykG3gJOCa8q5/YCB4nbYYkTmnS8DUxj81KTUUpX
         6Mgj+rLEnCviPlXbmeYi1s8/CVyCXwhRo92TgdcGRK2UKetjKpMMiGub9Y4KGWDh6Bs5
         lM5YuQyp3w4d0Ms6bii/MNn9rMKEUEx907iwTJ/yQpnGJMQHmnjhbWyj3Op0h8yVUdhV
         zhEk8WoqSkJh1AAsoq9WMwbGpjCjUWg42af/s0EmeOoI/RkjcNXFUoPbzEDZtKqHcFeV
         cZCSmz6Z4VZ09Nsd2zbfi5P/mJcC4AkgB0IB+gyzjMrBpiFLCDPlb+eAINh/xZHNMCHz
         ug1A==
X-Forwarded-Encrypted: i=1; AL+hErH4VxK+uVOeiCM3EYuZRkTAmbITY4pPk4lRuG9dwEBddmPnuukPmnI8PLYpdvUoNa6vlB74AZldUNncWkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEk5XN78HNVpVvES/eClDd5jQtOMH82wQQaFPfcxXqfK2mRqCV8
	Dv+iy82Y87mYmXqyq5p6TOr7on0gEzDp1u2IIygO0kywlk6RvDNvDCNs7pgQjKYU2Lm9kEvFpkK
	4fOPMayOf83d0ww==
X-Received: from pgij18.prod.google.com ([2002:a05:6a02:8412:b0:ce2:e25a:dc2c])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a21:e081:b0:3f8:99b4:bef7 with SMTP id adf61e73a8af0-429e58fe1a3mr1409419637.7.1797497279129;
 Thu, 17 Dec 2026 00:47:59 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:02 +0800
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
Message-ID: <1a9a5c3e1601decaab5c8d9e30fa823f98fae8ae.1797408126.git.powenkao@google.com>
Subject: [PATCH 2/5] scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Before host reset, ufshcd_err_handler() and ufshcd_abort_all() call
ufshcd_complete_requests(hba, false), which polls CQTPy in MCQ mode via
ufshcd_mcq_compl_pending_transfer(). When HCE is already 0 (e.g., after
a UIC_LINK_OFF_STATE suspend or failed resume), hardware resets CQTPy to
0 while hwq->cq_head_slot stays non-zero until queues are re-enabled,
walking empty slots and logging "Abnormal CQ entry!". SDB mode has no CQ
ring and is unaffected.

Skip MCQ polling when force_compl is false and the controller is
disabled, respecting UFSHCI_QUIRK_BROKEN_HCE. The subsequent reset reaps
any remaining requests via ufshcd_complete_requests(hba, true).

Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
Suggested-by: Stanley Jhu <stanleyjhu@google.com>
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufshcd.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index ea5454b2eaf6..f5c193292639 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6159,6 +6159,11 @@ static void ufshcd_mcq_compl_pending_transfer(struct ufs_hba *hba,
 {
 	int i;
 
+	/* Skip CQTPy polling while disabled; hardware resets CQTPy to 0. */
+	if (!force_compl && !(hba->quirks & UFSHCI_QUIRK_BROKEN_HCE) &&
+	    !ufshcd_is_hba_active(hba))
+		return;
+
 	for (i = 0; i < hba->nr_hw_queues; i++) {
 		if (force_compl)
 			ufshcd_mcq_compl_all_cqes_lock(hba, &hba->uhq[i]);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

