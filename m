Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798478979;
	b=RdZwrU5IBqHw6WCftAdWQdjdJNc9JlIDgg5Qu7WZby3gXaV9xjlgAw3cbM0av9AJ47PF
	 BcSjUBs2OmnmlnNtz//yp1Zn/KS+uZg0orDjmKQcYXlWXchx0DuHqnYDok5RccxkojLjr
	 MX7lvjR5/QQM/S7NmLKupVcZ1pW9ZAqTt3+8O+qL9g5shZTsqBXctB7kgxBNkntMXv49W
	 ZVhMg4E0r1cQ6Be+W98uXAeOej9gfrnvu4Zs+M3Ed0vVuWWNZKQw7ameME5le5MQo4iu/
	 Tsuts9/a/WxQqv3wy0mmYf6FeMfMAmDpQnGiVQypGJO9amojw4C3dGGKjp5+f8YKa3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478979;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pWdLd7RYK3RgC2tEXXHm7//YRGuNeskMMluDvUfQens=;
	b=pOjaCfncxo40JNo5tZpPOPPar0Pc1GuBqDL+fhTyaXMzKpdd4icZ3zukedm+62ZHnfHr
	 kgyqr63qQbNYqkFhRyw5aROjV2UiAFm+7qhcB6DUu4NljEAAC56i1hDwYSypYlMV9NW18
	 sx8CjG2XkQ8J6rt7EyGoZtr5Tpi3UyPsxDPvZ5ts71EFqaOWvgZYU9aLox5tpfZgeXQIX
	 jkqelDDysrfU2U/Hb394TcN+qCCJ89zZ7ViLtzs5vl9AVoqxyqoT+VEPpaNZniVfKExsU
	 wpxY9YDEkg6NuUlV443Sd2jrwtw092+ahs9k4YbBAC8YVVIRASgoM/GVGqzjvhUT+Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni6fCEZK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8331660A2601;
	Mon, 28 Dec 2026 17:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni6fCEZK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798478979;
	b=NjLLbpm6eNqDQdDjLH9Y0nFoVDh/+t16LoERFHTxbnaqc6SdPHlzGid+5HvwwifA2CMg
	 SD9ZG+yBZ3y8ukMUbTui1k298rMQQzQz31I6LrNWafIQD/+6EaOAOOQpD+2ivu3nSNPti
	 ZKKAOgHVmfVOoxR/o5MpyDHmlyL8nJOJjYtBSj7sDB8HNORfL2o9tlRQPIAiscPTnH1XG
	 JHh8+zTySvv6FpMBLk78NiU9l8pv0K8Ag4TMFPPPweZMBOlNKp5aNkjG0shi5H4ev4TDn
	 T+zBo8MU423kqdJS3+I0flCoxkPIZ2ChfILuKoSpDstkT5FtUI2IUni8e5SPnIWig0w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798478979;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pWdLd7RYK3RgC2tEXXHm7//YRGuNeskMMluDvUfQens=;
	b=RG8IS+bGd475ct3zxg6hpe2VjUBR59yZduZ4Q9HTJyBQYRqh1E/oP3L/Fqm5JUzEhCix
	 qP21Ajmo1sY0eIJ6FpNJChYEX0onTk6ic27vx4VM0TfhXfucbUrv54XrMhLeDlzArF08j
	 6DECoorSlRJfI0V5v88SqTAOw3LkYuU8153BLnQ5Rzu9po1kmtaQIOhii/gwTNIcDsHNo
	 NhpLrgzvfrHv/3irKsXaSB4O+hyDSFHRkPB5rf9aLdbbRis97tMy1JMvv+UeW0PwLdMsp
	 z1lPFkel4o0UR3oHUS2M9cQIgXtxeZJ8ZyAbb5oyes2B7iNZR6DeTBRNGSU4b8TrILw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 23F251F000E7;
	Mon, 28 Dec 2026 17:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478979;
	bh=pWdLd7RYK3RgC2tEXXHm7//YRGuNeskMMluDvUfQens=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ni6fCEZKTal6CeiOHIb0Td8DPShd/RQfPCs6x3DHOA7Lzawa7PB1f/D0DILGag/k1
	 MXP/dZti0kQNNxPqRrgvpjyEmMztA8fSKTEd/aM9A6hcN56CMYSpyRJNUUSiP0ppVQ
	 g68Kiuz2oY12ePlP2dYRWq1ts8ns+lapO7rxtpoJZdtisrW2ojhxPUieOiJcvdwBEm
	 jb0YcDJl4lYuQrZRQBsNqofX3JXZJnkGk2lWcKVdvk0peBIVgwFTfManlQaL+i1C1+
	 vnf3zpxRHoaa5SHLKHfbmNangHKnj1MMuIFxPcRFCXMgb483rROtRJnzuLVWkOmGGH
	 JQ/2c9vSmcycQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A4D3E5842D;
	Mon, 28 Dec 2026 17:29:37 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Mon, 28 Dec 2026 18:28:44 +0100
Subject: [PATCH v7 07/11] drm/meson: dw-hdmi: Drop manual HHI clock and
 memory PD setup
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261228-meson-drm-create-hdmitx-phy-v7-7-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4257;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=hfQ6hjPD2LpwjTs14x6ywOE7B9Cj+s6ydiYzcjMtqfs=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7bRnKqsbWxHFDg3N7t/TFHeFCbxRp97QayqhPCRNfMm5
 uy+6NfcUcrCIMbFICumyNI/1/LEu8tHz3zdo54CM4eVCWQIAxenAEykIoiRoaPmfqj34k2s8z/t
 cLjNzXh4zUOv6cw3Pd9rXNn/SbF093JGhs3Tyi1FBKda6ZsayxQ/Zbtl7LD5v4TSRcYWiS2+4qo
 NjAA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
Reply-To: linux-kernel-dev@aliel.fr
Content-Transfer-Encoding: 7bit

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

meson_dw_hdmi_init() programs two HHI registers by hand: the HDMI clock
mux/divider/gate (HHI_HDMI_CLK_CNTL) and the HDMITX memory power-down
bits (HHI_MEM_PD_REG0). Both are already covered by resources described
in the DT:

 - the HDMI clock is selected and rated through assigned-clocks
   (CLKID_HDMI_SEL parented to xtal, CLKID_HDMI at 24 MHz), and gated
   through the "isfr" clock, which the driver already enables at bind
   time;
 - the memory power-down bits are handled by the VPU power domain
   referenced by "power-domains".

Remove the open-coded register writes. Take an explicit runtime PM
reference in probe and release it on removal, so that the domain is
guaranteed to be on for the lifetime of the device.

The driver now relies on runtime PM to power the HDMITX memory, so make
it depend on PM.

Those properties are optional in the binding and were only added to the
in-tree DTs in v6.11, so DTs without them would no longer get the
registers programmed by the kernel. This is not a concern in practice:

 - the DT used by the kernel often comes from U-Boot, which used a DT
   based on Linux v6.2 before v2024.07 and has used the DT synchronized
   with Linux since then, matching the v6.11 DT with the clock changes;
 - U-Boot already sets HHI_HDMI_CLK_CNTL and HHI_MEM_PD_REG0 when
   probing dw_hdmi, since v2019.04, so both registers are already in the
   expected state when Linux boots, even with an older U-Boot and DT.

The risk of regression is therefore very low.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/gpu/drm/meson/Kconfig         |  1 +
 drivers/gpu/drm/meson/meson_dw_hdmi.c | 31 ++++++++++++++++++++++---------
 2 files changed, 23 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/meson/Kconfig b/drivers/gpu/drm/meson/Kconfig
index 417f79829cf8..6645665f6038 100644
--- a/drivers/gpu/drm/meson/Kconfig
+++ b/drivers/gpu/drm/meson/Kconfig
@@ -17,6 +17,7 @@ config DRM_MESON
 config DRM_MESON_DW_HDMI
 	tristate "HDMI Synopsys Controller support for Amlogic Meson Display"
 	depends on DRM_MESON
+	depends on PM
 	default y if DRM_MESON
 	select DRM_DW_HDMI
 	imply DRM_DW_HDMI_I2S_AUDIO
diff --git a/drivers/gpu/drm/meson/meson_dw_hdmi.c b/drivers/gpu/drm/meson/meson_dw_hdmi.c
index 24889ff917c8..d2b897504e7f 100644
--- a/drivers/gpu/drm/meson/meson_dw_hdmi.c
+++ b/drivers/gpu/drm/meson/meson_dw_hdmi.c
@@ -12,6 +12,7 @@
 #include <linux/of.h>
 #include <linux/of_graph.h>
 #include <linux/platform_device.h>
+#include <linux/pm_runtime.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 
@@ -104,8 +105,6 @@
 #define HDMITX_DWC_MAX_REGISTER	0x7e12
 
 /* HHI Registers */
-#define HHI_MEM_PD_REG0		0x100 /* 0x40 */
-#define HHI_HDMI_CLK_CNTL	0x1cc /* 0x73 */
 #define HHI_HDMI_PHY_CNTL0	0x3a0 /* 0xe8 */
 #define HHI_HDMI_PHY_CNTL1	0x3a4 /* 0xe9 */
 #define  PHY_CNTL1_INIT		0x03900000
@@ -601,12 +600,6 @@ static void meson_dw_hdmi_init(struct meson_dw_hdmi *meson_dw_hdmi)
 {
 	struct meson_drm *priv = meson_dw_hdmi->priv;
 
-	/* Enable clocks */
-	regmap_update_bits(priv->hhi, HHI_HDMI_CLK_CNTL, 0xffff, 0x100);
-
-	/* Bring HDMITX MEM output of power down */
-	regmap_update_bits(priv->hhi, HHI_MEM_PD_REG0, 0xff << 8, 0);
-
 	/* Reset HDMITX APB & TX & PHY */
 	reset_control_reset(meson_dw_hdmi->hdmitx_apb);
 	reset_control_reset(meson_dw_hdmi->hdmitx_ctrl);
@@ -831,9 +824,29 @@ static int __maybe_unused meson_dw_hdmi_pm_resume(struct device *dev)
 	return 0;
 }
 
+static void meson_dw_hdmi_pm_put(void *dev)
+{
+	pm_runtime_put_sync(dev);
+}
+
 static int meson_dw_hdmi_probe(struct platform_device *pdev)
 {
-	return component_add(&pdev->dev, &meson_dw_hdmi_ops);
+	struct device *dev = &pdev->dev;
+	int ret;
+
+	ret = devm_pm_runtime_enable(dev);
+	if (ret)
+		return ret;
+
+	ret = pm_runtime_resume_and_get(dev);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to power on HDMI TX\n");
+
+	ret = devm_add_action_or_reset(dev, meson_dw_hdmi_pm_put, dev);
+	if (ret)
+		return ret;
+
+	return component_add(dev, &meson_dw_hdmi_ops);
 }
 
 static void meson_dw_hdmi_remove(struct platform_device *pdev)

-- 
2.56.1


