Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228925;
	b=h2K4yeSG0pXq4JQHbdOYiNrHGrSLWyT1JJ/wfaSGQPqAbrpWD2vVf6xlznUnvzcHSwU/
	 u/fZTsgI6FbABL4dwjz+VmCrKKjcGtWq5ocmIxdWRPYo1qVMpcpBbzL5wYM95rFS5DR+U
	 ho93I+eAxi6/yzEJ9xhOLAxZCAu+V/W7pGkyz89DmOMY3nMeZg1f1rjMHQjxnsZhaMB1g
	 HLj2eE6YH+hPRUZyIiHQgapjxkxPO+LkVKiPCk+u1miDopSsasYh2S8fQcGX1tj1XzLVa
	 OhQRULCHnFSDFF0Qsl4elxOu/4sT+dvQ/7YpWeM9Y1aDDDlKRzA3liQ7z8ZUwIfAfmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228925;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=7xtsv23Ga+zcUfg8vWF3g3+bBKm2zjQEvmmIB2ef8jg=;
	b=iLBvdLb3Jh8vmXQBIDqn0Rh2z3tangsAgUxy3KhbawsW+b64ZQ+sQQBVEDPzjeWeKqgV
	 sJ8XUiCC3jVOQ/o5cOAOxsLTO0UFCct2XjCGh5TNeA4SFyx2IsmxVMjLhhYLp8ytM+Rgp
	 3iuiAOVU98OLJlfLZdX003zpWFf1CCgEgF7ksBltGcUfGNdEUk1CEuF0TpGg3KYOpe+/7
	 xCC2kTLR/k2A9x50Olg7LCZNdj9GwgyFbdU7NB6HT6uNBk8cLIqsg+KMiJ5WwsTjvpqKz
	 TPBSVWifpbJQkjMWUlTGBDw2RA9C5DyIbhv0jjfR8AHfLmAgVWR9iNqb3pC6rX2tw/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=sWCCz+Vj;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74E83606A6A6;
	Wed,  2 Dec 2026 16:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74E83606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=sWCCz+Vj
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261202162842euoutp02712c26933537cfd2dd05bcb7d5cf236e~tfLASSs010412704127euoutp02L;
	Wed,  2 Dec 2026 16:28:42 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261202162842euoutp02712c26933537cfd2dd05bcb7d5cf236e~tfLASSs010412704127euoutp02L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796228922;
	bh=7xtsv23Ga+zcUfg8vWF3g3+bBKm2zjQEvmmIB2ef8jg=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=sWCCz+Vjeh5/xQYoP88qBa88CgWPuzS5mynd25M09cn/uVwfEiMRznMmMcCamwCb/
	 0yJoGiSJvFQQIsOkqsMIkp16q0wL4WwWmpV0Ef3gqxJvxuEdGvr8rd5Ob292XDaslT
	 vmfR+vaXKuRg49JhYJfeSq/McsGFFN/SN4cEx/c8=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202162841eucas1p13f6db260cacebe2845fc35b50a0ccefd~tfK-jXgrZ2746827468eucas1p1E;
	Wed,  2 Dec 2026 16:28:41 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202162839eusmtip207db2b37e326d692aeb941cd9a4faaef~tfK92gFSt0670206702eusmtip2B;
	Wed,  2 Dec 2026 16:28:39 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 17:28:14 +0100
Subject: [PATCH v9 16/16] MAINTAINERS: Add StarFive JH7110 display subsystem
 entry
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-jh7110-clean-send-v9-16-6e546abf0ee8@samsung.com>
In-Reply-To: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,  Rob Herring
	<robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,  Robert Foss
	<rfoss@kernel.org>,  Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>,  Luca Ceresoli
	<luca.ceresoli@bootlin.com>,  Maarten Lankhorst
	<maarten.lankhorst@linux.intel.com>,  Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,  Philipp Zabel
	<p.zabel@pengutronix.de>,  Emil Renner Berthing <kernel@esmil.dk>,  Hal Feng
	<hal.feng@starfivetech.com>, Heiko Stuebner <heiko@sntech.de>,  Paul
	Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,  Albert Ou
	<aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,  Dominique
	Belhachemi <db@domibel.de>, Andy Yan <andyshrk@163.com>,  David Airlie
	<airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,  Yakir Yang
	<kuankuan.y@gmail.com>, Dmitry Baryshkov <lumag@kernel.org>,  Michal
	Wilczynski <m.wilczynski@samsung.com>,  Conor Dooley <conor@kernel.org>,
	William Qiu <william.qiu@starfivetech.com>,  Xingyu Wu
	<xingyu.wu@starfivetech.com>, Sandy Huang <hjc@rock-chips.com>,  Manivannan
	Sadhasivam <mani@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org,  Marek
	Szyprowski <m.szyprowski@samsung.com>,  Maud Spierings
	<maud_spierings@murena.io>,  Graham Markall <hello@big-grey.co.uk>,  Icenowy
	Zheng <zhengxingda@iscas.ac.cn>,  Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
	Joshua Peisach <jpeisach@ubuntu.com>,  =?utf-8?q?Uwe_Kleine-K=C3=B6nig?=
	<u.kleine-koenig@baylibre.com>,  Cristian Ciocaltea
	<cristian.ciocaltea@collabora.com>,  Byron Stanoszek <gandalf@winds.org>,
	Owen O'Hehir <oo.hehir@gmail.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1574;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=R23U0BdtWZJARORVv+P6PTo+NNi5W1W0a0Fd097pnQY=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLuEuUn018y6xrpsDtvfn3l8JZGedKHuzwrj8vr7UpO
	j6+4B1rRykLgxgHg6yYIsvZjdFGkv8YnpYff/wLZg4rE8gQBi5OAZhI5WeGfxZXgiz/lbuc+LFg
	1Y0Xas9O3Yvd3VRTvmidWsbCw09kX3UxMpzJnfni3cFHivu/L3IomvN2RoHKxTBtod3cnHaXxHd
	fN+ICAA==
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202162841eucas1p13f6db260cacebe2845fc35b50a0ccefd
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202162841eucas1p13f6db260cacebe2845fc35b50a0ccefd
X-EPHeader: CA
X-CMS-RootMailID: 20261202162841eucas1p13f6db260cacebe2845fc35b50a0ccefd
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
	<CGME20261202162841eucas1p13f6db260cacebe2845fc35b50a0ccefd@eucas1p1.samsung.com>

The JH7110 display subsystem spans a PHY driver, a DRM bridge driver,
a parent device and their bindings, and has no existing maintainer entry.

Add an entry covering them so patches reach someone who can review them.

Reviewed-by: Joshua Peisach <jpeisach@ubuntu.com>
Tested-by: Byron Stanoszek <gandalf@winds.org>
Tested-by: Owen O'Hehir <oo.hehir@gmail.com>
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index bcade5bfbafe9fcb81f9b83ff9ff5fdfba04dd67..5f5da9faa806416f963394dda786994ace49b6b7 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26806,6 +26806,17 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/net/starfive,jh7110-dwmac.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-starfive.c
 
+STARFIVE JH7110 DISPLAY SUBSYSTEM
+M:	Michal Wilczynski <m.wilczynski@samsung.com>
+R:	Icenowy Zheng <zhengxingda@iscas.ac.cn>
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/bridge/starfive,jh7110-inno-hdmi-controller.yaml
+F:	Documentation/devicetree/bindings/display/starfive/starfive,jh7110-hdmi-subsystem.yaml
+F:	Documentation/devicetree/bindings/display/starfive/starfive,jh7110-vout-subsystem.yaml
+F:	drivers/gpu/drm/bridge/jh7110-inno-hdmi.c
+F:	drivers/soc/starfive/jh7110-hdmi-subsystem.c
+F:	drivers/soc/starfive/jh7110-vout-subsystem.c
+
 STARFIVE JH7110 DPHY RX DRIVER
 M:	Jack Zhu <jack.zhu@starfivetech.com>
 M:	Changhuang Liang <changhuang.liang@starfivetech.com>

-- 
2.34.1

