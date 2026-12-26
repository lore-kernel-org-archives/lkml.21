Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263433;
	b=lREMWhz6b89uB/91KMC3MnXHA26KoRfmwWQvWMjK7Ex868WKZfz10mOLE1Tl7jub1a5u
	 aLFS88gAIW5NxYg/JS5cNIjYwC3DmfuA9eU83rkWOX8ZNGr/GyEDK+ftJUWepdJrwwJMN
	 LgeTagYDkRkneIt/NEmwrz/GJt/6kuQucxJXUuB40C2laRmlYWWWmSkpwAngKnA/sCwFp
	 SVK4AWu+sP+aeTUTUpGIX58NpyyKkppcrCPrjSB0JI9qC/oxF7OUt5rAQdtmEkaVGmeFE
	 TBfYH5r5BjoY8HwkutDd8IBUt/eCkbX57NlkLDi7mnOsOEu2MKjwxxTxeZJ0MaGrkHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=;
	b=D420nwAAyCkxH60meFbLYbBKnX9dsLFFDiLrAfzEoFOMOkoy7xzrqIsKNdzp0PNJwDxI
	 wuAgMdngyIawGfEeo8CmTKW5yr0VkdIAKM2AMf2Km6CQuBuVxT2fWqjYrRMMqUTgnsLxx
	 ba1CcTQXftVP7jT/O3VO0G+5xtDgDr+TauB8AQgI2wyPe1sr82sUh8vZPbpeV0qaUlo+f
	 pRXweNtOvggiUdfTCbXDZtueF87OZ39C8YlT62cx5LmRAqojpuFr1TaIRkTvG6d3GRzsu
	 h/d/CR+09fBuP5yA3dnOeyzaKk7EnaNlDEe0PptJrGAQQA3KuNXqyxZfvPsHvj1/u0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4M4jDbo;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87376606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87376606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4M4jDbo
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7498978eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 21:37:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263431; x=1798868231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=;
        b=g4M4jDbobHugrpYMb++AE/Ooj6fMxv+RjGuiZ+v3bWkN2A7w3Sisguwu0wNlW6rydt
         C4ScQ4ztT4BbGXfvgnTt+pP1jD2J/kgZwkE0d+n4GYJ613nNSuP7S7xVDJC9nQbk8+A9
         iCLuxnVwu10Lt7lSC+I+M0czSp9Peze36Ibe/Qdqx8So9WPX1eoTfS9sHrPQzKvLmJAf
         IXjqq6+0i+x80U9m/i214R8vtEciP4+BMfjp4sDP+xqi9dG5r6CaRRtmA6wUd7lD8wQw
         aKkdUaBt7IFUO3+JeGAc0r8E3ke/Af4JmuXVnMbv9Zk6AdWHXqqVc48w28WxzXrd5buF
         9sfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263431; x=1798868231;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=64BDTHWnjlmv3jonImIfkO0ALdlW/4t6xIDuoXcH7bU=;
        b=PHLsfDy7z7VkIpyQdKYdNoBFnjHZCDFlehmge79HjmmxOezwzMJG4XESVEAH5DDKUc
         yNkAKfnclzH+tcWy5IyimrXcgumNHyP0X4SFQcfowsz/tIq5OH/OZ9Om9DTFQmHKa5LY
         4cEy0EiqUn+5UgsXkTnJj9blRDoM4K92niCxyfIcODJact8OUKuYeR5+x39Ro0FkAT8Q
         eZN5SJ6AUQHNCHS8dz2qBzqImQXO4vCVCq1KDIKJQ54+NYkJ31O9/WN/WAJ33AoIY5fC
         n1d/3z+aI7WQGtERp9yjLqchFoIIB9/vKl5b36FfyPtJkxax2ulV/+QzmfOzKFd6rn0M
         vLdA==
X-Forwarded-Encrypted: i=1; AL+hErExEHBJd9UWoSd91ie+oCr2rr1UCBSshtTAOIiRTSRcBKlJIfvBvnSOff9vSMO2SXKBhZjkpijpNV28CYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmntCIS08WRL3jC0YMx5UVb0yB2RiwGr+Em5P94/93+6GNI7R5
	sUK2ftFeuiqLGhorzID7TVKbSddSA9TXTWGxM1dUgcOZ1LLek5voHg8b5l0fJscT
X-Gm-Gg: AZFdTZdUJ5q7I3fSaeHqMHLaMz7TRRiMcDKcFTDkJE0SphtOpPN2VMsHnhNuPRJ1s4Z
	lIRPfniZAQISxzl4Y2bC8Rwhx2KEoHi+QhSuYYquHzSzzbKiisW5n1gFQJZxn80ZwYYAPJqJcjj
	Y+yjDHgkngHsBgNELwXtbWoWIqYySdeR2qUlPFZfTtka9FDgaXUvsIGui8mWBrh9Dz2kYVwQ0Q+
	YydVibPVPI171EI81olYa8oFaPTlDsuhWUzBHuiTvYcB4GiDbQYhgiTlvU4lzMC0lY/ZFzrYue6
	OX1f8bQdjTH1/43coIA+OiZtWRVmnhfdO13Kble+LbXO08swJ2/+UNViA4VGK4P0TODV8K8p7+T
	wj7+Y7r7Trv8tETqLZjs9nNN3+GgwBTUd9wQiHJXCuYXJGMCeGfg7j3FEL91Dca4eJWv0jTpu8e
	j846fizIPHT4g94E5iCWbD+3IwJ+o3w1UYCcwe1lv6ugNLK6gxYY+a72R3MHi5vqajxC5OIBi6h
	Cxz5OkfIKKcGz0PovDuVj39z9leCPVxEuXu5Ksq7eJOTpI6bbyWagbEgFiE2P1GTfrutDzNGYR8
	sPocCTpaIpYJW+RIZb0s+Di/ldrMAPT9FoIe/xd4ZnW9Zw==
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr11071656eec.23.1798263431340;
        Fri, 25 Dec 2026 21:37:11 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d15cbd6dcsm25948702eec.5.2026.12.25.21.37.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 21:37:10 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: gadget: lpc32xx_udc: free IRQs and flush pullup_job on teardown
Date: Sat, 26 Dec 2026 12:37:05 +0700
Message-Id: <20261226053705.3919638-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

lpc32xx_udc_probe() registers four IRQs with devm_request_irq() and
devm_request_threaded_irq(), while lpc32xx_usb_vbus_irq(),
lpc32xx_usb_lp_irq(), and pullup() schedule udc->pullup_job. Neither
lpc32xx_udc_remove() nor the probe error paths free these IRQs or drain
pullup_job before destroying DMA pools, disabling the clock, and
dropping the ISP1301 I2C client reference.

Switch to non-devm request_irq()/request_threaded_irq() so all four IRQs
are freed before teardown on probe error and remove, and call
pullup(udc, 0) + flush_work(&udc->pullup_job) after freeing all IRQs.

Fixes: 408b56ca5c8e ("usb: gadget: udc: lpc32xx: simplify probe")
Fixes: 24a28e428351 ("USB: gadget driver for LPC32xx")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Switch to non-devm request_irq()/request_threaded_irq() and free_irq()
  instead of devm_request_*irq() + manual devm_free_irq().
- Drain pullup_job with pullup(udc, 0) + flush_work() after freeing all
  four IRQs (including IRQ_USB_LP) on probe error.
- Update Fixes tags and mention lpc32xx_usb_lp_irq() in commit message.

 drivers/usb/gadget/udc/lpc32xx_udc.c | 42 +++++++++++++++++++---------
 1 file changed, 29 insertions(+), 13 deletions(-)

diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/udc/lpc32xx_udc.c
index f692ee46f828..cb8e19bb2c4c 100644
--- a/drivers/usb/gadget/udc/lpc32xx_udc.c
+++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
@@ -3105,38 +3105,38 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 
 	/* Request IRQs - low and high priority USB device IRQs are routed to
 	 * the same handler, while the DMA interrupt is routed elsewhere */
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_LP],
-				  lpc32xx_usb_lp_irq, 0, "udc_lp", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_LP],
+			     lpc32xx_usb_lp_irq, 0, "udc_lp", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "LP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_LP]);
 		goto err_destroy_pool;
 	}
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_HP],
-				  lpc32xx_usb_hp_irq, 0, "udc_hp", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_HP],
+			     lpc32xx_usb_hp_irq, 0, "udc_hp", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "HP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_HP]);
-		goto err_destroy_pool;
+		goto err_free_lp_irq;
 	}
 
-	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA],
-				  lpc32xx_usb_devdma_irq, 0, "udc_dma", udc);
+	retval = request_irq(udc->udp_irq[IRQ_USB_DEVDMA],
+			     lpc32xx_usb_devdma_irq, 0, "udc_dma", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "DEV request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_DEVDMA]);
-		goto err_destroy_pool;
+		goto err_free_hp_irq;
 	}
 
 	/* The transceiver interrupt is used for VBUS detection and will
 	   kick off the VBUS handler function */
-	retval = devm_request_threaded_irq(dev, udc->udp_irq[IRQ_USB_ATX], NULL,
-					   lpc32xx_usb_vbus_irq, IRQF_ONESHOT,
-					   "udc_otg", udc);
+	retval = request_threaded_irq(udc->udp_irq[IRQ_USB_ATX], NULL,
+				      lpc32xx_usb_vbus_irq, IRQF_ONESHOT,
+				      "udc_otg", udc);
 	if (retval < 0) {
 		dev_err(udc->dev, "VBUS request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_ATX]);
-		goto err_destroy_pool;
+		goto err_free_dma_irq;
 	}
 
 	/* Initialize wait queue */
@@ -3145,7 +3145,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 
 	retval = usb_add_gadget_udc(dev, &udc->gadget);
 	if (retval < 0)
-		goto err_destroy_pool;
+		goto err_free_atx_irq;
 
 	dev_set_drvdata(dev, udc);
 	device_init_wakeup(dev, 1);
@@ -3157,6 +3157,16 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	dev_info(udc->dev, "%s version %s\n", driver_name, DRIVER_VERSION);
 	return 0;
 
+err_free_atx_irq:
+	free_irq(udc->udp_irq[IRQ_USB_ATX], udc);
+err_free_dma_irq:
+	free_irq(udc->udp_irq[IRQ_USB_DEVDMA], udc);
+err_free_hp_irq:
+	free_irq(udc->udp_irq[IRQ_USB_HP], udc);
+err_free_lp_irq:
+	free_irq(udc->udp_irq[IRQ_USB_LP], udc);
+	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 err_destroy_pool:
 	dma_pool_destroy(udc->dd_cache);
 err_free_dma:
@@ -3183,9 +3193,15 @@ static void lpc32xx_udc_remove(struct platform_device *pdev)
 		return;
 	}
 
+	free_irq(udc->udp_irq[IRQ_USB_ATX], udc);
+	free_irq(udc->udp_irq[IRQ_USB_DEVDMA], udc);
+	free_irq(udc->udp_irq[IRQ_USB_HP], udc);
+	free_irq(udc->udp_irq[IRQ_USB_LP], udc);
+
 	udc_clk_set(udc, 1);
 	udc_disable(udc);
 	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 
 	device_init_wakeup(&pdev->dev, 0);
 	remove_debug_file(udc);
-- 
2.25.1

