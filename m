Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374361;
	b=rusj/T+9Hw3Tpdn8e2itK/Jsir95j14pJYbFefz4OaCNTMn7Pwfx4c+qJ165RBIF8Ud8
	 zTh2v44q93T4sJrWSdw9w4MU8Xr8oOBvzCLBMrYg1+7DQwnuyBN3SaFhgh8Zlgz/Mh5un
	 mjMp3ZU9Pbb6CJooqeLGAgUmmcS3B2l3EV43H7FlnQD+4ywV8pChoj8aPv15WdfAtrgDV
	 9ZJLYTJgwoPHwuCOEj6Q3GAema+9LI4Q3MYQVsgUJ+1+KmckT7OETWdjY6+k+9jjvdJQO
	 O5Pho0i85TRjlAzwKg0pXpruXOquLIUdlitMjWIALZGa5d2UTv3WEOZbkHzXOw41Xlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
	b=UPdqp6or4FXZjUWuPP27Co4o/ktOOEERFyU/mj8ZLu0383mQzy+qpAuJmi+Z9QGop9ez
	 9QTh4rM2eJdZABoq6EHwgYp4v+A4apbz3pBAEq+CnKRS/IJ5dY3Npz/Ogjt/9I3aqidPt
	 lMuI/+ECB+D7nO3yMwAWxWYB3QAvsLuV+Zm0RhMGWrS6/CKMhc1MCBnFZzxdVSYnqR6Bc
	 vaeRla35iQ7f4rOrHZhNOJz8JI3WbkmDduUVNgH5qu/bReahSKc3wO2XWGL7hWjwtN4e3
	 GuKqXoYIeDLHbyLZfcgs1/hDn0CIZg8qYA7dKZqFd0aPV64akETVzBYpNww6/nz133w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkBA+tTM;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193C760A2615
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 193C760A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DkBA+tTM
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso11640835e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374359; x=1797979159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
        b=DkBA+tTM1CgYMWVjtwz1FerTl48DJxvuNA0CuBQxOGkCx/l3itKIWNX69ORGNEIna4
         bBPS/iD0hR2XvIY35eILvd77kxNAAsyGmAgH5HA7+OQIRVG9my3tMS7JZYBSPviPvMY3
         20cdZWiCIqqc/KyaZkY1LHudFoQOuaHGIYTWpxodNRZoCcwHEr2OVvfMI04St+sJpA9g
         6IHe7icAc47JWnIhA8y/b3J4fkf0w8rPMmonsEVev6l4fn8intaNv5sK8EMKY/cu+Sva
         Ilk+OJdGOrZ6AWf0rhZ8Oyut3Uhv3M4TymvteYB0LwQa6UorG0S8WFsiWSWDyvzr/5vX
         TV9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374359; x=1797979159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0W6edOBWUt4c3UA40ZzfCUpJ7Vu0YSxBKS5k0+j/eIU=;
        b=LwLfitOynwWFNzimwQ0IKIRfZ+I1S/RBaoMAPD+ypYcS4jiZlaHSC7vz9BLwg++ope
         Fyd9yQgEDFPUn4/fWD/tSD2zJzXUwQ9mbdY8WqVqCVJQhQt89jwOHv75kjA6Tu+rH4J5
         wkJVVdanOsBD4S2IXWIS807kzieNp5wm4h2CQZbuN63KieLdoLGmLI2UFj8Ec7hOwsom
         IUI5wFvQ+uditLFVIlR5GBuuJkwc963Nig8sYv0SuJb+Vk14Z9lCdFkgSWSRQ45erMsB
         ND9YW4FI2b+74LYsH2IHHtsIbj7bHnQQYVeIcus6rVo2V4xLyINEBPNKO3B7jCI72mrj
         guNA==
X-Forwarded-Encrypted: i=1; AL+hErHR8vaz9GFxebThTvoeVoscNbDGFV3PBhnagwQpS6v8HvY+u/60Ts70dmbjJKjVfn4LznWWv9ycndHaTF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUu8XvicUz11D42nEG5S5i6vu8dDSIe+QnGHZQHxolQL0J+oCw
	vG21HVWKdqncK1pJwGPHK2WHLtzTm5+Vos11PolOc5Iio9ph07xBxlCR
X-Gm-Gg: AZFdTZeWi0uQW3ArFjKi8qJpB6xF5B7wI1pldeciyz55lG99qfPFDxtnN32J2I0uZ6k
	vgdzrZ+E18p6daMaDhTG5aT1Lyr95xIqbVupeJChdpUDCj+0sx7ZEM45owy3AI7j06v/3aIS3xB
	N6OMlNdBCuDuHi4isGGmhajOwXP8sOKxUeK/Bs1Dd8RtkbVUaTyTyPuO5mxRqnjmLHHTzqcGxgM
	Ndft7FT6Uuo6uy1ewLBE1lXVsM4zyLkE7MZuRjGVGlbMF8W5ERPZC3pOH0yt25Ymx07MrxvBvl8
	Rlt8gyyU1kvT5UppGs3YywqBdnLQtu8ckcsWsHw79bO2jIeSEaovOu6NKRTOlUy1GVecGWjYN1u
	XMjMl3i/qKVa3VrPP+oC0SwJl0uCWkGI/e1e3VoKt6AzGlFAAS4m+/L9pIW446qYogjnkJCP/Vf
	apzphBb/mpnyuh22uwRLQ61wzEjSVGypaL429hIYYgb/OM7qklvDP36dgZGuDwgjJ2KIvtjkj00
	77YmpGZru3nicH5eRoY5HxV4RNGj909F386dzCU7JMvH0M08BgZjWdD9muhVrHl7dKUnNySHrV6
	qWpu75AutTtz0PfsKbH8Uo2nOOY=
X-Received: by 2002:a05:600c:414c:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bd92d3722amr9899355e9.26.1797374359532;
        Tue, 15 Dec 2026 14:39:19 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm134150475e9.4.2026.12.15.14.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:19 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 07/10] bcma: Add BCM63178 chip ID
Date: Tue, 15 Dec 2026 23:39:04 +0100
Message-ID: <20261215223908.177979-8-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

The WLAN slices of the BCM47622 report chip ID 63178 (0xf6ca). The
vendor driver uses a fixed 50 MHz ALP clock for them
(CASE_EMBEDDED_2x2AX_CORE). I did not use this clock yet.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/driver_chipcommon_pmu.c | 3 +++
 include/linux/bcma/bcma.h            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/bcma/driver_chipcommon_pmu.c b/drivers/bcma/driver_chipcommon_pmu.c
index d29950e06b0a..a119578f3b8a 100644
--- a/drivers/bcma/driver_chipcommon_pmu.c
+++ b/drivers/bcma/driver_chipcommon_pmu.c
@@ -340,6 +340,9 @@ u32 bcma_pmu_get_alp_clock(struct bcma_drv_cc *cc)
 			return 40000 * 1000;
 		else
 			return 20000 * 1000;
+	case BCMA_CHIP_ID_BCM63178:
+		/* always 50Mhz */
+		return 50000 * 1000;
 	default:
 		bcma_warn(bus, "No ALP clock specified for %04X device, pmu rev. %d, using default %d Hz\n",
 			  bus->chipinfo.id, cc->pmu.rev, BCMA_CC_PMU_ALP_CLOCK);
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index b7e79176dd3b..74ff88ef0bec 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -209,6 +209,7 @@ struct bcma_host_ops {
 #define BCMA_CHIP_ID_BCM53573	53573
 #define  BCMA_PKG_ID_BCM53573	0
 #define  BCMA_PKG_ID_BCM47189	1
+#define BCMA_CHIP_ID_BCM63178	63178	/* also the WLAN slices of BCM47622 */
 
 /* Board types (on PCI usually equals to the subsystem dev id) */
 /* BCM4313 */
-- 
2.56.1

