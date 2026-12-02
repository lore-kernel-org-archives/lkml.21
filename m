Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235267;
	b=PCdapjBsbgql/Zxgi/koDX7TTzyyYM/HAbzWumql7/nH9JsFh4tA4hLfklgqU9Y9qXNH
	 4rPcI8ILzvc27/ZFT/nsca3Rn9GpXq9fQCd/UKmTm7tbsszV4vIEcek0lEGfyt7JBnWVb
	 VFlHrDUvjiEbq3UX9TqF4i4qNvc1v9KEqIZWLau2Qz+r8z+gPG0/0u+VvYni1/s7QEKDK
	 MHLRnzZPFHG2wKqSHbO1V9TIHeRLmkvqVTjzGMQ2WrDrUlRq5phPqEBAEui3TuE7xLk8e
	 0/cd8+HlmXriPwuCrfLVjgW3b1QRg4BYTPtG3JsYB+DOF7eEkmc0J3V2k6o4+s7gmDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235267;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZoH6FmiOKs7fEAl3rGiNASO3NT0tgdxjR6YQYtCbb8g=;
	b=bA7jusMYZ91GPkd1qlOS23EZtYhtle1DZZ/3dKqStmsGndID+V3+2yy6uy5d1hxMqW+W
	 f9e8EpHb1fjxkVMfTNVss5yn/dMxr+jGHi0Hn3DZ7PNKlsjutSFHCE784TcsGnZoZmQ+O
	 8MmhecLdGZoRisBDaGQRZAMlBSFY0KyVcgO9jamn+s42h0BH29whyKeH3K9eB6wDnXcqL
	 8qSscBECQetkKr6Y9VpS47HY3vJ8ZGJdtC4ovEQKWBRRky7omADsyXINsT6SXgM0D6w4H
	 OdIc+9P3JVbNNLECYU3Rse/4EHCXdMcXZtH1eyC1utGqpKkRyKFJ5Cc1ojdEAtCygwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdVxk+IC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8068C606A33D;
	Wed,  2 Dec 2026 18:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdVxk+IC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796235266;
	b=AFjWNhLglb282uIOyInmtlxEgF2ISSfdkrAlQuVTYFwLzmUdzQl8QxoRh+OTFlc/hWLN
	 TC/fZzd/OYGEmmLEdK9Ytbbq/7SWanb7mFfb5MxbmOihXfHQSdjaGjAlApC1tk87uiYiM
	 y9qWe9yEc9WBbU/zfq8c027DaWjOEW84WXP3NecbkXE6dqZcXH4LDPvsT+TJ9pvMDSWJi
	 fP6TuOE3cBw87pHmWSBROzOeZyCVbVRewDplSLKxWI8B61/wp0bDEfb4bHc7lQO4EkAEL
	 DSmmvDUp3wBtlqDddHS0rqqJS/ObQ5E4B8xK3ohZTkfOiz2szT2DDhIVTdKid7NtyNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796235266;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZoH6FmiOKs7fEAl3rGiNASO3NT0tgdxjR6YQYtCbb8g=;
	b=RG0imNoeWCftnTDXf/oOgp5tYQ0811k0lpQTvx3vxirCQG+s5ti0Oilrvtp129EWcWSW
	 gDia/lHXR75pxDHu8Bkr9Tu8YAcZjwcE2kyUkwnsbmCzywqkL+Rn9JLPYkUrmWQFE6oQ7
	 K6RwbGi5vhZzYmJekmMCoqY1TCAbK5JX41xqSCONAXnuWesEPGl5fVMz7NCOdnzwvuucN
	 bC2X2RlX7vFJg9RoTKUP1f42wtNI4CDZ8yeYt/FzEfjmu33PKAtoKbpcfXPOjk+8yLL+N
	 Nkyh04qQ/qevVhkx3HKGJLl9fRWG2DkcdKw4dOp3PbSdnKLeXj+rVAHnF19UajZNjMQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECE581F0089F;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235266;
	bh=ZoH6FmiOKs7fEAl3rGiNASO3NT0tgdxjR6YQYtCbb8g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hdVxk+ICs3XC90ET768EHbTSBgA/DbxeKpcjVSsdtQvGNrFxrWKDUeqkOxj5n56km
	 kyzZ5Jf490cHnoLyPxg/E96DU3/MGz7qvX9BqSpQPK2xdKa0A01hBQ1ZqL300Fiyxy
	 jcOM3BGri/78KjtP4u8ZNEVm+Z4hjE89p2PO3F/wQ7XblHn/h06Rwzz+G3NnRIOQZP
	 uU/i2p9oKhx2Q4sO5bK9v4MUGhhtI2nVA9R5rjSs/0I5lIypGwmEeTmvhLEzctqGA2
	 K4YGpJgy4/h46zSnckxfc5BGyHzdzCpTVLXSW88BK4UJ+gXRDKtDcBu9gSTH949Epu
	 oj2509Xuu1/WQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75DAE4F5D8;
	Wed,  2 Dec 2026 18:14:13 +0000 (UTC)
From: Roman Vivchar via B4 Relay <devnull+rva333.protonmail.com@kernel.org>
Date: Wed, 02 Dec 2026 20:11:48 +0200
Subject: [PATCH 3/3] memory: mtk-smi: add mt6797 SMI common support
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
Message-Id: <20261202-6797-smi-v1-3-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
To: Yong Wu <yong.wu@mediatek.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Roman Vivchar <rva333@protonmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796235251; l=2102;
 i=rva333@protonmail.com; s=20260510; h=from:subject:message-id;
 bh=trGCl7G2PHpIcrm7sI4sXEY4xQPXAH5QeCnwNSBjh2k=;
 b=rI0NgqDRNLS+hpQDnqBV9gqSQ3x6I583PNJ9VJTw7B+ak95aIAXSsxtZWAjpBbCxvusNs0fyK
 h51nHJLukS/AlmxgnxngAcJYQCsLxrSver1EfyRXy5e0ZoPEi2uwYk7
X-Developer-Key: i=rva333@protonmail.com; a=ed25519;
 pk=zww/nWjBGoQ4POXCG0BV6fx2iuXK6jx77rsKPA5YK5Y=
X-Endpoint-Received: by B4 Relay for rva333@protonmail.com/20260510 with
 auth_id=777
X-Original-From: Roman Vivchar <rva333@protonmail.com>
Reply-To: rva333@protonmail.com
Content-Transfer-Encoding: 7bit

From: Roman Vivchar <rva333@protonmail.com>

Add platform data and initialization settings for the mt6797 SMI common.

Signed-off-by: Roman Vivchar <rva333@protonmail.com>
---
 drivers/memory/mtk-smi.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/memory/mtk-smi.c b/drivers/memory/mtk-smi.c
index fac6d8c64876..d748c59254fb 100644
--- a/drivers/memory/mtk-smi.c
+++ b/drivers/memory/mtk-smi.c
@@ -915,6 +915,14 @@ static const struct mtk_smi_reg_pair mtk_smi_common_mt6795_init[SMI_COMMON_INIT_
 	{SMI_READ_FIFO_TH, 0x191f},
 };
 
+static const struct mtk_smi_reg_pair mtk_smi_common_mt6797_init[SMI_COMMON_INIT_REGS_NR] = {
+	{SMI_L1LEN, 0xb},
+	{SMI_READ_FIFO_TH, 0x747f},
+	{SMI_M4U_TH, 0xf7e19085},
+	{SMI_FIFO_TH1, 0x43214e8},
+	{SMI_DCM, 0x403},
+};
+
 static const struct mtk_smi_reg_pair mtk_smi_common_mt8195_init[SMI_COMMON_INIT_REGS_NR] = {
 	{SMI_L1LEN, 0xb},
 	{SMI_M4U_TH, 0xe100e10},
@@ -945,6 +953,13 @@ static const struct mtk_smi_common_plat mtk_smi_common_mt6795 = {
 	.init     = mtk_smi_common_mt6795_init,
 };
 
+static const struct mtk_smi_common_plat mtk_smi_common_mt6797 = {
+	.type     = MTK_SMI_GEN2,
+	.bus_sel  = F_MMU1_LARB(1) | F_MMU1_LARB(2) | F_MMU1_LARB(3) |
+		    F_MMU1_LARB(4) | F_MMU1_LARB(5) | F_MMU1_LARB(6),
+	.init     = mtk_smi_common_mt6797_init,
+};
+
 static const struct mtk_smi_common_plat mtk_smi_common_mt6893 = {
 	.type     = MTK_SMI_GEN2,
 	.has_gals = true,
@@ -1030,6 +1045,7 @@ static const struct of_device_id mtk_smi_common_of_ids[] = {
 	{.compatible = "mediatek,mt2712-smi-common", .data = &mtk_smi_common_gen2},
 	{.compatible = "mediatek,mt6779-smi-common", .data = &mtk_smi_common_mt6779},
 	{.compatible = "mediatek,mt6795-smi-common", .data = &mtk_smi_common_mt6795},
+	{.compatible = "mediatek,mt6797-smi-common", .data = &mtk_smi_common_mt6797},
 	{.compatible = "mediatek,mt6893-smi-common", .data = &mtk_smi_common_mt6893},
 	{.compatible = "mediatek,mt8167-smi-common", .data = &mtk_smi_common_gen2},
 	{.compatible = "mediatek,mt8173-smi-common", .data = &mtk_smi_common_gen2},

-- 
2.56.1


