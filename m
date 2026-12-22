Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942095;
	b=fhk1saAZkY/KyrXuCWG3iOIH8ShttGBovkUM+n+4oJ/U7KzgEPenq7dc1Nnru7D0Xx3+
	 3qhT+qunK4XBUXNg4EydEp4dm0n7Ehy1gFofs2BvhuV1NlponraGEkcx+GkzkKRg3IjCG
	 xu6G+dNeaIoEamCeNWV1yk8QR1PCHvdZPyl42m5iTASbUXnmrOrKGkXcH88uPTsFyeOTQ
	 Sa16+K6wBTR8ZvtYiDBmlvxR9768CmytEeg+RQC2PIELkKVfbnDpqWOZzrix2y4CK8FFA
	 1RBW/HzBzhz4HAreK3CLn+znwIchYT5XUAgS7HT0+1DxzE5KKa4YLpgoY+bbkLK8vXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Zq4KOgahnZ125L70ukLVoRozxEJ5AEZYXT7FMBn9QNo=;
	b=sJdXTQGal//oX9bEMiG8WDz/4Afo8UxQak9YWnRO23fD8GrTWxnKy/CyiAiuTiM5SOQ7
	 /+0TQ0dp9zjt0R88j7H+padlGBrFpElXrX9HAVaJDj3JY/lMTSNn93L3JOy740dDgPZOM
	 NyMYsvSySMIb9UjIaQtM6L3p99rY3ocCrcMDvNOVUWKK7GWzvKoo+3su1+NR1CypamyBo
	 jFSWwu7HYCbqhrhpX39JbTA4PJB5kHzSiaLXFRw9QWp3K2EILk9AomrdDDs2mH25qQ5qT
	 j1riD2/22wlQh2INCje9vt/8D9DTytyFrDjVOGXeVXXRcq8DlkicvubUzG6N6Daf7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MgavaJqR;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEF5606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBEF5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MgavaJqR
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so622466b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797942094; x=1798546894; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zq4KOgahnZ125L70ukLVoRozxEJ5AEZYXT7FMBn9QNo=;
        b=MgavaJqREQ2KOd7lLsgs00Ag6aqT9LOT8SkRePnvTfXykKbyRIqVmgp+HKpYhfrve9
         JAjHqluD7qygDyPUQQkRZk1IiQjNakBMxXJvlCvkffXH48bLXtyQWwYkJQK8weRQjWxd
         Ge5skfjrWDCDhrWSTM7srSr8sFIwkgq0MPZXPz4+EKl4zS9seHmLYJ1y3+c7EQmIGyPZ
         6QBHKz1z7U/KKH5dyTJ7ZOixvKXrYY2SJ9l25MnVyA8J/N+lODR64ye1dIUa4QUNtS5x
         CybB7YJKHmWdo9ykmK03Ks9Eu8NKfdMVRQkh/lDc1Mlh7Mwwfk80oCnDhxJFzqRmwD+1
         br4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942094; x=1798546894;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zq4KOgahnZ125L70ukLVoRozxEJ5AEZYXT7FMBn9QNo=;
        b=fabRMs5PEw1XYNvU0eFGJBWRepnzsuGVW1nu/9zZsQ6tTLAAG0H7xI/lphBwdBc2uo
         MmxtAVt536f2op2wrUFaDRnJoGSxL3QIHxt55Y9cgR3sTjgI424dIsoGUSjlRYe2iEJL
         +G/QuB9JhuIo6DkZYnlAYar6FJ4xMzNGUeQqCrI8nCfUifya41PkXhMieT+XeHvgKmXH
         55iJdPaBdsdhk1E2JV9QikyqJ16iSCxTU//2InN10eHBDiEe/47ahe+nXiWyGH882tqp
         q0vqzuZx+8sqOGzpUOdcC4kk9AuI8FdABLZLKRZvUBBF3NojzjzALJYms7m0RKKJQ4s8
         bjpw==
X-Forwarded-Encrypted: i=1; AL+hErEnuM9mBO3e8Yfq64i9qHqFjtXqOVHHR6YUPkPJCVGbfP1UtB2RroD5nXHCpzMH8iwahx6Z+5FVLCNmgyI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhcUxfX0UU3VFf80BjeHHTxLJQ/6SPiLh5q4LpYyzHqFZ6g3Ai
	iVd+wzMtKJXLTa4dr96v0QNPOlijKQ+VPcf14uKy+PAczoBJ3nvsyfsOxunDJNHsWY+LEkDiQ5S
	SU4OcdtQAWFU07Q==
X-Received: from pfeu14-n1.prod.google.com ([2002:a05:6a00:c0ce:10b0:8ef:412c:37ca])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3cce:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8f274dfcdacmr1590290b3a.40.1797942093656;
 Tue, 22 Dec 2026 04:21:33 -0800 (PST)
Date: Tue, 22 Dec 2026 20:19:54 +0800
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
Message-ID: <20261222122110.689729-3-powenkao@google.com>
Subject: [PATCH v2 2/9] scsi: ufs: core: Skip MCQ CQ polling in EH when HBA is disabled
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Bart Van Assche <bvanassche@acm.org>, Brian Kao <powenkao@google.com>, 
	Stanley Jhu <stanleyjhu@google.com>, stable@vger.kernel.org, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bean Huo <beanhuo@micron.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Peter Wang <peter.wang@mediatek.com>, 
	Can Guo <can.guo@oss.qualcomm.com>, John Garry <john.garry@linux.dev>, 
	Hyeoncheol Jeong <hyenc.jeong@samsung.com>, Stanley Chu <stanley.chu@mediatek.com>, 
	"Bao D. Nguyen" <quic_nguyenb@quicinc.com>, open list <linux-kernel@vger.kernel.org>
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
index 0b3f3cf5a9ab..bc0cd8b674dd 100644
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
2.98.0.rc2.307.g244b56dba8-goog

