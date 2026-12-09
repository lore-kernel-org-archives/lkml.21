Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818796;
	b=IBAVBibRhjtpwUBfj3FEv8B4q086oo6pyFQ0p1gQgs+Rz2dY1R/872CR2dumyXlKcPLT
	 uNbHFiMWX0SXBXxfpvfRkXbggn/tPk46QaNxRvnKoM11zVUKpzWVUlrK3Uok/iF+2nAqM
	 F7Tple8Qeo0D+6w1ni001vUmfWnAkQgI/BkUmD39kAcELHVeTG5eKdkxKNA7eEvubhVkp
	 WgdKjP+mlJVThBs1eRFo0Fq0HKndFlAICb1pTlyAgMp0YrZFAzQpSka/tVLO2k9lT1s4n
	 O8NfwU8gEiDA24XUE2dOvM3rxnrwRFtkFdpR/rNaNEEiDyvFYCTq22M/ENvTJNBNZ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818796;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Q+VYjfr59PxQOWVyGVSN19ptv6/7SSKOfIOrCpwukrk=;
	b=yST03nEPaQ3Z9bqQ9K+vaRiwZc/dKYFtPlQSW0b/MlTLadyZ3W3jx+1voHoma4QwAYYx
	 2ZUXHzewNaM9JDkDV8y+XcXn5M/9JQDZ+EweA0YVvv/QCnfx+c1N/SpDeNWNM4LG7UJD+
	 QmVlVfAwEOQID/qWSPYRQi0Uurr2JxNs7mWhwBYSCCcEMd2LHa16VJtnKpYJ44i+IwckV
	 skod8BFmp4Qn7U0UFGcIfF6FX3biFigZPv53i5j86Xy70tvkNE0R7yaxxzXNoThYCFfoh
	 Zfmesl+lPxdh0sAa0hhQYdTrrZkyhoasKzTStVP4/SWRbR/Sar/EKejdN6GA9Zvgevg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kRQaiwZN;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2595606A699
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2595606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=kRQaiwZN
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc0b0c5eefso6462885e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818794; x=1797423594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+VYjfr59PxQOWVyGVSN19ptv6/7SSKOfIOrCpwukrk=;
        b=kRQaiwZNPRIsbVD15E09TNOt+39RpX1FH51nLUmoMcURI5uVahD5txp/6O5co+lYwV
         GbDM9GGrBHvoITb/co6t5Ot/P0E0UVC68jdaH+cqapo72biPjz7GfzPqiqPGSxAqcTUS
         GLut9kb+ckejzndm92MXWex5GvqJ9Fd/Ly45N+xC8UA5SIsFF/Q36pr2ylHEss/JdrJ4
         xUQzuQtUmNn26lTcznkPIKCdngdC4FE1Yg2/OOSH8gCilr34q/40+vNz2YONCytDmjL4
         OyhR9rNZW1jg7yNEjQ3Tpg9Ni74aAxR6onIfzng2GxOoSAaPItgRv29GGkOPZsyIBqqW
         X4aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818794; x=1797423594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q+VYjfr59PxQOWVyGVSN19ptv6/7SSKOfIOrCpwukrk=;
        b=1eCvBMcU+yOAQG7tFJEp+YYhC9FFOEI7fhs+jfvAz25sW9PVKPbcy9sfWuAiaFJNLW
         KNdUwXXEAAP7raEt14h1mMTQt7nqh52Y0WRzbwo8djafUVtR5ZKWAIcqtdF4sYx4d0Ns
         qteunK+c+H0HyYPX+6tjCuy/18dy4zWXYJPIWaxCDsOzmcYeDFTVE/PzsltiSubTfH3D
         kzxU8Cea7Ku4r/VHU8X17Mfp5YyDl0ZxI32/zd6XWUZ54WsmWnPiAhvWm7jWuJv7272r
         brL3oIZo9mb59LRH+7iH/SXnJ5du6gA5WXtmEl5jF4Aev/ACfhX5lmwO7SQtye8MItOz
         0BZg==
X-Forwarded-Encrypted: i=1; AL+hErEep6kCQphGdPbV/l/NyoSPnA3mUH4OqrX0Eo7/OeJRHbJ/A5L1R5RoiEoC0Jqj33Duh2LCCU4kbA0Kops=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ShgLn01OSVsMF1tW39hS2vRBK+SIJ+2bUuK6NO7yhj3q3Eb3s
	AQhejtdFg9fLPQ4/iwe0nABQtt+hVGnJltST5Uy2fqMQ+aRRBYMQpMUpLYleG26PgVg=
X-Gm-Gg: AZFdTZf5ATPV28UPHSmbpQsB+CGgVXvmjn4F+Z90X0uPbXOoNwyHpAwjS0uU2zDAiO5
	Gt7v6QqYwnEvkW8x6hSCBub7Ge3qkUdzrp4fifTtvZjWLZTw20wn2sjcn/ZX15v1hfun4zLVhXv
	+hnz0+J/Qsi0VB3hb+GMzYNJkJOEPVqvgsz794Y6IOERj7GN55uvugkkyqjYH80HYIWntatS0aY
	DDUPXr5aCeL9tVVnV4EgCTI9Np1cDpFNdyS/ZI5v/epi/jVL/pfscRIq3YMpkgQ2kyN8J7D0w/y
	TRC5aZI3iy2qF/5hXBAelrJLXPRzyVBnUDM27Ns1VXRcTF0g8j/KRRn89Ccnlb0Asc2PybJsG1M
	HgGJr5sIIL/cfEIsSvhf6paL60Q41KUPD/pfbFxHrVN8CibYQClN790H3tTwotivq3eNyWvloLY
	sjphfaxHyKfhMjTqbBYgUqqmdNwo3RB1qepGXfu7Zs3yiVREPk/rucK4iEjKwjRhLyxMWFB1q1i
	LK3nodJ0DePJqRKFAQ4m4YXJzgHYXi8XEbQCGcjJ9vekEfDGbs6eVrMuUDkWJ1hqmIFpQ7lx+BZ
	/jpFO7pvkRiqIh8/cV/GN0av+FV4TY8OSkHcTrpse2fT6EajW3yuT8HQHBI8T5Kx44sZjI5hs0I
	BK0BmOn3io6TFUUGtANqLIP9JyfwY5+/W40IbSYmKwFrhFiueotYTHDFPuqm89cph/GvYxpsMj+
	0wRjI4ALGCkZJoNQ==
X-Received: by 2002:a05:600c:4e12:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bc0ed4098cmr49425055e9.9.1796818794318;
        Wed, 09 Dec 2026 04:19:54 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:53 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:12 +0000
Subject: [PATCH net-next 7/8] net: stmmac: add support for PFC in dcbnl ops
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
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-7-f3b1ba984b65@riscstar.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11875; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=8fiWekFSqvo9fEMfMS6SHOAW39EvuRoBkGuFU+GSlxQ=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUdLBPi+bn4zgTV8YQf3Gm4WNZf0r0aKJhcpG
 /QHgU+O48WJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHSwAKCRB84yVdOfeI
 obdED/wK3DCHLiXvnQivG0fzpCrRdg3+YIK373dzVyL8T6jClQZAS4QBPPZHsk+cxx7ujXAiaFy
 yFwLJYySVdCPDp84GWnj3I90h60W1csSR06jLhTp+LAiUsHdYX73sHFFidP72y++VZW/jAtYwxU
 yahGVJoqMnHrTvxVcASvJiGMXUoF20FvtkVUwDCvIXjedCeY/PVTgvpY+ZH8a+xTQ3Bs3g1Zxyd
 CwUXKePKzewxsYL3yZCVP8wLR5AolPfIcQAoyvSo+592GtboHHB7RRC/kunPldnlv+luRl6KL7r
 QaT1ADvrBQmYul6Qq5QxgqZKkiHAYgJI7Dbt1XmOpj4WdMHaLMht4cS9USjS5BjlXIMX7JJG4NA
 8LjoRxk83LJF8JerrpFObEcP34XRXbvsaTSq689IxDDxS6vg0Mb1uhs7ATF2abqfcfzc2d2WEOs
 DqNm1D60XvaXjkpkE6/E5b5MLMNsQhoyzkUtybwPevzocTJsYZvj1C+aTEmP+lFUveDYIVxmwMs
 roTnWaTPsrhm+yAk7E1fXI6w0zrJYY8s4UXEvny7LmRf3BL/3OHbJBxFzZw3miGF0a7xbr4hm6C
 XUee/xk4u7aAc9aVdzfszEc7qikf9/yt05iXbQ9+KB1ipssgJ3e+SO0PxNKbga21zk/fRfb+P1p
 AJqJHV1avg18hfg==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Add support for PFC in the dcbnl ops table.

There are a couple of foundational changes needed:

 * Firstly we remove the assumption in dwxgmac2_flow_ctrl() that the
   hardware has just been reset by explicitly setting all pause related
   registers to known values. This is not intended to change existing
   pause behaviour but makes this code useful when disarming PFC.
 * Add a new hwif function, stmmac_pfc_ctrl(), to configure the hardware
   for PFC
 * Add a new state cache, priv->pause, and a new function,
   stmmac_mac_config_flow_ctrl() to impose that state on the hardware.

With these foundations in place we can migrate existing PAUSE code to use
the new helper functions and we can add an ieee_setpfc callback to
stmmac_dcbnl_ops to enable/disable PFC.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h     |  1 +
 .../net/ethernet/stmicro/stmmac/dwxgmac2_core.c    | 41 +++++++++++++++--
 drivers/net/ethernet/stmicro/stmmac/hwif.h         |  5 +++
 drivers/net/ethernet/stmicro/stmmac/stmmac.h       | 10 ++++-
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c   | 29 ++++++++++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c  | 52 +++++++++++++---------
 6 files changed, 112 insertions(+), 26 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
index 1fd501728b1840401e924a115ea9ea1197f2f637..05380c44417209875172c3db41e56ecb5b5fb649 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2.h
@@ -93,6 +93,7 @@
 #define XGMAC_TFE			BIT(1)
 #define XGMAC_RX_FLOW_CTRL		0x00000090
 #define XGMAC_RFE			BIT(0)
+#define XGMAC_PFCE			BIT(8)
 #define XGMAC_PMT			0x000000c0
 #define XGMAC_GLBLUCAST			BIT(9)
 #define XGMAC_RWKPKTEN			BIT(2)
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index 01fec3ce5bde79da4c5a679df1bad49924d4060f..f317a3baf58fefa3f33cf426ed9ae105a7afac73 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -388,15 +388,46 @@ static void dwxgmac2_flow_ctrl(struct mac_device_info *hw, unsigned int duplex,
 
 	if (fc & FLOW_RX)
 		writel(XGMAC_RFE, ioaddr + XGMAC_RX_FLOW_CTRL);
-	if (fc & FLOW_TX) {
-		for (i = 0; i < tx_cnt; i++) {
-			u32 value = XGMAC_TFE;
+	else
+		writel(0, ioaddr + XGMAC_RX_FLOW_CTRL);
+
+	for (i = 0; i < tx_cnt; i++) {
+		u32 value = 0;
+
+		if (fc & FLOW_TX) {
+			value = XGMAC_TFE;
 
 			if (duplex)
 				value |= FIELD_PREP(XGMAC_PT, pause_time);
+		}
+
+		writel(value, ioaddr + XGMAC_Qx_TX_FLOW_CTRL(i));
+	}
+}
 
-			writel(value, ioaddr + XGMAC_Qx_TX_FLOW_CTRL(i));
+static void dwxgmac2_pfc_ctrl(struct mac_device_info *hw, u32 armed,
+			      u32 pause_time, unsigned int duplex)
+{
+	void __iomem *ioaddr = hw->pcsr;
+	u32 value;
+	u8 i;
+
+	/* Enter the PFC mode: the RFE bit flow_ctrl programmed is
+	 * preserved
+	 */
+	writel(XGMAC_RFE | XGMAC_PFCE, ioaddr + XGMAC_RX_FLOW_CTRL);
+
+	for (i = 0; i < IEEE_8021Q_MAX_PRIORITIES; i++) {
+		value = 0;
+
+		if (armed & BIT(i)) {
+			value = XGMAC_TFE;
+
+			if (duplex)
+				value |= FIELD_PREP(XGMAC_PT, pause_time);
 		}
+
+		writel(value, ioaddr + XGMAC_Qx_TX_FLOW_CTRL(i));
 	}
 }
 
@@ -1464,6 +1495,7 @@ const struct stmmac_ops dwxgmac210_ops = {
 	.prog_mtl_rx_algorithms = dwxgmac2_prog_mtl_rx_algorithms,
 	.prog_mtl_tx_algorithms = dwxgmac2_prog_mtl_tx_algorithms,
 	.prog_mtl_tx_ets_mask = dwxgmac2_prog_mtl_tx_ets_mask,
+	.pfc_ctrl = dwxgmac2_pfc_ctrl,
 	.set_mtl_tx_queue_weight = dwxgmac2_set_mtl_tx_queue_weight,
 	.map_mtl_to_dma = dwxgmac2_map_mtl_to_dma,
 	.config_cbs = dwxgmac2_config_cbs,
@@ -1519,6 +1551,7 @@ const struct stmmac_ops dwxlgmac2_ops = {
 	.prog_mtl_rx_algorithms = dwxgmac2_prog_mtl_rx_algorithms,
 	.prog_mtl_tx_algorithms = dwxgmac2_prog_mtl_tx_algorithms,
 	.prog_mtl_tx_ets_mask = dwxgmac2_prog_mtl_tx_ets_mask,
+	.pfc_ctrl = dwxgmac2_pfc_ctrl,
 	.set_mtl_tx_queue_weight = dwxgmac2_set_mtl_tx_queue_weight,
 	.map_mtl_to_dma = dwxgmac2_map_mtl_to_dma,
 	.config_cbs = dwxgmac2_config_cbs,
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 4d7d921914d2474083bf672c56f536a68d6ede65..88075430db8830ba9c1ac4c6430df2a954564e78 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -340,6 +340,9 @@ struct stmmac_ops {
 	void (*prog_mtl_rx_algorithms)(struct mac_device_info *hw, u32 rx_alg);
 	/* Program TX Algorithms */
 	void (*prog_mtl_tx_algorithms)(struct mac_device_info *hw, u32 tx_alg);
+	/* Program priority-based flow control */
+	void (*pfc_ctrl)(struct mac_device_info *hw, u32 armed,
+			 u32 pause_time, unsigned int duplex);
 	/* Program the MTL TX ETS status (a set bit in the mask selects ETS) */
 	void (*prog_mtl_tx_ets_mask)(struct mac_device_info *hw, u32 mask);
 	/* Set MTL TX queues weight */
@@ -445,6 +448,8 @@ struct stmmac_ops {
 	stmmac_do_void_callback(__priv, mac, prog_mtl_rx_algorithms, __args)
 #define stmmac_prog_mtl_tx_algorithms(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, prog_mtl_tx_algorithms, __args)
+#define stmmac_pfc_ctrl(__priv, __args...) \
+	stmmac_do_void_callback(__priv, mac, pfc_ctrl, __args)
 #define stmmac_prog_mtl_tx_ets_mask(__priv, __args...) \
 	stmmac_do_void_callback(__priv, mac, prog_mtl_tx_ets_mask, __args)
 #define stmmac_set_mtl_tx_queue_weight(__priv, __args...) \
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index ea51bd1f97af7121859a8ae131a29a7351885e42..b8f4c1e8a9c7d9fa6d8d541a25d50a1d8684f928 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -291,7 +291,14 @@ struct stmmac_priv {
 	/* Generic channel for NAPI */
 	struct stmmac_channel channel[STMMAC_CH_MAX];
 
-	unsigned int pause_time;
+	struct {
+		bool tx_pause;
+		bool rx_pause;
+		bool duplex;
+		u32 pfc_en;
+		unsigned int pause_time;
+	} pause;
+
 	struct mii_bus *mii;
 
 	struct stmmac_pcs *integrated_pcs;
@@ -451,6 +458,7 @@ static inline bool stmmac_xdp_is_enabled(struct stmmac_priv *priv)
 void stmmac_configure_cbs(struct stmmac_priv *priv);
 void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio);
 void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv);
+void stmmac_mac_config_flow_ctrl(struct stmmac_priv *priv);
 #ifdef CONFIG_DCB
 void stmmac_dcb_register(struct stmmac_priv *priv);
 void stmmac_dcb_update_netdev(struct stmmac_priv *priv);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
index e34d53b3cbbd853c0ae7ad466df01e85615e6f71..b9d3d54311ca2769681a81879bb8edba8a504769 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -203,6 +203,7 @@ static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
 	stmmac_mac_reinit_tx_queues_prio(priv);
 	stmmac_mac_config_rx_queues_prio(priv, -1);
 	stmmac_fpe_map_preemption_class(priv, ndev, NULL, 0);
+	stmmac_mac_config_flow_ctrl(priv);
 
 	return 0;
 
@@ -244,9 +245,37 @@ static int stmmac_ieee_getets(struct net_device *ndev, struct ieee_ets *ets)
 	return 0;
 }
 
+static int stmmac_ieee_setpfc(struct net_device *ndev, struct ieee_pfc *pfc)
+{
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	/* The PFC mode bit and the per-priority arming are XGMAC hardware */
+	if (!priv->hw->mac->pfc_ctrl)
+		return -EOPNOTSUPP;
+
+	priv->pause.pfc_en = pfc->pfc_en;
+	stmmac_mac_config_flow_ctrl(priv);
+
+	return 0;
+}
+
+static int stmmac_ieee_getpfc(struct net_device *ndev, struct ieee_pfc *pfc)
+{
+	struct stmmac_priv *priv = netdev_priv(ndev);
+
+	/* The capacity is the constant TC capacity, not state */
+	pfc->pfc_cap = min_t(u8, priv->plat->tx_queues_to_use,
+			     priv->plat->rx_queues_to_use);
+	pfc->pfc_en = priv->pause.pfc_en;
+
+	return 0;
+}
+
 static const struct dcbnl_rtnl_ops stmmac_dcbnl_ops = {
 	.ieee_setets = stmmac_ieee_setets,
 	.ieee_getets = stmmac_ieee_getets,
+	.ieee_setpfc = stmmac_ieee_setpfc,
+	.ieee_getpfc = stmmac_ieee_getpfc,
 };
 
 void stmmac_dcb_register(struct stmmac_priv *priv)
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 19bd70c8345432dedbefc80df66ef481e239b8d3..27346865ddf280235179a2191cf73f904b6043c2 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1014,19 +1014,31 @@ static int stmmac_legacy_serdes_power_up(struct stmmac_priv *priv)
 }
 
 /**
- *  stmmac_mac_flow_ctrl - Configure flow control in all queues
+ *  stmmac_mac_config_flow_ctrl - Configure flow control in all queues
  *  @priv: driver private structure
- *  @duplex: duplex passed to the next function
- *  @flow_ctrl: desired flow control modes
  *  Description: It is used for configuring the flow control in all queues
  */
-static void stmmac_mac_flow_ctrl(struct stmmac_priv *priv, u32 duplex,
-				 unsigned int flow_ctrl)
+void stmmac_mac_config_flow_ctrl(struct stmmac_priv *priv)
 {
-	u8 tx_cnt = priv->plat->tx_queues_to_use;
+	unsigned int flow_ctrl;
+
+	if (priv->pause.pfc_en) {
+		stmmac_pfc_ctrl(priv, priv->hw, priv->pause.pfc_en,
+				priv->pause.pause_time, priv->pause.duplex);
+		return;
+	}
+
+	if (priv->pause.rx_pause && priv->pause.tx_pause)
+		flow_ctrl = FLOW_AUTO;
+	else if (priv->pause.rx_pause)
+		flow_ctrl = FLOW_RX;
+	else if (priv->pause.tx_pause)
+		flow_ctrl = FLOW_TX;
+	else
+		flow_ctrl = FLOW_OFF;
 
-	stmmac_flow_ctrl(priv, priv->hw, duplex, flow_ctrl, priv->pause_time,
-			 tx_cnt);
+	stmmac_flow_ctrl(priv, priv->hw, priv->pause.duplex, flow_ctrl,
+			 priv->pause.pause_time, priv->plat->tx_queues_to_use);
 }
 
 static unsigned long stmmac_mac_get_caps(struct phylink_config *config,
@@ -1106,7 +1118,6 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 			       bool tx_pause, bool rx_pause)
 {
 	struct stmmac_priv *priv = netdev_priv(to_net_dev(config->dev));
-	unsigned int flow_ctrl;
 	u32 old_ctrl, ctrl;
 	int ret;
 
@@ -1166,17 +1177,10 @@ static void stmmac_mac_link_up(struct phylink_config *config,
 	else
 		ctrl |= priv->hw->link.duplex;
 
-	/* Flow Control operation */
-	if (rx_pause && tx_pause)
-		flow_ctrl = FLOW_AUTO;
-	else if (rx_pause && !tx_pause)
-		flow_ctrl = FLOW_RX;
-	else if (!rx_pause && tx_pause)
-		flow_ctrl = FLOW_TX;
-	else
-		flow_ctrl = FLOW_OFF;
-
-	stmmac_mac_flow_ctrl(priv, duplex, flow_ctrl);
+	priv->pause.tx_pause = tx_pause;
+	priv->pause.rx_pause = rx_pause;
+	priv->pause.duplex = duplex;
+	stmmac_mac_config_flow_ctrl(priv);
 
 	if (ctrl != old_ctrl)
 		writel(ctrl, priv->ioaddr + MAC_CTRL_REG);
@@ -7994,6 +7998,12 @@ int stmmac_reinit_queues(struct net_device *dev, u8 rx_cnt, u8 tx_cnt)
 	if (priv->est && priv->est->enable)
 		return -EBUSY;
 
+	/* The pause engine is armed: the re-initialization would strand
+	 * the armed priorities.
+	 */
+	if (priv->pause.pfc_en)
+		return -EBUSY;
+
 	if (netif_running(dev))
 		stmmac_release(dev);
 
@@ -8238,7 +8248,7 @@ static int __stmmac_dvr_probe(struct device *device,
 		return -ENOMEM;
 
 	stmmac_set_ethtool_ops(ndev);
-	priv->pause_time = pause;
+	priv->pause.pause_time = pause;
 	priv->plat = plat_dat;
 	priv->ioaddr = res->addr;
 	priv->dev->base_addr = (unsigned long)res->addr;

-- 
2.47.3

