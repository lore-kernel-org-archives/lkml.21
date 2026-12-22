Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935188;
	b=dsqg1owF4DSlxLM5vba71mdHu5RpnJFRdddL10waM9fmnFVT+NU8iRWDo5nebjYMaMgq
	 zi9f4wRoXMbgFoxz0iLROaV3lumBYmelVCqXm8jia1ObFF4PsMSsGdFaT7VCesfQ+lFdW
	 nR8bzhLePL2hzARTsaDZV4iRWZJ/sBA2iq6AHXFDWbDr3gdkfuLA7D9tc5wlvcmcg6Qcs
	 7SM7o0wLpsD5uNCIRVfaT2tg2+bBja+wSoru/qOAwOXoPF3M2mUW8/rM2Xxlfipm0hdBZ
	 mXud6rHm/sWwLT46WvGWfkCZjcf0LDO4ytkd9lj8bnc6h5kWc9tFDDFniVni4BOCCbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
	b=Pzs6cK5XO1Ag+HcaGYTlQACCY+lsCOVEISHwb/xQNf2dQyWXCJ4BbQq36fidNYOQU+GN
	 9pbJSkFxwG8fIEwHxgqERhlJSYhczFwGEbD0XrGw9ozBm1dyxfjPq5XxCT5IGcxWuFEMf
	 vL9wdQDRiPA1LA+ewqORZ28ZqTEu65FEZSOsMNntYkeczlDqZ2r2Pc7IH67DnC59KuVIr
	 TtB/An3VjVWZbFP8ODc+0p6hXKcP+ZWOtr3lKZS/URbgei/+gqcNbzab/PphmMqq4v6bY
	 XJJtX0+oVMdk8WwIlgLpOlLq+ggB5YLopK90FjMSBDez2Ojt9o1t8pth3FNcDACLrGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoO8HqVW;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81D7606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UoO8HqVW
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso229437a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935187; x=1798539987; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
        b=UoO8HqVWXeNFKf5UDLnghVvqMSUKFCuSfyfi020gVRTXIU+AscFrfQJYj3vAbg5wFW
         gWJIPnKf8HEiq/uNI/II/rLBiNceFFDfcdz19OPnpbERWk3VE5awoI8OAqVwd1cWwQRc
         Fq6SW2hG7yuV8YkqWJMw/1SwlQmAIVz1NK9/E59629NosyGcDl3Nne8TMpa6so2rjrYv
         kCGaA2JMo6Eb9SxYoYwDXfgsrq8GSmfyuIL9nINT0bQiBzQc5V6HrRGx9y55ghf/OR69
         qfQ+MkRo5KbqIun9hUWueHUctL3peDFeoYDL8Isrq6DPvTCo72QcM/5PSHVTbZGGf1ZK
         4ejg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935187; x=1798539987;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a1aBA82nSxaaW+CdkY8bs6xcOUJNfypvTtJVk+EOYIw=;
        b=NZb57oaqsw9S2hR+q+txEeCfJuZ/8n+qIyThS3QANx2scSnVg7dIK1git7aMZX/GRs
         sjUXb9YYHDhfeUeEppC8AFvuHVtf0yOIoIAfkTm+ELFsXsNJuicNtxCDm/2aX8i1cTD6
         FBtp50xwPs51bdUH/GRdLbhykxE8mXm39LRO8oFHft/nn4/50KUuBjHDGOsYULCDpdH4
         LsbWR2Z38fTDoNIl8M80ZzHf4fJtMpIvGSAXFTDEqtUji9HSp9uQKXak+GNO3HzKL7Js
         qY6LY5/gm9HCD/wdjjHGiebjkUS6JCVkYlsBjr9IMxYOhFPNEabBxn/S6Yt/LBCezF6J
         WvQQ==
X-Forwarded-Encrypted: i=1; AL+hErF/ZwfIsKyIYzEmlcItjTekLIzJv8BGrWQ/SeNekY7CTESofvSAbumyk62iLJneMm5UOfFAll7q+HRhYxA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqM9c3q2PJo8DutTnLZcs9O5aqZ7iF06goXyfl6aV8+TuiJCYx
	uVCT00FPMoliMyFF0sUqAmJlb7U11W8+bO68Ak2sLh+Q3Fa6INv4ZS8=
X-Gm-Gg: AZFdTZc1C2fV2J2vLyB8PqRYhTVLW+fLdWxrBH3w7AoNQkfj27vhVGgWtbdUQUsxXwQ
	4lkMZQSt0fT8DfKmKpxcESEUSE3L2OKu1Ekc3apmin/5i/JzT7MK3xNtO4TEiFKIYq9mN7tfd/Z
	rBjmgMVGJqkJvaZicvfdh4YHYgnZlyu8S3TCP/kvr4A8fJgK5Ytkph5zuCnGuFFdR9dO5+wogCx
	+DegDlqkxrduQJnUUsPGXUUtT5KjODgwiz+FxPpGEi9G380xSLDZFFCVCfaIRy4C0qxoUxJSLtx
	cPuymrcTfMEgGMQnZHas4J5e6/I2556wcy0HhN4m8CN3pDf7swsBDomrl6bb9E+6kGmuSwM7Tza
	O6kfiAK50AhD5KpnGWm4xTgPK/LmYTEBKAiq5ZhY64o7lKbzDwpUAIp8o3hUcErc3yi7UKo6Mji
	DQIc1iOtIJyafXS+s50vfCS231Y0k/mTUbAHlHp6sRJ3Slf9zVDQo6KYJnKsdA/NLZ19rrS/mK1
	/DHXourFG0/ZoRqFANo/6pZl6mwXj9TIp2fGG+byj6rJrLbSxZIUSVuU6Ud8NdOIEwzaWg2WTN5
	DaVtQ8GBUpawIjzVvP6WpAkAWIHwFMGz6ZCboyo8aD8ZEAwepgGvHj6JBO5EmXdcPtrZKrt4ijQ
	Ue3b5kt6VJuLfd0n85SKOi5EWLhSh6dbO
X-Received: by 2002:a17:90a:e7d0:b0:3b9:b5d0:5eca with SMTP id 98e67ed59e1d1-3bbbbad05e1mr1358991a91.60.1797935187105;
        Tue, 22 Dec 2026 02:26:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm14927042a91.12.2026.12.22.02.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:26:26 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Maximilian Luz <luzmaximilian@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/surface: aggregator: Unregister platform hub device on remove
Date: Tue, 22 Dec 2026 18:26:21 +0800
Message-ID: <rc-900-20261201-vc-479-3e62a7b3ea7c@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On DT systems, ssam_serial_hub_probe() registers the
"surface_aggregator_platform_hub" platform device but does not keep a
pointer to it, and neither ssam_serial_hub_remove() nor the module exit
path unregisters it. The device stays registered after the serdev is
unbound, so when root rebinds the serdev or reloads the module, the next
probe fails to register the same device name with -EEXIST, and the
driver cannot bind again until reboot.

Keep the pointer in a static variable, as only one controller can be set
up at a time, and unregister the hub device in ssam_serial_hub_remove().

Fixes: b27622f13172 ("platform/surface: Add OF support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_ACPI=y, CONFIG_OF=y, CONFIG_SERIAL_DEV_BUS=y, CONFIG_SURFACE_AGGREGATOR=y (object only, no new warnings).
Not runtime-tested.
Trigger: on a DT-booted Surface, root unbinds and rebinds the surface_serial_hub serdev or reloads surface_aggregator.
Found by our LLM-integrated static analysis tool under development.

 drivers/platform/surface/aggregator/core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/platform/surface/aggregator/core.c b/drivers/platform/surface/aggregator/core.c
index 43d5988fb964..69b516312e25 100644
--- a/drivers/platform/surface/aggregator/core.c
+++ b/drivers/platform/surface/aggregator/core.c
@@ -634,6 +634,9 @@ static const struct acpi_gpio_mapping ssam_acpi_gpios[] = {
 	{ },
 };
 
+/* Platform hub device registered by probe on DT systems. */
+static struct platform_device *ssam_platform_hub_pdev;
+
 static int ssam_serial_hub_probe(struct serdev_device *serdev)
 {
 	struct device *dev = &serdev->dev;
@@ -749,6 +752,8 @@ static int ssam_serial_hub_probe(struct serdev_device *serdev)
 		if (IS_ERR(ph_pdev))
 			return dev_err_probe(dev, PTR_ERR(ph_pdev),
 					     "Failed to register the platform hub driver\n");
+
+		ssam_platform_hub_pdev = ph_pdev;
 	}
 
 	if (ssh)
@@ -778,6 +783,10 @@ static void ssam_serial_hub_remove(struct serdev_device *serdev)
 	struct ssam_controller *ctrl = serdev_device_get_drvdata(serdev);
 	int status;
 
+	/* Remove the platform hub device registered by probe on DT systems. */
+	platform_device_unregister(ssam_platform_hub_pdev);
+	ssam_platform_hub_pdev = NULL;
+
 	/* Clear static reference so that no one else can get a new one. */
 	ssam_clear_controller();
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
