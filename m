Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108782;
	b=z44JQNz2HrVXK3HZhwk/ni7UvSmNsRgrGOs49y9/r9d/MvhCt1IoOWoOY/xsiHqPyqR8
	 d1bf4BxtNY19SB7qsFHBCmSyFBTOGA7nvhu2dIGY1kfAU4LoNVF3hprlzRWhHKXzjKOkt
	 RZJsFyhd7Y62idZ2AeQ9IzQdTHdGwhVZIPANqxPTM4XnscvoMsuqAdPK1aq1TU4ysUezs
	 Vu9NKjMDNEx4s8TcRwGW84Oioyke1JVDMsZCo0rtZGOLjZ+gSfAZbBdm0jmfEqg268X6C
	 RIVLDo+5NHAJYp8RxOj2WzTNNMoceIyceQWbYZd08VbwsDOyGvOnpGoXd8xQIKkoFXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kBiVILR3zfk8hHJgXeVO5XuqPdm9BIBnER2z36YMGBA=;
	b=UW7GdT5OGJqy2IPwoXFmulc3esiPlYdmOr2QckcLFTIbRIhRoaIdOWwCFKAosesjl7gd
	 LFkSfUmSNIYefGRi58+Pz59p3gp/00BAa6M4X8ddKUPr+ks9ljkubxUBe2gHOwjgPw44F
	 SGHD1CKWwpM5XTMo58UICiS8oIzKvOUDLhfWtkIo9adHtsJL9JQr7MgBUuWELLXFcfs5F
	 1xq5864JAD4YTGKfe5L0M2hdGEUMF4H9oyHt74P1Xgdi7Q/F+Z7EfwdTZ0U2tUnjfR63n
	 rQrceZaLZcP63O9dbD5pJmg1vA+okl/dcqhEwl7c4CbBKzBqsN/3+uB004qP8SXc8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dram6Xgc;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA3B606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AA3B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dram6Xgc
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so4181557c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:06:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796108781; x=1796713581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kBiVILR3zfk8hHJgXeVO5XuqPdm9BIBnER2z36YMGBA=;
        b=dram6XgcYsa7by1MsxVZwc11Nf5xk4VGv9imzQiK406CrCIzXJXB6HAKKMs4SMj6n2
         rXwXf5CAzPrY8aUfyDHTmHHQm5X/Ki0BFjW4c1LCNE1L0stE2fuGtCjRzu7UwY9SHGHC
         dACLswKlc7gTb4yJbRa2R5jkVn0F5z4cghrZJ8m5hXBfJUgV0GuG0NB1kuwSIpH/6Wle
         oXTWq323xmyHUl4gw8cHGPnHIv9Sdj9vY1mkb/WACgc5sGaQ2am5DVyQ/xcw+I53ysXG
         8F9nU0vkRvaYXATCMmyPeL365qLp24f4JNIvnQ1NH+PbxdADCx/r4fwc4+qTFm4ypyVP
         RgBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108781; x=1796713581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kBiVILR3zfk8hHJgXeVO5XuqPdm9BIBnER2z36YMGBA=;
        b=UY60XS7jqdCrhEoHBS4pqlXlrflXq+rDDDNmtLWUeqX3hpcH5ODR070XQKw038HWQS
         gkMRY6qzzY2oL+Si8y+itjB8CBtemf+ybw4GRNM55D0ms64WjHydEouJTtZ9s1wsWMVm
         8nIiT/CKYehH8Y3PjtXwsi57Bier70+mjPbFWaLU3YNJ9S54KbqYASSDDJVbA7f90OMu
         pciCA0AFJHBf8Df6S9o9W9qeeci4Rdypqnz6TXEz9Mwe7G7j36z7QsSh3Uah9NToEZiV
         QLr82YeA0sYf1PBQreqUOXMLf/liGC5xkpIba7906a5eMfJAc6MeVRAfQ01g1G9Rde8x
         l0vg==
X-Forwarded-Encrypted: i=1; AL+hErGrNa06ADYAPpLCFeaRVdnyRfvPlBCskrMxW/kTltJ68cK/MDtAnXljE4IWR04wq+RsRzWYncDmyQV0Lo4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Va7AjJhqmQdJno0yNkzMtv77ahiVkk6bztBSMGvsTxta1k/JC
	wk96S1Gh57hLZJTAOL5pnpygN381eb+bTmKr7YhUR0BFl7CozP0+GnpD
X-Gm-Gg: AZFdTZelrTRwnmcCgfcFFbIThXK3Tv/PiT1iRMIxJ12f7jYiq5M4OGpMH8yeQpUXUBs
	lgy8pkghEDt4oipcx2qFMzOBV3mSZavq77amqMt5m2g3QjLlIKgONX7kQ/SfZG7F+Ojug+iiZYD
	VgBBUL+zub3KPf2Yzwcdr8CJTI+dz0nnARfnWlieRbOsS3g46w9ZDb3JGAxqszImaj2ee8XjUyi
	XK1AVe/gCbMiLFFMD4Vq1eKNrAG4+duJzpkzMaAvUuqPNs0R8x1e8iCv0DmbFA1HSoEaGzPuoTK
	zNjaxr1NQkTnvupQETwrUpKXdhD755T/015ioAjAnjXi925KwwBv9MJNURriHg1XI/aS8GdHO5j
	McEUdo1D6dW0ZYDHsw+vooM1DsA/IxgghCS7gvLYBJ+PMGGOUGY4qoKuIlRh9wD26UqzuGH3HXH
	73bIGWwU5uom9b4XzT+X0dDuwh1egK7NTJ3lhKD7SeKN10/J770yIeawfhQh7qnsyB4tdIau8x2
	se1oAvTAug21VBnLv1MqEgpFVuG70MlmTeQX5n2o2sf9SQK/65brlmTE8EheSax01qEd+jzOEcE
	W6HLsUpfKGEoCx0oD/SE7J+tBUlrZfk4I+nLUS1ESV9OHW0Wr0O+l+idzOXf4TEbVXxY/yV5seZ
	t6Zst5JMO/+WBdMRNpw0MZVA/cq96bGjbHvm1UpgymRaz3w==
X-Received: by 2002:a05:7022:4181:b0:1b0:4272:4282 with SMTP id a92af1059eb24-1b5568ba440mr53662789c88.17.1796108781000;
        Mon, 30 Nov 2026 23:06:21 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556847fdasm92451273c88.13.2026.11.30.23.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:06:20 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>,
	Dan Carpenter <error27@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
Date: Tue,  1 Dec 2026 15:06:15 +0800
Message-Id: <20261201070615.3115855-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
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

qcom_labibb_setup_ocp_irq() currently requests the over-current IRQ and
sets vreg->ocp_irq_done before calling qcom_labibb_ocp_hw_enable(), so a
hardware enable failure leaves the IRQ registered for the devres action
to release later.  That triggers a Smatch warning on the error path and
also allows a repeated call to qcom_labibb_set_ocp() (when
vreg->ocp_irq_done is already true) to call qcom_labibb_ocp_hw_enable()
again while ocp_recovery_work is managing an active OCP event.

Request the IRQ with IRQF_NO_AUTOEN so the handler cannot run before the
hardware source is enabled, log a warning if the best-effort
qcom_labibb_ocp_hw_disable() rollback fails, free the IRQ locally when
qcom_labibb_ocp_hw_enable() fails, and enable the IRQ only once setup
succeeds.  Return early when vreg->ocp_irq_done is already set so
repeated constraint setup does not race with ocp_recovery_work.

Fixes: d23ba232a8fe ("regulator: qcom-labibb: stop the recovery workers on teardown")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/20261125184601.R647t8Sj-lkp@intel.com/
Suggested-by: Dan Carpenter <error27@gmail.com>
Link: https://lore.kernel.org/r/awkf4CNhSPz-lcEk@stanley.mountain/
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Based on broonie/regulator.git for-7.5 (21cff6dd85cb).

I don't have physical PMI8998 hardware, so I exercised this in QEMU
(x86_64, KASAN + PROVE_LOCKING) with a small test module driving the
driver against a simulated SPMI regmap and virtual IRQ chip: covering
request_threaded_irq() failure and retry, LATCHED_CLR / INT_EN_SET
enable failures with local free_irq() rollback, repeated set_ocp()
calls while ocp_recovery_work is active, unbind with recovery work
pending, and simultaneous INT_EN_SET + INT_EN_CLR failures (where
software logs the warning and frees the IRQ cleanly, though if
INT_EN_CLR itself fails software cannot guarantee the PMIC hardware
interrupt source was silenced).  Also build-tested on x86_64 and arm64
with W=1.

AI assistance: Claude (Anthropic) helped with the analysis, the QEMU
test module, and drafting the patch and changelog.  I reviewed the
code paths, IRQ-depth invariants, test logs, and final patch myself.

 drivers/regulator/qcom-labibb-regulator.c | 79 ++++++++++++-----------
 1 file changed, 43 insertions(+), 36 deletions(-)

diff --git a/drivers/regulator/qcom-labibb-regulator.c b/drivers/regulator/qcom-labibb-regulator.c
index 8dc0c0c..1613be7 100644
--- a/drivers/regulator/qcom-labibb-regulator.c
+++ b/drivers/regulator/qcom-labibb-regulator.c
@@ -392,56 +392,63 @@ static void qcom_labibb_stop_works(void *data)
  */
 static int qcom_labibb_setup_ocp_irq(struct labibb_regulator *vreg)
 {
-	u32 irq_flags = IRQF_ONESHOT;
-	int ret;
+	u32 irq_flags = IRQF_ONESHOT | IRQF_NO_AUTOEN;
+	int ret, cleanup_ret;
 
 	lockdep_assert_held(&vreg->ocp_lock);
 
 	if (vreg->shutting_down)
 		return -ESHUTDOWN;
 
-	if (!vreg->ocp_requested)
+	if (!vreg->ocp_requested || vreg->ocp_irq_done)
 		return 0;
 
-	if (!vreg->ocp_irq_done) {
-		/* IRQ polarities - LAB: trigger-low, IBB: trigger-high */
-		switch (vreg->type) {
-		case QCOM_LAB_TYPE:
-			irq_flags |= IRQF_TRIGGER_LOW;
-			break;
-		case QCOM_IBB_TYPE:
-			irq_flags |= IRQF_TRIGGER_HIGH;
-			break;
-		default:
-			return -EINVAL;
-		}
-
-		/*
-		 * The interrupt is owned and released by the cleanup
-		 * action, so its name has to outlive the interrupt:
-		 * devres would release a name allocated here before the
-		 * action runs, while vreg->desc.name is owned by the
-		 * driver data.
-		 */
-		ret = request_threaded_irq(vreg->ocp_irq, NULL,
-					   qcom_labibb_ocp_isr, irq_flags,
-					   vreg->desc.name, vreg);
-		if (ret)
-			return ret;
-
-		vreg->ocp_irq_done = true;
+	/* IRQ polarities - LAB: trigger-low, IBB: trigger-high */
+	switch (vreg->type) {
+	case QCOM_LAB_TYPE:
+		irq_flags |= IRQF_TRIGGER_LOW;
+		break;
+	case QCOM_IBB_TYPE:
+		irq_flags |= IRQF_TRIGGER_HIGH;
+		break;
+	default:
+		return -EINVAL;
 	}
 
 	/*
-	 * Enable the hardware source only once a handler exists, and turn
-	 * it back off if that failed, so that a later attempt can retry
-	 * without leaving the source enabled on its own.
+	 * The interrupt is owned and released by the cleanup action, so
+	 * its name has to outlive the interrupt: devres would release a
+	 * name allocated here before the action runs, while
+	 * vreg->desc.name is owned by the driver data.
+	 *
+	 * Request with IRQF_NO_AUTOEN so the handler cannot run before
+	 * the hardware source is enabled, allowing local free_irq() on
+	 * hardware enable failure without racing with the ISR or worker.
 	 */
-	ret = qcom_labibb_ocp_hw_enable(vreg->rdev);
+	ret = request_threaded_irq(vreg->ocp_irq, NULL,
+				   qcom_labibb_ocp_isr, irq_flags,
+				   vreg->desc.name, vreg);
 	if (ret)
-		qcom_labibb_ocp_hw_disable(vreg->rdev);
+		return ret;
 
-	return ret;
+	/*
+	 * Best-effort hardware disable on failure: a failed regmap write
+	 * does not guarantee the hardware state remained unchanged.
+	 */
+	ret = qcom_labibb_ocp_hw_enable(vreg->rdev);
+	if (ret) {
+		cleanup_ret = qcom_labibb_ocp_hw_disable(vreg->rdev);
+		if (cleanup_ret)
+			dev_warn(vreg->dev,
+				 "Failed to disable OCP IRQ source: %d\n",
+				 cleanup_ret);
+		free_irq(vreg->ocp_irq, vreg);
+		return ret;
+	}
+
+	vreg->ocp_irq_done = true;
+	enable_irq(vreg->ocp_irq);
+	return 0;
 }
 
 static int qcom_labibb_set_ocp(struct regulator_dev *rdev, int lim,
-- 
2.43.0

