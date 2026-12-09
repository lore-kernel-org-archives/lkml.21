Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800919;
	b=t2mzkl0rRBEc8o0Y6cPxhAd+qV0hAO8u9ovvTt9FJOGh3PK65UVhPjbsEtDQQb8eYysx
	 hhSaGIJf7w0wO3o3cfhOI1lABYPYgppuYiIYSCkjnqJzARW6rse1fqKbtTM81vJMV9x4e
	 KYoSTjaXjj7XUPZhmKRM6ANdNOFLMG76NpkwNZ2jyi0t4g60srCSqWg9ibGM+/UmnnB0h
	 SKgaqxU+ZS+y19hpOSxnFRddz1s368iIJwyfbOMc0gh4qWs1ZjRZpMT1MgSwmkrx7bGaU
	 38N2VeZeEQZ6zkJdRBNipMERjVbWu+IohI94/z01xDOiupB96eSsQ1EmOOsfxRVLFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=c3KlRkNfeZR8W271ia0FcS4vENp+BiqRn87JX3LEJpw=;
	b=r+UjOQ55sOVCwojOvxCr+20U3b9j5N51I7elXL9P59NRYNknkhuQmbPEORA9yPrzPgNn
	 LzyOrWcV+DAMe3P8818Fw/vIG01fyIWPBqZTZUfxoIIqPPIh4zTf0ZERL8XGPAGsJ/Elj
	 ASjISVoVLFObKHsPYUETbFcIxc7tBNqpeBEE/BKQQwjO9FhIjKrksyDcbLRfY75AbijGH
	 C22TH8Sa6F9N/9RpPYCGkNp4SiC1f/LgXTEZvKYpMauERdjAjyvt7lm/2PfFBWKVfQOWj
	 w7B7OTAqD1cV/J7mMDzSAoZ4iPgRBOg7B7mh2y+TnShVHlSzMOnpkRH/yiKpzZ2Ba6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TQzgMhPK;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D69A606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D69A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TQzgMhPK
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd66551e02cso404881a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796800918; x=1797405718; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c3KlRkNfeZR8W271ia0FcS4vENp+BiqRn87JX3LEJpw=;
        b=TQzgMhPKMOyTcCEVQX643KUG2k9PszpX7rLipqbSB+ltYfSXTpjetzqN8scYkPsDu4
         0y9LtCnYh7TO4J6v9rXejpWsJHHm9n2o/t2uBACQ3DKVno1rbd435PBmvtadjLGzUFnd
         xU75r5sQg9LCQLMbh1IaAMWp3Rcb73RpkxHvP3NoRbPWtEfNhnhddEBGAtVyle1oqz/J
         gvpMLXmI2PNJfhJrZKUHoVMJhUQfajB12/+ArBGvgHnI9iIVblv1rJJza0omJhrafCHr
         QZzGyva/sLpWdZtUmxnoTRXuk/PMzpPgB5ukzgdcikELZ1siArHgAoeICrkL8xvhQGu7
         7/mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796800918; x=1797405718;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c3KlRkNfeZR8W271ia0FcS4vENp+BiqRn87JX3LEJpw=;
        b=h5EMvj0hFg5Cg19BLYTExDfc69df5x3snVom6Cr6Bc2VFkxRo5CkUkCM2UDXvxAUFm
         //k+9eOnhZEcEX8ukC06Jkgueu+LaQG0WSTfNH/FC2Qx2DPX7o1njGVOi5Mc0cfWP3M6
         fiyu5va4uXjxxfeNV68og7fJfg8c2s6iqTE3AkA9GltiSpxrPtqxSv6n5QxioV+c/GVA
         EKfj1wXme9ABOxRNS5aWybW4EKqFALJAwe740GOjRa755cGCu1drC/UfVynjrBXDoJLG
         QVMdXCzntgTjLQxGzBvY1VPA1Ub87qR14jEni/VJW4jIidYA8oVgmVdTh/VtIoKyOxur
         7EWQ==
X-Forwarded-Encrypted: i=1; AL+hErHW7ywc2SgDr+beTEploCG71wn+CnXxxbezeoryUKYMKvpKD3GovJ2CscIE8eMPkmT5nNapw/0NrYOXB5k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P3SmB+PVnmHMb3wjQMbskqCTmST/AKQikMRu61OnPFChNwMJE
	VLA9Tk4Q7JhAMZmSGQvJ7SKHY3/LyeUUqLJzot6zqDOl4nLR+uqvVShSAmJ/0i8fNIL9yFjKupg
	mddJ5DqBtVsXohQ==
X-Received: from pgcd9.prod.google.com ([2002:a05:6a02:4c49:b0:cdd:8b79:746e])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6372:45a6:b0:3db:4e0a:df51 with SMTP id adf61e73a8af0-41c5a70a778mr2177873637.22.1796800917365;
 Tue, 08 Dec 2026 23:21:57 -0800 (PST)
Date: Wed,  9 Dec 2026 15:21:43 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209072155.24354-1-powenkao@google.com>
Subject: [PATCH v2] scsi: ufs: core: Validate CQE_UCD_BA before completing CQE
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Peter Wang <peter.wang@mediatek.com>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, vamshi gajjela <vamshigajjela@google.com>, 
	Chanwoo Lee <cw9316.lee@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Shawn Lin <shawn.lin@rock-chips.com>, Stanley Chu <stanley.chu@mediatek.com>, 
	Can Guo <quic_cang@quicinc.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

In MCQ completion queue entries, command_desc_base_addr packs the UCD
base address in bits [63:7] as CQE_UCD_BA and the SQID in bits [4:0].

Both ufshcd_mcq_process_cqe() and ufshcd_mcq_compl_all_cqes_lock() test
the unmasked field to check whether a CQE is valid. If a misbehaving
controller emits a malformed CQE with a zero UCD base address and a
non-zero SQID, the unmasked check treats it as valid. On UFSHCI 4.0
controllers, or on any controller before v7.1, subtracting
hba->ucdl_dma_addr from 0 underflows in ufshcd_mcq_get_tag(), causing an
out-of-bounds LRB access on v6.5-v6.18 or a WARN_ONCE() on v6.19+. On
UFSHCI 4.1+ controllers from v7.1 onward, it can spuriously complete
cqe->task_tag.

Move CQE validation and ratelimited logging of the raw
command_desc_base_addr into ufshcd_mcq_compl_cqe(), masking with
CQE_UCD_BA so only entries with a non-zero UCD base address are
completed, and drop the now-redundant ufshcd_mcq_process_cqe() wrapper.
Always clear command_desc_base_addr to zero afterwards so a malformed
entry is not left stale in the queue and revisited by the full-ring
sweep in ufshcd_mcq_compl_all_cqes_lock(), while keeping its unmasked
non-zero check to skip empty all-zero slots.

Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Changes in v2:
- Clear command_desc_base_addr on malformed CQEs instead of leaving a
  stale entry in the queue (Peter Wang).
- Print the raw command_desc_base_addr value on abnormal CQEs so
  all-zero and non-zero SQID entries can be distinguished (Peter Wang),
  using dev_err_ratelimited().
- Consolidate validation, logging, and clearing into
  ufshcd_mcq_compl_cqe() and drop the redundant ufshcd_mcq_process_cqe()
  wrapper.

Link: https://lore.kernel.org/linux-scsi/20261208034459.2086771-1-powenkao@google.com/

 drivers/ufs/core/ufs-mcq.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 005a70462473..0e304f15e593 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -314,24 +314,18 @@ static int ufshcd_mcq_get_tag(struct ufs_hba *hba, struct cq_entry *cqe)
 
 static void ufshcd_mcq_compl_cqe(struct ufs_hba *hba, struct cq_entry *cqe)
 {
-	int tag = ufshcd_mcq_get_tag(hba, cqe);
+	u64 addr = le64_to_cpu(cqe->command_desc_base_addr);
 
-	ufshcd_compl_one_cqe(hba, tag, cqe);
+	if (addr & CQE_UCD_BA)
+		ufshcd_compl_one_cqe(hba, ufshcd_mcq_get_tag(hba, cqe), cqe);
+	else
+		dev_err_ratelimited(hba->dev,
+				    "Abnormal CQ entry! command_desc_base_addr = %#llx\n",
+				    addr);
 	/* After processing the CQE, mark it as an empty (invalid) entry. */
 	cqe->command_desc_base_addr = 0;
 }
 
-static void ufshcd_mcq_process_cqe(struct ufs_hba *hba,
-				   struct ufs_hw_queue *hwq)
-{
-	struct cq_entry *cqe = ufshcd_mcq_cur_cqe(hwq);
-
-	if (cqe->command_desc_base_addr)
-		ufshcd_mcq_compl_cqe(hba, cqe);
-	else
-		dev_err(hba->dev, "Abnormal CQ entry!\n");
-}
-
 /*
  * This function is called from the UFS error handler with the UFS host
  * controller disabled (HCE = 0). Reading host controller registers, e.g. the
@@ -367,7 +361,7 @@ unsigned long ufshcd_mcq_poll_cqe_lock(struct ufs_hba *hba,
 	spin_lock_irqsave(&hwq->cq_lock, flags);
 	ufshcd_mcq_update_cq_tail_slot(hwq);
 	while (!ufshcd_mcq_is_cq_empty(hwq)) {
-		ufshcd_mcq_process_cqe(hba, hwq);
+		ufshcd_mcq_compl_cqe(hba, ufshcd_mcq_cur_cqe(hwq));
 		ufshcd_mcq_inc_cq_head_slot(hwq);
 		completed_reqs++;
 	}

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.56.1.987.g2ec0ab4260-goog

