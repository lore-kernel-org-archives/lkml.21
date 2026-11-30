Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044442;
	b=hBv8yCA3O0VKu4X2mxQ6i750urDaDlEE9JfIDDQz3QoNO9xACEhHvLAL1NXMuSDiaNCo
	 mrPvwGF7c5+XEimATz1vBhJvW8p3WLZejY0CRjO8Y+w1KJS98QC+FV5LUjAGkZOP7rzqy
	 1mVvrZPBH3GeOaGAMrEaRR1j3K63E6eyDN0zJdW3ig3IflKcnTHzE3NexfCvV44foUGCc
	 0gTcnivWAOWFkaORAe4ZLo/Krz77LgkXfpzLxK2QJj+PL73QdpdoF9XvdwKxm7aPlKZOD
	 KS3zEFrqoeZtkt/j+uDjsurShpl9K3+u6dh7glIoYHXw3vLOxVRvyO12XDskOlhHdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044442;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4baTcUJ2MLZ1othXnYsAMFelh2PzwO+Y5CWnuxSR+xI=;
	b=FN8fl5CA1ARGBzgFhzqmyOt3meceegAUlov4qxWwIUkk8cNDisZwwhqOjzyZk/8/4Pti
	 zOlbRKHDWvHIjZE5XBAvNQgxh2moiHRc6X1f8dBbzLZ4NlcYWR+YMJdy52VJXCEn+1y8y
	 SU78wKR6rAdZsDj/nZttbnw5vlT7Qhp6dLR7luzCEZxEjkCmsZ+igqD83uxd18z4bpyEt
	 M4boHmzoCpPC/mcY60qpJcD45x4IZAic1B91R6RzU6Q2PoJtLiNeueh7vudA1ThDajh+f
	 Q+jwxEVIloQBSfWA23NOiCypmW+F2CpbtDAV1mJDClvDsMmElPmv9Ih3QTM2IrXSeZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WF4MDOcR;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B508606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B508606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WF4MDOcR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4b
	aTcUJ2MLZ1othXnYsAMFelh2PzwO+Y5CWnuxSR+xI=; b=WF4MDOcRK+ZGemIkfh
	X3X9KexPTiq0ToWDK5MHEQRkZeBxio1qUjyPaGnJpLGZ1ewRDqDkN+Lt/jJ6qdAw
	LDts6tL4+CqIBpFgwjqc7lvL+PqtqUTDVMwgYmut00TOBeAJo74lW5tGxYELA64S
	TxUMH0A22WIvDMA4eYAto9YPA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wCHjpdkdg1ruHF3Kg--.58003S2;
	Mon, 30 Nov 2026 21:13:09 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	heiko@sntech.de,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: rockchip: inno-hdmi: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:13:07 +0800
Message-ID: <20261130131307.80770-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wCHjpdkdg1ruHF3Kg--.58003S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4DZFyfGF1kWrWUZFy7KFg_yoWktFgE9a
	1vqr1UXa1v9ry3Gw1UZFyxurWvk3Z8WF17Ga1DtF93Aw1xZ39aqFZ5W3WrZr9rGa17GFyv
	g392vF17ury7tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRR3kZDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QXUnWsNdmXE9gAA3m

phy-rockchip-inno-hdmi.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_ROCKCHIP_INNO_HDMI does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 53706a116863 ("phy: add Rockchip Innosilicon hdmi phy")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 39759bb..c849c04 100644
--- a/drivers/phy/rockchip/Kconfig
+++ b/drivers/phy/rockchip/Kconfig
@@ -34,6 +34,7 @@ config PHY_ROCKCHIP_INNO_HDMI
 	depends on COMMON_CLK
 	depends on HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support the Rockchip Innosilicon HDMI PHY.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

