Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701503;
	b=a1b1rf90+IorJWdd4jA4OPsGwrr22nIZu9MyPU361O7hxgZV8sASQB5PJeKSaXqoS7cc
	 OZkl+de7L+OogLIS4EHNkfi0w1LJmRs/I/39W8Ien6Qlg5bxdebKFERqD8ajzLGBjJPEr
	 KDbPzi3Tjj9AZ40eQi2ImRQ3/D90kaX2hGCB9K/VlSxVxDg9ugDxUP06Ij9wqDLzXDY1h
	 wUOjnE+lR69ent7MmSutY78UJlchGUw4BIo/PnVbMg8dq0okTG1dK7KQuoOw9rfaBG4zV
	 MC6lz8HvvR99TcIPclW0BIWTfUc30Qqw3NX+YgoH81bICNKNN8n6d5Qz9QrlzuVsm4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
	b=vjAqXsCnOWCGbQ4bPN2/rmY4GMxNGv5984u3BvIMBrRBLjPl4504VwlKjiQpyOt7jYjJ
	 FzvKAcQchv2GZdDIc1Xihn8O6sQf9hn3gMhctflxeXbnjL/6F85TnbMwT6sKaaUWnys3l
	 4XS6e0MvBPqj4FcmeFFm+lCJkbBUyWJRL/WlD7HyiXn0B+dVHhvLwfmXg5L++h+v2cZY3
	 CbejZXS/UnhlzQ3w9E35FM/LgZMTaHGM7XbAKqCkbW4ZW8dpV5vvgzcQpdnJDnOmR1+pF
	 q5s8mHTna3k3WSFrYsqe4beoP86vyulE2ghZtvHA5WYxlvhyAQmcyRrdAG1cdBOevDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZ8F0p9q;
	arc=none smtp.remote-ip=209.85.214.200
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCAB606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCAB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EZ8F0p9q
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20fbb4420so5761575ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:45:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796701502; x=1797306302; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
        b=EZ8F0p9qsVOSQ8rYH5cZeOfEhbpMvz7dNjL9+ilQZOvxbLKU54V/kFNzkQuKASTId2
         BFKYWdiwhHfk1EsMFgHUc4YLDwiQ78/5up+v0zEX/ZGvJJf6DaK5iz2yoNb8FblG0yPT
         7brapE77dq8ck9o2G5hCx8rDdxc21/gXXeHiCVf6Q8jSZloV7xmtDmrbESTI21ZpgW4/
         /SwHsIZZDDJqM0pKS7cyXmgRZjgyGZ1Wa4EWnzmh4WZ841LQYhL7uKpCbQCtQ9mEqY3o
         jR9iEp/nn4DJk00u6Ejxuff+qlSNCTL89C6pFoqpj2OAWzEV4LXyoNwZH3uvU+RSZj4b
         iqZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701502; x=1797306302;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s2I1Nt5O+2lcrG7WZSQRgVK7UE+zXpf+tAUzOrGajQk=;
        b=L6AQybtYjyep3k93kVtXngD/5ramb4JKPvZiEpO/wruk7sCsNHp9DDSSRDCglDnjFQ
         ni+/ql4PBEfM5QqIKvIdnFstrK3foFgCIjpieJ9RvxSN/w2Cs0SuYUnLcMMM2KQU2P26
         iXot2E5eLxp8iUx8Nk9oZyN4XFEmms8EcV4LLVua4h3zrufcGtMMkqFiY/YK+fnAiKGM
         3W8vIU8QB8GD/kBBqkWwB5cXu6Rj/wY6onPI/TxiWCpnYmcf519wfxxmgivWWnIetQXh
         qQK2i8hfl2jeRn5r2WGkTeiDaGxihD+OHSOzuMCcZqb5ZaQB4E/Q2BNVUwwXx8G9GTO4
         jchQ==
X-Forwarded-Encrypted: i=1; AL+hErGwa6mNcD2BwE160S34+kbwPjR2Iq6mx24AhWfUCGiaeymFjGXfj+5yPNz5VqG9t42V9e+ZMCGS1cTLLQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnustFx4lfe7FMlIUTuF7IWCVjD93gf7GCpHqG4+m0ZarDto61
	kz3yrqcIlWmw9s7hi0jMJWMqWGDsrEaobTuUojtX2aTMW4jUw/Gos3oElg+8FiyC6nytHrTQI4r
	5UHkiOXX1AM+Fkw==
X-Received: from plfn18.prod.google.com ([2002:a17:902:e552:b0:2f0:6ed0:f7e3])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:984:b0:2f0:3dc0:9bbb with SMTP id d9443c01a7336-2f3fe582167mr9794495ad.34.1796701502125;
 Mon, 07 Dec 2026 19:45:02 -0800 (PST)
Date: Tue,  8 Dec 2026 11:44:42 +0800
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
Message-ID: <20261208034459.2086771-1-powenkao@google.com>
Subject: [PATCH] scsi: ufs: core: Validate CQE_UCD_BA before completing CQE
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	vamshi gajjela <vamshigajjela@google.com>, Chanwoo Lee <cw9316.lee@samsung.com>, 
	Kiwoong Kim <kwmad.kim@samsung.com>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Stanley Chu <stanley.chu@mediatek.com>, "Bao D. Nguyen" <quic_nguyenb@quicinc.com>, 
	Can Guo <quic_cang@quicinc.com>, open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

In MCQ completion queue entries, command_desc_base_addr packs the UCD
base address in bits [63:7] as CQE_UCD_BA and the SQID in bits [4:0].

Both ufshcd_mcq_process_cqe() and ufshcd_mcq_compl_all_cqes_lock() test
the unmasked field to check whether a CQE is valid. This misses a
malformed CQE with a null UCD base address and a non-zero SQID. On
UFSHCI 4.0 or pre-v7.1 kernels, subtracting hba->ucdl_dma_addr from 0
underflows in ufshcd_mcq_get_tag(), causing an out-of-bounds LRB access
on v6.5-v6.18 or a WARN_ONCE() on v6.19+. On UFSHCI 4.1+ from v7.1
onward, it can spuriously complete cqe->task_tag.

Mask command_desc_base_addr with CQE_UCD_BA in both paths so only
entries with a non-zero UCD base address are completed.

Fixes: ab248643d3d6 ("scsi: ufs: core: Add error handling for MCQ mode")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufs-mcq.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 005a70462473..10b0b084dde3 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -326,7 +326,7 @@ static void ufshcd_mcq_process_cqe(struct ufs_hba *hba,
 {
 	struct cq_entry *cqe = ufshcd_mcq_cur_cqe(hwq);
 
-	if (cqe->command_desc_base_addr)
+	if (le64_to_cpu(cqe->command_desc_base_addr) & CQE_UCD_BA)
 		ufshcd_mcq_compl_cqe(hba, cqe);
 	else
 		dev_err(hba->dev, "Abnormal CQ entry!\n");
@@ -350,7 +350,7 @@ void ufshcd_mcq_compl_all_cqes_lock(struct ufs_hba *hba,
 	while (entries > 0) {
 		struct cq_entry *cqe = ufshcd_mcq_cur_cqe(hwq);
 
-		if (cqe->command_desc_base_addr)
+		if (le64_to_cpu(cqe->command_desc_base_addr) & CQE_UCD_BA)
 			ufshcd_mcq_compl_cqe(hba, cqe);
 		ufshcd_mcq_inc_cq_head_slot(hwq);
 		entries--;

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.56.1.987.g2ec0ab4260-goog

