Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798790457;
	b=Nwkb9XFtCPCPSDvNFIMfLTrka101vdNSKiI+ipE1GVLyPUCUpwEvNFBbRRyUtehc1uPM
	 5MlXgD/tHueC80QchbUncD6M6jcMkWHkMam9+EYYRTLePpVoed0mByWDJAMqMUPH4gXaS
	 BTATgoFmUQ39tcPHB7Pm+l3Ng5HTm5o2YxvlHwjt1VaJcQyE4/+N/JvHnu61K8oWHpo1V
	 XhAkfrpYTDKL7Vevjw1cvfZJudgYyA23V5LnCJV/MP20J8LgKfKnPArLLXJlS73vvkZgT
	 BQBXacoS8ulphxud+1ButZBO7uKkwlHC/y9tfZPj4mlyU13IM6aXVa0ICxiTAAhOnkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798790457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=reqN6OvKab3suQTRVx2J87Zf2F8BTdmVY8kWH6EpVY0=;
	b=11DLz15RoXZIGrunTbtg285h/MUNOXU5b820dCiPds5rYgoUi2E4hrfu0TR93sLMyd/U
	 D/HleDOdIZ6D/QfowzTSUH1yaACIlcq1wYE4jlWYZrSk/XdI9/CZ96JuM5Fjg77S5GBFn
	 MF4icwYYr4c3apesnWQPxIcCSqhjONRmqdBO0wgiFvwyhTDniuaRbEzh6c2rb1nSxi1ef
	 xDz3ydysU4F8XSQGrSuh13xYbvHZ3LMkyKsO7pRxBAfxBK5di3Uf4ARtebyqpVhdbQE+z
	 Kowk69SF0M892G0vLZX48XCblcmU+5UEHp0kkFZjAetoZtKgZN45MfaBVZd4r7IIOtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtAy6n3Z;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB91D606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 08:00:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB91D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QtAy6n3Z
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5aefeaecbso6184852e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 00:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798790455; x=1799395255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=reqN6OvKab3suQTRVx2J87Zf2F8BTdmVY8kWH6EpVY0=;
        b=QtAy6n3ZJefki+ZD5x52s0ZL1N3yOzO+B/nn9xz/vfBlfIxmUYG+JP6XbKJ6cqPfMy
         GSRX2cr5nVDHBDqN43qvQ5u1r29y0w1p2d68m5o0MGO4DWZqhjcG4H4+cB1dyfUEMLY+
         gHncs00XlR7kGxwWFxYmpophP0bu9Wye33OMl3snWncFFZoQbODFMqyidgLqhAAbtUhn
         Q5TybrRZDM3Uy2P1QGCmtIHYhaOis+tG3lCSqc5k4VHsktcKKFcB6mtMcocCGaqSslPa
         Yg4b/d2kl9qbGDn1vV+epYwqoWqUfcVIteCRXEtJukR8yvCAzCCdbq7j9gSPeJks3/yU
         MbHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798790455; x=1799395255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=reqN6OvKab3suQTRVx2J87Zf2F8BTdmVY8kWH6EpVY0=;
        b=FayzjQMU85lvzpV3HaW7sd6fbnJn+QutkeID4+g5zdwYfHAbeKU55LES8fFpo/C5VY
         P6WYYI8WCRbu/A4gDZec50pMENz8BGiL1dwugs8LYukeVGFd86d9Rw/GyPps9QroBURL
         bhqisnLVuNxquMZRRstBzUhMFGq7e1opr7mCFhYyoqvIcWyjQ4YGDQCZIBE8BN3c2vyt
         9TpLyeL2Hbs1DLWHE1orJV/es1ktADIi2Jcmhqqhs+D6NEGi+GMHgglR3hkpLDQQqJBu
         Dm/Wz1M/4vSDbvVOIphF16Meay433cHM0+NFlC6NwCfLa8935nvkNx9JC9fQM3qgQiYQ
         1gdA==
X-Forwarded-Encrypted: i=1; AL+hErFUYzN8BTil5YTnqUKPI0G8z7lUSGvmL8pDNsg+toW7sRGhuw+0EQSZjc6EI6y2jPeINEnAiwkDeunSys8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6SCT8B2TECDQRfqN3DMY3OeQV4mHHeXLu4tsybn26ZXUq05I0
	LhpdN8XHG23UjPTJsdrCNAMDtszHNa6jz5/5m7dKun+Ulkeuq+BSUp4k
X-Gm-Gg: AZFdTZdT58ALcmd1lQBSx5AnoY8qGoYtHucXSS+EovLUl22+tX4Zz22UAFupNi7l27w
	7va3PcuxtqqUjNpz/zTJIhhEDveiUVUDqfMfuHTgY0TJtFLRVsiPQLJNxyS2hXGcYPihlDT57/q
	4DqAkcyO57SYSxs3TYhHIhKO8FeK7O7I0W0zuLt0PgOa9g9cOQ9mmbJ74clgq4nNqRAVskXYbK6
	UJRpqrBSBm92Fowh3v4y1e+7jM6mjhU5rmDnGOJOF93oEyV1oesDgMLod8MfLUUlfZ/BvE2YAVb
	NzEDwoUi411F5wy+4CnX4LvAYQWzMnQWZrTaErKSCHg6rlT0Vqm+rLoOkwJJOVwekw4K4LRZ0IQ
	n9Ngq+URO+OAtK9olyVjn/Ohx/JliaD4fRCjpHUyV/BzLXdZKYjTx2IiiLP0bK+Dl9/5Ui6jFnO
	DpTFOFIcalJQhY/eUkc83pBny4fRXFmJNtXnq16cJO6jWNx17YAOJDFOR0zyGeeTaBnYFWriZE1
	4apdSi+lWrpLP1zwWmDSt/KkjHs5SP5duRd7RLmN6pxq50IOQymVvRGXkPDq322OLBaFZ4Zjsof
	7IZCQqIJTNDV5I1HjCWoDte2VA1mAu/VmDgNqmrrefgBWVgJB7Sdi4BXndCL2k4chfR8eivn
X-Received: by 2002:a05:6512:2527:b0:5c3:7faf:fb14 with SMTP id 2adb3069b0e04-5c5a3d2c33amr6856574e87.40.1798790455056;
        Fri, 01 Jan 2027 00:00:55 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.145])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm43817291fa.23.2027.01.01.00.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:00:54 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: rn5t618: Propagate fuel gauge enable failure
Date: Fri,  1 Jan 2027 11:45:57 +0400
Message-Id: <20270101074557.422-1-liu1298662399@gmail.com>
X-Mailer: git-send-email 2.34.1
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

RC5T619 probe ignores an error when it tries to enable a disabled fuel
gauge. It then registers the battery supply even though the gauge may
remain off, leaving fuel-gauge-dependent battery readings unreliable.

Return the register update error before registering any supplies. Probe
already stops before registration if the initial control-register read
fails, and stops before the adapter and USB supplies if battery
registration fails.

AI helped review and draft the changes. QEMU/KUnit injected a regmap
write error; no RC5T619 hardware was used.

Fixes: 1426dffad0dd ("power: supply: Add support for RN5T618/RC5T619 charger and fuel gauge")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---

diff --git a/drivers/power/supply/rn5t618_power.c b/drivers/power/supply/rn5t618_power.c
index 92243a2f6a44..5009270767d7 100644
--- a/drivers/power/supply/rn5t618_power.c
+++ b/drivers/power/supply/rn5t618_power.c
@@ -755,8 +755,11 @@ static int rn5t618_power_probe(struct platform_device *pdev)
 		 */
 		dev_info(&pdev->dev, "Fuel gauge not enabled, enabling now\n");
 		dev_info(&pdev->dev, "Expect imprecise results\n");
-		regmap_update_bits(info->rn5t618->regmap, RN5T618_CONTROL,
-				   FG_ENABLE, FG_ENABLE);
+		ret = regmap_update_bits(info->rn5t618->regmap, RN5T618_CONTROL,
+				 FG_ENABLE, FG_ENABLE);
+		if (ret)
+			return dev_err_probe(&pdev->dev, ret,
+					     "Failed to enable fuel gauge\n");
 	}
 
 	psy_cfg.drv_data = info;

