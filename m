Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044817;
	b=DKZMLNt6/0s9IKXqxb/+N0sIqXb/Z8+PB2ftbkH2Y2gBKSdaZnkZB7mUN/+Ik/W6JdYh
	 xnQDa07NM5wuqB1Ad9E1WdJxi0ePGUfTHodim0qurEj5EnNERIwo4VH5MAO6LtsAJ7LbJ
	 kwRwBbLPCZA0wArNnPP2/bDzqsTeYdkQWr/5+9fOtjdSikdhSZveMG4UFPDryfW6TmC8S
	 lH7ehMF5f/JbhsZr6X9FlarKoIJqdxbAfvcV7sR3HiVkXoIG6+KVScXBRIiduJ6lylbNQ
	 WLX3+dVUAA5385vIJlR6mO8tKy2TM7dWLilF9cPdKDRkdPIUS3ljL8kYfjoloCGZwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044817;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HVdM1BEgCK//PkG/eHXlQFuoEZNe4FmTYc0ZU6GX75Y=;
	b=Qdb8cGn3HMxn8gS0NUj+IN44w7DKC6A4wKIual4Rh+fRcW8JxoGTljgDZH0sQF2GzeTf
	 qAR/xh0mlTom5Q41CkIF36/i/KtjMKI5SPjQBQlDJjooyGKsFAskGDJOW+4LZso6tBgDQ
	 8lnv57P8gnS5i6S0oAin0l0RZQzyPNoxtlvWGDx7u/nepPXmjE+CiLBo0/6qQ+Pl9ZrhI
	 R0mKp4AQoD4E+lAjqex2XFwGiqIMy3hAnNsAnNaKGuRxKNpyq8GJlDf2nlcNkX7gK+ppV
	 YDdAiWDTXl7haKNY79dvDLvJ1nTykNjhDwts4h7V9dYfGng3kEhO7tV+fX0v9ibz3YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oaWfj+Y7;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F95F606A31C;
	Mon, 30 Nov 2026 13:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F95F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oaWfj+Y7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=HV
	dM1BEgCK//PkG/eHXlQFuoEZNe4FmTYc0ZU6GX75Y=; b=oaWfj+Y7tEqdvQkmNC
	e6RuK+QrDc3Xv0d1JVBIwYt0E+RJGOOOj60nlwwIUg1Tqw1ORWLdzNXcjuqyuDFA
	Dh5M8PVfNJH5T7cURYTzrRXnwOwFrzf/dB9DebSuDdOZxM+TecOkkEoFUDz8yadE
	Wbxd81LFuzGZ5Sck9ePwbAJew=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCXX88HeA1rToZoLA--.45017S2;
	Mon, 30 Nov 2026 21:20:08 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: p.zabel@pengutronix.de
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] reset: qcom-pdc: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:20:05 +0800
Message-ID: <20261130132005.82681-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wCXX88HeA1rToZoLA--.45017S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKr15ZFyfCw4xGFyrXw47urg_yoW8JrWfpF
	Z3Ga48Ar1Iyay5ta17AFyI9FyrW3ZaqrW7Krn7KwnxWF9xXFy3u390qw40vas8Ars7Cry5
	t34jgas7ua4UJwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0JUzc_sUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Qg+B2sNeAgL2QAA3Y

reset-qcom-pdc.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but RESET_QCOM_PDC does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: eea2926b0a39 ("reset: qcom: PDC Global (Power Domain Controller) reset controller")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/reset/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c69..8b1582e 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -250,6 +250,7 @@ config RESET_QCOM_AOSS
 config RESET_QCOM_PDC
 	tristate "Qualcomm PDC Reset Driver"
 	depends on ARCH_QCOM || COMPILE_TEST
+	select REGMAP_MMIO
 	help
 	  This enables the PDC (Power Domain Controller) reset driver
 	  for Qualcomm Technologies Inc SDM845 SoCs. Say Y if you want

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

