Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142527;
	b=o/jV9/gKq2X0/Ww2sobhtr/ybguA+zz5yzdFnQ2RQ83lyNqAWLwgi8Cvcej379EaKi6b
	 fP/TOL6L3Ap/nb+J42A06YMiPsHpcI+C1FqfIQecycXW2aMqLGZFVv2L3ToeSsq4yLu59
	 Ym3oadC1fSfiy8VHd3X+QlcBU0pfK+Z67jokJ4Z/IvD307omBmhQS8UFrht/7BLQCnlsJ
	 69oemUQi58Pi9a7XkZvGCIOt8tt2xLv8fLuEtOZEnuYSssUhMqnoauBwvPuYLyejDRZc5
	 hcqCZQFveAdvecJAHaAf3IRmtEKhFh4PiQx4NBSweeU3Mo5sk60FCLC5mRRneKh5/hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
	b=kF+OhVPC50t5NUhUY7iXxPXTO3FGEULU0ERWVCLx7omQv7e9mXWYvZxBAu5Rr/lijJxk
	 r79bJiOUkgyyM89ZsSjtiKIUIqD+vhlymtHW2a6mohnMB47n7bgd+7QYcdBjqaZQnn73s
	 kLxn1xEEBw6QeDq7y3JUzIqBT4FUhOs5x0KLcSEcpGdM6ntnyTrdlDKzvvDM0kk7EtmLI
	 2yH2We6v3pFl7SvnN8hZQPmBaYJEF+zL40BhwwbcrfvovgbJHfCIrN9c8NoLHkzOfXrOW
	 MhZUJ6h9rIuXwq7T2Qv3RHnrwFFGKS6k4fuWk0MsCWgS2OIr4XTKLrxx9GtSm7+rwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfM1eMzJ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2305606A696
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:15:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2305606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfM1eMzJ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso4202796eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:15:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142526; x=1797747326; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=WfM1eMzJQKxLyrcN8pTlFeGqiCAhVGZwGB4kgbtT19ZAtGuWJIE5i2P2U5/ihuBvbc
         W8Euw2h1XCefwyjz+iRauH3bms2cS2/PwcaeenU0eEaYB989gHYmcF3DKHycQxk4Lw3v
         GVIfNT29sGYkylz/GSy7G4PRxQrqX2bF7/tgcYOteOBP7vbOaHQHCgubdM7ECB4n5oy4
         nY7pGKdcF32dZDrR3bHPMFgPG1JQ2vkjK4bjmbpJtuV83EYx/zCxZyd2nZhLDWGDRy20
         dRq0YKJ0TgtITTLZOHCQUY47d6XciofRqFX1OC/jeBsng7fMDMFB7yJn8HU5yl7Ps5Ez
         KHrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142526; x=1797747326;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=JZKfwBS+M8U8pit1zwbDxQcMCXogDF3nNLAHFEC0zKGB826yxt/ams5TYPYi72uN2a
         80yQKxjX2W6ebVt3mPI0y6nN54JKQKgUJnBE67htMqfX+C5kyprJ4Wn6Iuyl6Zbw7vfJ
         g2IbHnsc3+WOq+Jr/ClZ/4G8hw6mrvcviY7kRRGUzZ6WBxHlDe/94OoPQeOw8UL1yJjW
         tg3hTS+XrkWz1P12JjH7g8kK6288tVUor4vpULiDWnbuIN7Z8B27wzteAdL5o1J3UviN
         eIYsADUqFRZ1Acn1YuFJ/Fd/O03ZmwP/13pu/ggyX12hAFe2AWRVNNYdCw6Rj56rcgEQ
         TWAg==
X-Forwarded-Encrypted: i=1; AL+hErEhNyjRhA0LbL1TOZM7o1LmB5/myS1dfLS3QVCqeyokQxJfjJLGbMkqrkoV7QBG21CUUmXHgr4+e+JYqkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+vEb4APJ5sw/K1L9yGE4E6EzAYw/KsyEatZT+yCQ26oizd8oN
	Dy9laQSEMD23bokwFJ2nxgl+LeQmR56L212HEL2ZJrVFAIs0nUlY1h8I
X-Gm-Gg: AZFdTZdFe2rnCd3GTKogqwbndx1RsW8G4qR2OWL9m2Ta48N93wtmehLOsCXs9E8gCcn
	cQYrvW3bYn/tAJjAPhGSVYkS7IL27TRwuhOzjt3I3BWeD0EDVkCaBicZ1P40RTNcshuMP9zrOf5
	pjYZIQJa10/c9IU+L9BRARGMSqC70s8gzhlAShary7u5BPRKj2yLQ7NXX8oU60Q1ggsjF1IWF6g
	YuVmUcdVuQRorAGaSqR5QGbHe+NuHfZMhzM1tMIRZrLzLSIzUAlWf2mrZYLAHPvqaWMIiJLm19x
	HaHR1R4icy5M+Z9pA7t3pyweyGaWNjGOUejkcvtSflrd2wOPaG4bMzSa0xrz7oPmS2533WIuAuP
	fwJAgVfmkzV9GMOuoNZEL9ESwsxIpCk5Ia3eAI9cNtLtaiMZ8ExnJ+Ln1DwaX8PK/+NKDyiZ795
	NQpcNAs/eGLNkH1mcM48UMUOGeh9vEPEJdqUGRfwWa/gygWxbvg5f3oO5YoiLDcKzUe0reua+cz
	8kcUFp8wuKONZJQc+pIKV6uBMUF1DKI3q8+gGGGXVX2V74pG06ofPMp76UzbuuTH7/If+uDtJTZ
	7pv2uqrrPaAPDQoNtO6QiVQRUAT32nJZmatN7xACCE00kNMCGUPxGazKAXWNRkcWhHan2WcbAFW
	+oFgEL6m/GzEuQjTWBA==
X-Received: by 2002:a05:7300:7b92:b0:387:4814:2c64 with SMTP id 5a478bee46e88-389f6428ca1mr3990453eec.24.1797142525836;
        Sat, 12 Dec 2026 22:15:25 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:25 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:57 -0800
Subject: [PATCH v2 8/9] pinctrl: max7360: Pass parent fwnode via
 pinctrl_desc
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-8-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

max7360_pinctrl_probe() calls device_set_of_node_from_dev() to copy the
parent MFD device's OF node onto the child platform device. That
mutates a live registered platform device during probe and leaves
dev->of_node and dev->fwnode out of sync, which leaked the OF node
reference on kernels between commit 7b5b51b2b05c ("driver core:
platform: count references to all kinds of firmware nodes") and
commit ff4e64e69415 ("software node: ignore primary nodes in
device_remove_software_node()"), and underflows any secondary software
node attached to the parent OF node during platform_device_release().

Drop device_set_of_node_from_dev() and pass the parent device's firmware
node directly via pinctrl_desc.fwnode.

Fixes: b4b993c0e394 ("pinctrl: Add MAX7360 pinctrl driver")
Reviewed-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max7360.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max7360.c b/drivers/pinctrl/pinctrl-max7360.c
index abfaff468bad..9532d4612cdf 100644
--- a/drivers/pinctrl/pinctrl-max7360.c
+++ b/drivers/pinctrl/pinctrl-max7360.c
@@ -14,6 +14,7 @@
 #include <linux/mfd/max7360.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/stddef.h>
 
@@ -190,10 +191,10 @@ static int max7360_pinctrl_probe(struct platform_device *pdev)
 	 * This MFD sub-device does not have any associated device tree node:
 	 * properties are stored in the device node of the parent (MFD) device
 	 * and this same node is used in phandles of client devices.
-	 * Reuse this device tree node here, as otherwise the pinctrl subsystem
-	 * would be confused by this topology.
+	 * Pass this firmware node to the pinctrl core, as otherwise the
+	 * pinctrl subsystem would be confused by this topology.
 	 */
-	device_set_of_node_from_dev(dev, dev->parent);
+	pd->fwnode = dev_fwnode(dev->parent);
 
 	chip->pctldev = devm_pinctrl_register(dev, pd, chip);
 	if (IS_ERR(chip->pctldev))

-- 
2.56.1.987.g2ec0ab4260-goog

