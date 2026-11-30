Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036657;
	b=rdVoRwXjAV/SshzI5bMUPUAEaDGbN2+FnJFuE1/KPyNb9SgtyG1d68do1L0HI5oVNYFm
	 Rn3MCuMpzFiYt4j6MlPGYX3EHdS5JtRntO+kj0VdTa9wUbjrQMNKMdsM9Ww7ziU4iESUE
	 o+VRupDpaiiY5TKLn4hToVhw5vdh+I5HtCXUqWWWOvt+K/5ztA3F4UWwjmX9wNwi5Nk0P
	 Af9xKStyjV7sXgZVqk6cH2Px2b/QzgXUmf7WwjM99oHVfnqaJk0PfTYwP7R0HMEwM6biA
	 +85BLYYwnTSYvZkHgEP9i55EyIyZzkmyDZK5FFbkNp4Hbe/z0/LnNQKarLbt8zgCAEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AW6+OoT63HwPI6x9kmcPvSCijudaoUAMs/oNuA63vxY=;
	b=Tw2mYu2reppSMV6pGSErb0/5ANm+jabM5xE94SsApp4EE3IdQpSF1LzgvOxuOI502qzO
	 iBtTBVUUn92+SofY0RpPeDE7SItK6iE+bi7tASLuwt9wo7dpOpif4jalY0Y2lVqThym+T
	 LKXobN4SlzKm3DWcE9S6bS9+dUTlpNxlnLoAIfjo3DVG+y1u06geqOCR9LI47woP1vR/l
	 aDZj0c4U7wEpXvnhY8gE4zeYfxXfIU3jG9gC1MC+qnOptW5WY1LTOLaCSyZW1xD20TQxB
	 GKr6TX+agkgJXVlS516QHjLikorVYVGPQ3UDxIsNhHt0vh5gumRVY38vqEdKSDlSDVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVPw1pB2;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5E7606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5E7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVPw1pB2
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5eae1276409so3584264e0c.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036655; x=1796641455; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW6+OoT63HwPI6x9kmcPvSCijudaoUAMs/oNuA63vxY=;
        b=FVPw1pB2sNdi8vphHftxdYYEpRB+tSbFdAifegdJLs/6Vle1LNp0XhkVQGHyHX18uN
         qBtq8FC7Ec+S1kJVe5C3V1oo8zmfquqZ7JRMeru/biTTrmybQrOP3bMiHtjzTOLf8nvZ
         ik2IDrGZWlaFMJBCMkysD18th6pqaxXf+7QiyEsp63D9x1SLtt/+x6jsbvEClpIZIAI8
         MCNjikQscDq8xNIN+Dcjbl+tHzlgbpRnWkhEAPXaDYbYjRKu8c2+OQWGQhlkwOSmxMli
         0nYc1HJ7eHWTf65+Zb+qyWSLbsGwZr7H2DymsRiFbzBMSgaXeDXXonZ8zzOBMSC8uDWn
         m/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036655; x=1796641455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AW6+OoT63HwPI6x9kmcPvSCijudaoUAMs/oNuA63vxY=;
        b=PawklcN1ovqobv7ZT1rY6t2AphwCXdKYCScrdeGbDhN9nIfxXOfXDXlnmTAOqzKvKx
         igHoMiGpG+QQEGAcMPOl/dTnY7e5R0Xp37cdfG79hIdZEjCDSLDZW3bcGAaqoA3aW9pE
         wNGpSfHogV6jrbu2iS7IZ9FSHl5IB09VYJDmIOBLuhEIFTTVBfyG/qqK5g9WmvPmV5oJ
         G8rpgA6pHPQTTh81ztdo5xXlV7sOhMbP00g1YCVHwAO/oEz0bQQt/E2+a8TJV0Gf+CT0
         kTNcANf9SsHTVOgfNQe39PnhAUOjSD8960m9jy7bgjTDb3/eduuOqdJl/Bct46L6wnlg
         CrMg==
X-Forwarded-Encrypted: i=1; AL+hErE0IcO+0J2rdihCG+00LPKkv444mTzsazzNGYIi5RTJh+XpQ4DnrvIfVdpRJxYypZW7vwtYD89f4A8nIxQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/FBZFuoX1COA6MR2yrK0t4c+F6WjAWlVY/1rNRvMKR68Asu8o
	QpBZdq85f5y824Xp+TSronpjXHCDlhM/c2D7euYB2PxeD8i96a0A7CLJ
X-Gm-Gg: AZFdTZcIjdUBfV92he7+EdJBl1sm7R1S0ILsqSqqG/z62c5NRppxzCpFcm41Bm6j118
	fNRMr+QNJIJlwFT8ieYVTJCSxU7o30ag0WKehnp8Ifn6pbdPwPs6009z2U+yI6OpYgqMFsLvUT7
	H8NCbBjNA2Go7b+7rMvsm5743wWGpyTTps0rj+o5tk1np1yAFNX1d8NJRJhjeGqSElJxglO0KsK
	8qprWpRF6C7jTkZT0JZbYMM77CLnrxPfrP+VKqggQlErFCk7lkYvY8GLpgbvXMFvgBTA0csL1Cw
	il/uZz4QNWy/JiR3tUBJGxxaDhTw1p+qiJ6/4/ZHYzb7Y6PU8Prw6AswVQJ2Ozw/AO9y6lsefxG
	b5LV4YeAe8r5vMiART7jTjRdbD3senKMrcR0u6zxL6xR4oKg4u0bIuGszhwmwr1vNkwtl66mSIn
	9SMO1V7Lpk/qTcRTbg5yOqbYs+2PyKtnpeDyLX+cMPvPVZOAWPBrcG159wuxnXZUZICBfk0RNbZ
	DXBNkQ/p4eBT6Zyz8IZBoBWdzCXIPTE15UVAwCsxoB6kluuHH0ZDFXkTSBquryJbHMNmhOOyasS
	vJoWYRnjmq5so9l7epu7JhTFxVqUfF0JipkbIMyE8TCsQ+BVAMKwpfCD
X-Received: by 2002:a05:6122:3116:b0:5ec:4a13:8aae with SMTP id 71dfb90a1353d-5ee8af3116bmr19855133e0c.17.1796036655386;
        Mon, 30 Nov 2026 03:04:15 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:15 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:43 -0300
Subject: [PATCH net-next 1/5] phy: ti: gmii-sel: Add 10GBASE-R mode for
 J784S4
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-1-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=1425;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=j5fYEHLKrzQEeV3VUCyBVJ6qLBfNiJVYprGvPrZXULE=;
 b=Zvn7TT6TT3HSvriNV96mhoZTdBzMrZdKNpIW1Xc/hEY0UQnxhMfNxI0Dx6IAo/OlKZisVaQ5P
 4+lQ9H19MTCCE8NNHOUkRKPWuSsWHYQfTqprQkb9LDz2oshKNnNV+HX
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Leonardo Costa <leonardo.costa@toradex.com>

The CPSW9G on J784S4 supports 10GBASE-R (XFI), which the TRM encodes in
CTRLMMR_ENETn_CTRL.PORT_MODE_SEL with the same value as USXGMII (0x5,
"USXGMII/XFI"). Accept 10GBASE-R with the same encoding as USXGMII and
enable it for J784S4.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---
 drivers/phy/ti/phy-gmii-sel.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/ti/phy-gmii-sel.c b/drivers/phy/ti/phy-gmii-sel.c
index 3649dc75c2889..e3a167e45b7c1 100644
--- a/drivers/phy/ti/phy-gmii-sel.c
+++ b/drivers/phy/ti/phy-gmii-sel.c
@@ -118,7 +118,8 @@ static int phy_gmii_sel_mode(struct phy *phy, enum phy_mode mode, int submode)
 		break;
 
 	case PHY_INTERFACE_MODE_USXGMII:
-		if (!(soc_data->extra_modes & BIT(PHY_INTERFACE_MODE_USXGMII)))
+	case PHY_INTERFACE_MODE_10GBASER:
+		if (!(soc_data->extra_modes & BIT(submode)))
 			goto unsupported;
 		else
 			gmii_sel_mode = J72XX_GMII_SEL_MODE_USXGMII;
@@ -290,7 +291,7 @@ struct phy_gmii_sel_soc_data phy_gmii_sel_cpsw9g_soc_j784s4 = {
 		    BIT(PHY_GMII_SEL_FIXED_TX_DELAY),
 	.regfields = phy_gmii_sel_fields_am654,
 	.extra_modes = BIT(PHY_INTERFACE_MODE_QSGMII) | BIT(PHY_INTERFACE_MODE_SGMII) |
-		       BIT(PHY_INTERFACE_MODE_USXGMII),
+		       BIT(PHY_INTERFACE_MODE_USXGMII) | BIT(PHY_INTERFACE_MODE_10GBASER),
 	.num_ports = 8,
 	.num_qsgmii_main_ports = 2,
 };

-- 
2.43.0

