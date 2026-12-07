Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656965;
	b=VZ0E9FilFVWla+GDZMjP+LO7U8471cMUn6Dj71MB2zTGLgRRxUKTEkvPHfKCRF/3HiZF
	 mMtZgCD9k7cDsUe+a2GPZI9HMlHKZ2YggjcvSaS09hB2QGJ1cUm1EW5wvGwYMpgEFvZGm
	 JOG7Q5hudECYtu6eXOr3Z7IazR77kMr27hSInNB4bv5ZUvckdJSNaeBL1TK1+eSCajfcw
	 oGTblyx7x7cSaJs+085envBSFKxe3RNYniTogLUR/+G/1Zg6DT9wZEVzRfdgDW8o5G0C6
	 OzXmpw2jt+uQxQzuGpCLzyi/AFaMGTyrLtDMuVHMyNSGJA+oG/x1WiXZD6vdLvM1olA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
	b=xFVNw+ZGZnYRdu/ftOLSeq4nIOiGQXpXf0BEiwxnUtNJ8DTGtox449NplCaGiUnvLzqF
	 nSmPROrIrt/NkdgNgT7S3RbutrLPyss57GWp+wAzzdT9zqqQBUA1+CzATyiW92Bng/ydR
	 cTD2zUO/kr+yCnLNlWsdJH78Xy3bdoRsiBCRfssAlg4BlMBAK0ijqLjY+e6ubWUDqZQEM
	 JCH0JW6PoZIKgkfZX4vBQBuhVM5XkJwN8PjOdOYebj4JcLNSpZgRIAuOnscStIH9Llkir
	 bVLoZOYzdt96voZ03vG5S618wYxVcRRGQlZbNvgdW/7DCj5pk5ySfwx3zF3xqAurEaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKVoHSvn;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0C6606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0C6606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKVoHSvn
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so27370745e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796656957; x=1797261757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
        b=nKVoHSvnLkI+YWDRUAE46or6EAf9P+J6UwI2ZNuYV5QDSkKr6t76JvU3waI0CBnjBW
         qxNI4t/MNtjWfRLYggB2pRgP0EE5rKfomQA8iibtaRe1ZkksUZtHczEvvswusw3jt/xu
         jRRdz4wp378odBuwIzXKQk1OtLcI9aW5Le1yHw8pmph1eFNnxJpMdyXKTrjTY4usYd3Y
         bEQbYP2d/iyyKqI7OV+Tlm5cv2kdj1gc1jS8AfBhR9ZVKSuW+c7KM+QSZ6QvtPYK6uQk
         0PxgxNBXAuVco3uJAFv21DwGpYLfYj8fPoIh9cpXXHOfG7vFMMiT1I5kWfT5pwLfpeuu
         m4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656957; x=1797261757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=csx2KwAZdScCD86cflbfXcEhpZHmWXuUQjVGc3bVjms=;
        b=gGwCQkU9XbZFrwlAez6oXk37NlXalVasoEJDf8HjMFJHE7ixNNuw5hh1eqWZtgnNaJ
         2ltB3uU68FQ/NYZTx3Ekd8BPSMtRQWIMQ5yVBX9JmkWZ3W/IS3mg1BrvU93w+6POX+0u
         YUQb7dLQzu9rwKNpUrs/Vb72+WcbWbAfgoN35UerZ1UZotOswY4BlAJQyxBCezCLHWmP
         BvJ3xYlnWpfq7dcp9YGjInBD036wx2xaOco+k3tirRF9QFTf254CYaAT5uvSCDzeeXzM
         B1aHskmZ/0tL6meC5+aKO+dpbPzUfqyLSfmoA+DDnlMwHNEjLMmFTcaju6jPnN4l4L6/
         JZIw==
X-Forwarded-Encrypted: i=1; AL+hErGGHVXirhsi2YJ6p+PQ5Qd2esi0kH7d8hIucmFarKt37H9F6+Rm6ZSlVAJBvFAui7R7k4VRNXP8aAeWZno=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nkbqv7BQQW3AZ37YbulzRzhOs5aT511myiJRLq3Ca/9K0nMlB
	lqXSqjhPFhXinh+E0XCnW8+Z2a9k1IbLpcgkHC2iicHmmeMmG7l/789r
X-Gm-Gg: AZFdTZeThxwmkMaBr4Z2beJFDTg+/H1eXs2dgWZSNqr+7WCd38ayOZ7pweV5v89qXNE
	na2ixlisXwCfCAcBp+W9MxSYaSHCficvOVxSAhih0ouwRLbSIBgS0CXBL4EOnAjv4nqGwdZSp+D
	VpUzKwNRnhsG1gnSAFeMqC/zEXicRXmIlBcrW5e++1DgKHiaioH4zJSf+USWm/4cPf1e/aBjliS
	SrRy6PCsHtn8A7wVrb6glE0G0HmR4iC7CDZxW7QKXqxdI22c2AaIfVHBBT+XTtHFZtSaEA38q0Q
	NJtF/7ZgyXuu3D4/czkuvGVElPbwMs5uEqGhBmgd5tDNC4TihNiKI7SZ8EzSfIy2Qz/DG1TZxcW
	1v+NHY4poJDPtHK3zvpMUnb7fvpY3LwHl7TGx50cTdTljVnRrhVzxXUJqxoj74xmuynS1gr/47P
	XJw0GzLI+zRXe4zxJSigFOxnxVlAF7LhtRQBmEucZ6vc+9brgynBe45Q2sAOgsnwMZuYjpMvTTo
	y+TJwxUGI9TvjcBnORljQZ/cdlvqdSZpLvixk65EK5HT+f8L5VRulNsmWSK2cqqHfi7eJ01wMH0
	OHiRvno74+AAsbFvYgAj3NYOmm2meSCzPO6pVeYHVop7G64ocbhhuZGWdaa+YBlwuUrjOQnYIO0
	MLoKuurnNPlsSTbg2dv/i8S5jVis2kXo=
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bbeb8e0e7dmr228915595e9.25.1796656956468;
        Mon, 07 Dec 2026 07:22:36 -0800 (PST)
Received: from fedora.homenet.telecomitalia.it (host-79-29-251-162.business.telecomitalia.it. [79.29.251.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm27287543f8f.41.2026.12.07.07.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:22:36 -0800 (PST)
From: Lorenzo Ferrari <loreferro01@gmail.com>
To: Bin Liu <b-liu@ti.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Rajan Yadav <rajanyadav0307@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Lorenzo Ferrari <loreferro01@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: musb: mediatek: Release the usb_phy before unregistering it
Date: Mon,  7 Dec 2026 16:22:17 +0100
Message-ID: <20261207152217.23218-1-loreferro01@gmail.com>
X-Mailer: git-send-email 2.56.1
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

mtk_musb_probe() creates a usb_phy_generic device and takes a reference
to it with devm_usb_get_phy(). On removal, and on the probe error paths,
the device is unregistered before the reference is dropped:

1. mtk_musb_remove() unregisters the usb_phy_generic device, which
   frees its struct usb_phy.
2. devres then calls devm_usb_phy_release(), and usb_put_phy() reads
   the freed usb_phy: use-after-free, then a NULL pointer dereference.

Reproduced in QEMU with KASAN and a test module that registers and
unbinds a device laid out like mtk_musb_probe()/mtk_musb_remove():

  BUG: KASAN: slab-use-after-free in devm_usb_phy_release+0xfa/0x110
  Read of size 8 at addr ffff888009c9c038 by task sh/81
  Call Trace:
   devm_usb_phy_release
   release_nodes
   devres_release_all
   device_unbind_cleanup
   device_release_driver_internal
   unbind_store

Unregister the device with a devm action registered before
devm_usb_get_phy(). devres releases in reverse order, so the reference
is dropped first, and the usb_phy stays valid until then.

Rajan Yadav pointed out this problem while fixing the same one in the
sunxi glue.

Fixes: 0990366bab3c ("usb: musb: Add support for MediaTek musb controller")
Cc: stable@vger.kernel.org
Reported-by: Rajan Yadav <rajanyadav0307@gmail.com>
Link: https://lore.kernel.org/all/20261110-musb-sunxi-unbind-v1-0-d821584fc4a4@gmail.com/
Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Lorenzo Ferrari <loreferro01@gmail.com>
---
Found by code inspection, after the same issue in sunxi.c. Not tested
on MediaTek hardware.

With this patch, the test module above gives no KASAN report on unbind,
on rmmod, or when probe fails at the clk_bulk_prepare_enable() or
musb-hdrc registration step. devres drops the reference before the
device is unregistered, no usb_phy_generic device is left behind, and
the musb-hdrc child can be unbound and bound again. The same holds over
ten unbind/bind cycles with lockdep, DEBUG_ATOMIC_SLEEP,
DETECT_HUNG_TASK and DEBUG_OBJECTS enabled.

Compile-tested with W=1 for ARM (multi_v7_defconfig, clang) and x86_64
(COMPILE_TEST).

 drivers/usb/musb/mediatek.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/musb/mediatek.c b/drivers/usb/musb/mediatek.c
index 45eea9aaa8..a3821505dd 100644
--- a/drivers/usb/musb/mediatek.c
+++ b/drivers/usb/musb/mediatek.c
@@ -397,6 +397,11 @@ static const struct platform_device_info mtk_dev_info = {
 	.dma_mask = DMA_BIT_MASK(32),
 };
 
+static void mtk_musb_unregister_usb_phy(void *usb_phy)
+{
+	usb_phy_generic_unregister(usb_phy);
+}
+
 static int mtk_musb_probe(struct platform_device *pdev)
 {
 	struct musb_hdrc_platform_data *pdata;
@@ -461,11 +466,20 @@ static int mtk_musb_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(glue->usb_phy),
 				"fail to registering usb-phy\n");
 
+	/*
+	 * Registered before devm_usb_get_phy(), so that devres drops the
+	 * reference to the PHY before the PHY device is unregistered.
+	 */
+	ret = devm_add_action_or_reset(dev, mtk_musb_unregister_usb_phy,
+				       glue->usb_phy);
+	if (ret)
+		return ret;
+
 	glue->xceiv = devm_usb_get_phy(dev, USB_PHY_TYPE_USB2);
 	if (IS_ERR(glue->xceiv)) {
 		ret = PTR_ERR(glue->xceiv);
 		dev_err(dev, "fail to getting usb-phy %d\n", ret);
-		goto err_unregister_usb_phy;
+		return ret;
 	}
 
 	platform_set_drvdata(pdev, glue);
@@ -499,18 +513,14 @@ static int mtk_musb_probe(struct platform_device *pdev)
 err_enable_clk:
 	pm_runtime_put_sync(dev);
 	pm_runtime_disable(dev);
-err_unregister_usb_phy:
-	usb_phy_generic_unregister(glue->usb_phy);
 	return ret;
 }
 
 static void mtk_musb_remove(struct platform_device *pdev)
 {
 	struct mtk_glue *glue = platform_get_drvdata(pdev);
-	struct platform_device *usb_phy = glue->usb_phy;
 
 	platform_device_unregister(glue->musb_pdev);
-	usb_phy_generic_unregister(usb_phy);
 }
 
 #ifdef CONFIG_OF

base-commit: 4405c18c95d2d0f99f6c581ef0ee8591a1aa6ccd
-- 
2.56.1

