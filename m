Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798209144;
	b=jZM1NCZHfu8xMZ0vtGI4tmoxMTiLr9/QIir1oLAM6swQUqfoDeCogvvSjBvwrVwQZu35
	 G3BW87YxQ1PKOJ6I2zJ1gMziu3lPb/IEeXpHwu1WZZuEf94oh1+YYDuCLywOLpyUmVQP1
	 107VFJzFNJ71ZSP5Or/vONDcQwN/JmxB1oFZPq9nkC1tIIanjjYJXHa80iFVpr1lpauoM
	 RNomvVDvaGa/lcdpwzYVl9IJh3K5wki0IWDBc4JeaX8CY6XXDksiLWOMDbOmZPgNXbQBg
	 2pQcFoj1Kc/VbeMhjUM1U/uGR9xAR8OfV3otx8fAMbXYmX4jtzG3yXOt7x2j4fpAX9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=;
	b=4E2qsuV1xI8//OQkEYZSDHXS5hUGdeDIXGfOPOG3uLj317dklZmir4e7AORZygt8xvlB
	 wUkIOZ1fiHIDzDcC+1eGAJwUH4tQJlWrzTHXhmDQXcZCt5DvJ4BAueu5JYvHfmHZuQkla
	 X8o8nBiyxXvu0b506K9gYjXjFfTOEtazpRc4ad/DseC1BdHVCc4ZNgWZFCi1zqVFUm4B2
	 5j6gZijDp+2PILCrtoLwOqmpykRqfWmREb8fHplr+VPdNKTeZnZltsx6E6eJFv2lUWtun
	 Fg9IBLmSPuYHbeFBRT6k9wmC6RD4GgrNaVXskz/8KcMbDpJfmvkJXC/s2UgHtDhPEFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnCCXm9B;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BCC606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qnCCXm9B
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b271e573adso1626012b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798209143; x=1798813943; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=;
        b=qnCCXm9BTtp31Vow8v7FswDQyMbVnVIGmwqzSQNSVU5uxK+F6vr6i8yfe17y0bCSvv
         uUey0UOS2bgcBZN0hLrjej0D4kdAIsQONHUC6k8I+4iFUuHao5YgZMExkxt7ZYXGCnyk
         1Ok+Z3JrY+rP1s/9DvFMrvCbHTOq8BwIonl2s8sSb8S5kkdbI8yPugrql1HHdu4eKmoT
         Kll03PhPYoO6BjqMJtH/nr0mfpYK8ThLUGdrcSlMe+yjIbgKLOx9zExHilzB636E6xJK
         0J4WGzqU7QplKESscPLw/Ucrb3UzQCnd4OdW+cv844fyT3B7waaZLAvSm2mDsxe7oYvQ
         PFGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209143; x=1798813943;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsYZBiziXNiCZZ8baXkPS/wsplVunL7ackA9+bdTEa8=;
        b=MZx5dfrtMwNn7ptdYQ6pjuEXtTsB5o4r1JfnY1Msp7JnasqsrTc4DQxg742z1IsaRk
         DyEaVa9+ZHT/42Nh5q/3PN6jxZBn8MdCFLDyJdNp9F885PvpVeG6GKcprhGYAFcoHnKw
         R/ozK7OQRt64Fva1WCPhB2eBbOepNisEyw2UgrQIC+5AqazNJz285SfbgTjGBl8KblDt
         2YHmmt2m76O0qNr3kfeTsxKCYnKqcMuw/M3T2y0Cgtn/dOkIU/tG98MxXNC3PwAm3Up7
         JpqigZXckBWsJBAwMmj/PtLYT+Cb/ma113zg3iAwuHAViVY/42BnGURmDRBapwIUIvAf
         9FdA==
X-Forwarded-Encrypted: i=1; AL+hErG9UYlUGvYgUiZMMMld1dohS7gWrm5JixJRdvHnWelvDi3OKrQ/bxf5/4wZJAXrCBmZ+y28JM9jMMsJiQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3HMu2TnzX/APT7NmzZ11qxf+ePinsKLjt0i7jgZyDsoQyuBO+
	KkGzTle6OajOt1KtI9Q569vJoOsiRHXWXa5Ry8stbx9tEvRpsyJy/hz0
X-Gm-Gg: AZFdTZfTUcoDeHgAYe3mo2R9lgT+f+xP9ZkdZKRMtyWcQsbgFXEeQvN1K0ROWn1MEi2
	3xz7hG81YgUG79vziLColUv1MmXGd2HjO5NAC6li4H+Gv7cLmIvTrV2ijqneZYxP0HT8W1+kXLM
	gTn6U3r4JZHS8fbA62XeNLnMACwlUWkGHw/V7jveyITE5kVOmmPpZyD3cyTXtxAmaoPk5SozHf0
	ex5Uq3ppgUdBS8TGXDhhKeiIdgbozNPU7tOLO/ALrH5TxNKk5Bg6B2YqvBaKfTVF5RaNhWUeCFl
	BkVMEVtIRcaptFHdzdFYOD1J536+cQZSiJk8KYSORRwwoc7bAf7JzfKa62NRyQt4rx7KTcHhxSo
	5z0UL8l6mtXcx0b4EgnFD2sn7/zezfWiDsnuNime9EB4l21JdU6+vnDo0wu+ms/y2wuVmP6UTWk
	KkHBZiCaLUxcWxcJuTMS+YFjxiBjrZkba69kH9OrFDDJDUP6PVbZqgdKqzdTGvV0uM2942ys9x3
	SBIXQXw53LBNWAkToPc0AhHkyHCgKiVnmLOoyDCruJVQAfUe8sn90XYRwtNLbwVo6CPJA5t2ypu
	i6DJuxquzTUzcWHI50y2/yIbTQmcO6CB23Mb2ZF7xbToMw==
X-Received: by 2002:a05:6a00:408b:b0:898:3898:3826 with SMTP id d2e1a72fcca58-8f274c64bbamr9981196b3a.14.1798209142683;
        Fri, 25 Dec 2026 06:32:22 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24625346fsm15175144b3a.27.2026.12.25.06.32.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:32:22 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Vladimir Zapolskiy <vz@mleia.com>,
	Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: lpc32xx_udc: free IRQs and drain pullup_job on teardown
Date: Fri, 25 Dec 2026 21:32:16 +0700
Message-Id: <20261225143216.1217393-1-congnt264@gmail.com>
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
devm_request_threaded_irq(), and both lpc32xx_usb_vbus_irq() and
pullup() schedule udc->pullup_job. Neither lpc32xx_udc_remove() nor the
probe error paths free these IRQs or drain pullup_job before destroying
DMA pools, disabling the clock, and dropping the ISP1301 I2C client
reference.

Free the IRQs and flush/cancel pullup_job before tearing down DMA,
clock, and I2C resources on remove and probe error.

Fixes: c67d4262f617 ("usb: gadget: udc: lpc32xx: rework interrupt handling")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/lpc32xx_udc.c | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/udc/lpc32xx_udc.c b/drivers/usb/gadget/udc/lpc32xx_udc.c
index f692ee46f828..df97665de349 100644
--- a/drivers/usb/gadget/udc/lpc32xx_udc.c
+++ b/drivers/usb/gadget/udc/lpc32xx_udc.c
@@ -3117,7 +3117,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	if (retval < 0) {
 		dev_err(udc->dev, "HP request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_HP]);
-		goto err_destroy_pool;
+		goto err_free_lp_irq;
 	}
 
 	retval = devm_request_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA],
@@ -3125,7 +3125,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	if (retval < 0) {
 		dev_err(udc->dev, "DEV request irq %d failed\n",
 			udc->udp_irq[IRQ_USB_DEVDMA]);
-		goto err_destroy_pool;
+		goto err_free_hp_irq;
 	}
 
 	/* The transceiver interrupt is used for VBUS detection and will
@@ -3136,7 +3136,7 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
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
@@ -3157,6 +3157,15 @@ static int lpc32xx_udc_probe(struct platform_device *pdev)
 	dev_info(udc->dev, "%s version %s\n", driver_name, DRIVER_VERSION);
 	return 0;
 
+err_free_atx_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_ATX], udc);
+	cancel_work_sync(&udc->pullup_job);
+err_free_dma_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_DEVDMA], udc);
+err_free_hp_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_HP], udc);
+err_free_lp_irq:
+	devm_free_irq(dev, udc->udp_irq[IRQ_USB_LP], udc);
 err_destroy_pool:
 	dma_pool_destroy(udc->dd_cache);
 err_free_dma:
@@ -3183,9 +3192,15 @@ static void lpc32xx_udc_remove(struct platform_device *pdev)
 		return;
 	}
 
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_ATX], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_DEVDMA], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_HP], udc);
+	devm_free_irq(&pdev->dev, udc->udp_irq[IRQ_USB_LP], udc);
+
 	udc_clk_set(udc, 1);
 	udc_disable(udc);
 	pullup(udc, 0);
+	flush_work(&udc->pullup_job);
 
 	device_init_wakeup(&pdev->dev, 0);
 	remove_debug_file(udc);
-- 
2.25.1

