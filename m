Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044650;
	b=SNL7ZUL2UKmP/ZhQp47e1Dmi57JnnbBUYG4Ihje6i1SFWfa99F+jF3fbNApDN7K1LJfv
	 Q3WimTIvYh7Eo3ILZYFj+qE7MQpNy8MTfD+ohgguYpNbEqNWW81Dtg16sJcbaWlwfcZY5
	 yKtEqhW2j9jxgenCwZ25xQ6ywu0hPZWKB50Y+cJ59yJ4wWREnJJelq3jpBdz94cwmPLVz
	 lpiBvMobeUVCwJc9C+5jRFmcDbS/ISN7jyfBpQSCNYiEvWSp6QPxD8Z1W96nCrDze6RQ0
	 L0QA8qgfWARJ7+xRaZmPwH+mik7ZAloV65si8HWs8dnGpJOFD4XKqSLU20M1MJ5ZuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044650;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vOgOI9/4DySuU3OdT96N4zEhPsYgxMRR3GcjX/IRRj4=;
	b=gTZZORrdJf6AMKZpyA8CwKAjyNr3zBn4nKYK/cmkB4YFQKRX7pK/Eq7kgzkVPKCnCwX4
	 zu5UoNkmlVf8NKHrcvZW/sxvY1bXtnMSr34bHK8qMfojZqGCpzHFXEE0lD414z1Qvzqem
	 cG/VntC5GXmESdflnFs4FeC/PvNiPUS9blxASHGQP0kcNpWz4p8VKXWxkerBpfLxZvGU7
	 rwniuxRbfR/4IrzONB33IIuil6nOJr3B/q1bNtSSjVUuES+baIM4JP3h+WtQUjVfNVq2J
	 YpZB8jA1bESiee2MXRRDR1FXYIV3KC08oqRdL3KwG+3gxP/R2Eop4qsTdsjJa5zQ6BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fAczvjyx;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B5B606A320;
	Mon, 30 Nov 2026 13:17:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B5B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fAczvjyx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=vO
	gOI9/4DySuU3OdT96N4zEhPsYgxMRR3GcjX/IRRj4=; b=fAczvjyxNlLI+ldOWq
	TovQkpqDab773Z3p1PgWtiEb2kdC7xl5DAF+dyIN/BTqLLDx2WLiZsLrU+sUutMm
	qtLr0Po4LN+SaMR8r5Wj3YlJb7gGtocCE+4QSCKLk1C//K8WcVdyML6uqDMicaS3
	2Txc8qeFc5jmeNZfN0hOpd6oc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3f0FYdw1r_WklLg--.22668S2;
	Mon, 30 Nov 2026 21:17:13 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: lgirdwood@gmail.com
Cc: broonie@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] regulator: qcom-refgen: select the MMIO regmap backend
Date: Mon, 30 Nov 2026 21:17:10 +0800
Message-ID: <20261130131710.81970-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3f0FYdw1r_WklLg--.22668S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF4kJw48Jry8ZF1xAFWDArb_yoW8Gryrpr
	4Igas7Cr1ktFW8tw47GrWIga4ruwn8XrW7AF1ak3yF9ry5ZFyI934DtFyUZas5Ar4kAr17
	t3y5u3ykAa18G37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hkS2msNd1m8ywAA3A

The REFGEN regulator driver creates an MMIO regmap but depends only
on the regmap core. That core dependency does not provide the MMIO
backend, so the driver can be selected with REGMAP_MMIO disabled and
fail to link.

Replace the dependency on REGMAP with a selection of REGMAP_MMIO.
The backend enables the core; retaining the old dependency while
selecting the backend would introduce a recursive configuration
dependency.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 7cbfbe237960 ("regulator: Introduce Qualcomm REFGEN regulator driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/regulator/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/regulator/Kconfig b/drivers/regulator/Kconfig
index 83a76b7..4fb0fbe 100644
--- a/drivers/regulator/Kconfig
+++ b/drivers/regulator/Kconfig
@@ -1165,7 +1165,7 @@ config REGULATOR_QCOM_REFGEN
 	tristate "Qualcomm REFGEN regulator driver"
 	depends on ARCH_QCOM || COMPILE_TEST
 	depends on HAS_IOMEM
-	depends on REGMAP
+	select REGMAP_MMIO
 	help
 	  This driver supports the MMIO-mapped reference voltage regulator,
 	  used internally by some PHYs on many Qualcomm SoCs.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

