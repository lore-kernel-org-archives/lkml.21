Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796175633;
	b=4mmg5Y/LGI8NjHHy34j8JugLHHgFhKufHaJjk/ZqubYSO+VtlfYCbJ/AhALvkf/zOUEY
	 5K+0KTqw2DU2XuaC4+KqtihyXd5WBAuW+WDwFgYyxyTGChA9dEBFdwKtnTqV4yBvwUPhG
	 oGra/n66Y0I7HOQ8g5EBeuOKWqHWvnZE2DHcbXI7TBpKGf3H028iXSS6mqKsn/v7UXgJ4
	 1I3cKkkuwqaa6c4h9dwUy0ccR+ViXokxRcZ36ji0jXkIqhdJ2m8ePO+CPHIwhdKJsty5a
	 L4KX0DPX8+qAmSXmnYweGwOmxQaHhkDq0l6twEfP8gbesBeEFBPnPqBRucaHGipOpiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796175633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FKG2pmxAIMFhQNG1lgy4+O8ijPQJUl1drabJzFh2+2s=;
	b=bZRxw2wSlLb7wnumnZm46NzXODWkKal1POEKYHEjV8MyCjc6l/XLzybriFqCBoTFTpO1
	 GaN0vw6IImPvem/H7RjcfnWKtgd15nzfQt6SLr+S06qgrpItx9sL7aukJZNhYZey3bNw+
	 INjo2TC/MjnEHVb5RrrUmNBu1+j3CL3AZ0sz8aFy0fH/f5y2DLaxQPc45KL1vJhHDrlUO
	 qpCGuCJIVq5htZfvHxnlbIXFLZM9dbwiql01V2FrRWj1hwn45T/hArDxxrDTE8esssVmD
	 RYDNIA5rf/tJi0if9JPIBl4zx3+TplmlbDaBmDs3hlxqQXy53GmyRntDANbh7McbYlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2oYhVUH;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD4AB606A329
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD4AB606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2oYhVUH
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so5883709a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175632; x=1796780432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FKG2pmxAIMFhQNG1lgy4+O8ijPQJUl1drabJzFh2+2s=;
        b=r2oYhVUHZuoT7vXKCJCgOU6jW+qqrmY8Ih2Z5L9lN6iE+1O8wNppjdRadz3sYQkHQs
         OGmOOhQrun+JXbjFeHJ5wMQWfQUhzpfk0DxVx7AaNCELU+eXM47TLjIdNZhtUM+drKuP
         zGt6G9UTYJg7NvdTwAZZmdVnL3+MlEVvx4ILaMDsPckGuVrFDFVDtRA9FE1KlE3FMx91
         IggMQW8MiXAuQmqtYNvrgNrK+FHRgJ96pQNxE3Y1ILs9jKfYQ0iIeJv8OpcZguD8GwwM
         T8PlGHDjAE5qMb+bfO+BDno5i+v0fS8/HEl+b23TIk+vnUZe1FwmkJIHb1WGFBXAWIMc
         Azpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175632; x=1796780432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FKG2pmxAIMFhQNG1lgy4+O8ijPQJUl1drabJzFh2+2s=;
        b=XTV46t9vbjmBNfLadVyi/2IwRSXHmm5twZxkanCES2pEI931czpSagEYsFtDDz1v69
         dq+zAMs27ec9PuZmRf/LU6F1W8Wq1Z0guLUKWt8XxAt14GLqMdORBJHsQnV0Aln6JQpF
         kSyhkiZ0wd3VAukbutqQhMtFhmGd9mPRrNR5hmKWpWyYJwwhD4viaLUTGS7qEjAPP7ec
         Xh/PGhmrl/Rcenl9LVQumftYKM5VUuBlBAM77yjuEnyWoIUFk9UqAquh1xu09j+KqTsE
         cKvcZGBkEzk971ENDJROhk/NMgoT7xH0xMP3SmDSoRotCv/bTBXcZERaC0ZG/X8Bxj+U
         Hihg==
X-Forwarded-Encrypted: i=1; AL+hErFFsckOrMu4wWF+TFInhT87eKRi4uISD71GVIeV4vsCdhfDI0SsFL1M9SyCLaSUF+GJ3wvG4iXhnne7bvQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kORCzUT75OPloDtIEpVocBV6tfEhDfsnbQdutoOd9W2d5CgMg
	xX/L+fEy8/xMWJi345o+U6Y/FSakNpg+Fj1PvPc1xmGlKaaf/NsaMZyF
X-Gm-Gg: AZFdTZcHhNo9ulklmH1iJ2+jGzjEupHlcC4fkPwS+3bsXeZSP25jIe6bG0Ncv5O0cn9
	qqqaGwMHUWcfFuMdYzQZgnZX3gszCwziQmlzGLUNM+qMsHGPaiecMi2uBivdNNyYhoMk3DNXDN8
	cUnqG4jxkdi2TfUeKhYfhzosLmATPoHNPEMXkdEbyt+wkFdUToeQfzjm4BJvmr8wM+WUsjEar5V
	069JV92E3/b5Lt2xgGK02IU/Sebi+RdxNQGsxA8VSnD4DrCRtixUkJugTOI7K9XZYkpZ6VHMcNm
	InVUkuFqPYDPpIvEx0jW9WZGmqRSz+lu/HtyDZL/HTnbfBwMz4rH0nW8qyMwHVymmadzCF4HrLA
	jUmVMoXwysR+A7mxuVw/y37YmFRBqOlNPipip4kBBycY5Shkt1L8uv1v2dIWlQM39THbk5hbcX+
	LLOlX5rkem4IIlBVagpWd8Vj8zSuNK2gPTflcwm1Irbl1giAToTO+L5wbr+JyM42TRnMIohP32f
	7FYyfuQeYq2W09y93a/mhlsxAgiQNTbMI4ab5g7fgKnVdfxWcw9kAM1Jgw7o9z8AA/b6XZukdbN
	Bc/st1n6/WGkbG1Va9vUyllvDc9EJHZoQNbE4XdV5/n+P4UFvin4FNF4tw+pxnHgFW2qN2hdkmi
	1JnF5CdkspFkG08oMuQ==
X-Received: by 2002:a17:90b:4a48:b0:3a8:495b:d64b with SMTP id 98e67ed59e1d1-3b41c7b5dedmr36432008a91.4.1796175631836;
        Tue, 01 Dec 2026 17:40:31 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:31 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>
Subject: [PATCH v10 4/4] phy: nuvoton: phy-ma35d1-usb2: extend to dual-port with OTG support
Date: Wed,  2 Dec 2026 09:40:01 +0800
Message-ID: <20261202014001.424366-5-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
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

PHY0 and PHY1 use the same power-on/reset sequence in USBPMISCR, with
PHY1 control bits shifted 16 positions relative to PHY0.  A separate
driver for PHY1 would duplicate this logic, so the existing driver is
extended to manage both ports.

The original driver polled only DEVCKSTB after releasing PHY0 from
reset.  When USB0 operates in host mode (USB ID pin floating or tied
high) only HSTCKSTB and CK12MSTB assert; DEVCKSTB never sets.  Polling
exclusively for DEVCKSTB in host mode causes a 1 ms timeout on every
phy_init() call from the EHCI driver.  The init callback is changed to
accept either host-mode or device-mode clock stability, whichever
asserts first.

The init callback handles PHY reset and clock-stable polling.  The
power_on and power_off callbacks only gate the HUSBH0_GATE clock shared
by both ports, so it stays off when neither port is in use.  If a PHY
already in operation mode does not report stable clocks, it is reset
before failing.

A read-only USB role switch is registered for PHY0 to expose the USB0
role to userspace via the standard role-switch sysfs interface.  The
.set callback returns -EOPNOTSUPP because the hardware mux is fully
automatic with no software override path.  When CONFIG_USB_ROLE_SWITCH
is not enabled, the registration returns -ENODEV and the driver skips
the role switch gracefully without failing probe.

Two new optional device-tree properties are implemented:
  - nuvoton,rcalcode: writes per-port 4-bit resistor calibration trim
    codes to the RCALCODE field in USBPMISCR.
  - nuvoton,oc-active-high: sets the UHOVRCURH bit in MISCFCR0 to treat
    the over-current detect input as active-high.  When absent, the bit
    is cleared (active-low) regardless of the bootloader setting.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
---
 drivers/phy/nuvoton/Kconfig           |   2 +
 drivers/phy/nuvoton/phy-ma35d1-usb2.c | 300 ++++++++++++++++++++------
 2 files changed, 236 insertions(+), 66 deletions(-)

diff --git a/drivers/phy/nuvoton/Kconfig b/drivers/phy/nuvoton/Kconfig
index d02cae2db315a..573acd03e6c58 100644
--- a/drivers/phy/nuvoton/Kconfig
+++ b/drivers/phy/nuvoton/Kconfig
@@ -6,7 +6,9 @@ config PHY_MA35_USB
 	tristate "Nuvoton MA35 USB2.0 PHY driver"
 	depends on ARCH_MA35 || COMPILE_TEST
 	depends on OF
+	depends on USB_ROLE_SWITCH || !USB_ROLE_SWITCH
 	select GENERIC_PHY
+	select MFD_SYSCON
 	help
 	  Enable this to support the USB2.0 PHY on the Nuvoton MA35
 	  series SoCs.
diff --git a/drivers/phy/nuvoton/phy-ma35d1-usb2.c b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
index 0b9976fb15c17..c81c157d91bd9 100644
--- a/drivers/phy/nuvoton/phy-ma35d1-usb2.c
+++ b/drivers/phy/nuvoton/phy-ma35d1-usb2.c
@@ -1,5 +1,11 @@
 // SPDX-License-Identifier: GPL-2.0
 /*
+ * Nuvoton MA35D1 USB 2.0 PHY driver
+ *
+ * Supports PHY0 (USB0 OTG port, shared between DWC2 gadget and EHCI0/OHCI0)
+ * and PHY1 (USB1 host-only port, used by EHCI1/OHCI1). The hardware mux on
+ * PHY0 switches automatically via the USB ID pin.
+ *
  * Copyright (C) 2024 Nuvoton Technology Corp.
  */
 #include <linux/bitfield.h>
@@ -12,116 +18,276 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/regmap.h>
+#include <linux/usb/role.h>
 
-/* USB PHY Miscellaneous Control Register */
-#define MA35_SYS_REG_USBPMISCR	0x60
-#define PHY0POR			BIT(0)  /* PHY Power-On Reset Control Bit */
-#define PHY0SUSPEND			BIT(1)  /* PHY Suspend; 0: suspend, 1: operaion */
-#define PHY0COMN			BIT(2)  /* PHY Common Block Power-Down Control */
-#define PHY0DEVCKSTB			BIT(10) /* PHY 60 MHz UTMI clock stable bit */
+#define MA35_SYS_PWRONOTP		0x04
+#define PWRONOTP_USBP0ID		BIT(16)
+
+#define MA35_SYS_USBPMISCR		0x60
+#define USBPMISCR_PHY_POR(n)		BIT(0  + (n) * 16)
+#define USBPMISCR_PHY_SUSPEND(n)	BIT(1  + (n) * 16)
+#define USBPMISCR_PHY_COMN(n)		BIT(2  + (n) * 16)
+#define USBPMISCR_PHY_HSTCKSTB(n)	BIT(8  + (n) * 16)
+#define USBPMISCR_PHY_CK12MSTB(n)	BIT(9  + (n) * 16)
+#define USBPMISCR_PHY_DEVCKSTB(n)	BIT(10 + (n) * 16)
+/* Mask for control bits (POR, SUSPEND, COMN) */
+#define USBPMISCR_PHY_CTL_MASK(n)	(0x7u << ((n) * 16))
+/* Host-mode ready */
+#define USBPMISCR_PHY_HOST_READY(n)	(USBPMISCR_PHY_SUSPEND(n)  | \
+					 USBPMISCR_PHY_HSTCKSTB(n) | \
+					 USBPMISCR_PHY_CK12MSTB(n))
+/* Device-mode ready */
+#define USBPMISCR_PHY_DEV_READY(n)	(USBPMISCR_PHY_SUSPEND(n)  | \
+					 USBPMISCR_PHY_DEVCKSTB(n))
+/* RCALCODE: 4-bit resistor trim */
+#define USBPMISCR_RCAL_SHIFT(n)		(12 + (n) * 16)
+#define USBPMISCR_RCAL_MASK(n)		GENMASK(USBPMISCR_RCAL_SHIFT(n) + 3, \
+						USBPMISCR_RCAL_SHIFT(n))
+
+#define MA35_SYS_MISCFCR0		0x70
+/* USB host over-current detect polarity (shared, both ports) */
+#define MISCFCR0_UHOVRCURH		BIT(12)
+
+#define MA35_PHY_NUM			2
+
+struct ma35_phy_port {
+	struct phy *phy;
+	u32 idx;
+};
 
 struct ma35_usb_phy {
-	struct clk *clk;
 	struct device *dev;
 	struct regmap *sysreg;
+	struct clk *clk;
+	struct ma35_phy_port port[MA35_PHY_NUM];
+	struct usb_role_switch *role_sw;
 };
 
-static int ma35_usb_phy_power_on(struct phy *phy)
+static int ma35_usb_phy_wait_ready(struct ma35_usb_phy *p, u32 n,
+				   u32 *val)
 {
-	struct ma35_usb_phy *p_phy = phy_get_drvdata(phy);
-	unsigned int val;
+	if (n == 0)
+		return regmap_read_poll_timeout(p->sysreg, MA35_SYS_USBPMISCR,
+						*val,
+						((*val & USBPMISCR_PHY_HOST_READY(0)) ==
+						 USBPMISCR_PHY_HOST_READY(0)) ||
+						((*val & USBPMISCR_PHY_DEV_READY(0)) ==
+						 USBPMISCR_PHY_DEV_READY(0)),
+						10, 1000);
+
+	return regmap_read_poll_timeout(p->sysreg, MA35_SYS_USBPMISCR, *val,
+					(*val & USBPMISCR_PHY_HOST_READY(n)) ==
+					USBPMISCR_PHY_HOST_READY(n),
+					10, 1000);
+}
+
+static int ma35_usb_phy_init(struct phy *phy)
+{
+	struct ma35_phy_port *port = phy_get_drvdata(phy);
+	struct ma35_usb_phy *p = container_of(port - port->idx,
+					      struct ma35_usb_phy, port[0]);
+	u32 n = port->idx;
+	u32 val;
 	int ret;
 
-	ret = clk_prepare_enable(p_phy->clk);
-	if (ret < 0) {
-		dev_err(p_phy->dev, "Failed to enable PHY clock: %d\n", ret);
+	ret = clk_prepare_enable(p->clk);
+	if (ret) {
+		dev_err(p->dev, "failed to enable clock: %d\n", ret);
 		return ret;
 	}
 
-	regmap_read(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, &val);
-	if (val & PHY0SUSPEND) {
-		/*
-		 * USB PHY0 is in operation mode already
-		 * make sure USB PHY 60 MHz UTMI Interface Clock ready
-		 */
-		ret = regmap_read_poll_timeout(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, val,
-						val & PHY0DEVCKSTB, 10, 1000);
-		if (ret == 0)
-			return 0;
-	}
+	regmap_read(p->sysreg, MA35_SYS_USBPMISCR, &val);
 
-	/*
-	 * reset USB PHY0.
-	 * wait until USB PHY0 60 MHz UTMI Interface Clock ready
-	 */
-	regmap_update_bits(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, 0x7, (PHY0POR | PHY0SUSPEND));
+	if ((val & USBPMISCR_PHY_SUSPEND(n)) &&
+	    !ma35_usb_phy_wait_ready(p, n, &val))
+		goto out;
+
+	regmap_update_bits(p->sysreg, MA35_SYS_USBPMISCR,
+			   USBPMISCR_PHY_CTL_MASK(n),
+			   USBPMISCR_PHY_POR(n) | USBPMISCR_PHY_SUSPEND(n));
 	udelay(20);
 
-	/* make USB PHY0 enter operation mode */
-	regmap_update_bits(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, 0x7, PHY0SUSPEND);
+	regmap_update_bits(p->sysreg, MA35_SYS_USBPMISCR,
+			   USBPMISCR_PHY_CTL_MASK(n),
+			   USBPMISCR_PHY_SUSPEND(n));
 
-	/* make sure USB PHY 60 MHz UTMI Interface Clock ready */
-	ret = regmap_read_poll_timeout(p_phy->sysreg, MA35_SYS_REG_USBPMISCR, val,
-					val & PHY0DEVCKSTB, 10, 1000);
-	if (ret == -ETIMEDOUT) {
-		dev_err(p_phy->dev, "Check PHY clock, Timeout: %d\n", ret);
-		clk_disable_unprepare(p_phy->clk);
-		return ret;
-	}
+	ret = ma35_usb_phy_wait_ready(p, n, &val);
+	if (ret)
+		dev_err(p->dev, "USB PHY%u clock not stable (USBPMISCR=0x%08x)\n",
+			n, val);
+out:
+	clk_disable_unprepare(p->clk);
+	return ret;
+}
 
-	return 0;
+static int ma35_usb_phy_power_on(struct phy *phy)
+{
+	struct ma35_phy_port *port = phy_get_drvdata(phy);
+	struct ma35_usb_phy *p = container_of(port - port->idx,
+					      struct ma35_usb_phy, port[0]);
+
+	return clk_prepare_enable(p->clk);
 }
 
 static int ma35_usb_phy_power_off(struct phy *phy)
 {
-	struct ma35_usb_phy *p_phy = phy_get_drvdata(phy);
+	struct ma35_phy_port *port = phy_get_drvdata(phy);
+	struct ma35_usb_phy *p = container_of(port - port->idx,
+					      struct ma35_usb_phy, port[0]);
 
-	clk_disable_unprepare(p_phy->clk);
+	clk_disable_unprepare(p->clk);
 	return 0;
 }
 
 static const struct phy_ops ma35_usb_phy_ops = {
+	.init = ma35_usb_phy_init,
 	.power_on = ma35_usb_phy_power_on,
 	.power_off = ma35_usb_phy_power_off,
 	.owner = THIS_MODULE,
 };
 
+static int ma35_role_sw_set(struct usb_role_switch *sw, enum usb_role role)
+{
+	return -EOPNOTSUPP;
+}
+
+static enum usb_role ma35_role_sw_get(struct usb_role_switch *sw)
+{
+	struct ma35_usb_phy *p = usb_role_switch_get_drvdata(sw);
+	u32 val;
+
+	regmap_read(p->sysreg, MA35_SYS_PWRONOTP, &val);
+
+	return (val & PWRONOTP_USBP0ID) ? USB_ROLE_HOST : USB_ROLE_DEVICE;
+}
+
+static int ma35_role_switch_init(struct platform_device *pdev,
+				 struct ma35_usb_phy *p)
+{
+	struct usb_role_switch_desc sw_desc = {0};
+
+	sw_desc.set = ma35_role_sw_set;
+	sw_desc.get = ma35_role_sw_get;
+	sw_desc.allow_userspace_control = true;
+	sw_desc.driver_data = p;
+	sw_desc.fwnode = dev_fwnode(&pdev->dev);
+
+	p->role_sw = usb_role_switch_register(&pdev->dev, &sw_desc);
+	if (IS_ERR(p->role_sw)) {
+		if (PTR_ERR(p->role_sw) == -ENODEV) {
+			p->role_sw = NULL;
+			return 0;
+		}
+		return dev_err_probe(&pdev->dev, PTR_ERR(p->role_sw),
+				     "failed to register role switch\n");
+	}
+
+	return 0;
+}
+
+static void ma35_role_switch_exit(struct ma35_usb_phy *p)
+{
+	if (p->role_sw) {
+		usb_role_switch_unregister(p->role_sw);
+		p->role_sw = NULL;
+	}
+}
+
+static struct phy *ma35_usb_phy_xlate(struct device *dev,
+				      const struct of_phandle_args *args)
+{
+	struct ma35_usb_phy *p = dev_get_drvdata(dev);
+	u32 idx;
+
+	if (args->args_count == 0)
+		idx = 0;
+	else
+		idx = args->args[0];
+
+	if (idx >= MA35_PHY_NUM)
+		return ERR_PTR(-EINVAL);
+
+	return p->port[idx].phy;
+}
+
 static int ma35_usb_phy_probe(struct platform_device *pdev)
 {
 	struct phy_provider *provider;
-	struct ma35_usb_phy *p_phy;
-	struct phy *phy;
+	struct ma35_usb_phy *p;
+	int n, ret;
+	u32 code;
 
-	p_phy = devm_kzalloc(&pdev->dev, sizeof(*p_phy), GFP_KERNEL);
-	if (!p_phy)
+	p = devm_kzalloc(&pdev->dev, sizeof(*p), GFP_KERNEL);
+	if (!p)
 		return -ENOMEM;
 
-	p_phy->dev = &pdev->dev;
-	platform_set_drvdata(pdev, p_phy);
+	p->dev = &pdev->dev;
+	platform_set_drvdata(pdev, p);
+
+	p->sysreg = syscon_regmap_lookup_by_phandle(pdev->dev.of_node,
+						     "nuvoton,sys");
+	if (IS_ERR(p->sysreg))
+		return dev_err_probe(&pdev->dev, PTR_ERR(p->sysreg),
+				     "failed to get SYS regmap\n");
+
+	p->clk = devm_clk_get(&pdev->dev, NULL);
+	if (IS_ERR(p->clk))
+		return dev_err_probe(&pdev->dev, PTR_ERR(p->clk),
+				     "failed to get clock\n");
+
+	for (n = 0; n < MA35_PHY_NUM; n++) {
+		if (of_property_read_u32_index(pdev->dev.of_node,
+					       "nuvoton,rcalcode", n, &code))
+			continue;
+
+		if (code > 15)
+			return dev_err_probe(&pdev->dev, -EINVAL,
+					     "rcalcode[%d] %u out of range (0-15)\n",
+					     n, code);
+
+		regmap_update_bits(p->sysreg, MA35_SYS_USBPMISCR,
+				   USBPMISCR_RCAL_MASK(n),
+				   code << USBPMISCR_RCAL_SHIFT(n));
+	}
+
+	regmap_update_bits(p->sysreg, MA35_SYS_MISCFCR0, MISCFCR0_UHOVRCURH,
+			   of_property_read_bool(pdev->dev.of_node,
+						 "nuvoton,oc-active-high") ?
+			   MISCFCR0_UHOVRCURH : 0);
 
-	p_phy->sysreg = syscon_regmap_lookup_by_phandle(pdev->dev.of_node, "nuvoton,sys");
-	if (IS_ERR(p_phy->sysreg))
-		return dev_err_probe(&pdev->dev, PTR_ERR(p_phy->sysreg),
-				     "Failed to get SYS registers\n");
+	for (n = 0; n < MA35_PHY_NUM; n++) {
+		p->port[n].idx = n;
 
-	p_phy->clk = of_clk_get(pdev->dev.of_node, 0);
-	if (IS_ERR(p_phy->clk))
-		return dev_err_probe(&pdev->dev, PTR_ERR(p_phy->clk),
-				     "failed to find usb_phy clock\n");
+		p->port[n].phy = devm_phy_create(&pdev->dev, pdev->dev.of_node,
+						 &ma35_usb_phy_ops);
+		if (IS_ERR(p->port[n].phy))
+			return dev_err_probe(&pdev->dev, PTR_ERR(p->port[n].phy),
+					     "failed to create PHY%d\n", n);
 
-	phy = devm_phy_create(&pdev->dev, NULL, &ma35_usb_phy_ops);
-	if (IS_ERR(phy))
-		return dev_err_probe(&pdev->dev, PTR_ERR(phy), "Failed to create PHY\n");
+		phy_set_drvdata(p->port[n].phy, &p->port[n]);
+	}
 
-	phy_set_drvdata(phy, p_phy);
+	ret = ma35_role_switch_init(pdev, p);
+	if (ret)
+		return ret;
 
-	provider = devm_of_phy_provider_register(&pdev->dev, of_phy_simple_xlate);
-	if (IS_ERR(provider))
+	provider = devm_of_phy_provider_register(&pdev->dev, ma35_usb_phy_xlate);
+	if (IS_ERR(provider)) {
+		ma35_role_switch_exit(p);
 		return dev_err_probe(&pdev->dev, PTR_ERR(provider),
-				     "Failed to register PHY provider\n");
+				     "failed to register PHY provider\n");
+	}
+
 	return 0;
 }
 
+static void ma35_usb_phy_remove(struct platform_device *pdev)
+{
+	struct ma35_usb_phy *p = platform_get_drvdata(pdev);
+
+	ma35_role_switch_exit(p);
+}
+
 static const struct of_device_id ma35_usb_phy_of_match[] = {
 	{ .compatible = "nuvoton,ma35d1-usb2-phy", },
 	{ },
@@ -129,9 +295,10 @@ static const struct of_device_id ma35_usb_phy_of_match[] = {
 MODULE_DEVICE_TABLE(of, ma35_usb_phy_of_match);
 
 static struct platform_driver ma35_usb_phy_driver = {
-	.probe		= ma35_usb_phy_probe,
-	.driver	= {
-		.name	= "ma35d1-usb2-phy",
+	.probe = ma35_usb_phy_probe,
+	.remove = ma35_usb_phy_remove,
+	.driver = {
+		.name = "ma35d1-usb2-phy",
 		.of_match_table = ma35_usb_phy_of_match,
 	},
 };
@@ -139,4 +306,5 @@ module_platform_driver(ma35_usb_phy_driver);
 
 MODULE_DESCRIPTION("Nuvoton ma35d1 USB2.0 PHY driver");
 MODULE_AUTHOR("Hui-Ping Chen <hpchen0nvt@gmail.com>");
+MODULE_AUTHOR("Joey Lu <a0987203069@gmail.com>");
 MODULE_LICENSE("GPL");
-- 
2.43.0

