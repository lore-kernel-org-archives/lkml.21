Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110988;
	b=v+1+eC4bBMDv+58uvDaTbmbclC7km5MUwp0YF0Z3QRpTMbUhd9GCEy6tXxyRWGJ/S13P
	 bMvX+UCWofZSb94D5OIdodhJ7TU4O5Fgx1p/kCYHQQ2BE94Qi2vw2z0Oa04eldb5Sxagi
	 Q8wOzSsg9TkgQAccIEW3vCO/4rHMC2LrErgnpxZuzdAjeK3MKVdWPJ5gH98rRolKMnu/S
	 0YBRcES+F+FbscGCCn4BQmKsDypCFv1xizn1Tm6Eeg06IUOLmWlipSKmc4rVEhHMGuSbr
	 1FdrazCFm0scvei5FB7AbSbqFQ5X9ks6xlImLH7LWkJSTrmYCCNXxuCjZTszs9LNTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7mjwopHKN30+t+hRndVoCXbvFPBA0EZaMjMkD0iqQ6M=;
	b=KeNeXIDk53sLqKdSTLLVLChwZVU1hNG/xFxSS11nRTGhsPSiywjOHUJ+9HdoD1J8wHdd
	 XnZTxDIuWf5mtmekK3845AcPnwosnH0w8lOcWe6dVO2CTBsgsJZFbSxabN5qiPxPhcKms
	 pwrRCbOXe1SApNmTp4c4mbx0av5NIGdU1eDeTjHG0uc/Lsb3zk0PpVJ9BmEoCWgFS0gE4
	 UDF1ovSHpQO9dGQqBAXpm+xZD6bYpAiqa0Qt8rkVyIevlKPzjB7+TDz+5+kQJ3PNXn+e4
	 y+fmn9rOPbCUO88FrVl5XqQLsMxpLa9e8G1Mrf+TKzqVCxCHwc3vxtUDk/w+tgxknlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jd3gtQVk;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052CD606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jd3gtQVk
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1760555c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110987; x=1798715787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7mjwopHKN30+t+hRndVoCXbvFPBA0EZaMjMkD0iqQ6M=;
        b=jd3gtQVk2rzTKFzVhuOiJtFJYbAbZS45siT8S26m4c0LNG1jLsnTXwnxmxMKWTybMK
         kvtnoczH1t7/TfrM23QooZXpXpQUDGBtfwQYvRPwB6cuEDPRZ2pRAEVPakXy9ZBKwptJ
         yC30q4FnUFcccxEIMyat5KwcuGXVPUs2lmVXfBclEHiRVqXYrSh27HStRkn+/XfTj2E5
         bWfmgEnHqwl/0kZzXgCOc4QleE7hmjX3wZxYNX42mGa99sAxFIO7Ii23Y1b5xCT4i0Am
         YWQPTliTPAI++aYrwoxwdcIcGH32ZPpwHPBaCLqG5Zw8w+oANoQMFH9CgwWyCKoPCOHH
         SBRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110987; x=1798715787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7mjwopHKN30+t+hRndVoCXbvFPBA0EZaMjMkD0iqQ6M=;
        b=i7hVllYgdvrvN608B+MAWj6N0ed2hdo13RhZRCY51r5Sa40kHtv3PIK82qDBjpRN52
         hwvx9+T7V9SqB4fsqAHdIhLtNrjO0RdP2z2kSByJEXtPLIXBb33Wj3c0TZH8EPmcBQqQ
         e4HUDedZ8ntNUeVWCgsya46EEH/HJWDymDuAjY77YFe+pSV1PztxtK3gd3qLrL12xGr5
         USJ4AEF+HIE2oHIId9ky/JTURdxzy7fi/FQkP62jBtC+j+CmD36XR22vEDxxWyp/Ub7l
         /vsCiknK8KvIwmuyHKG1t77FfgCyIKD9zYGakuykIXE5tr6qa/g+tedMQ/a+PmdB6sgk
         OSeA==
X-Forwarded-Encrypted: i=1; AL+hErHfxNCwBv5eGIbUgw4kec5ggTaPBQopK3zWcCmOpePrFTaku5HvaoZ3o59Hos0p6BlUuVOcoEw/6LsWyUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCgYsAdcrgOmPadbyB1bHgrdVxXbcDHBNhu1XTygGO1F8tFMYU
	O1eKw2Fh7uA9VjZIsbNo6siGtDbn9os/gs6x/aKe/G8tolhawwVTWdRdqoDRLg==
X-Gm-Gg: AZFdTZeCmoKtn8W45u4Wv1Be7xTqb+qQBev6YYQNSeP2wMMm3HoA6xEfb2gyTv7cAKO
	VgmLwZuZ/3YaS+VaQOMk/kkKDzuI7RJKtB4H7vSZaXtqeirBWi4LSBtVntglkH63U3I/Igd/9de
	V3RJSuQXU5ek4xWHH6SXhZV3NOee2iivTo/tYU6Ne6ZAtn5Vl8d2WY0kjUbQ/EDIUBxxBfh2Tt8
	nd8swYB6Y4s57bZ59mvANImAiIBQsO08RVO36IEGzGiB3bqmEUwvJL79WMPWsDj1BF+18JGHkuy
	j0Xm6TXkFEdjQPVNK1mp6mi+yH49vvs02vfZKv0qkcghsYtnDscgiRDADCUZk2BX3IWHe+A2VXm
	H+LWgCzxzIV5tPm9xi3ltx+ttSGsebynAi8vAkfootcL2c5DRsafrj+hS79lVmkG9cd7CD4/fi1
	2v0v0IJrTmHJcuGEScPEFBkjb34PIFA//cN3Nsg34Hwyp+NdicZp5/KmdeYsE/DA/H6oIu5AERA
	5tRumlil1K4k5s9AKJE9sDHRdCU34sqfBdvi5Jf1XYxDjmfjbztdnL+wE9bhCJ4P2W/cIAStrRg
	OuLcmTMjGa6mefybi5cF/mvEFrkIMSRErspr1XvWiMmG0Ol/NVFoX1Yb1/Yiuww7Y08=
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr7284365c88.1.1798110986853;
        Thu, 24 Dec 2026 03:16:26 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm49258949c88.1.2026.12.24.03.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:16:26 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] phy: mapphone-mdm6600: cancel delayed work on probe error
Date: Thu, 24 Dec 2026 18:16:20 +0700
Message-Id: <20261224111620.1070850-1-congnt264@gmail.com>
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

phy_mdm6600_probe() queues bootup_work before it can fail, and the
status IRQs and runtime resume queue status_work and modem_wake_work.
If a later step fails, nothing cancels them, and they can run after
ddata or the GPIO descriptor arrays are freed.

Register the three works with devm_delayed_work_autocancel() after
phy_mdm6600_init_lines() and before phy_mdm6600_init_irq(), so devres
frees the IRQs first, cancels the works second, and releases the GPIOs
last.

In the probe error path, disable runtime PM and cancel modem_wake_work
and bootup_work before phy_mdm6600_device_power_off(). Otherwise both
works can race with powering off the modem, and bootup_work can still
register the wake IRQ via devm_request_threaded_irq() after
devres_release_all() has started draining devres.

Fixes: 2ad2af081622 ("phy: mapphone-mdm6600: Improve phy related runtime PM calls")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v3:
- Move devm_delayed_work_autocancel() after phy_mdm6600_init_lines() and
  before phy_mdm6600_init_irq() so devres cancels the works before freeing
  the GPIO descriptor arrays (Sashiko / Manivannan Sadhasivam).
- Disable runtime PM and cancel modem_wake_work and bootup_work before
  phy_mdm6600_device_power_off() in the probe error path to avoid racing
  with power-off and registering the wake IRQ while devres is draining
  (Sashiko / Manivannan Sadhasivam).
- Link to v2: https://lore.kernel.org/r/20261201041928.3163542-1-congnt264@gmail.com

Changes in v2:
- Use devm_delayed_work_autocancel() instead of cancelling by hand in the
  probe error path. The devm IRQs can still queue status_work after a
  manual cancel (Sashiko review of v1).

 drivers/phy/motorola/phy-mapphone-mdm6600.c | 24 ++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/motorola/phy-mapphone-mdm6600.c b/drivers/phy/motorola/phy-mapphone-mdm6600.c
index ff364a990187..33e90324f8b8 100644
--- a/drivers/phy/motorola/phy-mapphone-mdm6600.c
+++ b/drivers/phy/motorola/phy-mapphone-mdm6600.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/devm-helpers.h>
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/interrupt.h>
@@ -561,10 +562,6 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 	if (!ddata)
 		return -ENOMEM;
 
-	INIT_DELAYED_WORK(&ddata->bootup_work,
-			  phy_mdm6600_deferred_power_on);
-	INIT_DELAYED_WORK(&ddata->status_work, phy_mdm6600_status);
-	INIT_DELAYED_WORK(&ddata->modem_wake_work, phy_mdm6600_modem_wake);
 	init_completion(&ddata->ack);
 
 	ddata->dev = &pdev->dev;
@@ -574,6 +571,21 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 	if (error)
 		return error;
 
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->bootup_work,
+					     phy_mdm6600_deferred_power_on);
+	if (error)
+		return error;
+
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->status_work,
+					     phy_mdm6600_status);
+	if (error)
+		return error;
+
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->modem_wake_work,
+					     phy_mdm6600_modem_wake);
+	if (error)
+		return error;
+
 	phy_mdm6600_init_irq(ddata);
 	schedule_delayed_work(&ddata->bootup_work, 0);
 
@@ -621,9 +633,11 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 
 cleanup:
 	if (error < 0) {
-		phy_mdm6600_device_power_off(ddata);
 		pm_runtime_disable(ddata->dev);
 		pm_runtime_dont_use_autosuspend(ddata->dev);
+		cancel_delayed_work_sync(&ddata->modem_wake_work);
+		cancel_delayed_work_sync(&ddata->bootup_work);
+		phy_mdm6600_device_power_off(ddata);
 	}
 
 	return error;
-- 
2.25.1

