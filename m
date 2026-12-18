Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607283;
	b=3SLfWIdhUMV284a7cmRM1NurZtSOqDK3UI2F+DtDX9NgyPRJbhMsZBgpwnUVBxRuuM6V
	 5LBdr3K5rKBubkG7UDWO3wwcJWv0csJPWf4VDThVPTWHopby2paf8RKNQT2gIoCKg1HxI
	 Ug5ujrmDTmZ5G9r2RDRI1c8S4tVQyxXXCkX8dj5iw37K6oceYalZcKBf5NnnrK+kTiYmb
	 j6gjmQ05MgxgetCO4C9brpCZUO5O0bGnVRlzVSlxTjKM841DKIWZnayDfF1DnO0c2+87X
	 Q+sO01g9MsacdjxyndHHbCL4FZ+/E/kDooDkUoygP5nPr9othhLBgFd5iAm7WEolCng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
	b=G4F4GFKz7DNHwTqDHypURDzmmtX4IXOL4/JLnzlVOc9zTo6PwJO+rlG/nXYHpXXXhEGO
	 HJPyJebkJU2gY1Gw/6SicBtIJWJ/Sg498qTBvgN4REBzVFLflMYx1PiRqwpWD9GmpaDtY
	 MuxAeYpHNf7LLSAT6WBIx2yoN/phj4UAxusaN9khFfpWgMBA4VKPCopoqXP+rgxfYK+dl
	 p1odguyXCK2dbjQq/b7fRCzeFZWgYM3W9TrniP2MfdGid3mVZbWCe+O5r+CHvXfE2jzSM
	 950jf6vW4ab1khrpLqx4j6k1LUIKdjr49OLipphpBGUn7h8YJXg2E1HPt3GIitQD8bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ATP1lGl;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB6EA606A6B3
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB6EA606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ATP1lGl
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f47a86637fso11774145ad.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607279; x=1798212079; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=0ATP1lGllnekEis2Vk+DUSneZbi5t854wZQxhjLmg25ipsKkZcvFcz0viCOUun4KPV
         uRF7kBXB0Y5hyOZHwaSTnfVUwvSnzeKl2vOQkGbyBC8RaMlm+QmO+k8tg3eiJZ+e2LOw
         A9AQpCD7eOeFx6iJHF1Ygiv00Ve5AWTZrBIWVwfDJhGzA2MowLJppHlWCNYyjRbyDshN
         xFAjzd3Ix8nv9vkAScNW/k5GUuYbcrH90arOIdT5i+OqYLZ5mgopuA85rwki5pyVHrpP
         1ms3kMUTwVSKf/plRC7KcPh6CFdGpMXptvPvbX6J3QeRPlwj3Ex7qlO94Y12/nDijNHz
         i2sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607279; x=1798212079;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wOyKVdsTV156Ff/UqHVV8X3FEaza+6uSz4cj/rfS/ns=;
        b=bPC4V8ha4O63tstR9Q8Ot4C7RyLkXzZuvn6lw5kvZhs8zo2zsDrkyLS9n6yolf/1/d
         ApPml9ZhAJX9r9aGre08vHxp6SzySGDSUv4HCKLSqwh0m3/alT6LXUcxkzTwvq5kqYjS
         cW54x7ZxJ0WzN+XvjKKDAnSp6m3HKfrBLxsbAg1G/ywBV2kEPDe3aIsv5b9xw6HjlmZK
         B7PrIaJf+mJwEx67saG0vPqfPuJMuqBTAKoYGedQNnbdi8cB7P2RWNvyADlMUpkG2Bp8
         i6uf1/fzatOteJWIeCyteN9R3MyY5tzgGTwpOCV3t+f5xY/ebP7OcO1eGgao8roY+qD4
         aLJw==
X-Forwarded-Encrypted: i=1; AL+hErEuOHIwPBiX2afWBkcW8Hx5mdJ0euBdVFU3PqofFNs1QtsYKEODlEq69JykLmZQbNn7c617eN6nRqjOElM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW+LAicH0pDCA1SZaAxP8afZ8HdxgJnQGpVk2accC2/+gyp9/W
	uCKmPIkHgxna1ZYVkDXrpJQcHPc5tF/KlITmm+2EPS/7cibLcVMiWyKv
X-Gm-Gg: AZFdTZex/36lKonHAwE4pvhu4iACPMF6vagAK0cv5I0Mrm/ob2MeB6kVVIlnbi3FSuc
	FXvkwBRHgUMukht+Ixru5DRDetjzr7HfwPp2+v7bxDrmDTZOc+xin1FOhP6K7fXE0wEXHzFuNkh
	TsaOLwCmrJDAm0ORaOzgGrCkG1SC0j5Fi7hNryny3+sYxYl/iMegJGeIfUneSYeDO7C2H6Gehhe
	qpvNL9Vy4IDFXMsbyrmRifMPcILOFLZqeVwo73cgCGorbnYtVhEVwKWH063wDm1CPW9FSdg1VKL
	EoxO/u873BmKkwCSo3l59e7Qfm5seBQzyGvpADoQAiMghg5Wya9BZvUnvBK98baefAjeQvO5wEd
	30vh+TaYs7Xjw/g16pkwZhtzSTrwsIcSTlxGFy2gwJ0LwfN8gMCg3FDnwcGxNl5kSKt/DYfP7Gq
	XLUUgWjUj0CkzhzVOcark/K6dmMR0l/YS7feJICVcRUPUvqDwfSuAW39PgQh9s8yZZQKnm8vvag
	4s5N/YXXydqzriiuQYO0UdAbHLzFIv+AxwnfmjpLZMBnfcdUnShvOLtPdXoSsMnXKerEzeJQSBo
	97mQjEQHQQek8troglcd9bmLbs3IjKNNePF3nuOKEFuJoA91GyeyIc/zHo2C6gaGfDAEyrTj1OW
	BWMLw+4fFdgV/515cWhpWTrpYFSIrZVIEbVfuUvo4t7tbl5jN1AwcOzCjQHJ4f2liamEgGfcRBg
	FrBn1d1hO1XnsdBzAczo1C
X-Received: by 2002:a17:903:2301:b0:2db:3b35:1ac6 with SMTP id d9443c01a7336-2f548881cf3mr58494755ad.5.1797607279239;
        Fri, 18 Dec 2026 07:21:19 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:18 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 8/8] regulator: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:22 +0800
Message-ID: <20261218152022.13561-9-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/regulator/bq257xx-regulator.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/regulator/bq257xx-regulator.c b/drivers/regulator/bq257xx-regulator.c
index a1876a355aa6..0e07e7ed106a 100644
--- a/drivers/regulator/bq257xx-regulator.c
+++ b/drivers/regulator/bq257xx-regulator.c
@@ -383,11 +383,18 @@ static int bq257xx_regulator_probe(struct platform_device *pdev)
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
