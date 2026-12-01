Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133015;
	b=dOzYDc4iBiFzFo8nmxwgK7Fu9Lo0Sl/2TDJHhKj1/W91OzmZ7AHGFS8YuAiuP0Awmp6u
	 FzV2yLF1rCK55hRDrzQnXuj735SSPVqiJW2MtiPY8Hg7Lr81GJb9hy0ZmdSaDGF9aiE+D
	 GKB+Zdw13DI+mQQcCESY3+1/e9l4q++9NOJyD4bcul4qad6yjwZikN4WOsidjSAcZE5Vi
	 MaJoyx3XBeKzEpL2ryfMb07u/hpwYeAp3LWjQ3foghBocJIjTXEXCkC0+bjg7NLc4g3T+
	 OSG4IMAI+kh/CexNjNZDMtYIIn623Kg0CkTvHwblkfy/DhRBAYnYvGs6nMUAPOlXOwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
	b=NHZmihRrX4VejfCVuQWr31+Bsu/4Y1nHTn65Ctq0oXn2C8dBBADpvGA3QOrTsOKgloi5
	 gO9g4A8GY42E+v9XKsSvg+zuu7WzK/gNr//8ycTHZzDcXCZZUwZceEU8aqUqNeQsZS+0z
	 KjpzHD52gKujRZusG+7Dnfb7P1b3fkm9QxihJRQffLDIGUWHwFaKSx2xs01uEeKb4mADc
	 myYwJQ7FM01wvNoufEWLKRYXl51KEOGFSMxYdGujb9gqRYAh0lBb2eGIxbujTgqQKnfT2
	 9izXVMuLomrhLIl1eD5E1RslqvYSg2c6j/DpfOb7zQTRU0I2UJe4VSJKWDtOJ8rV34Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvqKmwtE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7913D606A335
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 13:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7913D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IvqKmwtE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so110549555e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133014; x=1796737814; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
        b=IvqKmwtEYDRhGKJ6Pw7ycAtp2hnowTnSVqtDjqSxC2FuzDKWPlWs9fCER92qx4qscK
         lcI7idUdQCCWYLpHtBJMrrpTwiYy2MxrxrMyE0HZmkkrOFTjVhcy6GTX0GanxC6WnJwe
         D5towAQn4bYx9SPqyaI1jX/WccJ0w6nSaf8AkuBzzbJkmQSji7RfmNAxj6B8uptf23Ud
         T+TM6pqsDAkRarORNmG36Es64azM/OcKyjYL7c1tb5MsAdfx8t5WIz9vnWqG8PN9eMCr
         iHA3MLD1ipoacjHL2UTWkJ2ns39WlS4w6DEpFgusPfhI88I7/FcoQ2lK3P3Ypl3n1Q+X
         0W1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133014; x=1796737814;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vfL2xseCI3t5Kp/r1Cm317QQbXLd+k4gFD2OJHOMrIM=;
        b=sxQULvqM0ekWPn3vdtbOto04t105SHisWQ0NgVbqGPA2I3cpdN3+NCM2w0ZwV/MIj5
         VR9vGvbGR2XHoYQOprvbLugSWFfhDPv1N5XiKQUOsPAShI2lgyMhaQEqRyPKkU3zDMIL
         KOdFNVZ47HtDsCoG5twYeJV1CbVm0anAd3VNK3uvK+rDX5vOiW4JfK82s+jH5UFx1r3Q
         UJDXask+JiT0ALBeF/obCliOmnzzvc73IK8w90iF2dqH5hQPUvQnUEhu7m5GKekLzBBG
         Chx5zfr/qmZulGbZ9PsLWdCN6YhGbzzAM48JXnmtHPC/Iz9X9zLZVio7v5qEMNyueYel
         hbWA==
X-Gm-Message-State: APuU4Z823s/ORDJDiiljQdmLAYTUtP7mltrtESg2mXBpxlAOnRTzH6rC
	HfyJbfCSgtAMyPFBoNwFzz+BqQ005TEtkUF9xO0aGOPzqyY5FIEvdmCP
X-Gm-Gg: AZFdTZfh5nNCAtfetATlMP4RTIVj1i7C3Qwx9rbw90+gpHDw6lyeQW3nxrnJQiO6n3P
	RV7BQsr+BffwyjrKelZ65srx2ls//G1X/VzXl3UX5MNGNzTB55rWynuVQaCHYQL6g0kjK3OZQN3
	OHzvz34GcOYm0uSKgQV0WC2OPdXTr4axVMOggoJZwXjXBS/1zov6PyH8t7Dd2aN9j+w3xpOqy+0
	VPFUhMCIdHnMHukuCsVUWxmAZSHh/Qszly40bl/Am0GBiyngsWVhbUJ8rRPa07DsSME7gYv4ung
	mSGWKasHXbRF/IFsSCThXG8dLytP0tSWYvN5hV+attDOYaQCFo8PRGhZrijkwnMDaG26YmJ8tla
	gbpCvynIl6tPVeOEdoDvMAWmfk7MvuO7eP6D60v1/6Xh3Rxor7BfGJMjA0BOUXIvY5dsRE0bs1k
	Z7PWiFac2+zo/WWmpJj4so7AeCpnWzgWxRWp4XpFeG485YA7Y/K83jr/vU1kMfLDDZsgRygJA3v
	W7UfVRVZirPmuCa0KfCcA2aJCVGPZ/yBuKk/yDO1b94bDZ9u1MX0mej1Yd+s15n7eZ1FEtdy97Y
	w3RLJxmhxTLxAOKPH87tqtSPNHHoTQj3yrYx+9DofK3b5dhSvBpoo9X0ylTr5Ht2TClYp/UELuf
	VajCr5Z7iIHbXNH4=
X-Received: by 2002:a05:600c:4e93:b0:4a2:190f:cf6a with SMTP id 5b1f17b1804b1-4bb8894283emr745025805e9.35.1796133013686;
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8533579csm861351085e9.2.2026.12.01.05.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:50:13 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 14:49:43 +0100
Subject: [PATCH v6 2/3] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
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
Message-Id: <20261201-hwmon-da9091-v6-2-3e08054ea066@gmail.com>
References: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v6-0-3e08054ea066@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2331;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=tAIZr08b4pJaY3BEjHKxazc3qU+0b5EDIvtMZHmGC7A=;
 b=owEBbQKS/ZANAwAKAXjNeEUMBchnAcsmYgBrDtCTQnd2FGlDnhGZXWlRLGmO2vay0/pCePdJG
 5TrJSXpitaJAjMEAAEKAB0WIQRWUkqLABoRw+7JUQF4zXhFDAXIZwUCaw7QkwAKCRB4zXhFDAXI
 Z0iND/9azD0lwPzvzrOaeBtvOsdp3vcNP48ER/6IQVCGyFUSYImZWsLAgt2Lx9zGUu8DVzdGVVt
 E6Ttwz7g3Tl8C2KPGjD3wcfhjlk3KkOLrjVYtEu/LUAA/Cv1XOM5XkBB8gezUR3+oOjCOhHdqyM
 cgxFJGssZyVGEvjhn0/JS97fpetVdqcCiKonSBlLDCWPt/son4NieyZKNjjKjcgsjpQauJgwKyZ
 Ta5fZcXUf9iakTdydBzp2I01/VZsAI0MkO1mnPp5OYwppJNNkXzUD9/BBFY2opV2pQdU64w6Jqu
 +PRNsKB/6QO8EkC9d8IrDTVZUl8kx3kd4tqr4m1f4jGSG3Hn0bxczycN+KMz6vLp79zwfiLN3N1
 0Q/xot9vquAYJ/xsyN2glDkRRCurORclpnw4vxJnB36oB+7xfE+6SC7rZU34agf3LlV5QPPvYHf
 sp3gfcxB0goAtE07+YochG3fxLrzLInGCk7TwUo2eJ22+h3D5ZqXxHuB4Z9HenVMmhvGYMif4gL
 neJvUEg94HT8uqEPY6gkLQcfj4A1MD5wEDggsiLY5nB95kBIYWIxqgVtrw7GtUwILzRTZPV9F+W
 USJ1iN8OqozSMJoarDZ01W36pnbNBashCM6VK3EWgJWpvLxBPSmp49yv7g3uNEAuiHRlj8Kopiw
 UwgCUp/rPNaPnVA==
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Register the raspberrypi-pmic-hwmon platform device
on BCM2712-based Raspberry Pi 5 systems,
including the BCM2712 D0 revision.

Store the registered device in the firmware state
and unregister it during driver removal
to ensure proper resource cleanup.

Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 drivers/firmware/raspberrypi.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
index 68512224e3ce..6c5989cbbd92 100644
--- a/drivers/firmware/raspberrypi.c
+++ b/drivers/firmware/raspberrypi.c
@@ -34,6 +34,7 @@ struct rpi_firmware {
 
 	struct platform_device *hwmon_dev;
 	struct platform_device *clk_dev;
+	struct platform_device *pmic_dev;
 	struct platform_device *rtc_dev;
 };
 
@@ -249,6 +250,30 @@ static void rpi_register_clk_driver(struct device *dev, struct rpi_firmware *fw)
 	fw->clk_dev = pdev;
 }
 
+static void rpi_register_pmic_driver(struct device *dev, struct rpi_firmware *fw)
+{
+	struct platform_device *pdev;
+	u32 packet;
+	int ret;
+
+	/* Only present on Pi 5 (bcm2712) */
+	if (!(of_machine_is_compatible("brcm,bcm2712") ||
+	      of_machine_is_compatible("brcm,bcm2712-d0")))
+		return;
+
+	ret = rpi_firmware_property(fw, RPI_FIRMWARE_GET_PMIC_ADC,
+				    &packet, sizeof(packet));
+	if (ret)
+		return;
+
+	pdev = platform_device_register_data(dev, "raspberrypi-pmic-hwmon",
+					     -1, NULL, 0);
+	if (IS_ERR(pdev))
+		return;
+
+	fw->pmic_dev = pdev;
+}
+
 static void rpi_register_rtc_driver(struct device *dev, struct rpi_firmware *fw)
 {
 	struct platform_device *pdev;
@@ -371,6 +396,7 @@ static int rpi_firmware_probe(struct platform_device *pdev)
 	rpi_firmware_print_firmware_revision(fw);
 	rpi_register_hwmon_driver(dev, fw);
 	rpi_register_clk_driver(dev, fw);
+	rpi_register_pmic_driver(dev, fw);
 	rpi_register_rtc_driver(dev, fw);
 	rpi_register_reboot_mode(dev, fw);
 
@@ -395,6 +421,8 @@ static void rpi_firmware_remove(struct platform_device *pdev)
 	fw->hwmon_dev = NULL;
 	platform_device_unregister(fw->clk_dev);
 	fw->clk_dev = NULL;
+	platform_device_unregister(fw->pmic_dev);
+	fw->pmic_dev = NULL;
 	platform_device_unregister(fw->rtc_dev);
 	fw->rtc_dev = NULL;
 

-- 
2.56.1

