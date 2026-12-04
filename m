Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345840;
	b=DGMLqWK6ZJVDBUYfT0+tqNIo5K1WVFXQYbpcJdemroabtgTid1eA1hQaE7CViaP9SI9N
	 tFwybaxQOKWrw3FWkuTgWFJT8FC1IeF6V+xsBMBBpWDXoqgxn5D78nYnUmPGA3gwwrfyD
	 stKRJRvbf9V42J6Z2H0Xw6YI3RpVjCIGmwcE+fAVS6MUXMxGhFpUtcf+0//IpJodS6KIQ
	 MvhkDzMxx8ikeZBHP0LUFobfrC+lNxe1glYWeeqkjnOeU1441EhLasrtggQY/CMthqIfn
	 VT2u/n10MWEjbLvEZ10vkZBhhOny1Ee3IdlWVwE+DzDxT1NEcXj/PPj17TTihvyd49w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
	b=kyyLmZbPt7Iff6gMG5mlIF8sUf1/IZmM8lAH9ufhwdANK+Ur9rzH0CZbpWnqDjYXlqvm
	 wj2fx1eRV901RCYCsN2OBwjqoC2+pyJ6qLv4C0oaTgOpmsvkeL08zFt99iRrKxXsF6tQd
	 /7E5uAoMdngD4Y/4V7+pnvnSHjZpc/ZiLrWhAzWAtx+Yzzzmi/KPReGpq5HJH6T6kJiac
	 khjo6N5RcTHcKwBQBbjh4t26hO+KA2NYx6GkeD/zm60d/PycCTnyr4qlVpeBECeGluF0b
	 nsYCyPQQv+TN6phP3l+/P6u0WK4jClF8znNXMUp9PZID3PdYxkBwJIpeS4XKUeWX4lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CF2j3IUq;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3A5606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3A5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CF2j3IUq
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f03920c477so3894765ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345839; x=1796950639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
        b=CF2j3IUqci8xLkTs8jigPugzvN5TVaqz4MzMUrFsJNSNkpshs2kz+Na0yO9KFYiMfD
         azV+j4+xg/U2PNQe43PKxp8LRLXUdd/SoGN7TXtMSo9OLGFFfTwnK1ZkEkTG7zGztQQl
         /LdgwmpeHjXTMI/0Uy4q98/66F3+DL8if6uP/1wIkfEMk0/L4grFmy5F/s66BGJyd+2O
         eQ4eBQuNEKSxRTZKHjf7ENKEqT0cvIOIB3+16s0MbP5ZHnBah+9eVboRQXuZHc7+YJI1
         3w5uicR03vqD+NI4u7mFiD5HJfeCBoDlJTinnJeptSHuFlV11pfdc6dC8KTKDNuFaXnA
         jWTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345839; x=1796950639;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLbF7q3hPNhpqDYYSIbbmtqSY1/QWZrWb0kSvliYUSs=;
        b=TD+zHNnw9ATjE+i102hA0S1kY4EQQWQjGMVkzuiJFNj3qismrAiTALulG4kmwp5tvs
         mM5HE1n2aK/CI0N7i+HbfnFrJJqQ48MK8Ik8FG4xdCHtwJJur79Tv9naZ3EHgmrpdVnd
         XJTuXAVgFy3HMggwYH5PdBjfNYed2rHMHAXYfTmcjEiyqvy3pcVEBA9wF3eQsfZc3bzW
         X+yAnxL3ASWfY1Bj9kU1Ad9wNJbXBxreQOpPBjJOLp34ft971TTUyRYlENHClrrzueXr
         41w5aJcj2a3wkswDaomwLbZykQfO8CuL5PDRWklQQa0MmYKAenmj8Ya8vnNeFW4cdjJU
         UKSA==
X-Forwarded-Encrypted: i=1; AL+hErEVAfarvqcyXigOzy4EYx2803jrGRvc+MvY7OLzPeLc5uwPyjdoCzSbTZchpKUDQwZINJVxbzDTKGE7ESY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+OLNEffT8caMig5yhgOSxOR6JrkXuM527ONDs39xNaVCxfaxc
	tw1upKkGM3HvV340dQ2HJyFJaZ/p+rK/hbxA1gwFQ26CE24lNsduTRYM
X-Gm-Gg: AZFdTZeu2A1hrDFowcBrUdLrF3o721sXpUgp5pTZyTmpbKW6cq1w08HkjQZUUTChEl5
	utEiBiZ9b1+EZe6TUxFOf70hWmmRTRg/rlaP7u3QqoXLYtzdGQCKAx/jcloimHc6PVmfWM1ZwOu
	EgwRL3eenotwUWVBlS/PPFyhTgZLWWduCOU2siyWBBJ77hi/EC9z1+GCzGwyVVp0ivRmMmPz5pb
	0nGwcTLKQFzMDTzclMfp3NFPHkGnZBb8AaW472y1WSG1a5eeFIyAXFLToIHEO6BM5BV0dpnNguP
	dBiuRT7EpE9iKrG+cW7uKZoJRutrEXXLz/TLHmqoQCGvHL3cUv7P8UQ/lEaAPyTUoAD2LYsiIiY
	lHmkvbThs2lppQe1elcvRNwqGeWONd0zaufsei1iKQcDb/O79ypIm+8R9mvH7hdied3upYLUMdu
	n4VXPdPtt6aHbUMp5JAVOdSA8tU80KItH6zaguEXKuWHKJ8wKVR4D8QSZeeVdj8VBBicaOgYZ8N
	csOnsXPoa1SCO/rtTlTqHRExVyo7WltIdLDR2SaHfPIiRXw3uI/2MQPbl608nGK9cOR7ucuQeTS
	341dtFgbpNsPluEg/RWvbXYHH/ZTE70V4hzqM398ZIfEP5bkrurXzWViObCb9DDlUa79AvqjVWt
	uvQQH5mcg8bC+1fs=
X-Received: by 2002:a17:902:da90:b0:2ed:21fb:e764 with SMTP id d9443c01a7336-2f1ba13c22dmr2960465ad.16.1796345839243;
        Thu, 03 Dec 2026 16:57:19 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm2114405ad.60.2026.12.03.16.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 16:57:18 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Stefan Schaeckeler <sschaeck@cisco.com>,
	Borislav Petkov <bp@alien8.de>,
	Tony Luck <tony.luck@intel.com>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-edac@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] EDAC/aspeed: do not fail probe when ECC is disabled
Date: Fri,  4 Dec 2026 08:56:37 +0800
Message-ID: <20261204005637.2354401-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Running an AST2600 without DRAM ECC is a normal setup, but
aspeed_probe() returns -EPERM in that case, so every such board logs
"probe with driver aspeed-edac failed with error -1" at boot.

Return -ENODEV, which the driver core does not report as a probe
failure, and lower the message to dev_info.

Fixes: 9b7e6242ee4e ("EDAC, aspeed: Add an Aspeed AST2500 EDAC driver")
Signed-off-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
---
v2:
- Shorter changelog; the AI note moved below the --- line (Ryan Chen).
- v1: https://lore.kernel.org/all/20261118151907.3949719-1-ericyunlinchiang@gmail.com/

Tested: on QEMU ast2600-evb, mainline d06ce6f1eb5e prints
"probe with driver aspeed-edac failed with error -1"; with this patch
only the info line "ECC mode is not configured in u-boot" remains.
Both kernels booted to the initramfs, which then stopped because no
flash image was attached. Not tested on hardware.

This change was prepared with the help of an AI coding assistant
(Claude); I reviewed it and stand behind it.

 drivers/edac/aspeed_edac.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/edac/aspeed_edac.c b/drivers/edac/aspeed_edac.c
index 6e069b255..e6f8cf78a 100644
--- a/drivers/edac/aspeed_edac.c
+++ b/drivers/edac/aspeed_edac.c
@@ -295,8 +295,8 @@ static int aspeed_probe(struct platform_device *pdev)
 	/* bail out if ECC mode is not configured */
 	regmap_read(aspeed_regmap, ASPEED_MCR_CONF, &reg04);
 	if (!(reg04 & ASPEED_MCR_CONF_ECC)) {
-		dev_err(&pdev->dev, "ECC mode is not configured in u-boot\n");
-		return -EPERM;
+		dev_info(&pdev->dev, "ECC mode is not configured in u-boot\n");
+		return -ENODEV;
 	}
 
 	edac_op_state = EDAC_OPSTATE_INT;
-- 
2.53.0

