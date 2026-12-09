Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797415;
	b=l5EV7tz8Kq5U+qr3n2NSCo4EALY/b7udXgM5ANFf8YXq+FORXZLoTdI1+zSPAJHL+dLc
	 6JZ+e+aM7Rhir4npNcl1GWKvxlnmNcfuS3HFQ/pyNGrtwEZOPHm+Mz2Umc9aQhgGHFVZD
	 GjHHWAESwLMygAOBnDlfQTCfDkdwDz8zFRx9iEuZrvpNW/OY+OW7eVStNiv9zMbDcoCy7
	 cyM+klpRvqXXgaeBYG02i5RkxN4ahbB3XKooUQCl4xya8v9I6yUlU66lmV+Ejt0Y7aMhn
	 xbvJnN3saQV9qdlxu1o4Q3F7SyVITs22zJn8mnUuhZl8Cj9F6vRpOJDBioYe6b4p4kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Z2yKDACMUU7aL60tAyy92GMTParolfD53p8K77X6dxE=;
	b=jJuxm10q3BQloJD7a5qzf7e/nrcyQTOKEI53569DUH2V958/MK0K6g3FCTePHvC51tP7
	 Yg+bYu0yWuRRM8iJIyy1Qs/cUXA1ioGz/4WATQXQQhR50E3APCO/hOUfpepZCivXspoVy
	 28BRwcElEX5ROsaznaWh8yVLF5u/ltucMRLa9vpufksRMXMiOFA+WSj1b4uIJFpRaXyKy
	 UvECAz0I15LYtIu+L1vFKDZtd0pysyFngSf9jKr1ne46YpmCPX+RSmqThonBTabJFuBPl
	 MYo+NTtqkX7I6XL4XZKbhhdJRJlzx4PxUopmwNEce+WGB92Az3ex3k1fuTbQBXev9Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qBT1l9LT;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F97606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--powenkao.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qBT1l9LT
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b930598cf0so1077449b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:23:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796797414; x=1797402214; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2yKDACMUU7aL60tAyy92GMTParolfD53p8K77X6dxE=;
        b=qBT1l9LTcoco24euzibDKCILwkzM2WcMCz1aNBMR3pAvo6Jf+q9B2uCxJoTST93tGD
         en441g6FA1lRhMH5c8+eCa9junsEfN0Rl/NkEU62ygOAXgkWJwuXcyk0zTpBfLQw9GKw
         AceDm7N7RJrpgxUFHvwKzZ7QLL6F0Z1ji6CNZ8zP9+E5uhjwOY4yXXY+7ehl+q2KQT5d
         v9LVNjBOCXfOZbszlxUruxCXgAMr2RvWyXoXnr7sSX/JycttjEKI74U0aUXjKMNrUP3f
         rc0L2Bz53zL9KtiVsiAkVtq2LSIagx+uTdOfRS2qWO8W/RdK9UE33N2uHDJH7RZ451zl
         FM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797414; x=1797402214;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z2yKDACMUU7aL60tAyy92GMTParolfD53p8K77X6dxE=;
        b=GNWbIc94fLKVZ+G6c1qEFCxkXwHWuyDnYoIfKwmN9Ho0lkg1VSbGWx/3BTGOtt03FQ
         tCevmOXXZ+ZvAEp0hZ8MkETX6GmSNy+YwXsa3qQZPrq5ulRE2DpsmyyQ+tHDFwtU+nva
         5D3WRNZoJj/bks9DQ0hou8mvF3dwVlDsXogU6en37HEskVG1K570rWhy5QJCs2LlO4yz
         ydh5bumn+X4w4IKEobZYJxllCPvPbxBY6xrLHet9u2yTrEWYRG0nBtNF1spfpPvbs1n4
         DeHhGqRINPYQy28/tjbGX8xTRHAuxyparCkUWFv6BopS/+1kcEWn2fh+/THQ0KHh3joj
         bYCg==
X-Forwarded-Encrypted: i=1; AL+hErGKeoCMCHLAmgiUP1SyaSfxn4F3JhX4IyIk6sWX8wVfwGBqdaP46onxi8lzEQyjijGjAzwbtVYRW4Uao5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/S+6FR5hp/3JGI5e2mXVw+P4O46b84b7RtWA2Mqz9sH7DiWsI
	Bp8EsyaI0di0ECmZ5onR/i4cGcM3bPCFnKyfT+2+GvYYx5Mhlnqycs0XP2F20R1yfew90h/kfGD
	wHvOLRkEyClEN3w==
X-Received: from pffk19.prod.google.com ([2002:aa7:88d3:0:b0:89d:3267:4348])
 (user=powenkao job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:22ca:b0:8b5:a10a:a3d8 with SMTP id d2e1a72fcca58-8e50059db7amr2000748b3a.53.1796797413573;
 Tue, 08 Dec 2026 22:23:33 -0800 (PST)
Date: Wed,  9 Dec 2026 14:22:55 +0800
In-Reply-To: <20261209062318.3749399-1-powenkao@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209062318.3749399-1-powenkao@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209062318.3749399-2-powenkao@google.com>
Subject: [PATCH v3 1/2] scsi: ufs: core: Factor out TX EQTR FOM measurement helper
From: Po-Wen Kao <powenkao@google.com>
To: linux-scsi@vger.kernel.org
Cc: Konstantin Vyshetsky <vkon@google.com>, Randall Huang <huangrandall@google.com>, 
	Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
	Bean Huo <beanhuo@micron.com>, Bean Huo <beanhuo@iokpp.de>, 
	Stanley Jhu <stanleyjhu@google.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Can Guo <can.guo@oss.qualcomm.com>, 
	Peter Wang <peter.wang@mediatek.com>, Kees Cook <kees+treewide@kernel.org>, 
	linux-kernel@vger.kernel.org, Brian Kao <powenkao@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Brian Kao <powenkao@google.com>

Move TX EQTR steps 3-5 (applying settings, triggering UIC TX EQTR, and
reading RX_FOM) out of the nested loop in __ufshcd_tx_eqtr() into a
dedicated ufshcd_measure_tx_eqtr_fom() helper.

This keeps __ufshcd_tx_eqtr() concise and prepares for repeating the
per-setting measurement sequence in a subsequent patch. No functional
change.

Signed-off-by: Brian Kao <powenkao@google.com>
---
 drivers/ufs/core/ufs-txeq.c | 76 ++++++++++++++++++++++++++-----------
 1 file changed, 54 insertions(+), 22 deletions(-)

diff --git a/drivers/ufs/core/ufs-txeq.c b/drivers/ufs/core/ufs-txeq.c
index 6192512e29de..35a0630afabb 100644
--- a/drivers/ufs/core/ufs-txeq.c
+++ b/drivers/ufs/core/ufs-txeq.c
@@ -1055,6 +1055,55 @@ ufshcd_update_tx_eq_params(struct ufshcd_tx_eq_params *params,
 	rec->last_record_index++;
 }
 
+/**
+ * ufshcd_measure_tx_eqtr_fom - Measure TX EQTR FOM for a TX EQ setting
+ * @hba: per adapter instance
+ * @pwr_mode: target power mode containing gear and rate information
+ * @preshoot: PreShoot setting value
+ * @deemphasis: DeEmphasis setting value
+ * @h_iter: host TX EQTR iterator data structure
+ * @d_iter: device TX EQTR iterator data structure
+ *
+ * Execute TX EQTR steps 3-5 (apply settings, trigger UIC TX EQTR, read RX_FOM)
+ * for the TX EQ setting in @h_iter and @d_iter.
+ *
+ * Return: 0 on success, non-zero error code otherwise
+ */
+static int ufshcd_measure_tx_eqtr_fom(struct ufs_hba *hba,
+				      struct ufs_pa_layer_attr *pwr_mode,
+				      u8 preshoot, u8 deemphasis,
+				      struct tx_eqtr_iter *h_iter,
+				      struct tx_eqtr_iter *d_iter)
+{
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
+		dev_err(hba->dev, "Failed to get RX_FOM: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 /**
  * __ufshcd_tx_eqtr - TX Equalization Training (EQTR) procedure
  * @hba: per adapter instance
@@ -1110,29 +1159,12 @@ static int __ufshcd_tx_eqtr(struct ufs_hba *hba,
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
+			ret = ufshcd_measure_tx_eqtr_fom(hba, pwr_mode,
+							 preshoot, deemphasis,
+							 &h_iter, &d_iter);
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

base-commit: 60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
-- 
2.56.1.987.g2ec0ab4260-goog

