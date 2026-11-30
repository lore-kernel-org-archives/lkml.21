Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044487;
	b=0HI8KxDPgyNirXo+lYxaBBIO6sdISWCPOcJc64kgNeQNRcw9pnv3fR8nXvGtEuhpPllK
	 4evOHta/CretiavTFrQWPQzcRG3jXA1tbFoHTeQy1fhzzD64wQunUuyMNN8wjJqzcAKjA
	 CqU9n3U0cam9SMXW3LBkto0mIVU8N7KCHslz62TfOT4jFfZg06L6nlZZ+iS6CNsCQt05s
	 deLVeN7ZNZ6P6CwasvqXWtexRYE731y0sue+J+nZsTwEPQlVOHJuOIB8hBZjJjWHQhbpS
	 id4WYmbp1Z6W+AF7mEQrO+ZxlDybBJG6CfxkyMX3yCprE10g91ZXNUjX2o9hCvDLTJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044487;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Uv/jHOQ3u93DN2WpUYFli7+MD4nNIY7DLqJx2GSwqW4=;
	b=5D6z0aqIbPXbdbU1HVIC7JQPsILiiWcXOs4ahmegLxnn01cwEOwjEKl9lkjNsyqIg/X8
	 7fDLZWbNLJVlFQh1XrUSIRX9ckhypD6DpI5upDQ/rnVKdfonEqN2l2vQ/huqXzW/ttchw
	 q8ulRupt0ZAezh7/pYcKIy7gS24Z/4X3UCqCly4CG1zsZpzoTTb5+BZSbsI57/HJNUHTd
	 PmN8XDGdzK77wHoT6iIyhWlCC+Rd10ychaHL4StQnT5pHXC+NSMal7W1L1sJh6atx166/
	 hP6Z3wrPxncmRA+SiRWDYtRMpRzcaIn21tuvHPmyS6h3L0pIRDJIcmmqcKVj7uAyl5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E3ZIWqis;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 539E0606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 539E0606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=E3ZIWqis
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Uv
	/jHOQ3u93DN2WpUYFli7+MD4nNIY7DLqJx2GSwqW4=; b=E3ZIWqiseN9paDjoEG
	BnTjt9AJLzSk13yWe4bINnlzHcPupP10iPyYQ69a61BoKSXWyJvdrUSrMAVuKWTv
	1i3Un1ZLqJtNv7wtBSs+477Z/dhekUDD84g34FGnmKxzE5Oew3w+sxyV4fIcGerz
	QJ3p/Dq8e1ML3EgBM7O0ZFDNM=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wBXNxOcdg1r9yBqLQ--.3880S2;
	Mon, 30 Nov 2026 21:14:05 +0800 (CST)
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
Subject: [PATCH] phy: rockchip: samsung-dcphy: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:14:02 +0800
Message-ID: <20261130131402.81012-1-hppiscas@163.com>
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
X-CM-TRANSID:_____wBXNxOcdg1r9yBqLQ--.3880S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKF48Kw48ZFWDGr13Kw1fCrg_yoW8JF1rpF
	Zaka4DJrn7KrWUXF4qyFyrCFWFqws2qrW2yr4ft3Wa9F9rCF9a9as29FZrXF9rtrs7Ar43
	K3s5Ka4xAFWUArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRZYFPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7R3iq2sNdp3N7gAA3X

phy-rockchip-samsung-dcphy.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_ROCKCHIP_SAMSUNG_DCPHY does not
select REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: b2a1a2ae7818 ("phy: rockchip: Add Samsung MIPI D-/C-PHY driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 39759bb..0b9be5a 100644
--- a/drivers/phy/rockchip/Kconfig
+++ b/drivers/phy/rockchip/Kconfig
@@ -88,6 +88,7 @@ config PHY_ROCKCHIP_SAMSUNG_DCPHY
 	depends on (ARCH_ROCKCHIP || COMPILE_TEST)
 	select GENERIC_PHY
 	select GENERIC_PHY_MIPI_DPHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support the Rockchip MIPI DCPHY with
 	  Samsung IP block.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

