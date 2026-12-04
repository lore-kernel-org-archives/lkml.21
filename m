Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384575;
	b=FTmi6dKkp5ahglo/1lA3qhv2O4lYMfaBxbwrH9PLqfEHgCUB97leE7MBOele6OLiHtsn
	 moQH0ReOqwU7f//Q31yXRNeB95bJQZPYjvN3FMAqQGJX/bji+rZbTEWEWPzUhm7p2rMIY
	 gi6mypK1SRaNePop98DF3zGisPal3ATD9rJIZagx5Ok21AB/V9Tiyf5eH+c/sy13mT3KG
	 5jgwdm36voRUoaGi6dqoiOLPoPc2uOzPFr7cF6cI3qtMKhhQHpor39IZEV9Wqcg0jvVb6
	 2cY5gK8rt9amIzZmkD9hI6fnR9rxs5oFAtYuEPrWV1JEG1dNJFk9ddIpVCC49PTC1zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=73ufkZVLfrL/niWDOUbRpNVbzJi1GvF6fgmMPjYSMhA=;
	b=R6frOGtgKga+mIzsmTb+9To6XD1jOX0iI37cQ/A5VdfqRdP+D3pAEsqqFTy/8PPUf5cg
	 HFCCtqLvsv33m1fzLZvSfP3eWLwgG5hGfM/jEPzUSv39T0V7ULLS1vHgzeK9gBbh/0OZ2
	 YZD+xu3a756fq+XERQ3vB2/vA/qhXQdETAqh54LSY9osm5Jf9Lcep6mATTIVTUaaPWH0/
	 YNhm9uRaD9qowLobYHkiqcAHSltrkuJ+8lEr2co0Sf2Axee9e1A/8VeZUlCArxKj6BJME
	 vWIMJXBe4p9d4pdbHmsaZ8S5xluWQ5H2RrDiYxkS8yIEhfh9Lo3yXIx74fNuGVVfKMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CvIM9jwk;
	arc=none smtp.remote-ip=209.85.210.200
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC12606A338
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC12606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CvIM9jwk
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b69b8c6dd5so929472b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796384575; x=1796989375; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=73ufkZVLfrL/niWDOUbRpNVbzJi1GvF6fgmMPjYSMhA=;
        b=CvIM9jwkl/30NqOKPaABzKIH6+UtaMs4UyJcOrrA+GQgDR1cTVhmxXgu31600Hl0Y6
         OQaImZi1E4N9xAkynrVzbN7N/6FGecbaIiLFx/vwutOJfR69dAfSWZ2p9FF+I1peqHJ1
         8BZJo/rwaog8SGqpIuUhFdaLxO8UAlm5YdU5y+wJ42fCJrmQfsXvLsL181T8yQr9wv0+
         kWJfp2lqMz7KyW22pZmeZQr0p5VjNIj6WYXIrSP3qYfuZ7zzQ+3iUKA6jRneXqE6Qi59
         JlzlviIyFEUKgMXqTQPss1/Bfk3fK/RysLi3Dq6bAQXEKenAV2bj95ZYVnm8tmeSJBI1
         qSUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384575; x=1796989375;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73ufkZVLfrL/niWDOUbRpNVbzJi1GvF6fgmMPjYSMhA=;
        b=RCRAZHVZZBF+nQkqGE2JMI6uTqSP1Pu+9CJjWmAN5KThXbI3iFG/fuQNJucF+oVkBs
         h024UjntquwW8OV2h2aqXfF2jkQCPU603dkQFYoNuQYnN/71T/5bQr+rz/cG11Xp8/yN
         kN2wqV0/UzU1uEBGADsMEGSAYvgp/PY6gveJJ4Lyi9V2siT7CY+ZSkcq8wWCSHI0iBzX
         y6nPKIUePNL83VirUoNE3Qvn9rjiSpFb5E7OTe3VHREjLZXyY4ToNofoKm1Y5oRZKk0g
         8AcfgN3EhCp0x78r/+w+0GgAEBDRyP3BlkBCfX9M3pAfIGTPQxwBEO7XAmUsOJRfm0E0
         zH0A==
X-Forwarded-Encrypted: i=1; AL+hErHlcffg8o0M+lIMe5WDeWagzpU0k89SLXZtCQpGUIOQQZRwUYhgRRZMOZZ8bu0VetxQcWk2WpaUgG30U7c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UelnCKFEQ1jCBACTrhrO0AJHC7MDCPWc1XS360nk6Q+hCtjgn
	KaTs9o4Lx5kx/OikRDtqQJfDkJha0qi/zOtlalvyY4M4BJXp1aqHvnLY9RrU457wDSAwUD/SR3m
	uYhCrtHra+s6qiw==
X-Received: from pfdr19.prod.google.com ([2002:aa7:8b93:0:b0:89e:21d4:190c])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:a24b:b0:8b5:efad:d088 with SMTP id d2e1a72fcca58-8de2c37055amr1896878b3a.9.1796384574546;
 Fri, 04 Dec 2026 03:42:54 -0800 (PST)
Date: Fri,  4 Dec 2026 19:42:48 +0800
In-Reply-To: <20261204114249.2115343-1-powenkao@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204114249.2115343-1-powenkao@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204114249.2115343-2-powenkao@google.com>
Subject: [PATCH 1/2] scsi: ufs: core: Factor out TX EQTR preset measurement helper
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Move TX EQTR steps 3-5 (applying settings, triggering UIC TX EQTR, and
reading RX_FOM) out of the nested loop in __ufshcd_tx_eqtr() into a
dedicated ufshcd_measure_tx_eqtr_fom() helper.

This keeps __ufshcd_tx_eqtr() concise and prepares for repeating the
per-preset measurement sequence in a subsequent patch. No functional
change.

Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufs-txeq.c | 73 ++++++++++++++++++++++++++-----------
 1 file changed, 51 insertions(+), 22 deletions(-)

diff --git a/drivers/ufs/core/ufs-txeq.c b/drivers/ufs/core/ufs-txeq.c
index 6192512e29de..cf1b84ae4f25 100644
--- a/drivers/ufs/core/ufs-txeq.c
+++ b/drivers/ufs/core/ufs-txeq.c
@@ -1055,6 +1055,55 @@ ufshcd_update_tx_eq_params(struct ufshcd_tx_eq_params *params,
 	rec->last_record_index++;
 }
 
+/**
+ * ufshcd_measure_tx_eqtr_fom - Measure TX EQTR FOM for a preset
+ * @hba: per adapter instance
+ * @pwr_mode: target power mode containing gear and rate information
+ * @h_iter: host TX EQTR iterator data structure
+ * @d_iter: device TX EQTR iterator data structure
+ *
+ * Execute TX EQTR steps 3-5 (apply settings, trigger UIC TX EQTR, read RX_FOM)
+ * for the current preset in @h_iter and @d_iter.
+ *
+ * Returns 0 on success, negative error code otherwise
+ */
+static int ufshcd_measure_tx_eqtr_fom(struct ufs_hba *hba,
+				      struct ufs_pa_layer_attr *pwr_mode,
+				      struct tx_eqtr_iter *h_iter,
+				      struct tx_eqtr_iter *d_iter)
+{
+	u8 preshoot = h_iter->is_updated ? h_iter->preshoot : d_iter->preshoot;
+	u8 deemphasis = h_iter->is_updated ? h_iter->deemphasis : d_iter->deemphasis;
+	u32 gear = pwr_mode->gear_tx;
+	int ret;
+
+	/* Step 3 - Apply TX EQTR settings */
+	ret = ufshcd_apply_tx_eqtr_settings(hba, pwr_mode, h_iter, d_iter);
+	if (ret) {
+		dev_err(hba->dev, "Failed to apply TX EQTR settings (PreShoot %u, DeEmphasis %u): %d\n",
+			preshoot, deemphasis, ret);
+		return ret;
+	}
+
+	/* Step 4 - Trigger UIC TX EQTR */
+	ret = ufshcd_uic_tx_eqtr(hba, gear);
+	if (ret) {
+		dev_err(hba->dev, "Failed to trigger UIC TX EQTR for target gear %u: %d\n",
+			gear, ret);
+		return ret;
+	}
+
+	/* Step 5 - Get FOM */
+	ret = ufshcd_get_rx_fom(hba, pwr_mode, h_iter, d_iter);
+	if (ret) {
+		dev_err(hba->dev, "Failed to get RX_FOM: %d\n",
+			ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 /**
  * __ufshcd_tx_eqtr - TX Equalization Training (EQTR) procedure
  * @hba: per adapter instance
@@ -1110,29 +1159,9 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
 			if (!tx_eqtr_iter_update(preshoot, deemphasis, &h_iter, &d_iter))
 				continue;
 
-			/* Step 3 - Apply TX EQTR settings */
-			ret = ufshcd_apply_tx_eqtr_settings(hba, pwr_mode, &h_iter, &d_iter);
-			if (ret) {
-				dev_err(hba->dev, "Failed to apply TX EQTR settings (PreShoot %u, DeEmphasis %u): %d\n",
-					preshoot, deemphasis, ret);
-				return ret;
-			}
-
-			/* Step 4 - Trigger UIC TX EQTR */
-			ret = ufshcd_uic_tx_eqtr(hba, gear);
-			if (ret) {
-				dev_err(hba->dev, "Failed to trigger UIC TX EQTR for target gear %u: %d\n",
-					gear, ret);
+			ret = ufshcd_measure_tx_eqtr_fom(hba, pwr_mode, &h_iter, &d_iter);
+			if (ret)
 				return ret;
-			}
-
-			/* Step 5 - Get FOM */
-			ret = ufshcd_get_rx_fom(hba, pwr_mode, &h_iter, &d_iter);
-			if (ret) {
-				dev_err(hba->dev, "Failed to get RX_FOM: %d\n",
-					ret);
-				return ret;
-			}
 
 			ufshcd_evaluate_tx_eqtr_fom(hba, pwr_mode, eqtr_data, &h_iter, &d_iter);
 		}
-- 
2.56.1.987.g2ec0ab4260-goog

