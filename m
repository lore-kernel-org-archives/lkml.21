Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720118;
	b=Q5wtVR9bEsHoeizCEwsyTTK3rEYxU8HTCH0CiM1WAPGJy5bu9gieVqXOdbRVsEijBSSB
	 shNK8Ia3jcfGCZ0qha3IqVtFmR7nPEcVlaUOeBxeH8qWjtcp8Rm+MAT96zTASPvNIXjV+
	 4+XGlZGBWld2HKlfFFrEM/SUwvZH00uoLJlgiIOgoOh5rlrCJvtMM1EPsFU3MghNnIQfS
	 hjA6M9bIiyIURpM8/Gv9AZjlH1MTwbBtZ8ENapf2tlfzg4aXerd/TMTJnT+aZ6Y1Utnvh
	 IJqjW+3NgcUIyz4arnKKJIp1kWcObdipDJ4hTBHXQ47NT6KQIalP/GF3M+1qyz3uG+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
	b=L+zYUXUmFvkA6DKoD1sIXRmTqLgte6dyLmtJPkbBCX8xUbKAk6YyPdLQyUZ5o+48lvPx
	 cAgAUKzHd6W+e1xaows2ZKMQ3Miy6JXWNIkLeWGi8l7C3Nx//EyZC9Gq2Vdxy3yIHCSBW
	 ITZDbsI5/F48qSF897EnOTKRw5VJGjldDqaigWe/P728B/xI+9iXx0XgwcBzG7D9ve9Fi
	 31opPyTpzdQ0+VJXjlCWxF2XGvwZBIj1OCKqqAGjCifNw3ADk+ALpjpwejOif4r4Q/yeE
	 x0JqPkJT5+lSHXfJep+9x2YLM3MKN3l6X/pOsDfzMEx4tnHQULcUNPIbkRzqlqkY6wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHU4Fpbq;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DFA8606A6BF
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DFA8606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kHU4Fpbq
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-580417d2c44so1921190b6e.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720117; x=1798324917; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
        b=kHU4FpbqNBjfbgXToQWEqr2r8/HyU3vFgoEz+26jzNysouPwjQfE0DkEVTd+0qbsGt
         dtlHl6ROWLQRMbJOz49SnPVKCKjl2eScI9oDjF+6wKcO+BeLUAU/VsmGbzAYT/VzbEH1
         BrQgIQZKHu3SqCRrpyOKA3IvxFGdM9uXjynKhi1UPtR4w8bwYpU74lRTfXH8ZDn/Gl39
         LePFukkgPrzFOWZKagWFUoigCAqoKw28dbSAjXn4tKmQXUrKAewkWrC7vuPGebYoX9T+
         io9HcffUtRObPV+t6FFCciCWshQ+A2VIOL5YmbIQ5irouFgN2xuW8lpwFUetegLOGohB
         MwSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720117; x=1798324917;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
        b=xBDVd4XwYfdjUK97YhpDL2qfX/AxiaBm42buPMxE0iENQuKzQxjyNNTt7ln3c8z+Th
         5NRrrukZ26OStca7igxpiQYAQvzc6/EfDvAsVbHlp7+WVKFcQ+JCWVoDWpB4IJf35BMR
         b+EGK+wQ3dxVrFMcIgqE/iErNdXuHExEGBtaKdgOby8Mtr2H/WYCOFvFOWwdZ6N+BJvC
         m2+ELfcoMfyRfKbHC10x0rduebhstnir8hupubz1ZP6yGueKgoOTcbriG747guaKG1A1
         gVWJxA1e46MQzV2iPC+fmr9uImOZhaPxkRxkph+eJVSkyaWgX4bLPbrPjjo3cPENhbN5
         V9sw==
X-Forwarded-Encrypted: i=1; AL+hErGKeG0DwzRUwfpkXHO6RloE0GRdAfdIFU3zF3ndikh01WbNOUDV5NQDNsImN71Z6ti+LE+Nc25Y6dizjtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5W6m4pWRZo6N1/HFPsRzULK0dEg5sBFZwhEOCPVWFAq5sa27/
	LkET9TpeArx/y3qVFY6HqX7JhSnd17DFYId1PtVUPkcAYUfQiWDU/S5W
X-Gm-Gg: AZFdTZevcbY71ZqT39wS+tvO2RJSrh4bDzBo00mPSgFwv4zRgfzjRy4uOa43nn5oIkO
	Q54arSmV2ydV1IvflfDmAOckINEAlTrb5ZaziTxnOdciL5vQwvXQvEZ388mRRflL1eRmmB0a1cG
	1Edc4rcqDjKV6AWscM/Mqc5C0LW61HL6TuFUSh38fRDbP1jcCtOtqzyxhX0NjZfheKhykdpOTsK
	UJ8vNgtVSXUrn9KhzCbbJd3RVq7HTz2ELpnWrMK48PZpk3vK69YWzI1zywYPBrXKu5VEtzqA4xX
	Si1PwhkY8bmz152xIrM66KNIVF/o1OD5gpal3qccmapH7ambmlNtcDHFs21rGsmykkZAnfw+tEl
	NcL1el5HEOPJPpzZtZKUgThkLBMgvju75YRMQp87cZ7fdoUO4Sv3OqIoKDtF1h2nJNw7ExWPnwX
	T5m0jmIPjxo8aSpcO7Oubr1tYpeRxArFfDRf0QSnxmlL4d0/Xs4ogbZr5dAnr1UbNM419b9np0C
	Zv/Gi3aRaY8sQDs92C4WOsoyB6ra4+VjuG1iJ3fH2ayK6Gtm0E4H6heYH5X7zFR6RMGK+bO8pzo
	lGzk6Z35CDmRpoEYpLNlYGAxDCY4stlr4/TqVSBD/EE4oFeiwUfNnrm84G7BIOE26YQWJ4Pv0Sa
	NmQIfvyVK8m+qjKTjLLVluPo0nicU1HHiN+BffpCfqrSqKdZSG4bHVur7NKGEyE9kWVjnAT0ENG
	g0kbAVGEB4gTVrQ+rRtRwzbjGmqtgoniOGynxJgMwfagYqZKQtay4tVLR8qBPvO/7zIXK3BrG5y
	gxiymsldQrJohM83O1sXyfFe+k=
X-Received: by 2002:a05:6808:17aa:b0:580:4f2b:c466 with SMTP id 5614622812f47-58541f97903mr2286941b6e.26.1797720116999;
        Sat, 19 Dec 2026 14:41:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:40 -0700
Subject: [PATCH v5 09/25] HSI: omap-ssi: Resume only ports quiesced for a
 clock change
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-9-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Sebastian Reichel <sre@kernel.org>, Pavel Machek <pavel@ucw.cz>
X-Mailer: b4 0.17-dev

When a functional clock change is vetoed, SSI programs the transmit
divisor for the proposed rate even though the clock kept its old rate.
If a preceding notifier stopped PRE, SSI also enables wake IRQs it
never disabled and takes ports out of their idle pin state.

Update the cached rate and port divisors on POST only. Track which
clock change put each port into its idle state, so only its completion
restores the pins and wake IRQ. A standalone POST still updates the
divisors to reflect the actual rate.

Fixes: 4bcf7414528a ("HSI: omap-ssi: add clk change support")
Cc: Sebastian Reichel <sre@kernel.org>
Cc: Pavel Machek <pavel@ucw.cz>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/hsi/controllers/omap_ssi.h      |  3 +++
 drivers/hsi/controllers/omap_ssi_core.c | 32 ++++++++++++++++++--------------
 2 files changed, 21 insertions(+), 14 deletions(-)

diff --git a/drivers/hsi/controllers/omap_ssi.h b/drivers/hsi/controllers/omap_ssi.h
index c72f74b5bb42..f851becdbf86 100644
--- a/drivers/hsi/controllers/omap_ssi.h
+++ b/drivers/hsi/controllers/omap_ssi.h
@@ -10,6 +10,7 @@
 #ifndef __LINUX_HSI_OMAP_SSI_H__
 #define __LINUX_HSI_OMAP_SSI_H__
 
+#include <linux/clk.h>
 #include <linux/device.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
@@ -64,6 +65,7 @@ struct omap_ssm_ctx {
  * @errqueue_work: Delayed Work for failed messages
  * @irq: IRQ number
  * @wake_irq: IRQ number for incoming wake line (-1 if none)
+ * @fck_guard: functional clock change that quiesced this port
  * @wake_gpio: GPIO number for incoming wake line (-1 if none)
  * @flags: flags to keep track of states
  * @wk_refcount: Reference count for output wake line
@@ -89,6 +91,7 @@ struct omap_ssi_port {
 	struct delayed_work	errqueue_work;
 	unsigned int		irq;
 	int			wake_irq;
+	struct clk_notifier_guard fck_guard;
 	struct gpio_desc	*wake_gpio;
 	bool			wktest:1; /* FIXME: HACK to be removed */
 	unsigned long		flags;
diff --git a/drivers/hsi/controllers/omap_ssi_core.c b/drivers/hsi/controllers/omap_ssi_core.c
index d0269793d262..3ec1cef2e874 100644
--- a/drivers/hsi/controllers/omap_ssi_core.c
+++ b/drivers/hsi/controllers/omap_ssi_core.c
@@ -278,6 +278,9 @@ static int ssi_clk_event(struct notifier_block *nb, unsigned long event,
 			if (!omap_port)
 				continue;
 
+			if (!clk_notifier_prepare(&omap_port->fck_guard, clk_data))
+				return NOTIFY_BAD;
+
 			/* Workaround for SWBREAK + CAwake down race in CMT */
 			disable_irq(omap_port->wake_irq);
 
@@ -286,31 +289,32 @@ static int ssi_clk_event(struct notifier_block *nb, unsigned long event,
 			udelay(1); /* wait for racing frames */
 		}
 
-		break;
+		return NOTIFY_DONE;
 	case ABORT_RATE_CHANGE:
 		dev_dbg(&ssi->device, "abort rate change\n");
-		fallthrough;
+		break;
 	case POST_RATE_CHANGE:
 		dev_dbg(&ssi->device, "post rate change (%lu -> %lu)\n",
 			clk_data->old_rate, clk_data->new_rate);
 		omap_ssi->fck_rate = DIV_ROUND_CLOSEST(clk_data->new_rate, 1000); /* kHz */
+		break;
+	default:
+		return NOTIFY_DONE;
+	}
 
-		for (i = 0; i < ssi->num_ports; i++) {
-			omap_port = omap_ssi->port[i];
-
-			if (!omap_port)
-				continue;
+	for (i = 0; i < ssi->num_ports; i++) {
+		omap_port = omap_ssi->port[i];
+		if (!omap_port)
+			continue;
 
+		if (event == POST_RATE_CHANGE)
 			omap_ssi_port_update_fclk(ssi, omap_port);
 
-			/* resume ssi communication */
-			pinctrl_pm_select_default_state(omap_port->pdev);
-			enable_irq(omap_port->wake_irq);
-		}
+		if (!clk_notifier_complete(&omap_port->fck_guard, clk_data))
+			continue;
 
-		break;
-	default:
-		break;
+		pinctrl_pm_select_default_state(omap_port->pdev);
+		enable_irq(omap_port->wake_irq);
 	}
 
 	return NOTIFY_DONE;

-- 
2.53.0

