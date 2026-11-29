Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795959879;
	b=mcYk9hs8JHIhSNtEPEezTTLfU8KPVUGG8fUPGIhc1JhuFsLt1xv85V1zo2jiDurdsyYE
	 ELGtMkV71+fvlASakW3e6JSRcEiNgYsH7aDIXICEpEw06LvBYhwVS/W9EBQR2bxiqK+Bx
	 jr/dTdKfTBjr9G43sRzqeazJ29V0v7f+i0BisYUA3WhOylRP/tciwnBqxCJk/H5XDd+Zf
	 53FIruMilZmP6bbxA9W8AjA6MAYXdnGS/8irk+hyNz/9oAWxed/LlWJqKc/doex7aYUWI
	 AebD5V3TytENd0BCd9mP7DxDYdOcMxW2gqBB9cWfGBHaBondNQEnTo8k2YXRJ4uuOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795959879;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=et+FYK7FQ6U4MyFiDLAyYUY7McCdNuf1Ez7oPubNKSw=;
	b=1OIrxRu9j8/tLkyNnWNgrXDha6ttKr4jYsqmHiMezQL9CaVhS2ehM0ecWtZLH63BU+Rm
	 3AMYIhjs2n0Jhl1C86RMNXKXPRwq+03CDZ7xoOLj9ge93VYmtGaDTnLOO0Qk9vNJjecgb
	 FnZnYZDDQa2oYQUCnYbz0rh/m3xD999YVBZ1apiroe8azv+7T1q1vg6eVo/HzBJu0qZEj
	 ze/d/bL3CslUrsUg/+I0b5k/z8XmTfkbGEVAAvzwxShN6cRNQJsJyFduZBubTGM678hXg
	 cDKNv0BlHwTA0msYsXFB36WDzB4ZOT2uyZACeeyikK4QJ1IJh1+YA+i/67+EawyQimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ePbs5oW5;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 079CD606A325
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 13:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 079CD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ePbs5oW5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959874; bh=et+FYK7FQ6U4MyFiDLAyYUY7McCdNuf1Ez7oPubNKSw=;
	h=From:To:Cc:Subject:Date;
	b=ePbs5oW54Ol8H/NsEsx49AmvFLTzh3K7uppWLE6FveS2dExd9tnheXkLdWpjRfEK5
	 NA971XKOvMLCC3yMuDZ6EnZXR3j0q6+nrtSaD5TBBDjAH6Z5aAiJrqcyhxoB/IOcHR
	 OxhQEZRUFKcNHT/1mdqFmzzo83HYSDYX1XIBGU/s=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id B1F9AC0A; Sun, 29 Nov 2026 21:44:31 +0800
X-QQ-mid: xmsmtpt1795959871t7zl0iedw
Message-ID: <tencent_EB75439D96001D7F832A95EA118AF6214709@qq.com>
X-QQ-XMAILINFO: OATpkVjS499u2N3pb7GZJUWrUB8YcfYLkHJejFSLL+PLhiLjsFg+BDOSuRsgap
	 qFXq57sqyhRB7WkaPQu6kIRstImMgENmyBCd9SKl9BxB5OLGW4ttH7pV0WC7XePA9OTlKgoCMJg5
	 yJH9MiSawV3Rd2iZ1ooWuryRtMCXP+MNajEFdKZa5RLeRIiD2XziajyIDCziVobTnPiqqThIeyGn
	 IoC914S2UN2YzPfE6q1euF3R41Jl0wg3347VCiqNRov55ixE6EjsNRj7nVjSyf3uVB+An9pz4Kpt
	 xeeFp1uuiYtx7VWUHB6tQ+G1LKPC52/0mhkOEDP/0yFHClgAlyJPtBjdib2PNx/PJA5YwScK3NOd
	 f+Qc88XvzMi9rZprw4XM0UI7PfeYTndoXOrE9BgPASC8glCl783XCLriC+rATgWGujc1KSsI2McL
	 slri1YtBJcleNfkxdLDp+yd+ZWKHHXSp7LCm0IU9R+VOHrV1egMZue8OVUrh7DqNuLl17yaR10Ll
	 gGdMCuyL8+zDy4SwRWumRoaGwVTf3vJWGNVbOOOI6My2nO9t8CikaXYs0txY9q7xggTZ2oI8Fk95
	 VfDrx8XdYzdIJYUS8bpqrrmu68ASHPYK6zl5W0aBz/iM6Dv27dcm9MrTwTSAFRsmAyUZy+xUVg5h
	 TVu8fQGc/9q8oNLe6Rlz0VayPiE93UnAelz7yTIhN/E+zmS8yspcOsEZfILkOPIVda3ccrOGD4Vo
	 3RVCxhOOc0F+eA3mrFILzJlHiaTX0w93BA2MB11MhEVOkBDlB0pgdL9YyBw5FRU9xzMNzl6G6DnG
	 J6ROL1Lcs5XHT7QBm3AYic3OgvYyGTJU15ZnyG0CAjpWtkk8po69O5ylypKJP8F0DbRnUdU59zyj
	 cTvCLMxy1pl7fTkS1xM3F3+9/edQrpL2XtTl1Ts3WeFC2kBE8Nar0LSoXm4OxICl/oPoozxHmiZv
	 5rPOgCr4DfvmCMlo9YKII80uH0xddqDRFy31BA1ZMzL5nYypWRqF/NnYSIlta4peipibWmLPjWFg
	 sEw/r1FpgFBRn3BWYBOmpuCwRRF0a32z0wiX0uEPVbzPgHGHEPQ7Dl1+vTdAVbtkuwaHH7Z6ZoUr
	 T+R5qL
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Jiawen Liu <1298662399@qq.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] regulator: fp9931: fail probe if runtime PM setup fails
Date: Sun, 29 Nov 2026 17:44:31 +0400
X-OQ-MSGID: <20261129134431.1582858-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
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

fp9931_probe() ignored a failure from devm_pm_runtime_enable(). The
helper rolls runtime PM back when action registration fails, but probe
continued into timing and regulator setup that may require a successful
runtime resume.

Propagate the runtime PM setup error before configuring autosuspend or
touching the device.

Fixes: 12d821bd13d4 ("regulator: Add FP9931/JD9930 driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/regulator/fp9931.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/fp9931.c b/drivers/regulator/fp9931.c
index da0f5dd87f2f2..72be6b3b923a4 100644
--- a/drivers/regulator/fp9931.c
+++ b/drivers/regulator/fp9931.c
@@ -456,7 +456,10 @@ static int fp9931_probe(struct i2c_client *client)
 				     "failed to request irq\n");
 
 	if (IS_ENABLED(CONFIG_PM)) {
-		devm_pm_runtime_enable(&client->dev);
+		ret = devm_pm_runtime_enable(&client->dev);
+		if (ret)
+			return dev_err_probe(&client->dev, ret,
+					     "failed to enable runtime PM\n");
 		pm_runtime_set_autosuspend_delay(&client->dev, 4000);
 		pm_runtime_use_autosuspend(&client->dev);
 	} else {
-- 
2.34.1

