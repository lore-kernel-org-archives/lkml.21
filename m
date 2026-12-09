Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818795;
	b=iYV6OgWaiNbHl1aDXGga9vCx7nbcyRD4PxRT9JcLBYDXPxUGLfayeY5IqF5yqIkNnt8S
	 3kSUgdWTaAURscDsd/MCyAcQL9A3WlIkJIZQExcuKIC3FBdCKa2dFiMYGVNYe1fmpx1xu
	 6XraBx9toyIeUyVQIhMhjI40qmqFWfcswRDfwidjBPZntzFVzaU8ugpUNPudGBSODlDI3
	 2mfgJcJVVkVXqtd9JYq+kKklPC0BWI9VVxuQM01l0NGy1sLl+e2sFvV/Ed5PqShWEt32N
	 aMArRPq/bFhPfMHndi9sNcP9gGyzEeyEnr2Vv2oESAUlq9vPS9K/fur94UmVxMF54JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=zfiT49FrM7UWgpBMicTPSUEptvzXvBg9fJNkY46aqUk=;
	b=PcKO4bfxkB6Wg+ktKB6dWnlLa4Cx1l1i9vGOVDQ9EwpdOiOmZL5+t3EVPOeb8sxQhUmW
	 2HskSxMfUMmeo/OaRtmtwCW8RZHzu+/f2E6Ib9WuVcD77RQ8wYW5OZPMLLuNiEaoqsFH3
	 cJmhKiSq6465Vc6GvTYabU5Y5UKIQv58WH+b7xHoifEJrvFtJNDfkfIQ+zbOMV6NwLqEJ
	 esdnNvjOjwosuDB4vtVkdHzWXRskbgwn7wHLj8KgbElchcYRZk42u5ZeAa3E/ss9hRbJI
	 fyqg1LU/GazCxCRk565X9MZIhUH2tFHkez0OdYBS1EASf6jfj0bL9LCx93AWKwezfZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lrhO4qIa;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D184E60A2623
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D184E60A2623
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=lrhO4qIa
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a32576da88so444276f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818793; x=1797423593; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfiT49FrM7UWgpBMicTPSUEptvzXvBg9fJNkY46aqUk=;
        b=lrhO4qIaWkujoz4dYTz1js+d3hc7lpLKdYEBacrkgo26Qg7C/Nfeizp+5fpdELKKrj
         FIPN3w+H9uUxLyvM3zQRJCHGi3jyyLB4NZUHiNZh4rydcxTOVH0r+hXCr6OlSHFgOjcb
         geiwKXKm2Qwu2JP9ZFvZFol//AjBwEXS807nGciuesUTqC7VRX8mw5wdYIq9qLXs2e//
         vlq2aNz3Fd1E0OG07wqKy1Yq68Tqt5FANBrgwmN8KsZ/aqbAeKAKGqv8qR+EKtg3XABE
         sNQ/IamrBJe7cww3HCQ1Jnm+x6IVLT+wG8mu5JNxVrpi9kNStcWbMcqD2n1ACrcIJt1/
         AIUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818793; x=1797423593;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zfiT49FrM7UWgpBMicTPSUEptvzXvBg9fJNkY46aqUk=;
        b=WE7QKhRTQFDy2K6aqzDsYDGPe1lLBba2Fx7csYQ7O8aeI43qW+haNGmSouFsSYnUe1
         YyDmh7/ouU1qirJuHhnPpeLuZtrngNObjT6KUDQIFcUoMIr7RYTgW7fVQtgezQDtaplD
         fbTKFQT4fHDQoeZ6Ebkx5gwLO2v07QrjcOQjrQzAx6ZSS25Si/XCAuluptElAbPIkgpp
         QbHgeHEHaanUoFZtz0eCE6EJiL7EoYtPm9XqPaX6xuOMqEzhIxtvUUOrcXPXB4inKUy4
         XqrcFvvJ53enQbi7b+f6fNlFw0ZUmIeN4/ADuKKVfqPzTFgJQ31AwC5x4CKT5BHZXIJi
         gtTQ==
X-Forwarded-Encrypted: i=1; AL+hErGRxSXL67RMcpPyHcIRRcDaDdKXDXscXM5UU1zw7mQniUQP0iDnas83Pm3XfRiaQ8CYpjDt3I2jFo14oIA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYT1iutH1ptZ7DRq9KEb3Qo5lQ+1wbz9YojcdyhHSGlx+rN9DQ
	YCXbBvJof0iMCY26pqILDNsne4wxAuHiNmfFCJX5LdbiFze0ur5TlySoDPUqHQ690vk=
X-Gm-Gg: AZFdTZfs/BmC877bWvteAGQ0cW+yO39edGpEgHYTWYOKWn91HU8NOkOPEf3uIkfQBiG
	NKYT+FXXlaIQhYi44vR81xSmazQOWgRShcFOJNCC87GFU4GOfSwZM9ILwSfHV89ZDibM2Bt3YSn
	mYS3e7M/xM+/k98WKRvrb7yCejinJrYvXLePCcF8J1jqxl9IJNpxYG3XVtdXMhmdEDEaz8eJwcU
	O22i7j22jEo4ILDHVBGNkGj3svrGmjCfoVso3QMq6WaSwALx5m7XEv6xxInHkQYSWrTmBagCAeH
	BwL7oG6FVU74FXsrlBqc1DcqnauX1cJfXlkgx2f7Lg+ULs1i7o/Ddf6+Q4HOUW2hm8Bbr0uU6EH
	HX7ZuiipW3fZV5eVNXvG2EE90eNPNh3Q/hiKWROhud5xJZEod6hQnrZVNjHziSAfCNG/4WISIG1
	cgwVQVbkrJGGE1h/FxCNjkq4B+uC1bjVH2uxjZrAiWhf9JvOrpaGfiRiHRxeNQZ/PiFzlh24Twa
	jzYXdBjvx2a8zlIsU18M1su4TvHm1FtBMez0wHpZL9CBdNMOGyZW6unqHCutnjZesq8uQQZiGK1
	m+X3CWklUhfkQgjyDFZzud2LVvxkXotiWjczy5qgc+D2hYRDuQSX8TMKayFOFIDATL35P3BvOg3
	PNbTBe6InCBwtP5TadG/5exTG1R+OKiQuEl+dgCwU1GJJw78klxXyEaR81YdIxMNx/2tQfOKXj+
	jy2MyfJh8izKhfjQ==
X-Received: by 2002:a5d:604c:0:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e04793aac9mr3600857f8f.21.1796818793178;
        Wed, 09 Dec 2026 04:19:53 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:52 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:11 +0000
Subject: [PATCH net-next 6/8] net: stmmac: add support for mixing strict
 and ETS in dcbnl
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
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-6-f3b1ba984b65@riscstar.com>
References: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
In-Reply-To: <20261209-stmmac-xgmac3-dcbnl-v1-0-f3b1ba984b65@riscstar.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Daniel Thompson <daniel@riscstar.com>, Alex Elder <elder@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=9003; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=g7dUhVTOu1QaDy/0nl+5uGPq/YUrzX9C6S0OD+x5+Tk=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUdADUwDk1+CQGJYrGYKAqfCzg54Y7x95ib0C
 EprI9mrbdaJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHQAAKCRB84yVdOfeI
 oWZGD/9fjPEEdlYb5A46nZwc+S9zFz4S8M8mAcicM0zWO5vGhSXqb9oRC/STysoNqDNBJpYH8tr
 9Q4nReVjekGf6Caggo27c/k0/CSbjBuzGJLRg94d3r34Us10j5fy00nIJb2+5Q5r0fKtruUAU3h
 ZeFrk6gX16Rd8sFzbo9dLHBF5wY8kq4HQSj86/CvcpIrY6Sm8NTy2OvyU28JlUFGGvpRLPEHQT0
 nieCK7w4iZdZ30UTuXbCa2u2+aat36YByo0XrYOtkPjmBTwUunT4TxqEcgghyQnxH7XrmG1oN3+
 EO6Q5lOcyciZPI+Fw0rKRWVtjpBxwIYk1h6ZSBXF9xi0QCdHHR4QDEawq0Xg4SLvWOvXnnd+qzO
 bXPH4OjLux2DsDXWzBCf9IZ2Q9obmz30kNfKnNPPFiwZRue9jJlg9XQg+ztIKEtl1GpBP2yHA4J
 My7W4tb5LdJIvBp+zjAn3+ja5rS3jaZcxQHDejGHW/duO5LcNu7WZjp+4nwecCj7JJqwc0aXe+q
 Dev2mSbHY53r+gBrF9lupxXOj1jYp4QqHRURNIt+SMdxN+aLMZRFl5tYNxEZsBP1RF68Cw/iJsS
 2++IqX/RMq2NkHOSyA8MwLTsDTtbE7Dx1cZwGau66Iy8rUPUPJj1b1CDq0fGGwNGXdm29FEp8bs
 BzBSOvVTnCnV6fQ==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Currently the driver does not allow mixing strictly prioritized and ETS
traffic. However XGMAC introduces support for this by changing the
register layout (older dwmac implementations have register maps that
structurally prevent mixing.

Add support for this when stmmac is running on XGMAC.

This change requires a new hwif function to program mixed scheduling
into the hardware. We use the presence/absence of this callback to
control the sanity tests.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c | 18 ++++++++++++++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.h          |  4 ++++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h        |  2 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c    | 17 +++++++++++++++--
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c   | 17 +++++++++++++----
 5 files changed, 52 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d87943ca40505b8e817e08d066b5eaa81baaf05c..01fec3ce5bde79da4c5a679df1bad49924d4060f 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -252,6 +252,22 @@ static void dwxgmac2_prog_mtl_tx_algorithms(struct mac_device_info *hw,
 	}
 }
 
+static void dwxgmac2_prog_mtl_tx_ets_mask(struct mac_device_info *hw,
+					  u32 mask)
+{
+	void __iomem *ioaddr = hw->pcsr;
+	u32 value;
+	int i;
+
+	for (i = 0; i < MTL_MAX_TX_QUEUES; i++) {
+		value = readl(ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(i));
+		value &= ~XGMAC_TSA;
+		if (mask & BIT(i))
+			value |= XGMAC_ETS;
+		writel(value, ioaddr + XGMAC_MTL_TCx_ETS_CONTROL(i));
+	}
+}
+
 static void dwxgmac2_set_mtl_tx_queue_weight(struct stmmac_priv *priv,
 					     struct mac_device_info *hw,
 					     u32 weight, u32 queue)
@@ -1447,6 +1463,7 @@ const struct stmmac_ops dwxgmac210_ops = {
 	.rx_queue_routing = dwxgmac2_rx_queue_routing,
 	.prog_mtl_rx_algorithms = dwxgmac2_prog_mtl_rx_algorithms,
 	.prog_mtl_tx_algorithms = dwxgmac2_prog_mtl_tx_algorithms,
+	.prog_mtl_tx_ets_mask = dwxgmac2_prog_mtl_tx_ets_mask,
 	.set_mtl_tx_queue_weight = dwxgmac2_set_mtl_tx_queue_weight,
 	.map_mtl_to_dma = dwxgmac2_map_mtl_to_dma,
 	.config_cbs = dwxgmac2_config_cbs,
@@ -1501,6 +1518,7 @@ const struct stmmac_ops dwxlgmac2_ops = {
 	.rx_queue_routing = dwxgmac2_rx_queue_routing,
 	.prog_mtl_rx_algorithms = dwxgmac2_prog_mtl_rx_algorithms,
 	.prog_mtl_tx_algorithms = dwxgmac2_prog_mtl_tx_algorithms,
+	.prog_mtl_tx_ets_mask = dwxgmac2_prog_mtl_tx_ets_mask,
 	.set_mtl_tx_queue_weight = dwxgmac2_set_mtl_tx_queue_weight,
 	.map_mtl_to_dma = dwxgmac2_map_mtl_to_dma,
 	.config_cbs = dwxgmac2_config_cbs,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index f2d3c54aa7a071d5745ef9ec999aa219087a1925..4d7d921914d2474083bf672c56f536a68d6ede65 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -340,6 +340,8 @@ struct stmmac_ops {
 	void (*prog_mtl_rx_algorithms)(struct mac_device_info *hw, u32 rx_alg);
 	/* Program TX Algorithms */
 	void (*prog_mtl_tx_algorithms)(struct mac_device_info *hw, u32 tx_alg);
+	/* Program the MTL TX ETS status (a set bit in the mask selects ETS) */
+	void (*prog_mtl_tx_ets_mask)(struct mac_device_info *hw, u32 mask);
 	/* Set MTL TX queues weight */
 	void (*set_mtl_tx_queue_weight)(struct stmmac_priv *priv,
 					struct mac_device_info *hw,
@@ -443,6 +445,8 @@ struct stmmac_ops {
 	stmmac_do_void_callback(__priv, mac, prog_mtl_rx_algorithms, __args)
 #define stmmac_prog_mtl_tx_algorithms(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, prog_mtl_tx_algorithms, __args)
+#define stmmac_prog_mtl_tx_ets_mask(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, prog_mtl_tx_ets_mask, __args)
 #define stmmac_set_mtl_tx_queue_weight(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, set_mtl_tx_queue_weight, __priv, __args)
 #define stmmac_map_mtl_to_dma(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index 9f351f61e7f646c605509b58913e407ca8561f06..ea51bd1f97af7121859a8ae131a29a7351885e42 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -458,6 +458,7 @@ u8 stmmac_dcb_num_tc(const u8 *prio_tc);
 void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc);
 bool stmmac_dcb_ets_configured(const u8 *prio_tc);
 int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue);
+u32 stmmac_dcb_tc_ets_mask(struct stmmac_priv *priv);
 void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv);
 #else
 static inline void stmmac_dcb_register(struct stmmac_priv *priv) { }
@@ -467,6 +468,7 @@ static inline void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc) { }
 static inline bool stmmac_dcb_ets_configured(const u8 *prio_tc) { return false; }
 static inline int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv,
 					    unsigned int queue) { return -1; }
+static inline u32 stmmac_dcb_tc_ets_mask(struct stmmac_priv *priv) { return 0; }
 static inline void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv) { }
 #endif
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
index b877f38c10df6823c7ffc0fe776f9de8d16f07e6..e34d53b3cbbd853c0ae7ad466df01e85615e6f71 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -64,6 +64,19 @@ int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue)
 	return prio;
 }
 
+u32 stmmac_dcb_tc_ets_mask(struct stmmac_priv *priv)
+{
+	u8 num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
+	u32 mask = 0;
+	int i;
+
+	for (i = 0; i < num_tc; i++)
+		if (priv->dcbnl_settings.tc_tsa[i] == IEEE_8021QAZ_TSA_ETS)
+			mask |= BIT(i);
+
+	return mask;
+}
+
 void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv)
 {
 	u8 num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
@@ -164,8 +177,8 @@ static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
 		if (budget > 100)
 			return -EINVAL;
 
-		/* At present, we cannot mix strict and ETS classes */
-		if (ets_tc_count != num_tc)
+		/* Handle dwmac versions that cannot mix strict and ETS classes */
+		if (ets_tc_count != num_tc && !priv->hw->mac->prog_mtl_tx_ets_mask)
 			return -EOPNOTSUPP;
 	}
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 1726c352f2b79f033107ec5cf64a139c25184feb..19bd70c8345432dedbefc80df66ef481e239b8d3 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3660,6 +3660,7 @@ static void stmmac_mac_config_tx_queues_prio(struct stmmac_priv *priv)
  */
 static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
 {
+	u32 ets_mask = stmmac_dcb_tc_ets_mask(priv);
 	u32 tx_sched_algorithm;
 	int i;
 
@@ -3674,9 +3675,8 @@ static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
 	}
 
 	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
-		tx_sched_algorithm = priv->dcbnl_settings.tc_tsa[0] == IEEE_8021QAZ_TSA_ETS ?
-					     MTL_TX_ALGORITHM_WRR :
-					     MTL_TX_ALGORITHM_SP;
+		tx_sched_algorithm = ets_mask ? MTL_TX_ALGORITHM_WRR :
+						MTL_TX_ALGORITHM_SP;
 	else
 		tx_sched_algorithm = priv->plat->tx_sched_algorithm;
 
@@ -3691,11 +3691,14 @@ static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
  */
 void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv)
 {
+	u32 ets_mask = stmmac_dcb_tc_ets_mask(priv);
+
 	stmmac_mac_init_tx_queues_prio(priv);
 
 	stmmac_set_tx_queue_weight(priv);
 	stmmac_mac_config_tx_queues_prio(priv);
 	stmmac_prog_mtl_tx_algorithms(priv, priv->hw, priv->xmit_qdisc.algo);
+	stmmac_prog_mtl_tx_ets_mask(priv, priv->hw, ets_mask);
 
 	/* Re-configure AVB queues if necessary */
 	stmmac_configure_cbs(priv);
@@ -3757,10 +3760,16 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 				priv->plat->rx_sched_algorithm);
 
 	/* Configure MTL TX algorithms */
-	if (tx_queues_count > 1)
+	if (tx_queues_count > 1) {
 		stmmac_prog_mtl_tx_algorithms(priv, priv->hw,
 					      priv->xmit_qdisc.algo);
 
+		if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc) &&
+		    !priv->xmit_qdisc.enabled)
+			stmmac_prog_mtl_tx_ets_mask(priv, priv->hw,
+						    stmmac_dcb_tc_ets_mask(priv));
+	}
+
 	/* Configure CBS in AVB TX queues */
 	if (tx_queues_count > 1)
 		stmmac_configure_cbs(priv);

-- 
2.47.3

