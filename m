Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044699;
	b=O44Nh0cmQSf6e8XqKrj+cXlAIZj2mmJW+MqqCHTdzd8M7FKMgVD4OlLeGcvJ1WqPOYvF
	 HBd5ZWH5ObBJTkeirR9l7fTRF1aq+bttlyrEMBngtfohhNEzvDRU+V6oi91DeXJrsfwFu
	 o1NHLovpnBp6JzfQwp2EktuYY7GojLs0gKq+/FlaNtTrnZ3YryobkKCIgLXhvvfRT1fCH
	 NeEh14l6+gDPumlU+5ImEuacKd+aFIA8OFnFaxR5BxjSxs21CpsG+2RGhBhPYjmI1+aVU
	 Y6pUv6ktWeeXZUz+vHSr8gzW+bEr7Qk59Y9D66lLq3gQdLwqqAkeb56YnaK/2MTUvOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044699;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=T9P8RjdNzxRmdEOULqalnReCrwuTC+ZNMLYvDUjsfNI=;
	b=YHiJIf5x4Ts3lXXCRc4ewwYZbdI+BYtwXtF645byIFk8hSr2uZuh/eP9gHuLyrd4CA3Q
	 c0aOjZ0rDKSW+5f+dop6ukx4H0eHZ+kPevsYMsI7wsnORyMrfeFWJ0luUYRvlphe4aiLB
	 cJAh92DLrEZfWceM4kENs+9q2ItGa1zwU/U1dpoSVnjKImJIHoGHnvOg7efzgNT2kp/4x
	 f0pBlvUpIjsBclsUqwGfLSJevLe9SnHPSvZR/+QW8Q2QlG0C99klo2VEQgAH9KgQ2vmIc
	 PGnrZ7roeKGq0nnmG71UKlG46UMOiyrx1ARUTnQMAIjkIcO9OzfukCSPv91XVkoO3bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VXllbM6s;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C91E606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C91E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VXllbM6s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=T9
	P8RjdNzxRmdEOULqalnReCrwuTC+ZNMLYvDUjsfNI=; b=VXllbM6sA3HxQpZPOU
	RM+M6Dzry0Znu9NgPZ5vk0RsUjAbs4ZW8ybgDf9DKpmAfuvu9l0P86tb4D0VOzr7
	MEQm6bSSaGBPZiUhkZSnpjaY4nOdIdCbaDfhRTTcdhUFcUThe9WPxtZaBxuq8xML
	7lx11mjJ9iGFtZutGnGPkZl80=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1yQdw1rvplrMA--.58437S2;
	Mon, 30 Nov 2026 21:18:08 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: p.zabel@pengutronix.de
Cc: linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] reset: eswin: eic7700: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:18:06 +0800
Message-ID: <20261130131806.82196-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wD3H1yQdw1rvplrMA--.58437S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4kZFWxJF1kWr13Jr4fXwb_yoW8JrW8pF
	s3Ka48Arn2q3yrta17ta4IkFyrWanaqFWUKr1ktwsruFn3ZFyUu3y0q3yjga4DArs7Gr1a
	gryjg3W7ZF1UCrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUhvtXUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hAg6GsNd5DFwgAA3w

reset-eic7700.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but RESET_EIC7700 does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 0884bd97c08c ("reset: eswin: Add eic7700 reset driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/reset/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c69..605589c 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -87,6 +87,7 @@ config RESET_EIC7700
 	bool "Reset controller driver for ESWIN SoCs"
 	depends on ARCH_ESWIN || COMPILE_TEST
 	default ARCH_ESWIN
+	select REGMAP_MMIO
 	help
 	  This enables the reset controller driver for ESWIN SoCs. This driver is
 	  specific to ESWIN SoCs and should only be enabled if using such hardware.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

