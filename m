Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798208650;
	b=iPx4yXRmNZ9VGApPKvDJ6j90NLWHh9PmuEjz04yZ7KEatd8sE6e3Oz0KIxjYAg0rTgWu
	 MBN+cojua4XUwtf0BSuo/biIBAwX4awFVY4ADf96yU80Xxy6a+Do2gVXKtDdsxYrw/YJd
	 yWFZ6DkUY908Y++6ZaxkGPYcfvI0L8BUJfanTaslysbwHUa7REk6DE048iLVvVG81bic/
	 ERlAXhQjgBhfchsbUEZShMoxf2/62ZQAtZ+cw0Ti1Ni0jmnkOSEicrrkKSmiLt6Cdqyz+
	 XbXIrqCrTFX6DCf0cgnIkcZ5ZYBv+K5Cmi+gtTpO86sDLMEgoL+6kONe9PXOnxlltAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798208650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A887y2USxrWpPTjQkCBPucr8+8z+qkBX84HVR9ZBwhU=;
	b=E+FYQVjF2sWNfO3V5qAlz+MjYcm5oQf+Q7n3mj1AcM0CFAb87hdsBhhXNtUwzL9h0H/e
	 fppncOvlLmT1MJGlgjbaxjOmbJjP02LwI82/vkGnqTimkfpMbX+XEY3X6vjuIKRnLnjpX
	 3813rz5xW1eFPCmZYgPyDhN/JkVJVhwLTFhjmnYsBQxhYDKDfRS8942mcG97IwJWX78A5
	 bplk/nMByKP7+n5ghWcCi2K93fpCWx8Ovagrbt9Pc5JORpMowBWXUWAVTS04RfMJuvK1C
	 M2pU/AhfXKnBZcFlCyy/qLQXbtufUxlZpK+lmhZl2852NCz0Qne3mr8oTqhtM+7xvUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCoUwGod;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B8F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 14:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B8F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FCoUwGod
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1560712b3a.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 06:24:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798208649; x=1798813449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=A887y2USxrWpPTjQkCBPucr8+8z+qkBX84HVR9ZBwhU=;
        b=FCoUwGodn9NVShV8GM1oqlKCnUQI3w2Pv+vBTkBo2sDeGP3DoJSPZAaxU+uDfDQv+o
         HcJkz08p9mIMxVeb06DOBTM4LVpCNyctCvi6xqyBOvYy46D8+N9dAA5BPURKH+iv139E
         Phab4qOnV0VdUgAchrz5NDIKBjljnfB34hd/VaX/fTREm8uBOfWxjgK2FY8NhGTp0zZm
         n5GQ5R8ZHHGLw3IhzTR4w7R9E126kvEyOw6Yjk2q+Q6u8Z9E21I4zOUrtNWW6LCuNH+4
         2AsZQ0kN6IwvhYZVuI7cb/FVNEF0AEJq4kC4g1/+rvU0hapLX8mfBODKNmyNOWO6k4dd
         WxQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798208649; x=1798813449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A887y2USxrWpPTjQkCBPucr8+8z+qkBX84HVR9ZBwhU=;
        b=X9TDWGwXaQViiIVCtayNzfiooqklU1bTahLeUt/IOFDh9d9lWoZY1ccaVT1pBvOzju
         Y8JZF2HWydUVs2nviWMnJjffQZV/n4VWUJzW3S8GhOi/eXKo/cyj0UkGBDfHFoSW4zkb
         E3r04AyzZjqpyJv0PcGrQnAw3IrOW/MHfxd15aG3sDod6C8fG6YiFTBMxnEXK0vIAdoZ
         klyeFtcs+eA9CC2/azZuaTmdHscy9WNdAU8h8wld7JN0biaTg563PNNgUbVM6JWn3T3l
         FnxkdNWx1fojO3mFgrPsAABEPz5kSUkAB0OcHqYBIYm3njibPvehKUa+D7zbCaMI8ror
         3ikA==
X-Forwarded-Encrypted: i=1; AL+hErEi0AQX/SH5zzz0s1ZAewF8le/5pFtSoOnaJgMyvfAfe+oToasGrGlBvL2oo4iSsXkL84c8+bcPohf0T98=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvJ9GpkpAwkjbOAagfctmsPZbYlkcHFMAwR8OSuWKAyHOHRFN1
	jDlgBMK3hsJF/CKQRCD84Es/5bTY80BfiWzZCo9PppGmz4DYM74bveAK
X-Gm-Gg: AZFdTZepMsIuX8By+n2sXLwZTc2PqkD3VHXQl6CB9oGzim/G97Hpwae0IB2Omipanj5
	kYw801iuLZtK07YGSBJU9rJom0GVHq0l6/L01gSyff3tzq7vJNa8gNQ6VflPfH/v9/p9RWMcJYL
	zb+ZV2l3rhpWxvmJ/WPlGx6ZjFo/pmmnxijUb/Lv9QXA8/9wLZ22ICpFYlBDbsu3QTg2jK3kMho
	kHeCB+XaimIe9xqjj+Vj4rqx6JCecsFckz3XqO9bbzCNFi1NoxbloesqTvdPRrOisC+PnRKQgaz
	9SdCoDArSEHCrl5ZUQ0/3/5h1vsC+1pMiwU616zNx/c9EvIjzqtUe3pqb6xT1Y7/YKVQbEZAksb
	Oad2hqQ1XZRA3FT/zcPX/MWj2Inz+oRuP8xzEuebUf65HsTajgGipxt1+LeZYNLzMDBygdJxnei
	dyRgFnZ5cfi5Ck7+pTpvmPl1fZNgNY2RpIWf4lW1RblVQtgbbuSQYrSBtoAIIBcixAw8TN2Mz2P
	ERZKvdDNx1wczEm3GzDQPDJgY3tBuztmMx2/JgoCYFdosFgSCWVNYqAs0ycQNHz2KUhaWjX9q7O
	6TQ30la88lTQji0/dGhIbb5ZQ5+0nk35Kq9F2fGdTlGVpoM+EyoeJYQiY2vMOJQIS/k=
X-Received: by 2002:a05:6a00:2d04:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8f274d89399mr9346918b3a.35.1798208648637;
        Fri, 25 Dec 2026 06:24:08 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm15110086b3a.55.2026.12.25.06.24.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:24:08 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: snps_udc_plat: fix extcon, work, and IRQ lifecycle
Date: Fri, 25 Dec 2026 21:24:02 +0700
Message-Id: <20261225142402.1193905-1-congnt264@gmail.com>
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

udc_plat_probe() registers the extcon notifier before initializing
udc->drd_work, leaving usbd_connect_notify() able to schedule an
uninitialized work item. On probe failure and in udc_plat_remove(),
drd_work is never cancelled and devm-managed udc->irq is not freed
before freeing DMA pools and powering off the PHY. In addition,
udc_plat_remove() unregisters the extcon notifier only after teardown.

Initialize drd_work before registering the extcon notifier, unregister
the notifier and cancel drd_work before teardown, and free udc->irq
before freeing DMA pools and powering off the PHY.

Fixes: 1b9f35adb0ff ("usb: gadget: udc: Add Synopsys UDC Platform driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/usb/gadget/udc/snps_udc_plat.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/gadget/udc/snps_udc_plat.c b/drivers/usb/gadget/udc/snps_udc_plat.c
index 97b4f1cabfd6..1e33bace60c5 100644
--- a/drivers/usb/gadget/udc/snps_udc_plat.c
+++ b/drivers/usb/gadget/udc/snps_udc_plat.c
@@ -165,6 +165,7 @@ static int udc_plat_probe(struct platform_device *pdev)
 			goto exit_phy;
 		}
 
+		INIT_DELAYED_WORK(&udc->drd_work, udc_drd_work);
 		udc->nb.notifier_call = usbd_connect_notify;
 		ret = extcon_register_notifier(udc->edev, EXTCON_USB,
 					       &udc->nb);
@@ -180,7 +181,6 @@ static int udc_plat_probe(struct platform_device *pdev)
 		} else if (ret) {
 			udc->conn_type = ret;
 		}
-		INIT_DELAYED_WORK(&udc->drd_work, udc_drd_work);
 	}
 
 	/* init dma pools */
@@ -200,18 +200,22 @@ static int udc_plat_probe(struct platform_device *pdev)
 
 	if (udc_probe(udc)) {
 		ret = -ENODEV;
-		goto exit_dma;
+		goto exit_irq;
 	}
 	dev_info(dev, "Synopsys UDC platform driver probe successful\n");
 
 	return 0;
 
+exit_irq:
+	devm_free_irq(dev, udc->irq, udc);
 exit_dma:
 	if (use_dma)
 		free_dma_pools(udc);
 exit_extcon:
-	if (udc->edev)
+	if (udc->edev) {
 		extcon_unregister_notifier(udc->edev, EXTCON_USB, &udc->nb);
+		cancel_delayed_work_sync(&udc->drd_work);
+	}
 exit_phy:
 	if (udc->udc_phy) {
 		phy_power_off(udc->udc_phy);
@@ -226,11 +230,18 @@ static void udc_plat_remove(struct platform_device *pdev)
 
 	dev = platform_get_drvdata(pdev);
 
+	if (dev->edev) {
+		extcon_unregister_notifier(dev->edev, EXTCON_USB, &dev->nb);
+		cancel_delayed_work_sync(&dev->drd_work);
+	}
+
 	usb_del_gadget_udc(&dev->gadget);
 	/* gadget driver must not be registered */
 	if (WARN_ON(dev->driver))
 		return;
 
+	devm_free_irq(&pdev->dev, dev->irq, dev);
+
 	/* dma pool cleanup */
 	free_dma_pools(dev);
 
@@ -240,7 +251,6 @@ static void udc_plat_remove(struct platform_device *pdev)
 
 	phy_power_off(dev->udc_phy);
 	phy_exit(dev->udc_phy);
-	extcon_unregister_notifier(dev->edev, EXTCON_USB, &dev->nb);
 
 	dev_info(&pdev->dev, "Synopsys UDC platform driver removed\n");
 }
-- 
2.25.1

