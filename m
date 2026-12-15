Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348057;
	b=CqMFNWl+AMg7ax2JbQEeqdgC7yifak0y3bIcGgYA9XhdlqkbpYroiIqSTKKeeO8HOHfx
	 rtZBP1G2nOISf15dYIWE5W7OGikkbxx+ZZ0cs3MG1vpu68gb7xXvDmkntJSKqG38DZPZB
	 Lzm/WLMeCK000zJL3aWzhVUIgysV9aS0xChYn5ABJTncVQ/zllKv8BUf5C4GOaH6OAyHL
	 M9uNXfiR1wm7PqOeuoMU3Yak130fSlZ/9JhYGMM2pyPZe63JPKtLktWXJGUJRZAf/r7vf
	 Y/7Jovg4S7D/ntbX+KeD7sX+kuOdS4z94kgab9tA2G9sJW5pCxtEqe+4XHhVtZt+9fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TnMZMEuxDaTmvzZCdNkI6U7KTaHOn2xBIilpuWtMerU=;
	b=xXgd9b6GQe5MQe6o43JODy1HnEQCLWkJfqKt7P66/SW9fTC+9ULS4gvCj1mHK35b7aae
	 +u91qHPWTI2n8kktsVYD9JfexlobR0fBXpfHk6HZRzwExfaGJRrNlGGfhGYHGoQJOQGDG
	 KwhzeDcMIi+4CKk/zxZbDhZS0BRZje3pWwBo1dt7l/1nBtkkE6jtztzUS/dS+cJ9rHvjX
	 EIvWhgXeg46PR9H+IfAd206/muwqDBRknJk0+pMnvsyJbT19zbqTq1OKx3p3LqIgFve47
	 eqkkqqUSeMgbcwlhwPhxRVOjtlyYN9dSpIzTVuRczZN0OMrUn9Vthi78Dv2rPI8CL7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IIU9YG4A;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A50B606A336
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A50B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IIU9YG4A
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b0323f5ac2so9355851fa.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797348056; x=1797952856; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TnMZMEuxDaTmvzZCdNkI6U7KTaHOn2xBIilpuWtMerU=;
        b=IIU9YG4AemPnOvmeM9rVF0WB+74R4qlDBdJr/Y2CSGNe4C99DWnxX3FviZCLyGmE+U
         8Jy+aqgbo1e5XtxkQrmBDf3RUqTWAVPJGIEiy512HYa72SZodb2dnfE81nCqHZLz1uSd
         aBNv85vmXWtSQxxxrADnNgWFdlLi1dxr7YTas=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348056; x=1797952856;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TnMZMEuxDaTmvzZCdNkI6U7KTaHOn2xBIilpuWtMerU=;
        b=DF9RkiZK/0i7hG/13VNt4Y+owowarFzTdvHCR2mMDTqW8tCbeBS0l2qkH8Ay0bb+/E
         0J0W6vt8eWKwdwxBLq5qRy0HXR6m4oOXF2ydcDdn+oZrSJMiRg3tUk1MHGBPwLm9P1N6
         yvlPEW/I61QwAVoJ1liAEQb5hsg2w8lI6Fa7yqjVoIDrARIGh41E0y1GV1IZmgVZ4DaG
         CI8to/MEK2fGxfbqRcSSfCztyTNfl1SlXyXgx9QKkNfwcWn8eT7pxaXTDoN1xClZpg7w
         waC+V1TOXnoGhPLyI4AUjgHYpMq1PZSK6LwHR9tlY126k2Hbj3Lvo2vvBqdnUn0TSWod
         mb3A==
X-Forwarded-Encrypted: i=1; AL+hErFMfiIwsCJL7LhwS10xJm3aVuVrSzrTvh/YEd4oTjW6luFS64Vadff1TxC9Teth5NtNFeCXJaEyce1a8iw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpGzd79sooxGxn/+JNygOixBQDGd6UNlYZuU2VBLSmBOoXDKuZ
	7qnmy8R2F4/ilBjRC0PPokhPcICe7ZbIDl6Sqpm+Tx6UUhuJZPdwzJ3uXz0PnQNa3A==
X-Gm-Gg: AZFdTZdfUlDv2uLAmqFvbjue46oIWs8uUpGoURD8SPp2xdDcRXHqpiYRVO7CLHr2pRY
	GJkvnJEbg1lxdHgbRTy+bDDgFoG/KvjWnKDXbKv3XTD5vaIwSAH/DSVVqA48c/y6/JYUDELa3QN
	hRPNiAFfJKl6pMyS02sYvSEPFVMWol+JxjQ3Ah3dhZS9c11t4Xl2rd6hvLSihoY1sTwxI1VLby3
	V9Go4NgzcBx0Tru8kydapF7Oe8ln42t28Qkv1Kas7QRyyrkbINBEuARFJc95XCMmOG82tmKOprf
	tKVS99RnDUGi5WH8El2L9dG+2xg1TKYRK0mTc7zoowYuWHnFU3AIctytWHcje4GeDBCnPyv56K0
	obKEo1Ojfe9y7d7MgizdpMFRmKphvDquUQwRHYrTyaxOAFpQpxyrKJgN7HgEsA9NuK0VDACpaqS
	TjXToYZeWxNzwp/bT/9XxP5tyDFjkzELAQPp/qAfgJTWszakhhXq+V8ERrL7WrILzNdPJAVS0Vz
	X+Wg2xOg1iic4lRbyOmuI5ZJMVh098z+6mPgc40cP7rZNEVtGhPXnIzQp2H4GKElBHSNx+rHINS
	z7zUXN2JCXrIw1pFx5Zv9iDeiWKdHxINRw/uPpcI+P1XTqrsjM2zvLd8rA6Cyit6u9fSxxKTeBD
	4OzT86vsfgQ==
X-Received: by 2002:a05:651c:3612:b0:3ae:28ac:6df with SMTP id 38308e7fff4ca-3b877cb7344mr7860671fa.5.1797348055653;
        Tue, 15 Dec 2026 07:20:55 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8db105bf3sm5263641fa.37.2026.12.15.07.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:20:55 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Date: Tue, 15 Dec 2026 15:20:49 +0000
Subject: [PATCH 1/2] usb: common: move of_usb_get_phy_mode() into
 usb-common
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
Message-Id: <20261215-usb-common-v1-1-b8cf586ae8a2@chromium.org>
References: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
In-Reply-To: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.15.2

Currently drivers/usb/phy/of.c is built into the kernel image when
CONFIG_USB_SUPPORT and CONFIG_OF are enabled. Since CONFIG_USB_SUPPORT
defaults to y whenever HAS_IOMEM is enabled, drivers/usb/phy/of.c is
built in unconditionally by default on every DT-enabled kernel, even
when the USB stack is disabled or built as modules.

Move the file to drivers/usb/common/of.c and build it as part of the
CONFIG_USB_COMMON tristate, like the other of_usb_*() helpers. Fold
of_usb_get_phy_mode() into the main CONFIG_OF guard in
include/linux/usb/of.h alongside the other usb-common OF helpers, and
drop the now-obsolete obj-$(CONFIG_OF) += usb/ entry from
drivers/Makefile that commit 3d6159640da9 ("usb: Make sure usb/phy/of
gets built-in") added specifically for drivers/usb/phy/of.c.

Every caller of of_usb_get_phy_mode() already selects CONFIG_USB_COMMON
or depends on USB or USB_GADGET (which select it).

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
 drivers/Makefile                 |  1 -
 drivers/usb/common/Makefile      |  1 +
 drivers/usb/{phy => common}/of.c |  0
 drivers/usb/phy/Makefile         |  1 -
 include/linux/usb/of.h           | 15 +++++----------
 5 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/Makefile b/drivers/Makefile
index 0841ea851847..129f7eb8bbc0 100644
--- a/drivers/Makefile
+++ b/drivers/Makefile
@@ -108,7 +108,6 @@ obj-$(CONFIG_USB)		+= usb/
 obj-$(CONFIG_USB_SUPPORT)	+= usb/
 obj-$(CONFIG_PCI)		+= usb/
 obj-$(CONFIG_USB_GADGET)	+= usb/
-obj-$(CONFIG_OF)		+= usb/
 obj-$(CONFIG_SERIO)		+= input/serio/
 obj-$(CONFIG_GAMEPORT)		+= input/gameport/
 obj-$(CONFIG_INPUT)		+= input/
diff --git a/drivers/usb/common/Makefile b/drivers/usb/common/Makefile
index 8ac4d21ef5c8..99f2c6932ac7 100644
--- a/drivers/usb/common/Makefile
+++ b/drivers/usb/common/Makefile
@@ -5,6 +5,7 @@
 
 obj-$(CONFIG_USB_COMMON)	  += usb-common.o
 usb-common-y			  += common.o
+usb-common-$(CONFIG_OF)		  += of.o
 usb-common-$(CONFIG_TRACING)	  += debug.o
 usb-common-$(CONFIG_USB_LED_TRIG) += led.o
 
diff --git a/drivers/usb/phy/of.c b/drivers/usb/common/of.c
similarity index 100%
rename from drivers/usb/phy/of.c
rename to drivers/usb/common/of.c
diff --git a/drivers/usb/phy/Makefile b/drivers/usb/phy/Makefile
index ceae46c5341d..b6fe807970a7 100644
--- a/drivers/usb/phy/Makefile
+++ b/drivers/usb/phy/Makefile
@@ -3,7 +3,6 @@
 # Makefile for physical layer USB drivers
 #
 obj-$(CONFIG_USB_PHY)			+= phy.o
-obj-$(CONFIG_OF)			+= of.o
 
 # transceiver drivers, keep the list sorted
 
diff --git a/include/linux/usb/of.h b/include/linux/usb/of.h
index de42f14bd280..510aeb96db06 100644
--- a/include/linux/usb/of.h
+++ b/include/linux/usb/of.h
@@ -15,6 +15,7 @@ struct usb_device;
 
 #if IS_ENABLED(CONFIG_OF)
 enum usb_dr_mode of_usb_get_dr_mode_by_phy(struct device_node *np, int arg0);
+enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np);
 bool of_usb_host_tpl_support(struct device_node *np);
 int of_usb_update_otg_caps(struct device_node *np,
 			struct usb_otg_caps *otg_caps);
@@ -30,6 +31,10 @@ of_usb_get_dr_mode_by_phy(struct device_node *np, int arg0)
 {
 	return USB_DR_MODE_UNKNOWN;
 }
+static inline enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np)
+{
+	return USBPHY_INTERFACE_MODE_UNKNOWN;
+}
 static inline bool of_usb_host_tpl_support(struct device_node *np)
 {
 	return false;
@@ -64,14 +69,4 @@ static inline struct device *usb_of_get_companion_dev(struct device *dev)
 }
 #endif
 
-#if IS_ENABLED(CONFIG_OF) && IS_ENABLED(CONFIG_USB_SUPPORT)
-enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np);
-#else
-static inline enum usb_phy_interface of_usb_get_phy_mode(struct device_node *np)
-{
-	return USBPHY_INTERFACE_MODE_UNKNOWN;
-}
-
-#endif
-
 #endif /* __LINUX_USB_OF_H */

-- 
2.56.1.987.g2ec0ab4260-goog

