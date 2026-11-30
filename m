Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044342;
	b=4ppWmWT2PhZ+3+H9wzNyGktUD8GzsOVysphgqYFDek+AD/u7rXca39VwCzczwBrMqyuC
	 vYozJ+nHRuNotpGWgJJ1WHzOj6WkRe07+Ee5Sa6CATOiZJV1dI7+S2BABmAhvgC8f94Jl
	 WDwfIvDjlzYO0RAPxGmFsES7W+ZeuWd2Z6dTOtG4yyK2GjNLS09eS1ieIgFWLQcJV7tWs
	 dv+snAowfuWnX5uEDy0g0K5Ysma3jAAVnJskpu/km6Pw8RpHqrebbgkNJtwnJCfOOnbMy
	 J2gqN0drO0yCihF+i/dCG2ijoEBT9hShCEkxTyvJIBcYObxIvPJnbfhn+BPd6cYA2qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044342;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=k2GOicCbqIHamc3regA0Mcmzic/zX4CP8yrmxbgUw+s=;
	b=Rkpw+TK8IgMrHKxf/hFPdJbdZ+FNTAxzeCzwovS+h/wlhXgnoKhNglrdTES7HCd2lRau
	 foR1WPh9wOSKUjiUfGomoLrVoVcPptXbFZpTHvu9FufpZ6pe+P++DJ+Xwd3zY4HsRXncb
	 hi7ZtoOvZJvNLZn1ROEqe/Sm7VQehmq25voxma8hs3xdW0xTAcqlosXQxnu+sUlhdT0S5
	 fhNfGyc++bHAFtuo6uMwCy30nIEM4kJVzeshDBufZkny0pQcB7olJypzvH7k3eI5k3Jib
	 w6odm3RJGx8sOOgF1J9M7BItQmbKMkUbOBWG9eur9IcdMuLgoohB7MxtMplGaJw2IOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="EiwI0/g7";
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A45606A31C;
	Mon, 30 Nov 2026 13:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A45606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EiwI0/g7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=k2
	GOicCbqIHamc3regA0Mcmzic/zX4CP8yrmxbgUw+s=; b=EiwI0/g7DPIijkNIoL
	zxMEjVHQKypfWHbbhQozmQHi9M3Whofc5SQIRYgXOzIPaJuj9lJ78j6+oHoYW7sU
	F0V+BV9M/shxJJoLboEOg3FeK9tc27oLi7epZNorNkVi4OPZwMzyav1WwpnM5UgZ
	0GvlM3eTXJgqhCPQmuO9BK8T8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXAXIYdg1rARVgJA--.42722S2;
	Mon, 30 Nov 2026 21:11:52 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: qcom: sgmii: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:11:50 +0800
Message-ID: <20261130131150.80498-1-hppiscas@163.com>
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
X-CM-TRANSID:PygvCgBXAXIYdg1rARVgJA--.42722S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DZFyxXr43Cw4xWw18uFg_yoW8Jr4kpr
	Z3Ka48JF1xt3yrAF47JryxWFyrG3ZaqrW2krnYk3yYgFyDAFyS9wnYq3y7Za4Yvrs7Cr43
	t34kWayfCa45AwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRwvtPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hnBimsNdhmEygAA37

phy-qcom-sgmii-eth.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_QCOM_SGMII_ETH does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 601d06277007 ("phy: qcom: add the SGMII SerDes PHY driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/qualcomm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/qualcomm/Kconfig b/drivers/phy/qualcomm/Kconfig
index 44a8053..3731dae 100644
--- a/drivers/phy/qualcomm/Kconfig
+++ b/drivers/phy/qualcomm/Kconfig
@@ -257,6 +257,7 @@ config PHY_QCOM_SGMII_ETH
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
 	depends on HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support the internal SerDes/SGMII PHY on various
 	  Qualcomm chipsets.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

