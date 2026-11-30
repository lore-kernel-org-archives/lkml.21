Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043368;
	b=DQc3nx+28MgAgzZ+zu0+Js3278ZkZBrjy5u5YKqhh6KHyVwzvkzV5wHQ6046+NfB+zCI
	 geikapsFSvpyBTVQspsU6FthP1U0sC7Qi4udAWRtPqvluWXV6LwytZZ1pDR0xmyROTEBh
	 tt7ycZ+jg7Poof36CHcYzx1Q8+SNKLL1QR4WAjmNx7iKfbURiMj20i9BJm+EWHIDgyHwJ
	 oaIf+cxI1vvCPVW4KxveDNKSGyEzk4wHFd3SOirwJ2+fqKHqeyMlwE2jW2uGsvollF8Tk
	 74Tg7vp47T9bDrvORDpErtTSVQyjKOwQ4/mqbKPSgEjOr4sAyU9dwUcNkQXIoB7JIdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043368;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YqyqsQWX65n6I+cFdR9LVJTKm8WixviK2pdAzNnmCXs=;
	b=zTAMbgJuaoW/6c7NFEY89Vfd16hTcIK0QeN9aQ1qOX78+IhFP3UKn7ED3dn+DKgILjeY
	 49JsETmpiRjG2x4LkveDIlu1vUNTGsMsX1cluzMrjrG2XkigUadomS0NhBk99BSM6DaJJ
	 SSMnx/GnmpfOqMaVzBkJJxFk2CDR2KsrBbuKtV6xMjFYXvd25jZGlsv98AeafeaFMPz+l
	 KPoKLyGjJ+GnReEpL4m7LkmzqkdPYNT2dI4Jz5w2UCELzXJgocXhg8w5B3n0UpxCfo1iB
	 8+N+t0y4taBTv27+X7QsvT0wykg5O+wtB3IzLSXHY0M/w+9hgMGbMFjY94KUk48TfSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CukyOtKQ;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DEBA606A68E
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DEBA606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CukyOtKQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Yq
	yqsQWX65n6I+cFdR9LVJTKm8WixviK2pdAzNnmCXs=; b=CukyOtKQrH9LE97GXG
	tSA6EkFAGs0NLs/mJOcJrpXi83oIBSnFdn1FWU8NhJbI79msdfXepHO8ISURDWTm
	uP11A3Xw0lA/mkaH4X1XY9swyVsh+Jq7zGyPpymd1IxNFFMo21uW4pz5jX0FcUKW
	aanuk8Tbyjfc5u8K6VnmNsH3k=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgCnbDtKcg1rHyewJA--.46748S2;
	Mon, 30 Nov 2026 20:55:39 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: lee@kernel.org
Cc: luca@lucaceresoli.net,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] mfd: max77714: select REGMAP_IRQ
Date: Mon, 30 Nov 2026 20:55:36 +0800
Message-ID: <20261130125536.76905-1-hppiscas@163.com>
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
X-CM-TRANSID:PigvCgCnbDtKcg1rHyewJA--.46748S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrykKF47Kr18tFyUKr4fuFg_yoWkXFg_uF
	1Fvr9rJF1j9rWqkwna9Fs7ZryFkan8Wr1xAa1qgFy3Xa43ZF4fW3Z09F95Z34xJay8ZFn0
	vrZ7Kw4IkrnrCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRiznmDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gvMlWsNckvUdAAA3D

The MAX77714 probe registers its interrupt controller with
devm_regmap_add_irq_chip(). Selecting REGMAP_I2C enables the
register transport but does not provide the separately configured
IRQ helper. The driver fails to link when REGMAP_IRQ is disabled.

Select REGMAP_IRQ to provide the interrupt-controller support used
by the driver.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 60b050ff3a60 ("mfd: max77714: Add driver for Maxim MAX77714 PMIC")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/mfd/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
index 87ed55c..54bfbed 100644
--- a/drivers/mfd/Kconfig
+++ b/drivers/mfd/Kconfig
@@ -1036,6 +1036,7 @@ config MFD_MAX77714
 	depends on OF
 	select MFD_CORE
 	select REGMAP_I2C
+	select REGMAP_IRQ
 	help
 	  Say yes here to add support for Maxim Semiconductor MAX77714.
 	  This is a Power Management IC with 4 buck regulators, 9

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

