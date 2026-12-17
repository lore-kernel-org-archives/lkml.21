Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497291;
	b=NKFGXvktyt/YE3ukRO28Jqzye9Y0E8hLi7pfViQF1GI9jUC7eYxtWs3m1E9KPZZRHJrn
	 MUdrheqjvIwM/M1AYaoPL6xowKHzOsR4irt5SezYqx+3txjezBlBZ4CmYeMC3fVRN4pNi
	 1iw5eVb//8NxQzMKOPm4eSSQKuQ2ibdPiM9z6r7juOjaLPvc4ohl2u6EiQldEOPP4Umcj
	 5nU/eyxhxIvZxe1UJrdBxvTlkufSgzpDf4Oc+5LhjmC2GQ2snn9wLN7bNJH6Av+VUjrm5
	 NPm5QR21cXot0XFnscDPFv3x6366awUYe9YzeKdEjAE9ejrItYnQ+HTPNAFO0vZDRJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
	b=v7IJh9R7Hak9RMwnyT9eBxckZfh8Nk0mKGVxwsaQL4LRWi9xPzy9LgFmDCvyh3sKrJnc
	 DOtA/x7L1cbsCArEu50/Lyt9VqroDewWNyPumsiTaFSlPjGiFu0hsXppH0kctojFhgLI+
	 VN5PcjYv6p+33PI/+TGyDQGs0kH15rI7HNdIFZP4066PuGxjVXjNCDTPvkpwvDF5AwZXg
	 k9DwOlHlbLYVB0QDl3qyjNiYPvI0ofcm2ZDdyxgCI5iVnD28PWncH/jAJDU88XFmMZwtI
	 XzxLnjRjabCeW0i0sqtyLUwmgyGJdM3ep3OA8GaOMpyP0aWFPsykCiAFpA1g4CTRuHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="c/eqCisx";
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9F7606A686
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F9F7606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c/eqCisx
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so494403a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797497288; x=1798102088; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
        b=c/eqCisxy1tIUOGk2MPIHVG6Wol3JyFKJ4jeLTWHQjMZnkjr8MOMEI63L53XCqJwlS
         xkZwq+5FDCOXaNzwwaz216lPWt1GNkh3N0bW+bPLCHIWF4CPnT3ld6yrgoOooEI1isOu
         WU+fmYj0c0B1FZC+1lUBIlDoynFZnZa1gwcm/nPvovQTAWcRdW8UNu5TTlGbJ37CYFzi
         dNu5iu3RQ4KJmx2eV6xfIGNtEjG4BUsZEW8fsmB2rICkUjR/bPfY/hk+UwVgN9aotNer
         v62VFfjvQJxaZSi2I3FrbDpd7dka6tVtHNtSwZD2sqDfLNW9j0Vq8xt/AtHihoZ5Mk4u
         vNeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497288; x=1798102088;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UwCX+RnZBXgfpkpmpJa4IMzZokfTczVdcGzOz3Ng9Mo=;
        b=Ii6NDxaozW188DpwbQ2ud/lvqqgFxWTEKY/MeTr+8MBoMgu5WRH6SpbbYD4FX0EFWh
         KDdXNOcLeoYyjD+nzdhtvS8OZtry7DUBn8djVuz1FRCjBrFI8zWIjJvm4Q1dGJU8AWOU
         xhqMgIbd1hCdrLlDOeLxLbsYQJw7WPjwtnso7qT8GEsAgprLO7fgDawdkIiuFeJZ6E+r
         xUMZakUkTXkpjKOVhRpzIJaaWQp/mny5Q6Cj2SXiv3fUlUGYCRwLmy5VGOMmT60BJwIB
         VzrS2A2tLXDYzfWZWV0Nx5IwYAooUcozDFOqZTVLs/MHtO51B8b26erYjFAAYVtQjRjW
         KE9Q==
X-Forwarded-Encrypted: i=1; AL+hErHOLqa4LjFwWuw4xnm4XBoPbdOCfzU+8sYJmjine9HN2nBFFUk7PJU1UnaCxSQBe4329z2SGrVREXKJxQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJx20z9obiDvhkzwZQ5R/zX1gTXDIZDUzJTllWcIeF09KGhUk+
	xYrCcrQlcEJyhIJIJJnTMzwJwO4zs41DQ/JT4wkSEYWMCON9cDxJ75gadDAbFfwfcmnqdg99eN+
	QpBRZVifZW7Vq/g==
X-Received: from pfnc23.prod.google.com ([2002:aa7:81d7:0:b0:8e2:54c:98a8])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3841:b0:3b9:52d6:6306 with SMTP id 98e67ed59e1d1-3b9702df42dmr660190a91.51.1797497288244;
 Thu, 17 Dec 2026 00:48:08 -0800 (PST)
Date: Thu, 17 Dec 2026 16:47:03 +0800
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
Message-ID: <8a75fe777238c16daddd254601e35b721208f53f.1797408126.git.powenkao@google.com>
Subject: [PATCH 3/5] scsi: ufs: core: Fix ufshcd_hold() hibern8-exit livelock
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Brian Kao <powenkao@google.com>, stable@vger.kernel.org, 
	Peter Wang <peter.wang@mediatek.com>, Can Guo <can.guo@oss.qualcomm.com>, 
	John Garry <john.garry@linux.dev>, Hyeoncheol Jeong <hyenc.jeong@samsung.com>, 
	Venkat Gopalakrishnan <venkatg@codeaurora.org>, Subhash Jadavani <subhashj@codeaurora.org>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

In ufshcd_hold() case CLKS_ON, if hibern8 exit fails in
ufshcd_ungate_work() or a failed system resume clears is_suspended while
the link stays in hibern8, ungate_work is no longer queued and the
"goto start" retry spins forever.

Return immediately after flush_work(&hba->clk_gating.ungate_work). Since
active_reqs is already incremented under clk_gating.lock, the state
cannot leave CLKS_ON, and ufshcd_hold() is synchronous since commit
078f4f4b34d6 ("scsi: ufs: Ungate the clock synchronously"). On hibern8
exit failure, ufshcd_uic_pwr_ctrl() marks the link broken and schedules
EH when !hba->pm_op_in_progress.

Fixes: f2a785ac2312 ("scsi: ufshcd: Fix race between clk scaling and ungate work")
Cc: stable@vger.kernel.org # v6.5+
Signed-off-by: Brian Kao <powenkao@google.com>
---
Backport note: pre-v6.14 kernels use host->host_lock instead of
clk_gating.lock in the surrounding context line.

 drivers/ufs/core/ufshcd.c | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index f5c193292639..5b3f7004dac3 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -1983,7 +1983,6 @@ static void ufshcd_ungate_work(struct work_struct *work)
  */
 void ufshcd_hold(struct ufs_hba *hba)
 {
-	bool flush_result;
 	unsigned long flags;
 
 	if (!ufshcd_is_clkgating_allowed(hba) ||
@@ -2006,11 +2005,8 @@ void ufshcd_hold(struct ufs_hba *hba)
 		if (ufshcd_can_hibern8_during_gating(hba) &&
 		    ufshcd_is_link_hibern8(hba)) {
 			spin_unlock_irqrestore(&hba->clk_gating.lock, flags);
-			flush_result = flush_work(&hba->clk_gating.ungate_work);
-			if (hba->clk_gating.is_suspended && !flush_result)
-				return;
-			spin_lock_irqsave(&hba->clk_gating.lock, flags);
-			goto start;
+			flush_work(&hba->clk_gating.ungate_work);
+			return;
 		}
 		break;
 	case REQ_CLKS_OFF:
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

