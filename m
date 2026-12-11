Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005876;
	b=Fs06wEOcvonVgDrz8oZF6XYxfYh0g4ZVq2t/MW32U/EO0yUt6uwWQQBGqMAGZI1gvDDY
	 lEyov2rhpqRTnczR3hKawK4ZSU/N/kM3Dlb9G1OigwB6JjcsTkRLy4H3r/ZpN/5oNUQnz
	 1/Sc488YQ734jgKLkN16bQVHdj2JQ8vH1DyfdBOwW8JqgUeFFU59CjHSHk3diLobui1eI
	 NrCVczz7qO4SrYT86jbAce5RoH6g3DqkKhLIRp0bZxvM0plSe+qbsHPk4ne6sOeuhREDL
	 /60XLRkTnMYXQZK/5jv21WNJ5dCzxBbnKAp8AXrXnbX7Bo84rgDN2O8yGN9GPFdoIxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005876;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
	b=sCpMGA3YtrcZIAUxhuNUBE4M3PeeyqaJaKpUVqTolq+ef1zgXiM0KHz8AFrWDBh3HSSX
	 YQIsDCs0uTMfiv5zA8TFMCEkKDR8cq0zF/99ctnpBPH4juTdd1rd+F3Z4wmezMmTNQ5mO
	 EHWsVa0aMtGwJVp5o0azN8F1O4h5MbMGFeiiiBD1sBmALeiGPtOY04w7pR1Bbf8J/PSnQ
	 uwXDS+mfmEwTr3Mndn3nIK1bFiSZaQXOGGRwHZTq948TcAZUY1hLFgGAA65wSTmtOPki0
	 2x2NQJ775q5nj8/QFJOx+0oMFBMdKtGUz5qmMPMSD3mXknBEeD5m/DAec3MiX3t6QRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLfHUJV0;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A48606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A48606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLfHUJV0
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso9259415e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005874; x=1797610674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
        b=iLfHUJV0hJ3MAEy2y7hCChjek29BoXgmwuloshEn8TcydvvETZeXflid12nFXLyZU3
         uAc44/QLZ8WwbuK7+/+2IgFoe5z43mEkr48RXJNgr1JQcmv5m7q/Q6vQfsxOEBE74DNO
         7CHEvfe6P+I4riLosCi14uiIMYzo+bMVYPEWqXRT0k9tkyXlXjd+toVL+7qbhHHYHJbW
         H43DWEwAsVaU2uvjcW2ogDOl7u2kCXeK0Kei7h/hpkRw8EL2WkfZS9mxj2by4fPjVfnl
         OTp37DZ0iUDkdGUFUmu3eAjNVH39moDXEIX6Cgin5vQsGppZgnOIdFnDP0usKwuhK0Hy
         1fEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005874; x=1797610674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vjDAh0MDBzgrC5Mx/ubftTT2DfOpPeufE8+QHWDyV+A=;
        b=V9EHrRBxt42yjZ1/txzEYEMymisnkjov+EzV0pSwZ2NxEoIJk//tbIZR6RPyzlmvfM
         LKnAJWiSnaq81dH2m2nr9LqanAhpUWSSiSYjytDI2PleeHpNG6T/MfGybkiGN1meMJVE
         LNLiiUlO7SIdJV6kXoxQGYCAdc08g1e5QZl81w3X2QV5KgcPZli0jQJg9iXQWNT693AG
         jRi7Dez2gPSdjTWTKW3lOGhBSd0dLCe9BU1/eEuuLATAaIJWLr43APsdrYNee82Ko4y0
         xdtefXd1FbDz227U+W6pgW2JA9nKjry7S9cM1xcf+HWZgMGBjkJAOnmiHkd44noRHENW
         B2lA==
X-Forwarded-Encrypted: i=1; AL+hErEYVCS1U0A4TkkNGxN6YmE7T/2pzLg8OGbgUAJykGAqVwA6FmQvM4XziVpW/NwOWHoklmdjWnHWVJjULUM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jnaAQNC5U6Ab4y9wtlaAgDZ/o0wMwJB1lRTSxXYZtkJCztxq+
	EK5BQlWyNUvk1I9soU8ldectCEBR+mx7sTHHNS2xDjlCRJwQYn8XkCnO
X-Gm-Gg: AZFdTZdY0dbFQoqAfM9M8oICszN+JWRJ0mnBa12dmz2oXdCmPed3svwAb5Dusf0kxVV
	a2Dc0xJUltS89bMY+RgmF1HBaH9UEBLuxfwSgvdTon05t0s8exgQ1IcnAlEkxlY2QdqXpu9sZkE
	1RA9wa4D863JLbp+XPZjEGHr3PClxegaSqnbm5Sef+n67AW1+psWqubvya//mY+aRdaLAeeBknj
	q2zAa0S8q0T8V5m0dKuHmRQqoR+TJCsvSL7UFrCSiecCzHvh3CJ1ivKAFMaXdRoLPlbtyQQU19y
	qhLOoSdGDr8BsFiANIfpDEbzVVrs0gbimvFod1UbAMvJzUhqW5vYfqbR7DnGGPP1mkDaCwRxKZl
	odL1Pt6h+hiMB4/1zziG+f8r8dhEWOI7Ht5ChRnBKobXDyecyMOri4sogQDpkCQqMNcVCPhphaX
	mBz9cZVEq8aynRz0t39k/EbuyGPGyzIrzBnQlRX7YNcC+Bp7Xn4nD8Q/tyMGRSEENwFAfHVdrz2
	tdU1GWOocJoCwf6HRpt59QOKc+n2+wcnd9v+kFQ5a92UsA7arohT3afnBOM3dZ+pQPGC96sT+rv
	ltFov4h13a6kChJ6UG7lvf4JqhG73+575QZaHV06M3YXpBJn12QazJizYSIeI2ujYXX9nAnepg=
	=
X-Received: by 2002:a05:600c:8b78:b0:4bc:21ce:1668 with SMTP id 5b1f17b1804b1-4bc27bf11bfmr63045125e9.35.1797005874048;
        Fri, 11 Dec 2026 08:17:54 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774ab3sm60761565e9.4.2026.12.11.08.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:53 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/7] usb: typec: ucsi: glink: Handle a restart of the remote before the work runs
Date: Fri, 11 Dec 2026 18:16:04 +0200
Message-ID: <20261211161608.1773-4-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <20261211161608.1773-1-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When the remote service goes down and comes back up before
register_work runs, the work sees the service running and UCSI already
registered, and does nothing, leaving the restarted firmware
uninitialized.

Record that the service went down so register_work unregisters and
registers UCSI anew. Re-read the service state and clear pd_restarted
after ucsi_unregister(), and only mark UCSI registered if
ucsi_register() succeeds.

Fixes: 11bb2ffb6793 ("usb: typec: ucsi: Move unregister out of atomic section")
Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_glink.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_glink.c b/drivers/usb/typec/ucsi/ucsi_glink.c
index 2696e0b978f6..74b7babe5d73 100644
--- a/drivers/usb/typec/ucsi/ucsi_glink.c
+++ b/drivers/usb/typec/ucsi/ucsi_glink.c
@@ -77,6 +77,7 @@ struct pmic_glink_ucsi {
 	spinlock_t state_lock;
 	bool ucsi_registered;
 	bool pd_running;
+	bool pd_restarted;
 
 	u8 read_buf[UCSI_BUF_V2_SIZE];
 };
@@ -313,19 +314,33 @@ static void pmic_glink_ucsi_notify(struct work_struct *work)
 static void pmic_glink_ucsi_register(struct work_struct *work)
 {
 	struct pmic_glink_ucsi *ucsi = container_of(work, struct pmic_glink_ucsi, register_work);
+	bool pd_running, pd_restarted;
 	unsigned long flags;
-	bool pd_running;
+	int ret;
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	pd_running = ucsi->pd_running;
+	pd_restarted = ucsi->pd_restarted;
+	ucsi->pd_restarted = false;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 
-	if (!ucsi->ucsi_registered && pd_running) {
-		ucsi_register(ucsi->ucsi);
-		ucsi->ucsi_registered = true;
-	} else if (ucsi->ucsi_registered && !pd_running) {
+	if (ucsi->ucsi_registered && (pd_restarted || !pd_running)) {
 		ucsi_unregister(ucsi->ucsi);
 		ucsi->ucsi_registered = false;
+
+		/* The service may have changed state in the meantime */
+		spin_lock_irqsave(&ucsi->state_lock, flags);
+		pd_running = ucsi->pd_running;
+		ucsi->pd_restarted = false;
+		spin_unlock_irqrestore(&ucsi->state_lock, flags);
+	}
+
+	if (!ucsi->ucsi_registered && pd_running) {
+		ret = ucsi_register(ucsi->ucsi);
+		if (ret)
+			dev_err(ucsi->dev, "failed to register UCSI: %d\n", ret);
+		else
+			ucsi->ucsi_registered = true;
 	}
 }
 
@@ -354,6 +369,8 @@ static void pmic_glink_ucsi_pdr_notify(void *priv, int state)
 
 	spin_lock_irqsave(&ucsi->state_lock, flags);
 	ucsi->pd_running = (state == SERVREG_SERVICE_STATE_UP);
+	if (!ucsi->pd_running)
+		ucsi->pd_restarted = true;
 	spin_unlock_irqrestore(&ucsi->state_lock, flags);
 	schedule_work(&ucsi->register_work);
 }
-- 
2.43.0

