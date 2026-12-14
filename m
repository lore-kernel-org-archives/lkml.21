Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214660;
	b=BzZB8POzTVGS59DphpqWWpfU61NZjtYAxLBuRmr0XDkW7p0i+zftB4Gn4J+DmBFfRdqL
	 wMFsdmEmSoTYiUmlIfKGMOLNObFLkgW20re2WChUftFZ+fYnSeYvmwggl9ZfDBMuoznqu
	 OeYAdcl911YFs7gU2CDSnckKe5l20GpWSDwzEn33aIbsz9yYMRIDbHVBZxMi7oYJEvb+d
	 hg8v6sdBsmaL+n8uv4h23J/DgFDkIKBbxMrGAnYkNkXosXNYQFu+BpFJRk2YASFESOI3W
	 1sU/t9ATWFwsGoXRxBCno3Lvu7GCkg3O1XCRqnSr2F1VGf+bZtGoBvBvNDeu4AsMrmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
	b=FsBypgu44UF/rilng/hKfwX62W7yppM4yNivP1z/1xBjdl92ypFCTSiYaVnv0N6nG+VU
	 UAO+zrTYambZEGepAVzW7DyEVvIS3rSDlJ52fvyFJsWoxCmjMG3tP+ROiu/9o+W1PF2c4
	 CLoFFbVbVuFmNc9FwSZiopp5t5cRnYV62zx6n/oJq8ZsIg8gGiA/WxVRFh97fQcXHMEp8
	 +ZG2EhkLdJrJtP8r8RRbWdtqZYYeodfe7hODdbbV4Fx7B+nyxz68RivtgGUW0jR3m3ERh
	 GN17R0CrSMjoGeft6zvxmowCg2WEsc8+OQoiMoDo7UXzY9qv6NoeoqGx/QzY9coe2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm3rdU1b;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05104606A693
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05104606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hm3rdU1b
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-53dda625f63so1950443b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214659; x=1797819459; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
        b=Hm3rdU1bzSW7wchHLFtD+7NizMVqZPKH/COvD9DUhdi59SlpCtQB1fK3NKVAGA74KE
         XztbjqpwaaWr1U7UPKnJfB/mLsF7J+HDy6IEscySjqKF0qVOWbci0vrc5G4V+0F3D8bD
         lWIQK899xRTssawZhawpjaVs0YhBD0jQq70thU0hrjCPv70mbIKcGCzCumxHGCT64UFO
         tTzih1yRYC4R4aZWAwHIkyDnSZp1b7NG7pnRZqBUxvjcsYw3nAGjKj/LtSA78bG80ybp
         ONpNn33EbbI/iNvjjytN4UX3b3vRbjQ48UOodwLPRD/afM4RqXBcsNfM8/vhL+2DwxLH
         GWtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214659; x=1797819459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=++hLLOhNP34nScjgcPNNJ4jujvZU6qFOsfQkkWS9TzY=;
        b=QtnYtt8Xgc7rEWi6zWn2qM5pofy/41oX2WlKtdXTE3TqiSa9YNkj/sKDRzkdjU+qSz
         zDE3I2E1DMiyTGjxY3/BOw/wNr7wNa6IpuhlfmRSe5yDDllnphmWopmv1Cv+5dk4ywHI
         a/Z3Qd3r+hS5KgM4pikokF2/InHE1pKpZNfIo6B1CA0ajw7CCCRQ/KlH711cKNlUfMXC
         Wv+h5Sr1aD7ibUyK98qi1xJacRuew5NksKDARB0GqGqpKBB23g7k1rY88LYKlHIP/h9P
         jb8q5fHul5KKoZnB/Qulm1ErM2EHjmXVFFcghATy5dNc0a3qOZuqEXo8YvAh3H+fG+Uz
         AJFQ==
X-Forwarded-Encrypted: i=1; AL+hErGgBDgeEnAW1TUznbER0+HextI8e3b35PtIz9FyhfP+DeaVyeNsLzyW0OyW1OlY+krr8LJ/AggqrX3hJMQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zyz4ldixHQ3rfmvDaksVN7wAAnW99JaRUfMCbwYYgV6NTChnU
	kb82X3gqqpktRGty1KGFOAWRzlZ/FkAiABU5CdD/O5pABzNIyDRMNfTB
X-Gm-Gg: AZFdTZdkrsEYk6osRkztoa4F88uus3zboDnxai8w2TI8/BfRZDCtHkj+iYGS/jOIbtk
	ld/4FWKkNVCF9FI4OTR09S4FqeC0Rya94ihNx6mYRIHaRh2Z7PB+piP4Shx0h1XazTCTI5JkFW3
	9IQS8jxKehiBWcfEwXaV4ME39uC90eZF4UHnqdiGqgtK2EysAi3dVvVPcDUXrwFALbjlUH7Hx1v
	C2HVURYx4LV/Quxrf5Nn2j+zA+jEnx7hNQRHd0UzruupPvMDAUh0zur0XdnVIItl64U4Vo9bjo3
	VKLlrxZbfwMdYKpDtuWTaZ8gb2Aqx/kwAn17PI+PXTo2O046JBLj2pcLKnAL5NUgSX+qJ2ndmBk
	QnbF/RA9DUVFRBD2JKCk4QCZKwahbDaELPf2I8pdv4ifsHVIGoPQ8iookA2aZTEUSFEHjkAC+gl
	qB6YD2fUr1D5eIPBQNpgeOBOCpYv5Y4BYtayUcOjsN2i68tiYpVIZNEGTqrwCwUjAd+eSY7hxBX
	2m+Dy4puHCyrdghOr79HPAh9Dc7RkVuIrIz0JCVYc0D/OkKLGgw/YX8NkKc38/ddsOzqxc8VV0u
	+YHqNRPT9y7/NBeacDSxJZGVjOXAkvxQJBwxQM+ntcVje4OVBJ+fF7ua3ztb7H74CoUMABf7qtR
	cL1MHtsiPDawMicEGF7ZsR7F4/9vVyXshp7j55nJboKLo1rlg2A0K9yM7Ba79j192N2Kp723o2T
	Lr/5HLC5E9VhjxDPXkj7QMy62Rqz3K/Us9jzFm8JC3oTWXrL2o3eE9hAlV91WIJPCDhAhtJv3HY
	S0=
X-Received: by 2002:a05:6808:6c8c:b0:57f:8780:9cf6 with SMTP id 5614622812f47-57fedb9d0d2mr6207034b6e.21.1797214659010;
        Sun, 13 Dec 2026 18:17:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:08 -0700
Subject: [PATCH v3 09/19] HSI: omap-ssi: Resume only ports quiesced for a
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
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-9-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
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

