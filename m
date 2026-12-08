Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697218;
	b=0CP1xiMV59PvYvKWEHt32TFhws3Qwy9nE/M/GFndmnHJTJH+Oo224pEfPZro5U709GFW
	 8kl/fqNusDqfk+26jRXWC7ML8dhMNThOLUkpNettfAyKtUx7VLrOIHcIXGkcLKoH7u6bo
	 VG2u8Fzse/gXnQMEIk9EpYvz5T4s76wVAk/5scVgFJpnYXZogZ9HHJ7iY0ik5dUHUf4au
	 BiCG+4NaGU+wRNGSw1AzZ5bvrlUZDwyGE86uu5eMuV6ZGhXKRZhfPlLba62MdjIGoxdSW
	 b/X0ZtjF0LrhMeNl9XoEuxnPghan3TiIFeax0IY//Zoa4hREXWualrFBX2ET5T7EygQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1WzasfvI4Chk5JC9v8M33iToWbdJnyGKwX/N/Pl7HKI=;
	b=mNW+o0JCaTKIpRWdHPeV9YN1tUt1v0/zuNrd2F5HKtRZvokfrrWbEU07l0mlK+dmJ6Aj
	 +TsIu5cpeib4aiJ3W1W3wZuunWGvi23rFKNSy/kE6vVtjZAymmwzuOby1V6wdoqLM6Ou9
	 FK4QcEGwT1vGbUtN8h19Dy7AkwQGcb2r2ahQgmLxfzLteAtLCY+VqR3NFUa6pJwJYmfM7
	 ZeLHIkYjm/9PjpZc0wcVKhhPCuSsuq9CsERfJ0pjVmwjKhMCHAdsUAELp1Jbzwtnty9T/
	 SK/fLjHV2GJ3bzSRV4HEjwW1sQaK7ZLIpUqhqwGXjopd7N0Hz1A2e+e5z5oPQI0VOvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L9Z8od78;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95852606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95852606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L9Z8od78
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f398eed127so27399615ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796697216; x=1797302016; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1WzasfvI4Chk5JC9v8M33iToWbdJnyGKwX/N/Pl7HKI=;
        b=L9Z8od782tQE6ID+nCJ4KOsoAueTMhsOsfHxPVGSQE5q6TcbIlIRdHJ2+TWAVrVB55
         cO8RP3xBTr/IGatX4GQJC8BntDPafOp0Rh/QYufVva2okGUguQFzV/pmAkvK+bK13HUC
         Yp8dUt8xPOOkmEp7YHEPkBB9x+Njx7nb0bTTWWcD3Tbtv8CiHvs6TW90OOTQOACroODE
         LVbq1gndcA6xxvxaGoS6UW527wCuG7g5j3JOVy6SLc42RW/KhCDkpAut+JPfKCyXi0Tf
         vgXOPZ23k+kt06pTnJ8TQ0OqtXaPIn1T0b7D6fsXp3aG3QfsAWWe+tItHh3FVPPtFOBq
         I/aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697216; x=1797302016;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1WzasfvI4Chk5JC9v8M33iToWbdJnyGKwX/N/Pl7HKI=;
        b=zwnXUAHLoAAeGuQDy0L41pNeaDcHQiPMbMO+FmOtcG1hOJ0vu3ESprmJTJlIjp1qdW
         RumlpPVQyz6u4EF7RlrDmLax1P5Lu7VZj15C8OJNG7AIIbCu2ocXtCaVKUlt2MMExDbm
         IQ2b7KnmXlgCNQjuA3ZcCm152Lb1X/oINw0DryWt0NB9O313WoHE6Oak2vE93awb4vSP
         Q5PbiiXlbmG9kT6P4M7CwO+1KoCYj67juzp9LDnaGtaM/GEV1keDJy0R+X8mSG33WEEz
         iX7cuy13Ka0b5pBn1ElR4SYoUhU9iH2psl5EBe34Xubs3gYi7txUI95l8dWvi90E6RGH
         DYqA==
X-Forwarded-Encrypted: i=1; AL+hErGjuD4oAQ1c8y01Xq1IfeH//gOtklgeixPAnUjzj55jCfZ1jQ4itkxmsLJQrn0bfS6qKOFl/Vq80dPUepo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6V1fpTpxANoSnZYe8h3DS6CF8dG0iAsFG4YfxoasTY8Mrghhx
	FATNZaTQ/ULa3KIkcI7NLch866fD0bKqo7j4LFznAAOi0/8QR9jp5NQCmoWbT26ag2jdtOCYv4A
	3X0pTD2b59KEhcg==
X-Received: from plld19.prod.google.com ([2002:a17:902:7293:b0:2f0:c19a:ffe7])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:dac9:b0:2ed:379:158d with SMTP id d9443c01a7336-2f1ba13a19dmr122342585ad.9.1796697215581;
 Mon, 07 Dec 2026 18:33:35 -0800 (PST)
Date: Tue,  8 Dec 2026 10:33:29 +0800
In-Reply-To: <20261208023330.1546554-1-powenkao@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208023330.1546554-1-powenkao@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208023330.1546554-2-powenkao@google.com>
Subject: [PATCH v2 1/2] scsi: ufs: core: Factor out TX EQTR preset measurement helper
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Brian Kao <powenkao@google.com>, Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>, 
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
 drivers/ufs/core/ufs-txeq.c | 74 ++++++++++++++++++++++++++-----------
 1 file changed, 52 insertions(+), 22 deletions(-)

diff --git a/drivers/ufs/core/ufs-txeq.c b/drivers/ufs/core/ufs-txeq.c
index 6192512e29de..9e25f1acbd77 100644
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
+	/* Apply TX EQTR settings */
+	ret = ufshcd_apply_tx_eqtr_settings(hba, pwr_mode, h_iter, d_iter);
+	if (ret) {
+		dev_err(hba->dev, "Failed to apply TX EQTR settings (PreShoot %u, DeEmphasis %u): %d\n",
+			preshoot, deemphasis, ret);
+		return ret;
+	}
+
+	/* Trigger UIC TX EQTR */
+	ret = ufshcd_uic_tx_eqtr(hba, gear);
+	if (ret) {
+		dev_err(hba->dev, "Failed to trigger UIC TX EQTR for target gear %u: %d\n",
+			gear, ret);
+		return ret;
+	}
+
+	/* Get FOM */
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
@@ -1110,29 +1159,10 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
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
+			/* Steps 3-5: apply settings, trigger UIC TX EQTR, get FOM */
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

