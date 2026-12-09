Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818794;
	b=CKFVii/jZT2f2wFyZ8JPuoc5719fffQHAFhk1Eox3tYcmPRn8UXdQfcSxdi+P5m5bcEe
	 jHgIOd6ldro5Ehnzayodtj1ksqsy0qhU5oVIFnJ0zhX5fGx2hGyDkOULQUv4rsl/Qh7zM
	 4eESDaHWEfB+pzPzvUrW+7Bl0wRZikmGKNkRSKshO2GzR+gn2z6Bi7NQt9TLYnjtVT650
	 CG0iUucNcgXVc3WEqOT5kTQhZKdJKmusQ9uJ20PWpUPYuoew/zERsxUyWZdEmfglo9bCB
	 5xg7Vx/49ca2O9EAw2/xBRijDSMiN4mFq1VPpnZKgUvfa0soApcvV3YyI48x08iVYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=42pTTLTS/K6q3IeFbjeZedlsKDCIU+riAPz4CaQy6qU=;
	b=ntFZidaIgGLPOSbv34i8g/Bzzu0wdwYz91LglVk/kXUkT+5PXX8ekoCzP5DCwr3EsWrn
	 3rBZtBEQCovp/63nluuJutV01Nz0Fnc5t1Sm5ywXAPP5Xm4zm9UGcU5/JssucqcKFZz6J
	 cUQZRrXbqdgw9bwnJbRBfNeSTOyWBtVCU35rXhsWHtZVN2vNAljugRiQhV0LRQwgWR3jO
	 J5qoww2DsOqLUYap7jpX20yeBWSj2txWRCbVD/28vgNYz27R5vw3q4SiFrAwhu5K1d3zB
	 wd0pYg2viMf2gvNfuQmfucMGRHIxJYWAZFJauzLCk/Gz4drpcVzQbHlw0VSAy9zJaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=qLIvaYqt;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBEF606A6AC
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBEF606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=qLIvaYqt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so3779605e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818792; x=1797423592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=42pTTLTS/K6q3IeFbjeZedlsKDCIU+riAPz4CaQy6qU=;
        b=qLIvaYqtd55+IbGHT70TIraq9pclS329/2mTSftrtVve1Z09PO+5Aaub6/RYm9riSH
         RXWKj2JSxOjRt4Dpz0U3/aoTTTI4psY+BwhLCM8iFoAc7QngTFbvdMP3IutbxXHaQE8n
         2SVPF0ugduXEp81AQnUIt37/i4iv+TJ3/Ey+Mrd/i7jY/OKrPrHxyP7qmycUGnGEm+3x
         svEJtL5ggKCfNiRLxZUSNbwu1SRzgzlOEGnkYi8zkGbpZpHdlbZOCx0yKTXHNoxUgdR6
         y5E/n1CuEogTbswBIHo76zNc5RiYHpiLvlEIL4jJS1faz7UU3OQdziwQrpNF9YlS294z
         NMEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818792; x=1797423592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42pTTLTS/K6q3IeFbjeZedlsKDCIU+riAPz4CaQy6qU=;
        b=RBrQn3L/q+zrYg67tvsTpyDJ8xAhT6XnFnqSmKXufRKH1sU2gQq0EmYnJXMzerHpQ5
         IqG8Zpkp7BY3kWwobMoXUwNkr/6agH7vJwNIioF0xQD62xn7besG/UllLU6xiX2CpFOe
         u4rHEmb9q0oMWZCcTsORX9E5do2DnfXt11mD8iaIL4ofIp5D/Vevldb0S184e2HpK6wS
         lMatPLdItKbMxuRIuIUj5AFHU7LqmA0xBQ/K/wXPmpw7HHAmeV+Ac1LYiiJ+fY8UB4sA
         x69CVzY+2oj8GEynFWeizUHFQQwJUAPBtpgeqnSa75aCNmN0YigGrgVgnyb7NXFmv7EL
         U4xQ==
X-Forwarded-Encrypted: i=1; AL+hErH+eDO4lwiO3CoF9TF+a+ItWnYsnAYyIR/u7TkqZyurPDhsyUtxbFKc/ieL0viIhs6J6lX3SfRctlm8eTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8iHHCJaXfJHZlh8ohT3ktK4obGVKlVT1BQKNFzDrpWYmzMxzpA
	NrjNAjJuCEuvNdY9kgfLkUWdgwnDSAnkbRcQscIkQTOjCj9lpNUqEuA6/qrnxAMRiN0=
X-Gm-Gg: AZFdTZcb0NJdaF2i7LTclhW/dQ13oZfTZyV6gNBt+ViT6WWethVd8h7zIcj2UjeXeCl
	7EY2/rrfxncRIgzPiAhr/elpkIzQlvUzv4Ooh7AmwWhSz16bAmVKPKp95Xa6Q/7b3Pu5cT1lh25
	6zXbqS6rnNavUvZsxZT7/8onEhzkBqIjWFetxXrIDwGpy5Sl2Racx1pk6kJ1J59A2JwMdl7NXpQ
	CjcgcEx2WLwIYpI1Q/x8yZG37/iE9NdqqZ6tkv1KbMAYwtcpTn1kuO623dNzP9aheSq/TSTEq+R
	7CANXT0jxGn/KTrQrxtDKNmlifMxfN4LytMhIRirtkZqTfTyd7K0zUL3cgM0wNglq9chER6FsH2
	OMvBUcMMP809nEPlEZaTOsrPuEA71q86rFSQ0ttTwGa005uuIBLakbJSvJ2a49IoDeWZ/VdkyVs
	R3IJrBoGJZq4hz4bWQcLVCXVkqZBQrdX+4M4ceYi9zhUiHc2TvSSXC9Cfyh3sWbJNz5COEJYSpr
	wkA0v0Bt20qX/9zH+5yH5DeqsJmVS4HFjhxcO0W3QwUC2Jj1+AtY+InBvt12O7VvjN5EzCvnovz
	qOur7gKeXZkOpIGCkuA91uJf0x0chEW8AvuG2AnIXQhF3YrX4GMIJ0ozfIiDqFkHzOLkGHiXU6T
	VWPRxKKcUKRgZqVjzHPBGCGhfX+H/6TYPq2DcDNAlhu/m5gdPYoGSfjgJfei2B8QLHXvDh+04B+
	OPL7SEt4xhoDhdmA==
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id 5b1f17b1804b1-4bc0ed3e106mr56159275e9.35.1796818792102;
        Wed, 09 Dec 2026 04:19:52 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:51 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:10 +0000
Subject: [PATCH net-next 5/8] net: stmmac: add TSA ETS support to dcbnl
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
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-5-f3b1ba984b65@riscstar.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6100; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=2geJw9pryb1ZMoEWHC6ySv86OuOkWjAYURXRR8ALfQ8=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUc1xjtBqt0ynotG+9u1odAxijbDIDnxpxEzZ
 6YC29ZPb/iJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHNQAKCRB84yVdOfeI
 oSeYD/4s9EM34/cknpLEcrxC/a7QC5Y80wt1+RMRVKF4cVPnO0IAQrx0x2innlDdItbDuatmlc2
 Y5ZQav8lxtWeGHKP+3EnsxK7nnGI7j0mec2LnhWdOngR3SIEmRhBCXNnwCVFxGXIEObtYSxQlGv
 a5MGtWJLlBBdSRv/0rr+RsiFzETV0qZ9JdS1tSVZbGw78fpxWavEvIzZHdaj5se7ClGCUOkPXfz
 9yki/tjYtrBRiYCg9Ik6DMtpY8CFY0/CR3GE9FtyQGa73+5bW6rqlbOsgH1Lyac2Mi44rVFTa8x
 UKaa55NkE7MMaILsp3Wtka8qaAdrtYj4fzm1QWy2q5xkrCKVa1fUzLz6XtnJisiOdpuVB9QHTob
 Oda85JEtMlm9e9vKqionDbIxFHKn+0NwMUcYwoDWKek8IUWavgPqW5Ke/VvRbKUT/UgOmiX9k0V
 UwCs5dB6VIGvxHRyc4H+OdlIxk5crPWVN2mxIuYge1IwQgcIgneOBNAHZwjDi8yQ3vHRLfpAto2
 39VUbatu9ptpKSJ3kYMtIImFM1NnJabJwWk3AUwI+uauB82x0kODud3Mhkd0KxkBO2VA/5qSKTv
 OxDxfITj+ibep5WJ7JoFhlqeQS18uQSYSYgy5GNPrXG/ZoOdRJX/msco+e0z0gU98gWbGoY7inY
 ThT+0ek4xsffXTA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Currentl, dcbnl::ieee_setets() only supports IEEE_8021QAZ_TSA_STRICT.
Add support (and sanity checks) for IEEE_8021QAZ_TSA_ETS.

This patch does not support mixing strict and ETS classes. Supporting
mixed classes requires changes to the hwif so it will be tackled in a
later patch.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  2 +
 drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c  | 48 +++++++++++++++++++++--
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 10 ++++-
 3 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index c04076930270905dd1408f5a1f96453a842d8075..9f351f61e7f646c605509b58913e407ca8561f06 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -458,6 +458,7 @@ u8 stmmac_dcb_num_tc(const u8 *prio_tc);
 void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc);
 bool stmmac_dcb_ets_configured(const u8 *prio_tc);
 int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue);
+void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv);
 #else
 static inline void stmmac_dcb_register(struct stmmac_priv *priv) { }
 static inline void stmmac_dcb_update_netdev(struct stmmac_priv *priv) { }
@@ -466,6 +467,7 @@ static inline void stmmac_dcb_invalidate_prio_tc(u8 *prio_tc) { }
 static inline bool stmmac_dcb_ets_configured(const u8 *prio_tc) { return false; }
 static inline int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv,
 					    unsigned int queue) { return -1; }
+static inline void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv) { }
 #endif
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_rx_queue(struct stmmac_priv *priv, u32 queue);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
index 24d6d7e8cb544a21b522f662b0d0fcd561d6a1f5..b877f38c10df6823c7ffc0fe776f9de8d16f07e6 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_dcb.c
@@ -64,6 +64,20 @@ int stmmac_dcb_lookup_tx_prio(struct stmmac_priv *priv, unsigned int queue)
 	return prio;
 }
 
+void stmmac_dcb_program_ets_weights(struct stmmac_priv *priv)
+{
+	u8 num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
+	int i;
+
+	for (i = 0; i < num_tc; i++) {
+		u8 bw = priv->dcbnl_settings.tc_tx_bw[i];
+
+		if (priv->dcbnl_settings.tc_tsa[i] != IEEE_8021QAZ_TSA_ETS)
+			continue;
+
+		stmmac_set_mtl_tx_queue_weight(priv, priv->hw, bw, i);
+	}
+}
 void stmmac_dcb_update_netdev(struct stmmac_priv *priv)
 {
 	struct net_device *ndev = priv->dev;
@@ -95,7 +109,9 @@ static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
 	struct stmmac_priv *priv = netdev_priv(ndev);
 	unsigned int old_real_num_tx_queues;
 	struct ieee_ets old_settings;
+	unsigned int ets_tc_count = 0;
 	int old_num_tc;
+	int budget = 0;
 	int num_tc;
 	int err;
 	int i;
@@ -124,10 +140,34 @@ static int stmmac_ieee_setets(struct net_device *ndev, struct ieee_ets *ets)
 			 priv->plat->rx_queues_to_use))
 		return -EINVAL;
 
-	/* For now, only strict prioritization is supported */
 	for (i = 0; i < num_tc; i++)
-		if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_STRICT)
+		if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_STRICT &&
+		    ets->tc_tsa[i] != IEEE_8021QAZ_TSA_ETS)
+			return -EOPNOTSUPP;
+
+	/* Sanity check the bandwidth budgets for the ETS class */
+	for (i = 0; i < num_tc; i++) {
+		if (ets->tc_tsa[i] != IEEE_8021QAZ_TSA_ETS)
+			continue;
+
+		if (!ets->tc_tx_bw[i])
+			return -EINVAL;
+
+		ets_tc_count++;
+		budget += ets->tc_tx_bw[i];
+	}
+
+	if (ets_tc_count) {
+		if (num_tc < 2)
+			return -EINVAL;
+
+		if (budget > 100)
+			return -EINVAL;
+
+		/* At present, we cannot mix strict and ETS classes */
+		if (ets_tc_count != num_tc)
 			return -EOPNOTSUPP;
+	}
 
 	/* Save the previous configuration for the unwind */
 	old_settings = priv->dcbnl_settings;
@@ -181,8 +221,10 @@ static int stmmac_ieee_getets(struct net_device *ndev, struct ieee_ets *ets)
 	num_tc = stmmac_dcb_num_tc(priv->dcbnl_settings.prio_tc);
 
 	for (i = 0; i < IEEE_8021QAZ_MAX_TCS; i++) {
-		if (i < num_tc)
+		if (i < num_tc) {
 			ets->tc_tsa[i] = priv->dcbnl_settings.tc_tsa[i];
+			ets->tc_tx_bw[i] = priv->dcbnl_settings.tc_tx_bw[i];
+		}
 		ets->prio_tc[i] = priv->dcbnl_settings.prio_tc[i];
 	}
 
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 7e92283a87e78029c9a6d92bee2abb47c5a118e9..1726c352f2b79f033107ec5cf64a139c25184feb 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3538,6 +3538,11 @@ static void stmmac_set_tx_queue_weight(struct stmmac_priv *priv)
 	u32 weight;
 	u8 queue;
 
+	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc)) {
+		stmmac_dcb_program_ets_weights(priv);
+		return;
+	}
+
 	for (queue = 0; queue < tx_queues_count; queue++) {
 		weight = priv->plat->tx_queues_cfg[queue].weight;
 		stmmac_set_mtl_tx_queue_weight(priv, priv->hw, weight, queue);
@@ -3669,7 +3674,9 @@ static void stmmac_mac_init_tx_queues_prio(struct stmmac_priv *priv)
 	}
 
 	if (stmmac_dcb_ets_configured(priv->dcbnl_settings.prio_tc))
-		tx_sched_algorithm = MTL_TX_ALGORITHM_SP;
+		tx_sched_algorithm = priv->dcbnl_settings.tc_tsa[0] == IEEE_8021QAZ_TSA_ETS ?
+					     MTL_TX_ALGORITHM_WRR :
+					     MTL_TX_ALGORITHM_SP;
 	else
 		tx_sched_algorithm = priv->plat->tx_sched_algorithm;
 
@@ -3686,6 +3693,7 @@ void stmmac_mac_reinit_tx_queues_prio(struct stmmac_priv *priv)
 {
 	stmmac_mac_init_tx_queues_prio(priv);
 
+	stmmac_set_tx_queue_weight(priv);
 	stmmac_mac_config_tx_queues_prio(priv);
 	stmmac_prog_mtl_tx_algorithms(priv, priv->hw, priv->xmit_qdisc.algo);
 

-- 
2.47.3

