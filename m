Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228914;
	b=HxcqeQwmhjNtak86vW6eIy/q5VeFF60gVz3dP3jjRbuJDUetipjq84pF4hAgCnMcCn3x
	 Y57BGnwi2yWGn40E89Wus8GKuB6MVD3aZ5mayA1xGtDWU5Xh/ZXyHBnPhJxNgMBE0c7q0
	 Gqog56i0VtMQ+D3u6WBwZFPsJlqFtog9p72vKdJpLe27Ez+N51c7vlmXWeplsQu7IJAdU
	 Cc/qzfusjiloVofeJFVMYmPN+tmgWQg88styME5lPbnTBInDiaZeNjvTMy39X3KiMxyqy
	 jd4nsRW8NBzkN2GBT/HnRj7R/AsIkmA76VMBFeO2WOZ8LBWUw6S/II02M/mCymYWtyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228914;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Transfer-Encoding:Message-Id:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=Fsc8x+sLGGZ30bVrZxHrQcpwFc64GPBYooGqWZ2eJsA=;
	b=THTuLePDskl02cJ51j1E4KhvC63EIsNDazKR+ww/BZoq7Hx5a8/sIlnmQNCHXnEGjHOL
	 4NEhyj6JtpbaBD11kP8flxZDr9Q0HzSY1rhWoRRVwwyr0DUliCOkXSZIO+D/QPVsYKiP9
	 aTbTuEwwAnEh3SXdEcrLaC9EpAGT6HeolDRXGk8D/CGByJYhDWa0nAd2KGwBhGsdrBess
	 e1GDNZ61XWQqHJZoon/gWGSltSk3TPD/E4r3FV0TdK3gneHxhGMPQeR1lI1QBu+vOHlnd
	 CFI1W8kl2UPjsNOBWt2zt1V7pnJWCGUeMD5W762hfVQq1PSeTPlQ180Y8JwYKKHS5Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kSr+08YW;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C88DE606A335;
	Wed,  2 Dec 2026 16:28:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C88DE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=kSr+08YW
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261202162832euoutp0143fb72c5ee375d0c7294b00068baafa7~tfK3G1p9j0983409834euoutp01_;
	Wed,  2 Dec 2026 16:28:32 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261202162832euoutp0143fb72c5ee375d0c7294b00068baafa7~tfK3G1p9j0983409834euoutp01_
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796228912;
	bh=Fsc8x+sLGGZ30bVrZxHrQcpwFc64GPBYooGqWZ2eJsA=;
	h=From:Date:Subject:In-Reply-To:To:Cc:References:From;
	b=kSr+08YWpyYPIJolt4Xh/qZr5hXVdITq59U481eg2fiwMf1JyBlBbG6izw4cMWqQz
	 tTkN4DDDknu8+SqLUSdJoMEavVafPzHxxTwJJ0SO1Jhr0NM+61JhTqBvtt0P84Uzgr
	 vcVNy0bj7ZrVDcCkvsjH+URvJuV8XEkPO9V6p484=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261202162831eucas1p15f56cfa008a34a0e359a80114dbaad56~tfK2a1p7z2021920219eucas1p1j;
	Wed,  2 Dec 2026 16:28:31 +0000 (GMT)
Received: from AMDC4942.eu.corp.samsungelectronics.net (unknown
	[106.210.136.40]) by eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261202162829eusmtip2f6d430f827b0576bfeb829b5d4cf94eb~tfK0vxJ9v1327413274eusmtip2S;
	Wed,  2 Dec 2026 16:28:29 +0000 (GMT)
From: Michal Wilczynski <m.wilczynski@samsung.com>
Date: Wed, 02 Dec 2026 17:28:09 +0100
Subject: [PATCH v9 11/16] drm/bridge: inno-hdmi: Make the supported HDMI
 version selectable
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
Message-Id: <20261202-jh7110-clean-send-v9-11-6e546abf0ee8@samsung.com>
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
	<cristian.ciocaltea@collabora.com>,  Owen O'Hehir <oo.hehir@gmail.com>
X-Mailer: b4 0.15-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2279;
	i=m.wilczynski@samsung.com; h=from:subject:message-id;
	bh=DLsoliVQRkmTp4KsuliarCXtspw7w7bKK3hmGo0Yews=;
	b=owGbwMvMwCGWumv6zndzRCIZT6slMWQLuIvvzjBitnP7bVxXcmRz3O6DnCu+8jl5HbDiDQuvL
	+Ase76mo5SFQYyDQVZMkeXsxmgjyX8MT8uPP/4FM4eVCWQIAxenAEzEpYORoXGKSYaSjP7S+dt3
	aXfaXcj8zxr7KfOQ5ryCU0bLHFRCUhkZmsJdH53cWMT6eb5YudWKaq51JzXrluSocrRmdmRlB9a
	wAAA=
X-Developer-Key: i=m.wilczynski@samsung.com; a=openpgp;
	fpr=CDB15B3219FE00E577C7E3FA65BA97B9EE9C1459
X-CMS-MailID: 20261202162831eucas1p15f56cfa008a34a0e359a80114dbaad56
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261202162831eucas1p15f56cfa008a34a0e359a80114dbaad56
X-EPHeader: CA
X-CMS-RootMailID: 20261202162831eucas1p15f56cfa008a34a0e359a80114dbaad56
References: <20261202-jh7110-clean-send-v9-0-6e546abf0ee8@samsung.com>
	<CGME20261202162831eucas1p15f56cfa008a34a0e359a80114dbaad56@eucas1p1.samsung.com>

inno_hdmi_probe() advertises HDMI 1.2 for every integration, which caps
the TMDS character rate at 165 MHz. That matches the Rockchip variants,
whose PHY configuration tables stop at 165 MHz, but not every SoC that
uses this controller: the StarFive JH7110 supports HDMI 1.4b and drives
pixel clocks up to 297 MHz for 3840x2160 and 4096x2160 at 30 Hz.

Add a plat_data field for the supported version and keep HDMI 1.2 when
it is left unset, so the Rockchip integrations are unchanged.

Tested-by: Owen O'Hehir <oo.hehir@gmail.com>
Signed-off-by: Michal Wilczynski <m.wilczynski@samsung.com>
---
 drivers/gpu/drm/bridge/inno-hdmi.c | 3 ++-
 include/drm/bridge/inno_hdmi.h     | 3 +++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/inno-hdmi.c b/drivers/gpu/drm/bridge/inno-hdmi.c
index b14510e5e1f00d78aa08506f252a14839be8e7cf..a6970a4e2bf802a61e895cd10014c291036aa580 100644
--- a/drivers/gpu/drm/bridge/inno-hdmi.c
+++ b/drivers/gpu/drm/bridge/inno-hdmi.c
@@ -1168,7 +1168,8 @@ struct inno_hdmi *inno_hdmi_probe(struct platform_device *pdev,
 	hdmi->bridge.type = DRM_MODE_CONNECTOR_HDMIA;
 	hdmi->bridge.vendor = "Inno";
 	hdmi->bridge.product = "Inno HDMI";
-	hdmi->bridge.supported_hdmi_ver = HDMI_VERSION_1_2;
+	hdmi->bridge.supported_hdmi_ver = plat_data->supported_hdmi_ver ?:
+					  HDMI_VERSION_1_2;
 
 	hdmi->bridge.ddc = inno_hdmi_i2c_adapter(hdmi);
 	if (IS_ERR(hdmi->bridge.ddc))
diff --git a/include/drm/bridge/inno_hdmi.h b/include/drm/bridge/inno_hdmi.h
index cc5099d05f641eef5de91ed5becde7337c04b013..89a38f26091eda1ef7818fea9d1d9c99e4ae019e 100644
--- a/include/drm/bridge/inno_hdmi.h
+++ b/include/drm/bridge/inno_hdmi.h
@@ -6,6 +6,7 @@
 #ifndef __INNO_HDMI__
 #define __INNO_HDMI__
 
+#include <linux/hdmi.h>
 #include <linux/types.h>
 
 #include <drm/drm_modes.h>
@@ -34,6 +35,8 @@ struct inno_hdmi_plat_data {
 	struct inno_hdmi_phy_config *default_phy_config;
 	/* Clock the register interface from the TMDS clock, not the system clock. */
 	bool reg_clk_source_tmds;
+	/* HDMI version the integration supports; HDMI 1.2 if left unset. */
+	enum hdmi_version supported_hdmi_ver;
 };
 
 struct inno_hdmi *inno_hdmi_bind(struct platform_device *pdev,

-- 
2.34.1

