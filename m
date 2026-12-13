Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145175;
	b=JZUe3cYx8ZYeb5ZHYpBAOcT1IX5EResRWushJ9RqRl6RFnzcRbFLrSK4jaQKHtNY04Nk
	 P+vlqcWltSFzqgy+/wmkH5S9I4K0Lh7r1CC5USCp0zEint5dSY3prt15ueKZT2uHzKRIK
	 5If0G9LmN0hGWyGoxxMWJkG0jW+9OCXPjnKUyKSLdvY1edv/h13fjoG5FvP/+NcjAJ7dy
	 DkyFkaQxlLfDKIyaXLdW221qJkShD4iXV1TgIb6I0S3s03PPyeRY3Bs/ioWjAofsy7xOq
	 3ik/yxeJ4QXAySryI4y9f9skBeoHmUNbsEJ6NACWxuY0ckwt38EvtwUVYuFfqQKOsBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
	b=LpU62uRPcC2O8qtGrXOwa0Ya+E4/sUE3l2+mzxsSPUlU+vJdTcrds+Kn1nKhPmgb1lH4
	 y1MsSZxTvDIJ0X0qenyhJlQFmDVBe3kndLU7aHldg2R/vPY/016BlEIy1TkhrwO9oJH/o
	 MVupnogxrWTZz3M1mHGkwXnjbrhDuZSntiH0ZFIRiK1Et53F3cv6SNIZYSszyjV69GY+1
	 elmErU15lwas0q65ten4gPT22qLF4ljyDR41lAsJORcg8NHfSWl4f7/5kOx/qx/2LpAi8
	 p1OOEwtz9yNdJL6gnzO2en4O/UIEyCElP4Ffpi56cZEOmPXxI1QZ7VZaCpesiDhV6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPeP58ss;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D62B606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D62B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dPeP58ss
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4900525c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145174; x=1797749974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=dPeP58ss7Tzjs5DMiEX6JhqPlKF9sCwuLEwk969c7dvVseqF8iG+CBXAbacNw4Kig8
         Cj7SeW8LKkWqO/Q8ddUahb0q4Yqp7Orxjxw1U9HQU39x4IluiYrvKEHtWhML+A2uxFr5
         QetF7Dm5B5HtyIp+FlDcEPXCFAYBBU3c2xofKzYG+ZPDNz/HpgaKwsuFWTi8Ho/9G9Tx
         ZBfHI9ipfgNxUXfEWDB7/sXjG9o051ltOX54YSBVERTOIfZ7XWq9kESOtP+fKIMpO3vy
         Rdq/vEaTybmwU2l7duQ3WOchWrkMuu/TxMTikxUjGuVfkiwygv/bTiHn1p4fuafFLRU8
         851w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145174; x=1797749974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=glbTc7M0g5yvPOuMuHhTy2BoItGhxdlAF3p7EvJZmgs=;
        b=ZdsIez7Jt5d9tZPpjkda3NgFPPVsIS6UDe+XCWSdAuT5aUsCZlUXkaqMtANqGJgyIY
         Z787UdFloqtT1a/m+0TPOWX3XWH3ytVlAjZZs0GV6NOu3QZwf1Ghi/Qe0QvbSdTIEvK7
         1Es9Hot1PKRpJBWWTmzOiro+g7y62hUAiNyJCilkigcrf+4Ept8Hj4FkJQTwALMFBBZx
         0iGoKjy2RPkGUFjm8sgRk7l6xvdB14BsFtmlEKVTGQqYnJUPu10OLwhR80BvSoC5wvM7
         OXpfUVPQSNlDU8027ZXuVL8Vmi45mwXemqDJ75WHIwbIOXiCGwWtCLJfpizEMyP1BkrM
         PNiQ==
X-Forwarded-Encrypted: i=1; AL+hErEQycb3OlK2SY1KhZA3wzRXCnH4JbgotXUzFHVIpNGkGrEUu6Qvt7OwGQH9S2rkO1V4Ot8J2mfrL06hhtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfADYuo8p8wgSPtu4BEAQCq5P1XdXeIJZT+L0qKyR+H8uvooWZ
	6FXRYh+SXOO703Punt/jbnvNQEzIlVNh562H+/zqcwqNLbTnowhZ4rYM
X-Gm-Gg: AZFdTZcu4aR9G53veUp8yHaD+z79brpBRq+BWBhlcwBo52KWjn1rpwXgOK53l2VaNaw
	38VxPpoTbMpny5BHLF+ZVXMW4R8vEmjAYocNNVO0dRci65x4GafofetDCUdHYJ5e+kevesbj4xY
	OroU9YhJwbmi9pBFroLYy+wVDK/uBTeUBiLs+8DI6N0HjDynSi+kTvYHD9Ip18YUqrCUmk7A5aN
	of4Kjipis69XdXAHnPx+K81Vvy5tU4xVeEHmn3+WSAFdlS3VD8UEyOwN0FGXIKlEoiLGdwCUPXg
	rbVzkFf9HNyiTpPcNuLE8I/44Q90N/dPLXAz+45F3A+JdEjiFKvQ8CapyheD7ImmeU1VHhyISLh
	uBS3eVTV/OiMnPYF0+rvJJxMK9YKg4gWHw9pddTnJIucQFrZ3IaKaKFaJvpxG6sNnVU5OS1k91n
	WdSrQ5lvAviZ5qncqaax9hDvtYiMTGTkFf93fY0Y0o4cdazEPYwN92qC/4NTEsgY1TB89dd2qFV
	Q5IaWZ3txTbwfcBLMZy1mebPvZFGMqEcaHaOAMLFZLDSloqZo0eQutjYeQOlJvOqOAGdz4dcmad
	ZeAOc6MmHkDpLfJcnTdCeJeVIgbDSUttdhO+03cSJK20ccdxYK7ocAFEZin7rNWwoJxdQol8aoj
	qOtH/wX5o5hXi4t5r9g==
X-Received: by 2002:a05:7301:5f09:b0:386:c850:1f25 with SMTP id 5a478bee46e88-389f638465fmr4933941eec.21.1797145173766;
        Sat, 12 Dec 2026 22:59:33 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:33 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:14 -0800
Subject: [PATCH v3 8/9] pinctrl: max7360: Pass parent fwnode via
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-8-17b2f02d030a@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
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

