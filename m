Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914860;
	b=aq4clxj1RLXwEu0EzhTQs35polmXjY/dcmAGUemC3Kn6KIP/+XnZmn07jvmd6AVdy1/E
	 7xucEbblgKVJQNdDrAWQqlYyJ9yyZ4UIdxgeWGzgm+kOTfCR/ipWR+g3woLG8M4HzBSxj
	 YW3sDIPO81BlSz5RLPV8iD1GIj54tw9ezIQ0UxORNtJ1MLFHgvqSt7OC1y4QnaWoSdgen
	 rfygvO2m3wO7ADOnCrxxQw7DHpfwE1J5Xxn2ls/WTvVVMhUaAy5V0CfYvZpbuKYCRw2Vu
	 sW9ElYSk+c8HGIfubMYHpjrD5s9glu8Nb7zrLWF6h/Wvcr8d8pIKmnGMeabSuvuf2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
	b=bA97VU3Lj9UTYZ/gY8YpvbOLNEJXDgj4hM/6yq1PAM/4DAkEAM19PLjs3IyQW7V+7qjR
	 V/+xGb9C7tuAir4Y3LhPnOAVU2fx8Spl3wFTHgvYprn5ZmbDBxWuxWW5Ynwrk5c7PG4Zc
	 6+BuUAgWce9jK2UsDCAByo7a+HPcLv9lwHQLgWgnlTQbLDooZhQXQeYGgHfs6qV6AnOA9
	 Ngxpla2J3SXP9mvH9tMkTgNImZsayCEdaXqjlSjB7Fb0hrrm0zCStq59ww9Avgmr9Am1R
	 nSdxxPkOaM0H5a+60p9933EBrOjroM3EOF7BMR0hrbS0SoTSFcZq99GrnGfMCBJYHew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDIVoXRl;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1894260A260C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1894260A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZDIVoXRl
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1155686a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914859; x=1797519659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=ZDIVoXRlOREsf3cavOYp7/sYv5ae+OeiFrq73tpSo5Wcgabcg+eQX42BQRYeK8f/mu
         3p7VxTMjCRg5kkSDzZS28pos1SobRPKM/idNxWv0XWOgcvftTljxmfPGUOtGYSnoCDU3
         Nf0Ql693eHDOVAjStG3/bsNkGyGN1FstPj2GqaB89uPuaU4gTbUA28fxL5KyUSKL9cWC
         Ndrn5WC/YR/OvlAZSlaOv98xb5kExsW+spPcVczGVvJJuF1V9wwEIuROTwed5fN6UB8F
         DFHN0LyxDCTS6eJ4w7hWy2o40Dj5UuTBNFi+Qhbws/YZN9kFP0u79MgF8YvBp/coNUc+
         sdfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914859; x=1797519659;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZIbCPSKtEy3cs0hdpurLK18jYX04KP9AKHDSE+SjG8I=;
        b=TUm5Iiz35FCsxHVOm7ZF2KeT0AT/3pcHm7ifz3AOrWSeGKljEQ07gxqxj8Zg3ir1Vi
         9fDvXJtVCn3vU6rgzZe49dVnR+FtJOZgmUhar1iYFDBPCyskb/85T9P8PygTGr4H1xmd
         b1POqNMozXMVgEMSCVnxLMkH/CMAMrO0fxVNq3US+IcE1+/k0cDFtHpJmZGKMXNzIDK1
         S+ObMEKXxJC0J+KVAfDBMm3L19rKYeaRbBEKnHI1Tg8ycYVJwo9I/bmX7hdiuQcm8OBC
         ibAeKOVJ1oFjj7wmeKIuDjNa9e1I5i66aqFwS6RW7XNwPs7v2dC+IYeMTA3vh6cpRQhb
         mJSA==
X-Forwarded-Encrypted: i=1; AL+hErEtOZFECvk56wFano/Fj1LvnevQxIXhNS32bRb5BEeL+epqHviRLMyXL/+fbgzn0R/83d1HbbDoCXbI0u4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEatJrTq95IsRCO7FWKFXVFZT5mbgdrgeZDFVsB8VWuCf/lNUb8
	wz1riE89evik22rxAkMlZ5IOxVWTiYvAl2XC2eSd/qzc0+iEmgdKZ3uY
X-Gm-Gg: AZFdTZfVcDYeOhf+ZLeRWJU5bE+K0op0Z0QRrvDGNvyZQi4CU6ky5tr77L7G0uCTeox
	RlF/kbav2rGhIotkKhwTzq5t1WfVywOJmvRhqCO27pTqTVw/D314i5bKpk1j3vOPIxZF5WerYwa
	HgVimtHFpDtvyGE8CGFqvPE8uhCLPfwnysNPakKJFYiRKeGQGQ3keIqmWG8dj8oUtnsbRmyaQwT
	ETH8uKD0Ml+i5Gh+SjYoN1PdYJjpJKl/f+EFqasCaX/VR0+9CB7LM4nmMjbYk07YItZMUiYByHQ
	l2hASCC0ta1OWziD1dkQZ5r9QzCwX3YlX+87dKs3jK2mUM5P8FGlYNvH77UfeOUZolgR5UzfqzD
	aDM4UBpqGey9NtvFz2sSjE2FNb/pClxXAHm861Cyj4Yeno3si5aRwjMhbCGWV/ubwO7148amZo7
	7G+CM8vpOLrFOyPbyiKQMJUjgJf71wjBcwQfgxPZO3A0YVQl3kPxKgHaS+O7yVvHpFOqi07brQt
	LiNan6wRQhauhRpiecBEP2GJqOTgEqBcbQualyUEVwgCw80aY9Cuo/xN7lW3pIPjblntE6dRMhm
	iY9taAidD+ygyCRThXUjFK2aMW+ybabtLUbWt28NkdvCQxfU8/A+JuF9R4Pg0jGr3IamVvFzEl0
	6Ma1WrI5Kd51a0TjGy5s=
X-Received: by 2002:a17:90b:5868:b0:3b8:4ad4:7fd3 with SMTP id 98e67ed59e1d1-3b86f861458mr6494920a91.65.1796914859096;
        Thu, 10 Dec 2026 07:00:59 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05273b4sm3782502a91.6.2026.12.10.07.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:00:58 -0800 (PST)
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
Subject: [PATCH v2 8/8] regulator: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 23:00:03 +0800
Message-ID: <20261210150003.853955-9-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the regulator sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 981dd162b635 ("regulator: bq257xx: Add bq257xx boost regulator driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index aa5ebe3750c9..9817d861256a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -345,11 +345,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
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
