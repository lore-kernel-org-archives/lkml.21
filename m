Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818789;
	b=Rlb2eeYzdiZozaWoHs3dDqVWlZXlGALiW1IOKFi3la0JttSJP3n3wra2/50NGT3H4n1s
	 RzG+RUdlBW+KL7HnIeqy9F50p9unBDwPZKr7pwEbDqy4ZwTiBoC1zhdsadkFVUCplbeGB
	 E44ssnbadhVfmX1bo9gKxut83ykacUgfBzitXaS09UvSwxb0LBwzZulgMR819uTIl6j9B
	 bEFEWzAtGpoHvfkIlX7c5Q7L9/169vFXI4YsqjSQMGaC4S64ZQG35cd87VzEIsCte4aZe
	 P1VpJ/6jn+FMKHMXIrzUaJu1FvnQVrKT2pyVBlbJugn5etdWNHbIjml1bP4HARPXsBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=t/7g2y2lM2WYiye5wlSWN78CqAiRxewstPYWeZS2Bgw=;
	b=v1avNsNArfFyT4BFwkpWavYgan/eDNzcINvYYNpDu9fQFsotRx1/Mz1tRAURAbnHB5RY
	 ZZTavhfjurdgsJGmHrcAj0ggbPqyULKWVi46Fev4jQZjrgn/kPGFF0ufXNJpmbUv0oo2K
	 7ehuZdiV76o5Tq+zObFrj3LA3WhisV5ZC/3Bady8O+key4tFwKiaRcN5VP5a1NbjhnHxh
	 u7MBqX1DQRGGHScH6K6v5LK78LbSHUQDDkHHXzWPLxpu/frIDTriYFeblZMLSij3kNdLu
	 B3cEWftsTfPwfQLtqGqB0kn1x+rlfovqCwBxF/deLu534cABRrY+TCRqX5c4lW78LAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=OMCWUKgB;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E3C606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E3C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=OMCWUKgB
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso565833f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796818787; x=1797423587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/7g2y2lM2WYiye5wlSWN78CqAiRxewstPYWeZS2Bgw=;
        b=OMCWUKgBaObpRRF20E+jNsi+bJv56upNlndc4LUqplGTRoWqljAmLrPn9ZZUBh09Ad
         MZTJiB+NUm8gvMGO4cdKLPpRHuQjPB6UtnmQ2lcrY2frHqUhHpFZF1JmV61lV/1rj80u
         m+Kh0qTx1iAKjQ2k3pBU36oNLSYYNwl7MmSbBjhXpLycq37qJ3+foK0Sx/HDVjTlpwiA
         +DMtJlHdTDW0NK9uReu6piGH8PNukO7dE1uHnET2sv5knEmqqMOvO4B/+OlXoBfzQX1s
         p+XC19SOl1NvqXgIqyYHJXVYOb+D+zcAtCO7T1DbyDZ/dei8kyumla7c7ga0Nvmes6RD
         NRbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818787; x=1797423587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t/7g2y2lM2WYiye5wlSWN78CqAiRxewstPYWeZS2Bgw=;
        b=bf7vupALSThHTdhItmAVwcQkdv4sZIimBCDz6NQfTUa3TnWPoWbW3Q0vsGaEGCuwsJ
         CxdJybab7lTocun0ICrz8r75tdaNNVsKaV8fMuJ4HVDQBPI6p0m9BgFYTgJxsj7/KoP2
         TPEn6XMMlMNxaKTlzN67mtQDkBbp0tFz1mGkmiOiu+rI8hXJBWs60C3M0IrMwqQ1i8Uz
         hta5wdD8hyt9AAZ2R5eMJk0c2PxFVWwyOnFtcy1YoCGfv8+d126n3IA8j5B9HaLudQV+
         TQUn8aJQtPoL1eunm7jepXGIUo9WDI5db3mAxLKf1hiJGueRuS45TjMDObYzSwXL8G0N
         G0TQ==
X-Forwarded-Encrypted: i=1; AL+hErGjEXvPPYl9EQ4lPp18IiiRI05nAYqDrgGAZhznhHv9e5SFjiKK5qmHYUquakQng3RLZ4b5c5N74j5ekUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXAExZij8PSOqclwTrMhVlj0SlFoH4hddTrOdXci0Q+LJO0n8T
	dXSR5aWBuvnA9IGJP+t2DYlZORQIe8Ypz8MJwuklLEcdnSde17SUdGQEdm6fPY/hE5k=
X-Gm-Gg: AZFdTZc8Q38eWxcIBm/8JAm7reVW+rjNNhZcnAm+gFIAQoU4LWeyAzcoTbyXvztJfWH
	yaa9RWpCkz73BVqt3VZ2MrZDuHVidPalswt3RKMnAQhxkANoQgJIPyrP1LTtxJUzSh8sjW4yuYJ
	fkK33sqWHUENru+T7yMi5QbDFa5HGxC8f+0O/xuB8AAiAm84nWXyXWWExjKhvGQRaAiQuj392TB
	BNavzLc0BCB3RbCAXjorj4PY8FWxDVlc0kLaIhRW3BFkN7K+/UUM4uwV7oRtxwT2ecXrTlhhRJq
	0+/gJ3htb3/wwmeD2Fdr4we2af2kaSanBNzZvfFzrDVQEK80JoSOBTkpAVO+dv0CEHnsgFPwE87
	f8WMsOZMwDLEjZLYGpz5fJwNsLbUihpWYndplqra2VnlQLuJBuOct7Se4eUyJrDeF/mWmyrBzKJ
	bcyBokooE8jLesqpiGIPZCPAcksxD1vQySI3ugYD3bkyXY7e3FGQAJYM/MnpNvpxhKMlaxBtSfO
	kX2l1J3vMt2hSWwCfMqrXVuOSp8b8vEoJROnPnRIrEz7KumBBrMVnujO3naZraN0w7dsUWZywuu
	tLoqIJ0bI2ir3fIwYjwT0vZ7G38ykYKLehTWZ6DAfWUCS8/Opm/UtAVw92smEm+lyNI07dnAPR/
	tilcI+RiMnrwhMIpcsU07DVXUlscEW47fxHz5UTcm1z/Z8zf43cCduu7yd8WiOIPfiXmmqbhSKr
	85K7dKgJ4OqVz6bQ==
X-Received: by 2002:a05:6000:1847:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4e0496ea9b4mr4932353f8f.27.1796818787039;
        Wed, 09 Dec 2026 04:19:47 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm436587f8f.15.2026.12.09.04.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:19:46 -0800 (PST)
From: Daniel Thompson <daniel@riscstar.com>
Date: Wed, 09 Dec 2026 12:18:06 +0000
Subject: [PATCH net-next 1/8] net: stmmac: reset priority when a VLAN flow
 is deleted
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
Message-Id: <20261209-stmmac-xgmac3-dcbnl-v1-1-f3b1ba984b65@riscstar.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4772; i=daniel@riscstar.com;
 h=from:subject:message-id; bh=WCIwqQvR9wdcNH6lTN7Rkf8imOStIj0E/sS1IE4Fy5M=;
 b=owEBbQKS/ZANAwAKAXzjJV0594ihAcsmYgBrGUcMQtgXdJLL+E7dDu4fuMvWkq1IWAbOE15mV
 etRQf3uwBSJAjMEAAEKAB0WIQQvNUFTUPeVarpwrPB84yVdOfeIoQUCaxlHDAAKCRB84yVdOfeI
 oVWOD/41I0j2FUFawPqvYMyD6Kk58KPvdIYT73r1abkShpvwo3ufFgHt4WnG5TkWA+5477c+Ck7
 w6HGZk4JUjigPliLAHgoSawm5DuCoApgZrqgY84JDbCaOKxR4HwUhVN5xjsMlm5QDimoLJOOu+O
 uefPUBEaM6E2kd0LKGZDY/FRlQppdTDgIZm5VEDWo6gSaEJopCbDS2It1++tJRTaK+PQA4IoaIg
 ThX2AF6Gpmqld7G5wX6sLsKw3LfVhuGVVWtDx2JLSqpqGaJr67yq8q7gbv6GRg2q43gsHHzn+p2
 y2YydPEM6yUWMKLL6EN5pG+QbDy3ZXjC9vevzLqgYD6VMs/N1wz3RDx2LWcsYlFslncO1D+wn71
 ICjyjc1IGdjpB0aA70DkxKDP4LJWGqxBcxY1c0waWXhS+ZdcNwVT+ESiS7+qqHseg+YluB7ChMN
 CGGOwTO/F3OKZTK/k9nq/x/TCv4XMI5CC1C7fQcC1Qj79nU6OXW7uTrw+KmXTQK8njK4uX4th6n
 TczIFbO3/bEQYv6vTF0YUfcpZ7cAnUXVi13EorTj9I3O4O1rsLqt/ang6JjByZRUjSuzMUXQfN0
 KimWG4t0etHk4R4aPNPg+e8CYxxo2Sik0V+L60QJm9Bk5EaYEE3P57TV80uu0OfLwtg5fKxYFBA
 upAL+wvcpbwRKSQ==
X-Developer-Key: i=daniel@riscstar.com; a=openpgp;
 fpr=E38BE19861669213F6E2661AA8A4E3BC5B7B28BE

Currently, when a VLAN flow is deleted, tc_update_vlan_prio() rebuilds
the per-queue priority masks from the platform configuration and the
remaining filters, then reprograms the queues to the hardware. However,
if no fitlering is set up in the platform data, then this has no actual
effect on the filters programmed to the hardware because the hwif does
not offer any interface to deconfigure a priority (writing zero to a queue
is a nop).

To resolve this we must first extend stmmac_rx_queue_prio() to allow a
priority to be removed from *all* queues. With this in place we can update
tc_update_vlan_prio() to revert any unclaimed priorities back to the
reset state.

Fixes: edf10f5c2513 ("net: stmmac: rebuild VLAN priority steering when filters change")
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
---
 drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c   |  7 +++++++
 drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c |  7 +++++++
 drivers/net/ethernet/stmicro/stmmac/hwif.h          |  4 ++++
 drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c     | 12 ++++++++----
 4 files changed, 26 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
index efbe2ec4c213f35b5b1f7516458c46f926863cc5..824d60040700f22a010ba80c6bf9b86fe9dfa628 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwmac4_core.c
@@ -122,6 +122,13 @@ static void dwmac4_rx_queue_priority(struct mac_device_info *hw,
 	ctrl2 &= ~clear_mask;
 	ctrl3 &= ~clear_mask;
 
+	if (queue == STMMAC_RX_QUEUE_NONE) {
+		/* Route the priorities to no queue at all */
+		writel(ctrl2, ioaddr + GMAC_RXQ_CTRL2);
+		writel(ctrl3, ioaddr + GMAC_RXQ_CTRL3);
+		return;
+	}
+
 	/* First assign new priorities to a queue, then
 	 * clear them from others queues
 	 */
diff --git a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
index d5bcbd6dfadf00282bd61d819828e3e45f64ed86..d87943ca40505b8e817e08d066b5eaa81baaf05c 100644
--- a/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
+++ b/drivers/net/ethernet/stmicro/stmmac/dwxgmac2_core.c
@@ -116,6 +116,13 @@ static void dwxgmac2_rx_queue_prio(struct mac_device_info *hw, u32 prio,
 	ctrl2 &= ~clear_mask;
 	ctrl3 &= ~clear_mask;
 
+	if (queue == STMMAC_RX_QUEUE_NONE) {
+		/* Route the priorities to no queue at all */
+		writel(ctrl2, ioaddr + XGMAC_RXQ_CTRL2);
+		writel(ctrl3, ioaddr + XGMAC_RXQ_CTRL3);
+		return;
+	}
+
 	/* First assign new priorities to a queue, then
 	 * clear them from others queues
 	 */
diff --git a/drivers/net/ethernet/stmicro/stmmac/hwif.h b/drivers/net/ethernet/stmicro/stmmac/hwif.h
index 6895ae21f91882f8670668631e1a8dd51fd71dbb..f2d3c54aa7a071d5745ef9ec999aa219087a1925 100644
--- a/drivers/net/ethernet/stmicro/stmmac/hwif.h
+++ b/drivers/net/ethernet/stmicro/stmmac/hwif.h
@@ -310,6 +310,10 @@ enum stmmac_lpi_mode {
 };
 
 /* Helpers to program the MAC core */
+
+/* Route the priorities to no RX queue at all */
+#define STMMAC_RX_QUEUE_NONE MTL_MAX_RX_QUEUES
+
 struct stmmac_ops {
 	/* Initialise any PCS instances */
 	int (*pcs_init)(struct stmmac_priv *priv);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
index 5df6ef1dd4389de7d8528e4ad3e9108aa88cadf1..1189d3132f4dc49c28206057628040f839eca90a 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_tc.c
@@ -686,6 +686,7 @@ static struct stmmac_rfs_entry *tc_find_rfs(struct stmmac_priv *priv,
 
 static void tc_update_vlan_prio(struct stmmac_priv *priv, u8 prio)
 {
+	u32 unclaimed = GENMASK(VLAN_PRIO_FULL_MASK, 0);
 	u8 prios[MTL_MAX_RX_QUEUES] = {};
 	struct stmmac_rfs_entry *entry;
 	unsigned int queue, i;
@@ -714,13 +715,16 @@ static void tc_update_vlan_prio(struct stmmac_priv *priv, u8 prio)
 		prios[entry->tc] |= entry->vlan_prio;
 	}
 
-	/* Install the new assignment before clearing the previous queue. */
+	/* Track unclaimed priorities */
 	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
-		if (prios[queue] & prio)
-			stmmac_rx_queue_prio(priv, priv->hw, prios[queue], queue);
+		unclaimed &= ~prios[queue];
+
+	/* Update the hardware */
 	for (queue = 0; queue < priv->plat->rx_queues_to_use; queue++)
-		if (!(prios[queue] & prio))
+		if (prios[queue] & prio)
 			stmmac_rx_queue_prio(priv, priv->hw, prios[queue], queue);
+	if (unclaimed & prio)
+		stmmac_rx_queue_prio(priv, priv->hw, unclaimed, STMMAC_RX_QUEUE_NONE);
 }
 
 static int tc_add_vlan_flow(struct stmmac_priv *priv,

-- 
2.47.3

