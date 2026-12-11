Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028773;
	b=CFptciwiEDri8XceOtowgue/hD9tCiq+MEAJdtKi+JPmwcqvpxChU5FYzdpszfQtdO79
	 69o6iFcu+sKfHPdGXLIDoN3T5qpLjpXiRxS5IXnNDTcjvGqbvaj/+/SQVu5PFK9UtuHgW
	 du8vc9Lrm0faztZ2Oixew/JaQJQk6V7+/oG6DzaEA6gYQmBNzL9AJbPRyynHB4YoEYgkS
	 HEE7+NrY8AOk+Ily/5DuMiWCsfCaNgQG/VJSnSGpnF0J0jVshNySobftgcrkA1rwlZMxy
	 iVhjDOx4RSj1/3b2kXX+2lRfnHzoSbTHDHQYrKg71+HngeMJPJHY6tPFhQ/F9OqNKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
	b=Y6HhUYNOPBjrVItvQLEGiqi/WM1WW15nDSQbECavPpxrtgrvh6g4l1uKPNQgx7TqmS9W
	 V3IeWs50c0bFhcEKm6WRFnF1R/HsMO/ZmxO3kepnRtsfU+6Yhvg1oNJPcQw4CfSfTH/XL
	 sLWXqe5AqOgZGxSkhsHNIYl4hnIphr8fiPbOvEZHeHsYWYjkwSTWl1WlYJFiyCpiI6cQK
	 l2weNLypsq+0yVdkgqPQqqIrx7J1ycBbsCN63LtJBajsJd2t2Oyrl7jFTkHh5fM9QOXNh
	 IMV8SlMyUjTLQSvOV4N1Xxs8wtb56XpXNS1Cs4cnXRkosv5OG+QFq8a4dIc99PMWEcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRQyKHoB;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D47606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D47606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRQyKHoB
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce175672d40so631494a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028771; x=1797633571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
        b=BRQyKHoBOLvgBcvOMZRuZF8bPsKHeI0Ixp+3TG/3vZ+iARbDlhKJmnd79RG1ql+WER
         ZeTHlootKUKW7cjCTxs6ciNdQsE1Ms09reXmxjJZIfwezQHAiLII/vUZaD0/b0AXqMiK
         O5MQsCmjYkzTc5h7fq5Hv/Gq1A9RVDQVFIYpLW03vd8gyE8Vn8At8PkveItNPmKS/mIq
         Zx3K43pVUmcWVazTY0ZUL1hYT6k+hblI+xrmF0cowmzqupG20amhykJNrtgpCnmpbkk/
         Qako06Mbmu/qKS9c3+7fW86CCeblkKKAB8gKmz1hbAQNlXUoP5XnZxq37njax8j7BKmt
         hzjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028771; x=1797633571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iBeglOYU3U64QEverXwt47pgjI6j6PKnlwCmKbPPGg=;
        b=ezPwgwMRiWWDDioN9hGRQfDLqxlD7NZQ79FfR1c+SAGfX8ADXeHTRyIVLe9xxuq4Am
         oY9b0mhhshA9ZfH6tTmzcQpQyZKmXh0Dt1PPx7KTnsecgIVQmDjWUst/2Pe8lEMM2j6c
         KzF9F1kfPlJoKvcN84ExY8ZUThPzciEMknkX3Z06MmqFb+xe8KuT43nEIARsJquWcgvA
         7s++lasE5gdmc/f8tlH9p+Z8Yds+0IVASawgJkK6YGPIlIpX5d4ldY1bMMvmb1wHboxl
         DMk/bxSri7U+sxuGsq0/WXeqvM+ivhJw/AmufWqfOe6TxJ9s104IXm85A+r59g+TnYAx
         mL6w==
X-Forwarded-Encrypted: i=1; AL+hErEqErOuA5bctw+Ef9vOw+N1kqE2ULaq//qnng8Lp81Q4aB+/Zd0rKEjAdC3oZDIopjjoUTzlXSFgEF8cc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo3kNytp3cSL8r5PCxGlgG/qeGoJoTDc2qeQHIEPbZXT7HlCXA
	Ayzjh6hgkWPC0wo1DiKeHcg7Sy8Aka6eCJAlmCAVVgMRwxlvBdE/hhQZ
X-Gm-Gg: AZFdTZcVKy23bTXkzOuAmuoo1oNRF4Z2SsXG10cfc+AMFleVaDUPADvCjkOQZCp4h5i
	wzdNGL1r1E5IIDdeN9DBtRGHh7oIHEy98PGgOkdy5Sh5zbyR7kV49WNMyBsEjCASmFWq+DCvVHG
	XQU0GpR/FAqmqYRi4WpjrEnrsmv1aoLdbpLx8/myg2WSiCz9Rv+QsRpPwRKwexMOpUla8RdtU70
	m2IbE3dYIrEY6LJhVUPquaOFbG/8njXIgbTyhS0iY80G+ofdeoy+JcuyWbOVsBsZNs9p+BtaICi
	QkRIYfU5Ulzzrghg4QtVa+XWumCq3ZEAUnhzHXSLreRWagAfApXGv0WfHBMQ0cD3oTOF6ApdLsR
	cKWM+MJ8unCLdNCImhW+DmsGOpsV9JNplsmM5vrlrXaWPK0zx0p8dQ5qQKh06RY6czGvprW5YvU
	UM1zZ8JhphxpjbH+eDcDxltFC2hWKHOFD7PaCN3+PCVrgnS3xUQ+RRLtWeWYza6S1KdUlaxfuD5
	qpLWxIgeFneVV4rMNUAy4ljIM1gIPxU7BoqWo9L/aWDo3dHmBzFuUT9Myvp8VlbZuaAE0y7lncO
	oRtaq1BR2eeGb0UFLASGO9wojPvNmyoqqQkK5FzdctD7Vq10HIPknKqTYRFcuboFUC6lJWgzSg2
	ZZw==
X-Received: by 2002:a17:90b:2fc3:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b8e0759aaemr31866a91.67.1797028770622;
        Fri, 11 Dec 2026 14:39:30 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:30 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 4/4] MAINTAINERS: Add HiSilicon STB drivers entry
Date: Sat, 12 Dec 2026 06:38:47 +0800
Message-ID: <20261211223853.1543818-5-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

Add a MAINTAINERS entry for the HiSilicon STB platform drivers, covering
the histb-wdt watchdog driver and the existing histb-rng hardware RNG
driver.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..65967c098ad2 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12188,6 +12188,14 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/mfd/hisilicon,hi6421-spmi-pmic.yaml
 F:	drivers/mfd/hi6421-spmi-pmic.c
 
+HISILICON STB DRIVERS
+M:	David Yang <mmyangfl@gmail.com>
+S:	Maintained
+W:	https://github.com/histb-mainline
+F:	Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
+F:	drivers/char/hw_random/histb-rng.c
+F:	drivers/watchdog/histb_wdt.c
+
 HISILICON TRUE RANDOM NUMBER GENERATOR V2 SUPPORT
 M:	Weili Qian <qianweili@huawei.com>
 S:	Maintained
-- 
2.53.0

