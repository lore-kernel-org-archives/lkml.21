Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914855;
	b=Qrezud+VrOnF4MGhGQPlSmT6An+IA5oT/6LLNjAYO6bS5NmeQtF8GUtTDUstH2JKbM6c
	 FYj+fNFd3m2LXfoMlgtgSbAvRZ2Pv+so63q7voBloN19S5aYug8BJ5BkOU3rinxOL6K5/
	 a+lonFMlio5L3tk7rK0ms8NarER1hgr3d/BgEMw45b651Fhr60K1N2gGsjT0YzpFILwiq
	 mMswdfaRqxuW4PMWOd0+DePN5K7qdXMdM1PneLbBeu76CqIxFrOFjPG1QVKL41yGN7bjl
	 VETomQXFl9LY79zgUgEutGtksPqkRRAvyogS1NPtyQfMaDiL3X+2PtpOqcdDU5KZJ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
	b=QcU5oPm8dGnfZVssw5PqKqdSXb+OXet5zNz5P0tnL13KogPUglLjvg7qvOsIpuvFKbMg
	 NKXOaMUpPqk44p3UDNUlFA0+MMs5l3l/W6/M0GzLml6ZRGmOyO80u71aqvv2nGAUboBAI
	 hO1OpDR5C/kTBUBLEpuPPbiAL3TK9EA0CIguNtWoAvayaFKq/WPwY5w4TeP1KFzLNGnVq
	 KQykY0lnBAiyM+eUAsZfI1ciF6FNGhUcloj12WZJdTssB4CyL3+0WJjiVIJuOL6dqehbx
	 6PROMWAW/5sS1ECE3Xs2l3VYFFNgkd9GuPX9j07aQgxIRHi9TxP8V226f7f4GW7fKdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHIE8kSe;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1966F60A2600
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1966F60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHIE8kSe
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so1040491b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914854; x=1797519654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=mHIE8kSe7y45lIp0hauFSxaPz2joqp4yJ+rsHWV9Nm3dKQDD/1k7p+Vd6Jelcc6dMo
         N18l5hDN4eHtyjLeR0fWcmO4hiTT6IpKFeb0Ur202B1GPPSeuIYbcF+KLgDpcybomJ9z
         SHCAZmFxffkDqy27o0UhRWpZnH04NZ/83zhDoRl6VAicP09ID1o7rBhIsHmOtJ6+eSpT
         1ohCv2QO/WA1JthAYghTEfGXsCD9bG7muaA65BYH3W2ZaA9SnUUoa3afCSLrB7ClH5OP
         1N73J0b4XgmBuNK+OF1e0lrdnLlLJeOEDLhDmNd+jdpY1RmKpyQ7vsBLjJ5H/kuU4y3K
         JJnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914854; x=1797519654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+MwXk1p2TT9eZxwoUPni7+I7KmSrAtW/wT4CzsGuFao=;
        b=I+Xwr4jCYBnxdvECXZxOU1iPO7M/i9XSrtqH3cl1uw23Z5jpCWwuo5WT3Z5pQlYU6U
         VLtCrSazJJAF50bZ0TvefBhFDYSsyptQR/TRtmUa8BPf1YGojGzgBCITETkE7J6E4a49
         GvFyRcXbTILUXEuMUyNRCyAxXR+QhodbVz/B1rTr+0UiwLIqresdHD2WeJqIU7GTF4kn
         TRJa1OqAxK/MPv2fLkHUkm8iRekdoGSNwc18CyTtIyCnh0vHvYNrn0k3NEwHBdRyj7QY
         Mxxi4Fx250cjPQWlRfPN/aS3hH6h7+soImJa33iVVl9mAq4oSro9pHK0acOopsAT06bi
         tUoQ==
X-Forwarded-Encrypted: i=1; AL+hErGwoMX63jgoVjwrSxtbojEraaiRH9QGeTPqTAxXWwMUo+N6ORppLerH/wlXprfbqCnpcx1ym3v8OJO+hjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuT/fx2BZ6QzF5sKh05HWlCD7sGHdcR1GrM1lQMqmq/VJunINR
	bXXHgtQYIqLUa7EVxkfMEnGF3vp7xXxwGfWr8OV4RxYcKJ1Fcj3S/buG
X-Gm-Gg: AZFdTZfiaqGrDHfqS3S4a89HDOBRKbkGmCp71jl6cW2z3uSspwLWKXrp2eMLDhWJS0W
	JXsRf1z8U//TPY8CkjA57DEjJl4/GDqy7+zJdxcG2LQY8EVHpUq00iuFX1rOESRzkSnk4DoHkCv
	oOR6/Ylev2VgpRHYRFv4r7paxOYi7vN0j3BLs3zGYEOUmA+xUqsMjXDpH9nsrSRDzUOtjK9ipBU
	jRckZHU6EdNOZbvB3fiIS4rrtaZem7xCK6iyB/e/nLCAtfL+/xw1eNI0CFOKNMSrVl1ZYNOtrTC
	qRA5r/52hikRQS2+UhwhEUJiGx4TG8Xv1BXdJfQTRkeBpS9jgKXyxMdlQSi9o8iPmSWWQj4H9qg
	x08+aZ6H0zv45z6ME+scCi16qBLYyaBDlBTlvUAYnxCghk73SkXQN/6VhXKd8hfIzpd6bMP8O0p
	ppZNWGhNtLkKvHUxbeNT90lddksBMJCiojtV5jIV4tFIC0ZqoWr2a3plZA3VDNrVwDUsrboaxbM
	Lg6eSNarwNDsKdcR1fGVW94UdAqrsXnhEwgXo/r9AjsYY1ABN1u4VoqP0Nl3PDxPqboRRLlivQw
	mq6c8xcY0Vua8Vx5nBI+k6ZHSLBkPzJSc7BYrRvqmAiCNPUAYOzKkmz3xJ619dKjci3qJt15JX8
	E2v2Twmv/rNYLnSZ4z5Tl+Dpcshg6rvRyMUYT9OUf
X-Received: by 2002:a17:90b:2b4b:b0:3ad:8a14:bc73 with SMTP id 98e67ed59e1d1-3b86f7331d9mr6587815a91.50.1796914854118;
        Thu, 10 Dec 2026 07:00:54 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:53 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:02 +0800
Message-ID: <20261210150003.853955-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210150003.853955-1-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 1cc017b7f9c7 ("power: supply: bq257xx: Add support for BQ257XX charger")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 373e1c8dccb1..81448b565a1b 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1351,12 +1351,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
