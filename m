Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818790;
	b=GCPVeOEsHgCe2sx7hucShtH6dQT3WRv60qvYdWLKk97JNVw48jfh1oYaH/5VKCohKsx7
	 F1SMERHEs+yi1KLCvvog0jRnuWmLA7s0rlHPa4AQA3+6HpeWEkSVAnYIFT1g4oqZWP5Q7
	 6anVqr5UTgNHc+KURMj6ZHmKES3wHZDjpw4otZ0h8bTQFs5a0OB490DP5ErpHojcq0y7m
	 rdEd9fwMC/NZMjazcWWhhzl3bGvf4Ku9kvXj1afrMxn1eQK7VXiZs71tLpqYFqUeNYQTH
	 u5CCaY4r8JlqQFsbra1WltH5GdIz/6BdDJJD1mLM0+KC7XmcLnm16siRvZ7+C/ymieQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=TWeJTpXyAP/fRHKIvGXMCj5an+4HdBteq1KpzW07Vlg=;
	b=FcZCdww8UoZpOhkSHx30dmrr9YGtKEiHHxlSWJ31GKDs7hcE/AkkAjI85UDQwI1Bucr1
	 AiAcus9UQaFcZ1G6xecjvLopIgE1IjLEECtpUwD/EfM2CvbW1rcUcMKBHVHnPhg6PGXF7
	 JbUPJ7ncy3VDO4yEIxG5Od0Tudf7Yh1lksAx4kcGDVxz5St85uBWUNPitRO/0lkK3vWjS
	 4lcb26uvye7/gZfZfPTQwZrt0FpIK7YY3YTUNaOyVVwxqEQzE5pb7biRqczM59pganaG0
	 m3P4eYdqb74RzYkhJsVD4t49kzNYlIvERbjeuq9ZXoRTAfuGymXW4wpU+aNSBt0RVCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="K/yAuZ7d";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC036606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC036606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=K/yAuZ7d
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso591246f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818788; x=1797423588; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWeJTpXyAP/fRHKIvGXMCj5an+4HdBteq1KpzW07Vlg=;
        b=K/yAuZ7dMMYDcj6TcW4D8s7uTK5KU82rEMJTaKB6FpTyZ4mUauYQsdy6Y7qcUx8EfR
         PvV7Ldu0Q2rkewwqGlWxxayDQnFSIaG/B94kJHGsAv4GIoFwsSo6708IR9I2BLRBsugh
         0ROXlpV+AvD6yAWLim2JD/rJqjU1zuvr8XSs3y9ky62LgpuAZO5z2feKZI8hICejXbZN
         c2xAOT9ok1yWMGI0sakzk2MWWIM+0XQz9Rc1nwViHtiwP20KaaXBgltKrflASdIEECzO
         5KhldUKEqbkzn52Jo9Jieo56tRRQOXSuaPoAMvoknTEgmHMxe4FZ4lMRmgEaEwS8oHzN
         Vjhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818788; x=1797423588;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWeJTpXyAP/fRHKIvGXMCj5an+4HdBteq1KpzW07Vlg=;
        b=kMTuL2PYyAqVB+yMHrpg8HzAvapB7ez5Kaby0eqq1s/mP/1YvUcC1hA6FDFtJM1xHB
         IZq20b19UiCoTNDaYaxJmlXyp5FPMQgRfwHN2NzJ8QSXx0atGON3XBnzonO7UPXnSbH9
         zyv188iuL6hjQFz7zleuW+5zomoXmbTn1/rO/GDuXgAvV4vOyv7qCPuFH1Z/rwu0wKtR
         L4h6oxSps68lwqEq8GcJ8jNxIUyxLgWTVbMiAzFN9syXR4ZtbOdUC+TqlazHet7aNAQp
         3DVk7/QjsoJbBfpLxARGPnNstqxEELlClHyPZTNexy0hINy0ZUDYFEGHcfPk+fIElrZ5
         N1og==
X-Forwarded-Encrypted: i=1; AL+hErEO0Cvvely+Q1Lu4U9Jib5EZHZpU89VrfvjI/RQmd4N7yRS2ZDpE5CASPoaBGPHNc00uQtk7qWfzS+eIK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxKhxoE+h9hiXTfrstRRwKD7mXGPckhfVLxkXMZBO0HUbKuwlH
	XhY1YCQUTM3HiKuTgSZ3xHC1taD4ir8wXk70E7ULVqdO3zTIDa2EsmsS/ZC33nMmVBo=
X-Gm-Gg: AZFdTZeI/PNeg+YQoqkQ8kfGA5Wo93cB8ugS8IxZj/WXSLrzm3xG1RighxlKcgT9RlB
	9IejQdjBNiYH8t0zZkSMHyqApTCB88ujQvPvveI8F0ZHjeZZdQVUop4tho2bUzChNqsDJRuuNxI
	ezDl70umRoIsCGIwdMf4wtdlPEbpU/OqUYijLgpQYsyAbCo0RwU8kPSyWBLsN8nOV23IWwBHYMD
	Z+QHZXQobTVrfTAPW8C/m7LW7ZL6w1rr/6ytqqBnjJ2NLjMdryodq+27zO3j+E1R9mY+1vpWSj5
	MZcEMhpTtcIj6cmHPZa94SMkzowCnsHsi+0t4jJnw+rldXTF2wizEVaRVVnoXIVZfl2Ra5aLImH
	g/Ow6I+45HESewTJSEybKfGFALXlbJBUTu0POg8hu4wcbEbJGaJelZfz3ZG/d1rmdbKO5jAZ2EK
	aYJkz+nUHWuDNJ2z6l+LzbqBHW87+dos52YTUASimLz8GAxbhIWURw+EXB0hyn5o2VmaJ0rPaam
	2s034OdYBAEDUrm9/ZvTbpuJQhMEjIXzCbyx8Wel2C/x0MwMs7SS96zm6t9UIOwKm1muMxT3HgO
	dKwwJ18rmyHZ4rMYDH9Daq+St3qgwQXVJ8WNdTPZVr9XgACCLD15p1g3VnSuXb7OfN1aWSaKFOw
	kGXMn5fxe79eZ1Dt1+LmxRqxUSfllzzls/PZTsJqsNxzTee49jpLOzM7HLnErSUiPijD5Fg8f0L
	WVL0dAIkIBXk9xPb45uLKSegPhbE8GeYJg0W4=
X-Received: by 2002:a5d:5888:0:b0:48d:f4ea:49c9 with SMTP id ffacd0b85a97d-4e04d62710amr4496913f8f.54.1796818788118;
        Wed, 09 Dec 2026 04:19:48 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:47 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:07 +0000
Subject: [PATCH net-next 2/8] net: stmmac: reapply the VLAN flow filters
 during open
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
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-2-f3b1ba984b65@riscstar.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=6758; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=+4ggGuVshLy6JR4/o1jk+3SpNKyBF0Su1bYzhUlIWW4=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUcXFg/ZyCDdviFiD8/yzFN4DQbzly4yVJclz
 wp96HB14fOJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHFwAKCRB84yVdOfeI
 oclHD/4ysYERP5aRnjw2WUwxGgkpJmSqp/Y4TidboGxl/sSuozVzppE7dOo74sB6bKWWfVzcamR
 3NyRedIrdyv+v22nzC+MkPiKeqoqQm4FTFZNa249eE9sF+eZ+rR8Hqe0AB4pJ/L8LMo9TYSwn3A
 NlwkiWexIU3bmmdrE1bOWD2gsrJDWP7H7sC6VtdkWUshM58bkHlh63D8B2LzGzAJVRj+LlcYVEa
 vMf3MZj6ltZyY+bsU27SVtTaY5MWazTUjjbMYP2T90BfWtdLLnBdOxGGSUXg9EJzCJbfD2vtVoP
 hNEeAnvLSFzbg9Mk5ZwTqBqUcyoSqrynuESljP1VcVE5OScDMOFSW3eYE7yu79ZksWlF6T+17Dc
 8fcwyEjl2gFeafBeNjsmHd+1dpyK21wABlwxMoC9mAyTLB8Y4mfS7aVl8rIPr8yTD302aMOjYWb
 HajdDDDO6jzJmyaIUM8H2ozVI759mkVkrX48i+V+o15YCUI6Mnmor29eOC/TpLwZ9fuqcfaEIXR
 22qFhPLFlLllIjjkq+192J+4JES/3L9XG1kTleBgL4ALXBe1KtWYZ3O68lvTKKoT8N8mPWhNYKf
 PkPwrlG5s8J81eYNKZT5tI+wF3HTqxkhy3N/269dqacdZqaPLW8lqdXBMKNK2syDblo5Aqt05sb
 ajGTCsWtcz78KPA==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Currently the VLAN flow filters are de-configured during the "DMA" reset
(which impacts MAC, MTL and DMA) in the open sequence. The state is
carefully managed by the tc logic so fix this by moving logic from
tc_update_vlan_prio() into the existing stmmac_mac_config_rx_queues_prio()
ensuring the cached state is applied correctly whenever we program the
VLAN flow filters.

Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      |  2 ++
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 35 +++++++++++++++++------
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c   | 31 +++-----------------
 3 files changed, 32 insertions(+), 36 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index fcc395321816fd7b8c9788dc53e066ea4f2e86c8..74949f34c2ab51ef005699cb4ada733071341353 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -447,11 +447,13 @@ static inline bool stmmac_xdp_is_enabled(struct stmmac_priv *priv)
 }
 
 void stmmac_configure_cbs(struct stmmac_priv *priv);
+void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio);
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_disable_tx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_tx_queue(struct stmmac_priv *priv, u32 queue);
 int stmmac_xsk_wakeup(struct net_device *dev, u32 queue, u32 flags);
+void stmmac_tc_update_vlan_prios(struct stmmac_priv *priv, u8 prios[MTL_MAX_RX_QUEUES]);
 struct timespec64 stmmac_calc_tas_basetime(ktime_t old_base_time,
 					   ktime_t current_time,
 					   u64 cycle_time);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 15a3fa41879c230538aa50aff62374b84733c0a3..41cfcbed3ebf793a5f9c9f23f773e34dd16b2b3d 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -3590,21 +3590,38 @@ static void stmmac_rx_queue_dma_chan_map(struct stmmac_priv *priv)
 /**
  *  stmmac_mac_config_rx_queues_prio - Configure RX Queue priority
  *  @priv: driver private structure
- *  Description: It is used for configuring the RX Queue Priority
+ *  @prio_mask: priorities that require rewriting to the hardware (-1 for all)
+ *  Description: It is used for configuring the RX Queue Priority.
  */
-static void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv)
+void stmmac_mac_config_rx_queues_prio(struct stmmac_priv *priv, u32 prio_mask)
 {
-	u8 rx_queues_count = priv->plat->rx_queues_to_use;
-	u8 queue;
-	u32 prio;
+	u32 unclaimed = GENMASK(IEEE_8021Q_MAX_PRIORITIES - 1, 0);
+	u8 prios[MTL_MAX_RX_QUEUES] = {};
+	unsigned int queue, i;
 
-	for (queue = 0; queue < rx_queues_count; queue++) {
+	/* Restore platform assignments with the same precedence as setup. */
+	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++) {
 		if (!priv->plat->rx_queues_cfg[queue].use_prio)
 			continue;
 
-		prio = priv->plat->rx_queues_cfg[queue].prio;
-		stmmac_rx_queue_prio(priv, priv->hw, prio, queue);
+		prios[queue] = priv->plat->rx_queues_cfg[queue].prio;
+		for (i = 0; i < queue; i++)
+			prios[i] &= ~prios[queue];
 	}
+
+	/* Apply any vlan flow priorities */
+	stmmac_tc_update_vlan_prios(priv, prios);
+
+	/* Track unclaimed priorities */
+	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
+		unclaimed &= ~prios[queue];
+
+	/* Update hardware */
+	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
+		if (prios[queue] & prio_mask)
+			stmmac_rx_queue_prio(priv, priv->hw, prios[queue], queue);
+	if (unclaimed & prio_mask)
+		stmmac_rx_queue_prio(priv, priv->hw, unclaimed, STMMAC_RX_QUEUE_NONE);
 }
 
 /**
@@ -3693,7 +3710,7 @@ static void stmmac_mtl_configuration(struct stmmac_priv *priv)
 
 	/* Set RX priorities */
 	if (rx_queues_count > 1)
-		stmmac_mac_config_rx_queues_prio(priv);
+		stmmac_mac_config_rx_queues_prio(priv, -1);
 
 	/* Set TX priorities */
 	if (tx_queues_count > 1)
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
index 1189d3132f4dc49c28206057628040f839eca90a..d498488bc87989e33c82ced329a1958daef6c468 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
@@ -684,22 +684,10 @@ static struct stmmac_rfs_entry *tc_find_rfs(struct stmmac_priv *priv,
 
 #define VLAN_PRIO_FULL_MASK (0x07)
 
-static void tc_update_vlan_prio(struct stmmac_priv *priv, u8 prio)
+void stmmac_tc_update_vlan_prios(struct stmmac_priv *priv, u8 prios[MTL_MAX_RX_QUEUES])
 {
-	u32 unclaimed = GENMASK(VLAN_PRIO_FULL_MASK, 0);
-	u8 prios[MTL_MAX_RX_QUEUES] = {};
 	struct stmmac_rfs_entry *entry;
-	unsigned int queue, i;
-
-	/* Restore platform assignments with the same precedence as setup. */
-	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++) {
-		if (!priv->plat->rx_queues_cfg[queue].use_prio)
-			continue;
-
-		prios[queue] = priv->plat->rx_queues_cfg[queue].prio;
-		for (i = 0; i < queue; i++)
-			prios[i] &= ~prios[queue];
-	}
+	unsigned int queue;
 
 	/*
 	 * Flower installs a replacement before destroying the old cookie.
@@ -714,17 +702,6 @@ static void tc_update_vlan_prio(struct stmmac_priv *priv, u8 prio)
 			prios[queue] &= ~entry->vlan_prio;
 		prios[entry->tc] |= entry->vlan_prio;
 	}
-
-	/* Track unclaimed priorities */
-	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
-		unclaimed &= ~prios[queue];
-
-	/* Update the hardware */
-	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
-		if (prios[queue] & prio)
-			stmmac_rx_queue_prio(priv, priv->hw, prios[queue], queue);
-	if (unclaimed & prio)
-		stmmac_rx_queue_prio(priv, priv->hw, unclaimed, STMMAC_RX_QUEUE_NONE);
 }
 
 static int tc_add_vlan_flow(struct stmmac_priv *priv,
@@ -780,7 +757,7 @@ static int tc_add_vlan_flow(struct stmmac_priv *priv,
 		entry->type = STMMAC_RFS_T_VLAN;
 		entry->vlan_prio = prio;
 		list_add_tail(&entry->vlan_node, &priv->vlan_prio);
-		tc_update_vlan_prio(priv, entry->vlan_prio);
+		stmmac_mac_config_rx_queues_prio(priv, entry->vlan_prio);
 	}
 
 	return 0;
@@ -801,7 +778,7 @@ static int tc_del_vlan_flow(struct stmmac_priv *priv,
 	entry->type = 0;
 
 	priv->rfs_entries_cnt[STMMAC_RFS_T_VLAN]--;
-	tc_update_vlan_prio(priv, entry->vlan_prio);
+	stmmac_mac_config_rx_queues_prio(priv, entry->vlan_prio);
 
 	return 0;
 }

-- 
2.47.3

