Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995782;
	b=NLBvBnV83bFIrR9d3MGjqSIJobpAapsRGBsL8fUafg3qrwrtqyA+oGBfRg9AgVZJeE3W
	 sk8jIH/4r+6A+vAS9QNzDTGBui7rtEwyQNJudmFVnzMlX5vwD3k80R1j3XObXRDlmV1rB
	 bcoJpauof1IKBwdlASstMAckaGbu7dSCe4aTHpCP++fI8h72f9vzNIOVDMUAzmM7CEg1F
	 Syc8Ej/EOeAsyLaGonXmcbT6aL8kaBOptDGtG2OuMesBxK8F2awJmPiPPptX3cCcer7jL
	 u5n/0HmS34d96mXEEQDnxU/XWXu3sHIeS00/vps9/z/tJxMlCvPDXDTktKV9eeECB1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljY0tNW9PNr1fGhjdZp6ICL7iiLx13ukpHdmwRBVFiw=;
	b=mO+HVenVESCxyIedBgRKWELhOHXW35cC9c99VU4B0FgPLRuNLJyiYapkkr8j0c9RRvfX
	 CgptlRKkU0BL2pUfGIr5DvR38epUmDpc1dbGUOgPUpsmDB2KxoW5+TeFwyNPVueIk9Q5b
	 2BIWpMRTk5NmDo4iYZINDIxx6BJj4JCAjiFlHqI83mq8EkLSYp4gukDDhzFeHyCaaF9id
	 iiTpeX9dMoIr7nVX9deXKA842k01EBlKx/mlHwdp0HEpb4f2DJVX4Zlg4GKpn+FBhbI98
	 z2kkHzvB3vixogMcmrYhBtwzULNfCMj1nvXl7PhaR2+4F+oLaordsy94QbLioVRgX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfzds1aP;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A145606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A145606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lfzds1aP
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so40536575e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995781; x=1796600581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljY0tNW9PNr1fGhjdZp6ICL7iiLx13ukpHdmwRBVFiw=;
        b=lfzds1aP92waBsacFjmWStlSPRReiDmMwIMJtlQu4SN/1DDuRuGu6B8U8NQ2hdokyH
         GTroQniRzJmF7jqn6NUawIBHiQitzSuOJ4+Pt6XcbzBpUx/cuXIxHnM2sDieGg4JwkSR
         QIb6AG5vcjWL8Z0qqx4sceIpm1Z/qnwJ7REJmJcpZxQJ6EkBC7sZ/k9a/C5ya5+OGYS2
         QfTsTf7jbrj/V3s31bbKnzKbj+Sz9n5qms/Bjm2tiXAHjdN0qf/c7l6JksI6gSE8CLs2
         HZ7zIG+A2qg5aHugU4bOccURDAwtWW9K3pf8lIWIol23JSP8wjJDBOs0ISD+6DVouWpK
         wrBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995781; x=1796600581;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljY0tNW9PNr1fGhjdZp6ICL7iiLx13ukpHdmwRBVFiw=;
        b=wWZpntkEEZN5Z2v/7jjxlSJWXxdGYlzrSgyY/FNP59bBCbcCyirhop4doQqPF/45yv
         gUZfaNMJx96swd2S3fJpjyWUL8bjaarfX/gAQ3hWwrVZEDPNZZJpcBLZ7+Ea9w9EpIA6
         PVeS7xihdEo3aDELU4qeuHiy7yyS42KbB9TIyWzdUjUCuOmoXaUaeCRLzaL10X27RCcy
         WvzVwjSTrGfq435HfE1PxfvMXCdq75SL57voXyr0QUAmo6x1DZ4tBqnmiNTctabjjxWD
         C5U3Rzbwpqh57eDLcjTEKmf9H/iXUsqa405z1C5RF3KCS1w1e5Q0v1EPDTx+AtI1HNXP
         ZKqQ==
X-Forwarded-Encrypted: i=1; AL+hErFriLNv0UU4vQUvmh3CES4aWg152bSRgOTtnw8M8sfylYFoHVvX5zYX0Fz8dUic9NDa8BoA5RAaUMRJBn4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9QlZ+fruaXD/mhHPXViu/K94Y/L7OX5mFXWrKUfzxpfPMz7aN
	GiCwGxOwnVKyZyFnKK7s9rxhmahYFsHrKZ8JXgpZsjf5BpgvpWSeDPRB
X-Gm-Gg: AZFdTZfgvJTq5i/Q1bAC/KNHohaRAawz6gfZU9ENLJKoKkzclI8Fx+jp+LNlbSYDw5Q
	JxE1bp5X7jlh2h1s1XEsVanpSktVY1s27d3FHhUZRkzTDu1G6/cb/iKDusYOW+hD73UvaR6nkDw
	wUYS6v4A4NpSqVYPyGdQln/0IKGMQxAfcUgnvKYEW0uFpOfEfHOyvIbO49JYmnOAGW7LBsj+SXb
	KxwySQycNjDXqj0xRrEW16P1aFzvac8LBujxsD8wDqjClcGR4kMp15gq9psBnkZZspSW2T1WFBh
	wCoRinNxQYPGM9HDE6B9E/lMwz8vYrCT/Q4+D+LKsr0w+c2e66tWIpu6DIfO1QUoQw1AfW2MsEv
	ygk17dlJrzCMmLKvEevzTzShZDauYOkw2KWceQxXTLfPRc1LVgdOSkN6w7SvnRhbYtE9YPN8rRt
	MxNzHVG3ebf4M4xrN1sT31UgB95N7ukzuIQIPOk8tWXDRlREbhcVSJX3u4nyrxhllO9qHb70iYJ
	Xufp/j29Foy3J+7C7HQ7TLjEq0s9Fqi23B4B+Xpx6adpZMsIoapO1HVMIlrFtevj948+qZlO4cm
	9fjxAmHP/W4qCdSlIrP/
X-Received: by 2002:a05:600c:3555:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bb8881da76mr635575085e9.34.1795995780560;
        Sun, 29 Nov 2026 15:43:00 -0800 (PST)
Received: from debian ([185.57.100.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9066f6e6sm446591005e9.3.2026.11.29.15.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 15:43:00 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>
Cc: Pablo Mazzini <pmazzini@gmail.com>,
	Alistair Francis <alistair@alistair23.me>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/2] hwmon: sy7636a: read the temperature only while the rails are on
Date: Sun, 29 Nov 2026 23:42:06 +0000
Message-ID: <20261129234207.138115-2-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129234207.138115-1-pmazzini@gmail.com>
References: <20261129234207.138115-1-pmazzini@gmail.com>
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

The driver enables VCOM at probe, which keeps the panel's high voltage
rails on for good. Read the temperature only while the rails are on, when
the chip samples it, and return -ENODATA otherwise. Read power good with
it in one transfer, so the value can not be from before the first sample
or after the rails went off.

Acked-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
 drivers/hwmon/sy7636a-hwmon.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/hwmon/sy7636a-hwmon.c b/drivers/hwmon/sy7636a-hwmon.c
index a6b47452e29e..a8bfbf1716a1 100644
--- a/drivers/hwmon/sy7636a-hwmon.c
+++ b/drivers/hwmon/sy7636a-hwmon.c
@@ -9,26 +9,43 @@
  */
 
 #include <linux/auxiliary_bus.h>
+#include <linux/bits.h>
 #include <linux/err.h>
 #include <linux/hwmon.h>
 #include <linux/module.h>
 #include <linux/regmap.h>
-#include <linux/regulator/machine.h>
 
-#define SY7636A_REG_TERMISTOR_READOUT	0x08
+#define SY7636A_REG_FAULT_FLAG		0x07
+#define SY7636A_FAULT_FLAG_PG		BIT(0)
 
 static int sy7636a_read(struct device *dev, enum hwmon_sensor_types type,
 			u32 attr, int channel, long *temp)
 {
 	struct regmap *regmap = dev_get_drvdata(dev);
-	int ret, reg_val;
-
-	ret = regmap_read(regmap,
-			  SY7636A_REG_TERMISTOR_READOUT, &reg_val);
+	u8 buf[2];
+	int ret;
+
+	/*
+	 * The thermistor is sampled while ON_OFF is set, but the first sample
+	 * is only ready after the ADC sampling and conversion time (ADC_SPL +
+	 * ADC_DEL in the datasheet); until then it holds its reset value, 0.
+	 * PG is only set once all rails are up, after the first sample, so
+	 * read it in the same transfer and report the temperature only while
+	 * it is set.
+	 *
+	 * With ON_OFF set but PG low (rails still ramping up, or a fault), no
+	 * temperature is reported even if one may be available. That is
+	 * accepted: the display driver reads the temperature only while it
+	 * holds the rails on, after power good.
+	 */
+	ret = regmap_bulk_read(regmap, SY7636A_REG_FAULT_FLAG, buf, sizeof(buf));
 	if (ret)
 		return ret;
 
-	*temp = (s8)reg_val * 1000;
+	if (!(buf[0] & SY7636A_FAULT_FLAG_PG))
+		return -ENODATA;
+
+	*temp = (s8)buf[1] * 1000;
 
 	return 0;
 }
@@ -72,10 +89,6 @@ static int sy7636a_sensor_probe(struct auxiliary_device *adev,
 	if (!regmap)
 		return -ENODEV;
 
-	err = devm_regulator_get_enable(&adev->dev, "vcom");
-	if (err)
-		return err;
-
 	hwmon_dev = devm_hwmon_device_register_with_info(&adev->dev,
 							 "sy7636a_temperature", regmap,
 							 &sy7636a_chip_info, NULL);
-- 
2.52.1

