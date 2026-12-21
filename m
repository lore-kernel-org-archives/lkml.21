Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811510;
	b=q9qZjyscUxNKzlbZDFJgWq6tSXbmEmweLZpnbwf/L8Z05+G94jRmLN2JB1xJrcj02hzU
	 A83+H6GES9bBay5AEmR4hKJT5JdRzbkgc9Y8PhZw3Rb4oV1hrSYq4evoudAHWqjb4JIsx
	 9qgrA9LMH5OnaJtnKQv87vC7hyBV01MSp0cILvo2fB016jwXUQ1JpbZS39vcDe+5kmX7A
	 Jh+5HrpJEBzuxLf5XISJ7xnMPocOTIR6sDAXttLNeC0aGtxyd9reiwS+h3LIzpdtlqtJT
	 UoOVU3l1+LJalC8WygYalJgSgs/0YuP6mKXFVsqoNFW+006rWd2BA6+T+dl1nwQtVvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
	b=ENLB8bG2UYCYpeUseKAHj4oSF0r1QTcTMfRSQGji43vs3vyikxBEPKOfqcv0bT+fZCqh
	 NDwJSmHFSzwZE7Vnw+mukzA0Gn/CHzlGdyBvVyCazB05E0+E/nKXsI21b2moWS5yLZymH
	 zaJlamOEImnxo0REEW1GtbFPKQ+quWS23ijhpA2kCiwLbtvBqCgD0HRCwaccoZ5pbwoiI
	 OejXalOC+fEU8HvoDeqocC4MgnrK2Y82OusJ7kq7EsQQFqcCpW3VdIrOttutyzE1nmzj9
	 gkN9fK8AaJ2uurVbgJ/ghq491jC6K8PUOBXfS7XjD9h22nGW/pxWUKSIEyd4tiKyEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+L+qC1f;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C7C5606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C7C5606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+L+qC1f
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so4629835e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811508; x=1798416308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
        b=t+L+qC1f86dMQWBpmjMPXPxzGQtyYmOmslDQcEjtJ7+hz68TIBTI0PbDgtO4uxYhnO
         761wY3OuZUoemm1/lXRY5NTrLiF02sCQ7lUuezdoboFvmrI/7enzyOi+FzcqpRvpZL33
         SSZRgZRSZjQrFDefQWtrxXibhsGP8N5HifCoh5vG4i3jc3AzR3ztTdjwz/uX+3x5dAWN
         2UQjcWf2Pco0k6+qAXLtDNzdpM0kLvMG0L8hxEqyaSxlN7C/WBqDRXY+OT1vSPxs9XSD
         IY+3cMjQ5g48pxZsnHZItnMBv27cn+218OITHxOzWUa5ebuNh3kteb2lNmLrcaxcswie
         qYiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811508; x=1798416308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Yfe4/ZTxL2wrF1BUHpSfdjJX+UwnDIlR1d4sl70qpo=;
        b=gmUjMC8cjKYVOJh8ihXUF1pszuerdIN/VMXt6kz3jNuPKXYAmvaF8p5tLrIp0c8F4/
         jJASaQssY4v5xnuWnI076qeEQBUbSZQAw5qja+Q76/mUOeZMyrvKR5aWBNXs1CEqWfQz
         UKCBqExhcLnJBTW0c++Aw7/69GwMr9eNDH++LFYQ/hk/Qe4Larl8rWpMzz2sBhZ7sn2V
         3HOrogNUbXQJLWPOYRFwVbKonG+YU+09tLhdwl1H/bjahnZG/N6S+6JvcVdg3e8Q1Kop
         7Sf1R569rYF574kQ6v6hKD6mxWo2abuSg7whDrpkIM3oh0aGmVLB2pIW7HkUYyBfO2jM
         VeZw==
X-Forwarded-Encrypted: i=1; AL+hErEo7/4/HO5fcKwH7IHzB+TH76p6nBI1Zis3ujYWggB6H8Z3Jh9jhTOqxnIc0/Kmmm0mVmmUE1+RWW95pfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGSRWdNu9fDTblzYueHWmBbB16Gtsh8PvVpiUN66Tqo0Wqi+wl
	Dk1H7SXvWqIx9cSrg45mmNSTJJ7YglC9QAF0kkvMNVMP+fNYoyZEf09ri+86OQ==
X-Gm-Gg: AZFdTZd6axRDvXw/8qgWgZN8d+WcjMNXAy3/eupC0oF7065gvABt8IusaUNEHKJIT0t
	ih3k5VG1qJ264s57EFv5rksfK1bg0qiPsHXUoEGVxfsr7GXHleqhCEa3dSv3NRhJePTl7DV1cb2
	6pF59K4Dm7osrrPPHU1C+hcmy5qsO/MQ+ErWO9+Z3XMP4ktk7J0tIL2dMMeirTSZcLeVW0AwEji
	ecL+v6gZFDhNg+A7+YWDcEwKF9uV7TL/p1bwvW/NNeJ7PKIX3MIo6XDeMTZowdiw4wi4JK1LO9+
	J5O4/0jDzaM8+v/+28EC+MH1O2oCdutdqY6zgQpOC1Tan7RGHksLcU9Rl5b6+UuIGzjdcu8StwN
	WqbBpUEz/2vePhHx62n/SI2WRFsDDF82pIhJhT7+edaPz2rrCguPtvmy0m2Tt0IgeL+QTyY9J+5
	+rPF9Cot9N+Gx8AJ3xUZFBJG/cpMOl0FBMUekm4jmN/ct8bB9BtiFx4Cp5MTrq9ESEvc7QBwPs+
	Hnl/T3mos2cGJMIfEjj6IR8TSdLxOTALgmaYzS4F15LBUOjqgNyT1d077w4M5H4DcR1vc0HL7ZY
	RIoU8Ra2uI7yOBXaxP05deo8IsD+5wcfykdyRW//dHDKByU+D/ikuOIQ4nWCZ+sklLIKhvjTHzS
	MSi4bovP//A==
X-Received: by 2002:a05:600c:6308:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdb7757795mr62181695e9.12.1797811508425;
        Sun, 20 Dec 2026 16:05:08 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm144368825e9.0.2026.12.20.16.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:08 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] rtc: rs5c372: use the client name in the probe message
Date: Mon, 21 Dec 2026 02:04:58 +0200
Message-ID: <20261221000500.765193-3-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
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

Instead of adding a case to the chip type switch for every new chip,
print client->name in the probe message, since it already holds the
chip name.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 drivers/rtc/rtc-rs5c372.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/drivers/rtc/rtc-rs5c372.c b/drivers/rtc/rtc-rs5c372.c
index a4bd042908b8..f1416e9f5862 100644
--- a/drivers/rtc/rtc-rs5c372.c
+++ b/drivers/rtc/rtc-rs5c372.c
@@ -908,19 +908,8 @@ static int rs5c372_probe(struct i2c_client *client)
 		goto exit;
 	}
 
-	dev_info(&client->dev, "%s found, %s\n",
-			({ char *s; switch (rs5c372->type) {
-			case rtc_r2025sd:	s = "r2025sd"; break;
-			case rtc_r2221tl:	s = "r2221tl"; break;
-			case rtc_r2223x:	s = "r2223x"; break;
-			case rtc_rs5c372a:	s = "rs5c372a"; break;
-			case rtc_rs5c372b:	s = "rs5c372b"; break;
-			case rtc_rv5c386:	s = "rv5c386"; break;
-			case rtc_rv5c387a:	s = "rv5c387a"; break;
-			default:		s = "chip"; break;
-			}; s;}),
-			rs5c372->time24 ? "24hr" : "am/pm"
-			);
+	dev_info(&client->dev, "%s found, %s\n", client->name,
+		 rs5c372->time24 ? "24hr" : "am/pm");
 
 	if (rs5c372->type == rtc_r2223x) {
 		bool eco = device_property_read_bool(&client->dev,
-- 
2.43.0

