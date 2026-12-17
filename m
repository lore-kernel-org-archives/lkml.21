Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466376;
	b=X9vLIw24GBGu+/FKl4l1GrurVtOaimtLmhKAVn++KVa92iuXblwYcGGmYkOgSeQLpYXW
	 rNY4e2oidCC1aOZD/QJ21vTo3fqyURgHu/4ac7EEzXVxLPwIBqe7bpASKfoTs9XVTCTuc
	 Ib4tOsdeLlrm1//RZNi1iJy5m8/kvXCIWolP7WZ8gF+LxURWwZKpWcC4AyH2WWuEGITyS
	 lKsG2zoX+wFzhe5VmrgUUUY8L5Q8hCtL6GsNnOoEBTa51sdb32F8Yb/nSzbGHi4965oCi
	 SHeaPiQ917wthgqfHeDH/ADMMTPfZPXHKWizQP6kmIjdIYuOolLeQJIwd+uf/dkwppA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
	b=L3qv/erJI7fmpu7FOgN3MbHJReVDtUAtqv5ZVrhijbIf5CKzzazTgtrvjGPr6xD3zfoH
	 hQmwSsMzwgiRdW6v03TWNgZ3g2KRlXLDOPZLoCXuLQuxnr2KKKIBif/yq2YPbFBrSO0yT
	 ZTdIjaO2iAb7RhJ0EiDqW+cd+RdgtWbpDC+1XD/RhcEVjJMvbrMmR/w5oI7IHi47LKZ80
	 UKVhl6RHp+RimYoLLdsmQ8kCQdgH6XpbWRGU8znYTpemX4khotkR7FdmDSCZx4Nxwf5ua
	 YOFXmjlFYtaKAJ531F+xPOqyVQ4qgsdTe/TAwB2wqoufKP6BUyz2rOLhfybZGJcXQ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="SYU/53J9";
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DBA6606A689
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DBA6606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=SYU/53J9
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4b8587b395aso152102fac.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797466374; x=1798071174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
        b=SYU/53J9HxBhA/Tk910A8jZOpvYEhHFYGHybLphV3ckZa/8JViECtcmyhV+jzt0vjv
         Vt/b3vmErtRWLA3TU6YZiS8CthZvjs+1/zXTz9Rszla2eOhJqv+Vsam1U9HveoGZiAPE
         h3NEvoY+SLmh2gjVbTBm0HGJ1RDbZEJgRKtLu9vjlqWtlNr0YNJZ+8sIBpy1rvE8zSUG
         EjwoOjNvXYWf0Al6IH51i8UJ7K26yl59FL6rA8jk+WMFYmz1dh+QPtbPuaKAt4xWNFLy
         nJMsMMgH+VU5M0sFF0qmN1pTIT8kPs0p+1R5i+AVECQKLo/MobuJPUb5EHpNXLnuDWQJ
         JTng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466374; x=1798071174;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hGhwNMpNznSCUlWIGXMiv26ryyZC8J8ybE5rMbtApPY=;
        b=tY7Pr5Oa2L/3CIh7VCi2+yzQ25Gd64nv6VIaZ2aweHYIWfPGSH3sA3SILN+LJlSulB
         FUQv/Sqx+A3JGlM9AvSMbOFCsZ27jWLtZHDlAr3aaH6hfRs5Cg5gPvGpszbue1WaBfh1
         4YXMhmfyMFX026pleanH14j7perJJIbbQARAlcIAvtI4d0Hwc9exGqDmy8vv0/CSkerF
         Dc8JZEvmwsoqAds2L2u755YTVp1w2fvl/SjgUxXxohyvBp/Toa33k8skBUY79h3QPGXe
         ZFm1xYft5C4rV5YqTAxEqG4+geamCi2uGoiHrSRGU/H6vpS0cHHFdWBdNIbUcAQkoSYH
         yORw==
X-Forwarded-Encrypted: i=1; AL+hErFqOtIjx/7UKjFqN6NFGK3hLqzBMtsruHSqBjVcDuDib/dcYQakHrddO/0KVtapaQU115EgEtFKiLg2EKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcGrqc+uWCFGN3htvP+K3/4CCUIkHEPtWDWxjyaXBNeuMhMlB9
	+ag0Y5cmYS4I+niGfIPavcJjlORDG+QP+S1QSSr67xZidcZU6lixp6eMkejDU8O47tQ=
X-Gm-Gg: AZFdTZepdx0EwgsAvYJ9To73Qywkn88ejfTJCJRH4Wppluedgr016rAqgxgs1B1z14C
	yJo4LEGKpQGZMweEfhiNYxp4EJXoqZqZNHbMyTdAurlzcsce2lcI3lZb72JrG1bMTlBa+kMzE1K
	e5T/yZH7CMahlJLJTDOvPoqiyRaRHDOxXODjN23JqMxjek2aeqqXAGXgVtop5o1IHWL0QUx2/Bc
	iJrPF+I2EW9+RDwJlOzdsgcPcCpHU/qIQZrWAKLMB2Xn/ncQ+hMW3uLO+A5uKx2Fw3yaY8lHtoJ
	aHJag0s3oIyi49sqThev8apqL3DO9A4QinvEEcse+bhMvWBSoUH+gDuq8cJ7J884AnHo9m3hv0f
	iaRwhPX7mY9QF69eWC3pNnPh4CrfKlf+Uuyn6rxYemM8uW1fT0aLOY2dTpw2dULABUDG+m3OIO4
	Xxxrl0hqFSsesP23fnVmg6xlStGztkOYw8ffqpzFgByXYaFcCnvGodhO0+YLX20V+kS01w+xYAK
	rXirGYN9iBgOw6ZzBJe98+e/qwcJAfCWlFCeJSK78DaE8UsgOnhBH4BFxnIbncU7s9bXYLD883+
	itv+yOiZwaYPMqUgA7QC9eubUooSrdOGcX2O8G7tvld71XgIt7u5Lp31ug==
X-Received: by 2002:a05:6870:ab8a:b0:4f3:4881:9d1 with SMTP id 586e51a60fabf-50c8bcc2968mr29748fac.25.1797466374373;
        Wed, 16 Dec 2026 16:12:54 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm6077088fac.2.2026.12.16.16.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:12:54 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk
Cc: Daniel Thompson <daniel@riscstar.com>,
	ansuelsmth@gmail.com,
	donggeunyoo.kernel@gmail.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	devicetree@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Subject: [PATCH net-next v3 2/2] net: phy: qcom: qca808x: Add regulator management
Date: Wed, 16 Dec 2026 18:12:47 -0600
Message-ID: <20261217001248.2558159-3-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217001248.2558159-1-elder@riscstar.com>
References: <20261217001248.2558159-1-elder@riscstar.com>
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

From: Daniel Thompson <daniel@riscstar.com>

QCA8081 appears in embedded board designs paired with GPIO controlled
regulators for its power rails. Add logic to allow these regulators to
be turned on during a probe.

In order to avoid the complexity of tracking state for suspend with and
without WoL we take a tremendously simple "always-on" approach to
regulator management, essentially relying on BMCR_PDOWN to conserve
power when the phy device exists.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Co-developed-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
v6: - Added Maxime's Reviewed-by tag

 drivers/net/phy/qcom/qca808x.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/net/phy/qcom/qca808x.c b/drivers/net/phy/qcom/qca808x.c
index 59084c03e7a95..ec05b77b99542 100644
--- a/drivers/net/phy/qcom/qca808x.c
+++ b/drivers/net/phy/qcom/qca808x.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0+
 
 #include <linux/phy.h>
+#include <linux/regulator/consumer.h>
 #include <linux/module.h>
 
 #include "qcom.h"
@@ -181,15 +182,43 @@ static void qca808x_fill_possible_interfaces(struct phy_device *phydev)
 		__set_bit(PHY_INTERFACE_MODE_2500BASEX, possible);
 }
 
+static int qca808x_power_on(struct phy_device *phydev)
+{
+	static const char * const regulator_names[] = {
+		"avdd18", "vdd", "vdd18", "vdd125"
+	};
+	struct device *dev = &phydev->mdio.dev;
+	u32 count = 0;
+	int ret;
+
+	for (u32 i = 0; i < ARRAY_SIZE(regulator_names); i++) {
+		ret = devm_regulator_get_enable_optional(dev, regulator_names[i]);
+		if (!ret)
+			count++;
+		else if (ret != -ENODEV)
+			return ret;
+	}
+
+	if (count)
+		fsleep(phydev->mdio.reset_assert_delay);
+
+	return 0;
+}
+
 static int qca808x_probe(struct phy_device *phydev)
 {
 	struct device *dev = &phydev->mdio.dev;
 	struct qca808x_priv *priv;
+	int ret;
 
 	priv = devm_kzalloc_obj(dev, *priv);
 	if (!priv)
 		return -ENOMEM;
 
+	ret = qca808x_power_on(phydev);
+	if (ret)
+		return ret;
+
 	priv->led_polarity_mode = QCA808X_PHY_LED_UNSET;
 
 	phydev->priv = priv;
-- 
2.53.0

