Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796742151;
	b=AvV/aWYiuA9EhQ2rPvNJ1ppKP7BpU+8iNCArHcvS57XwwPhVnk3zxVnBZx+BGohrRT+M
	 sdGchP5NlDyIY69VP6XJ1zDfJjd4L5d2IER9jZMmCIKKlkr3HzjJnBl9o83rjOqC/052O
	 gE+c0nbBCqE1TO1mtn1J98FHzaJ7SVdGS/3nJNNDs+EefPo55Ieb4aiTUCv0oTbUzZ5cN
	 z4RXJaeOC7+EqlNaWtWCHur+t3j7bFdUXeTxrId4mxofWqx4/5OQRP6H3hPdnZRT8Ucek
	 +pVqZUJ0KkTxK0wGjFc/jTbehuBnIg5vdb4x+IcwkLJz14lbbmhHrK56v4/kCU6fyUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
	b=zob7XY0tD+FTmbdWK5Q0qiz6dd7K0PybVapQIOSgrHx0onkE9FKcQ9GZE+bYm3Uf6H2k
	 ApiH2sZxrWrDS1mFtKZglSY/oYLPdYv6b6ruMxupp+qpNUjEW60WvxXVq+v5Y9DThOrNP
	 /8ubxUrcGTcAzEoPVhlguh6XogCDUGZh0oFjFXVE5AIAzGWPLdnpcV0NTmGnJ/lYTFDxR
	 SrEh/LkYAPoTYmzb+jLNA4LFUtJE0fuc1qbBxtsG3w1AN1jGFqblDutlp35i+wKowiL2u
	 VV/SqMhl3RYCwtZbQ6PYQ3g6URm/WZIyKfD/CjR2l1mbRINZDqEjPlkG7F0RYv9s6KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXfPhXMv;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52674606A6B8
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52674606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXfPhXMv
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso702586b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 07:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742151; x=1797346951; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
        b=tXfPhXMvZCw9/xiPMjMdt6us7MLY/xONrxG3hwLG5POF4ZeEkX6AmNY4MLKchUqpxC
         EY7iX/Lr9NYx5ObYw2bmf3ebGwE++203qviQlo5maRwkzBfc9ZwTfu47q/7jeSaKSXYr
         7H95tQPATqH3+nMsH3o8LldJl4Dl6PKooxsWNUa/ZZifwLkhGRoRtyd0UFxSAUUU1Qi+
         bBLFMwYdS1CFHKJ5IU3Nig9czHqKoRtOO9wF1uLiSpaAlZDcZdCACOeFzZ2nESuuR18I
         6Js+u5sLEHc+KDK1YO7/QvjojQxtqFSmSTPH5MGdmdMoJnilStLpWl23bYuhM9MeiZFa
         Gsuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742151; x=1797346951;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WeICyu4me0ruxvvcAyAh9zzEBB/KIY0kZ4neF2IfeOA=;
        b=X3hEFwuOtU/l0hMRMp8E9mIEGWEswCtsWj1giZXu59zHPQpMZPA/F+NqJsrC/4lv7I
         gsvYr/5KvFkhOoXe8TccX9A79QhOf6+2kMQId1XfWM7woquF18f72ng4JlSw0rmGmSGa
         TWNDYOARO9YC0A0TEhordj0gPIv8gKagc25HpQr8+Jd+EWU0KhtDpGCY4eYFPC6cKCYr
         GV09FmjKFWBtaqH35PV61mEXRA+sIGw13ajkqibqN6vUaIaMt4vraGLX+MSQ4eLbdHBV
         M1fqzmpkp8MG3VmrAS9sXEHpFZ9DUFg+c05NC3l31It2WnkEvkDYg8QvNRP00KwCWFBW
         jzcg==
X-Forwarded-Encrypted: i=1; AL+hErF12WenNAsAJFHKHynwat84R5YmUO2ZLGJjK7v1aB8rxT+LQrrQaiH3b6Rgb7KN5ERdekVhZgv2KuJDyfI=@vger.kernel.org
X-Gm-Message-State: APuU4Z84Vv6NqNlYDMM1f/yct79S/p//ZlqwXFVN1duXRWTMXaCOQZLi
	9p9DEN/jeHsp0QpK9cr65ZY0+Fl4YkLO31ZeutGdrmN584dR3jZI/Vkb
X-Gm-Gg: AZFdTZeuCPZuC58oJQxP/QHsXZwOH+LnveC67Tw0f6ryO/QJsgqEERfjm9QdcJC5Zo8
	sn7pCT4eockKc4CAsOf29e+ANGDmso0rgx65L3zQF+TE3MBdYDpoItfR9CCNXR8e9GUqkzD+QEe
	tfj1dR7Led+x8ZSkHHuvaWuVZiqj8jqO0oA7jZNeY6vPvH7AoOIP4oV+AIDqSeLWVebZ3YYplmR
	1tviYYSIMRNq3UWfnd2h+SXIZq2nxlRDt8saKBxHsA1qbHpBg97UcoR6jvW2TIwSqBImFB71f4C
	atXjgTD4Yzi4Fx2KbEAiMv9uGj9e/HPlEbB1zDrFoABkWgRxbtq6oNDodIwGYcLCggJwXtsH1yo
	xmmGGO+fAnil7R/oC6oLxkjrXTfibUNmedoBiDkSfn5hduTxw0TgIVVILVjaTqlWopLuiro1saW
	x+uUW3MKQhd4n11MggLDrOZTakZFEhqoy/G3TDTauY9dA8tXXJ7IivLaLXSe4QTzIau4MllskYx
	KjAYzODusZCCJmfBSbSzh8BQZ69fr7hV1LcS2/XcD/suGF7VzGn5aaU1sZO2cxdHEAmhUyPvD4t
	+xiQgKTTr2mMUYBQwBPd+m1vc9KaknnCcb+QN3YtBQOCYPPM1fVS6IIVtghb4l0c2i9iygUe1m2
	AyqyC8N0bEuOb/pysVQ==
X-Received: by 2002:a05:6a00:2355:b0:8e2:6a6:74b8 with SMTP id d2e1a72fcca58-8e39b6cff08mr2363878b3a.6.1796742150660;
        Tue, 08 Dec 2026 07:02:30 -0800 (PST)
Received: from arch.localdomain (ec2-18-167-237-78.ap-east-1.compute.amazonaws.com. [18.167.237.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f10994asm8117784b3a.7.2026.12.08.07.02.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:02:30 -0800 (PST)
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
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 8/8] regulator: bq257xx: Add platform device ID table
Date: Tue,  8 Dec 2026 23:01:46 +0800
Message-ID: <20261208150146.591931-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208150146.591931-1-jerrysteve1101@gmail.com>
References: <20261208150146.591931-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index 2c3ffd3024f9..92471332526e 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -276,11 +276,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct platform_device_id bq257xx_reg_id[] = {
+	{ .name = "bq257xx-regulator" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_reg_id);
+
 static struct platform_driver bq257xx_reg_driver = {
 	.driver = {
 		.name = "bq257xx-regulator",
 	},
 	.probe = bq257xx_regulator_probe,
+	.id_table = bq257xx_reg_id,
 };
 
 module_platform_driver(bq257xx_reg_driver);
