Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036673;
	b=QZgBeZe+hzCHl9pn6t8TIdqhZWAQoRv4dNwNXxdC7fgLMDLCpCKo+gAL2NGbdQE/VECF
	 MkenTHBJRrT57W6VChhUc9BRxIGJ9AXRTFgR7lFMs/JyAiIOFn6dm3YKYm/BpFng5y60y
	 /DqY3ELZD4WUhofRKeypwsZ0CPJCfRRc1inCvCjppIav211SlAYaJFtyYPZhyRAWaxRxn
	 IdyaSjAIzWAMRCyNrBenk8FrKPE1VHYZ4yuAZTYZHubPRAq9+JtvFZ5BXVankxSfqgdRe
	 dM7INkiD2M+bUZx93XKC3PhGFZ0PXMU8faJnIWIdP21l/3hb1YntaQK++uH7T1WbNhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=pXZWG6L93v7LzAG+eL4QjSOSmiKFme3u8iGYn78Loj4=;
	b=DOzVO5gr+J0oOhs6fAa3ECHoGRqOnXspNqcxPnNKZ9AJs4d/EnHYXihQ+0hYuQ5fSQJi
	 umC0kBzXNreDIBx6dkEek5EiW89qrti2JfqVbiEWVHKEJvJaVEAkCBlLXk+rP4m7OsDXk
	 k71yWDbAXwAm/dfxEB5GV/g7m3QHq+uFWl0Thkmw0kTbefzqPLWvBfFi8n4eny3RdbU9V
	 LBK1j+CruWLaXO21JA+CIfPvHMlD9g5f4wYYo3q2r1yUyfzc1MOn59Ovj4G+x2D2RbeJd
	 LETESR8OnN17XmzTU0kyGUoig2CoFnwyY5ADXvwAad+GfRouZoB2LEYKOgC5IYWEHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgfaSwGB;
	arc=none smtp.remote-ip=209.85.221.178
Received: from mail-vk1-f178.google.com (mail-vk1-f178.google.com [209.85.221.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E61A606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E61A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgfaSwGB
Received: by mail-vk1-f178.google.com with SMTP id 71dfb90a1353d-5eac6c5f927so4094191e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036672; x=1796641472; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pXZWG6L93v7LzAG+eL4QjSOSmiKFme3u8iGYn78Loj4=;
        b=JgfaSwGBURJnNhQDIsXUFo+/UP9L005pMgGjwo2UocVmUbZFQNK1y4Lv2rgRgi9aPN
         8Uzt055psaq8yjvNkPgyL/BJMQkKZYwpFbj4NA/C+J9HcEN5yENfSxqwQZzb81Z9ALOH
         sjP1qQpln/fGGIuM294ejj+6KmUxTfxGrArCSbBcjMZs1AcSai4h0BApgDC+FTPXRX0A
         UlyJ/txmH2lVkmBshZdOSREQjoJVOW+iGESsy0uuFDVCT1f3SzxVwyfsLM6T26O8Rnnp
         oR8Gdt9PToi+0pCdhpEYSgW4A7iShEbLi2wKsnPTu3Pylxwjz/OMVOcT4iYaujtlIRXj
         xcsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036672; x=1796641472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pXZWG6L93v7LzAG+eL4QjSOSmiKFme3u8iGYn78Loj4=;
        b=tlHYhnk1qFMCmnQuQd3uyWyp9kQ8eIxlvFbI1QR8Y5Y3LhB61DYJDt3tRooY2E6S57
         O+3aydsOIR3+gkQ7cmV+oPMp2GRFP89HLT2pHbfyFxXOIQNHaNF6HgGXtg2i9u5s5T+H
         zyH3LVdzWEhw4ulE6t33VSSTASCIubi1oHPYysYuaHl5hYoRHh/rvGabwJ2lwAPUcQJE
         dVKK/lDpRdu7P4a1L2InKo0h6Gdy0c0MTrLGL0ueqJ1OjoKup1vX7z9semkw6RF9d2pJ
         4csxjk/Y/wy/zmqG53e0U5TLCe61d0JmvOEDFJMgAEk76F3HuYb0aJJU5UMifKO+mtDp
         1etA==
X-Forwarded-Encrypted: i=1; AL+hErGu3OdBN8xeCnw7Lpnm91WMPPwRMjLVNOwCIWEIGqR0LPObpfPPTb2qgJnjwTXqrGHziFb2vhZATcoxmRw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lp0td1Jz9Zm0SIKLMqByCxxxfTovqrCw13KxuhUXQexppuehm
	GfY2kejvFs5cUowDcXv+hDBYazRnxY9dvx6cpYkHAYHHAHce7iaoHBY3xZJRX0X2
X-Gm-Gg: AZFdTZfRqigY/Ks+5/gW7ZlpiwxVTtG9k1z7Y8BgQsFZueRtR6lLJO77Gvc/oFhF8rE
	0FXQvBRs0u5thUva41Yn0CwQ6IjGCtFfnAkeUnA7A2SmJ1ZFTDkfhUqUSyU400qjjvh5EBEq+aJ
	aG3jldOf+JWPG4XHZ5mRUZI8qbfAnhKVMSbabKx1ZOCZf2xkb9g355GkA/QSKv01ppoB5Ng57rc
	H3uA9DQPVWQn1LSqtcIZquEUhLOzsJ8BAXFpBygOFngzD3wakYaNw98UMVjBG6dFwLulf/EJZGk
	kpSCGpQfKTx3D5ykEvjBOeB4PxoM4sh7/mpIbwguR7FsGDq2vHWopRsxuglbFdCJcYwbQXgjlnY
	E75fz52T6GPBblPzOiojgaE9oLkcosSwaqeJ4NIEd40HlHTt2WeX6yqotT5fUovKrzx5J+BSFZQ
	OFPQUGesFtOs3a09CKmNy8KzC5ubcfauEOHnm4qMhUrae0xrgFf10FtYJsfZfFkd+iIyBalwL+X
	AXVJjlnZ9MyDsrLh4gY3Fj8rV+7YBM8qCJGu0lx1HHiBA0LdFvAJ0SDfoRYGVsTiiBtwIAdH6W7
	4+22MFnmjQ2Hcll/J+oWzD0b1wLvkwUXShM=
X-Received: by 2002:a05:6122:62b1:b0:5ea:b04a:cefd with SMTP id 71dfb90a1353d-5ee8aea71dcmr18754006e0c.7.1796036672409;
        Mon, 30 Nov 2026 03:04:32 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:32 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:46 -0300
Subject: [PATCH net-next 4/5] net: ethernet: ti: am65-cpsw: Add PCS for
 10GBASE-R ports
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
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-4-d2a3ca4f284f@toradex.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=5726;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=sBTKx+zoPMH/xG/dB8umcxh7knGN17E8WRAQP+gC2mk=;
 b=Tf8c6cRJIDPiWhIjO2x0lmsY9ZOMeotusyWfIgDCoS7wVLwnXAXnsDYve6Rshi7QZEhlkPdNc
 MivJWor+sEUD2lwwfuVVGT2gldGHGFGeMdkzO/JUeItFIou6VfWcmap
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Leonardo Costa <leonardo.costa@toradex.com>

phylink manages SFP ports in in-band mode and takes the MAC side link
state from the PCS, so without one a 10GBASE-R port connected to an
SFP+ cage never comes up.

Add a phylink PCS for the 10GBASE-R PCS (PCSR) of the port, reporting
link up when the PCSR receive status has block lock and no high BER.
The PCSR has no interrupt, so the link state is polled.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---

Running sashiko locally, it pointed out that the
AM65_CPSW_XGMII_PCSR_RX_STATUS_REG register read in
am65_cpsw_pcsr_get_state() may need to be done twice if the
RX_BLOCK_LOCK and RX_HI_BER bits are latched.

Checking the CPSW PCSR registers on the J784S4 TRM register map, these
bits are not latched. They are marked with "R" in the "Access" column,
while a latched bit would be marked with "R/WC", such as TX_FAULT for
example, which requires a write to clear. A single readl is enough for
this case.
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 64 ++++++++++++++++++++++++++++++++
 drivers/net/ethernet/ti/am65-cpsw-nuss.h |  2 +
 2 files changed, 66 insertions(+)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index f04ed95ba2ca8..c49e3db7f5852 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -45,6 +45,7 @@
 #define AM65_CPSW_SS_BASE	0x0
 #define AM65_CPSW_SGMII_BASE	0x100
 #define AM65_CPSW_XGMII_BASE	0x2100
+#define AM65_CPSW_XGMII_PORT_OFFSET	0x100
 #define AM65_CPSW_CPSW_NU_BASE	0x20000
 #define AM65_CPSW_NU_PORTS_BASE	0x1000
 #define AM65_CPSW_NU_FRAM_BASE	0x12000
@@ -85,6 +86,10 @@
 #define AM65_CPSW_SGMII_MR_ADV_ABILITY_REG	0x018
 #define AM65_CPSW_SGMII_CONTROL_MR_AN_ENABLE	BIT(0)
 
+#define AM65_CPSW_XGMII_PCSR_RX_STATUS_REG	0x00c
+#define AM65_CPSW_XGMII_PCSR_RX_HI_BER		BIT(31)
+#define AM65_CPSW_XGMII_PCSR_RX_BLOCK_LOCK	BIT(30)
+
 #define AM65_CPSW_CTL_VLAN_AWARE		BIT(1)
 #define AM65_CPSW_CTL_P0_ENABLE			BIT(2)
 #define AM65_CPSW_CTL_P0_TX_CRC_REMOVE		BIT(13)
@@ -2160,7 +2165,57 @@ static void am65_cpsw_nuss_mac_link_up(struct phylink_config *config, struct phy
 	netif_tx_wake_all_queues(ndev);
 }
 
+static unsigned int am65_cpsw_pcsr_inband_caps(struct phylink_pcs *pcs,
+					       phy_interface_t interface)
+{
+	return LINK_INBAND_DISABLE;
+}
+
+static void am65_cpsw_pcsr_get_state(struct phylink_pcs *pcs, unsigned int neg_mode,
+				     struct phylink_link_state *state)
+{
+	struct am65_cpsw_port *port = container_of(pcs, struct am65_cpsw_port, slave.pcsr);
+	u32 val;
+
+	val = readl(port->xgmii_base + AM65_CPSW_XGMII_PCSR_RX_STATUS_REG);
+
+	state->link = (val & AM65_CPSW_XGMII_PCSR_RX_BLOCK_LOCK) &&
+		      !(val & AM65_CPSW_XGMII_PCSR_RX_HI_BER);
+	if (!state->link)
+		return;
+
+	state->speed = SPEED_10000;
+	state->duplex = DUPLEX_FULL;
+}
+
+static int am65_cpsw_pcsr_config(struct phylink_pcs *pcs, unsigned int neg_mode,
+				 phy_interface_t interface,
+				 const unsigned long *advertising,
+				 bool permit_pause_to_mac)
+{
+	return 0;
+}
+
+static const struct phylink_pcs_ops am65_cpsw_pcsr_ops = {
+	.pcs_inband_caps = am65_cpsw_pcsr_inband_caps,
+	.pcs_get_state = am65_cpsw_pcsr_get_state,
+	.pcs_config = am65_cpsw_pcsr_config,
+};
+
+static struct phylink_pcs *am65_cpsw_nuss_mac_select_pcs(struct phylink_config *config,
+							 phy_interface_t interface)
+{
+	struct am65_cpsw_slave_data *slave = container_of(config, struct am65_cpsw_slave_data,
+							  phylink_config);
+
+	if (interface == PHY_INTERFACE_MODE_10GBASER)
+		return &slave->pcsr;
+
+	return NULL;
+}
+
 static const struct phylink_mac_ops am65_cpsw_phylink_mac_ops = {
+	.mac_select_pcs = am65_cpsw_nuss_mac_select_pcs,
 	.mac_config = am65_cpsw_nuss_mac_config,
 	.mac_link_down = am65_cpsw_nuss_mac_link_down,
 	.mac_link_up = am65_cpsw_nuss_mac_link_up,
@@ -2633,6 +2688,9 @@ static int am65_cpsw_nuss_init_slave_ports(struct am65_cpsw_common *common)
 				  AM65_CPSW_NU_PORTS_OFFSET * (port_id);
 		if (common->pdata.extra_modes)
 			port->sgmii_base = common->ss_base + AM65_CPSW_SGMII_BASE * (port_id);
+		if (common->pdata.extra_modes & BIT(PHY_INTERFACE_MODE_10GBASER))
+			port->xgmii_base = common->ss_base + AM65_CPSW_XGMII_BASE +
+					   AM65_CPSW_XGMII_PORT_OFFSET * (port_id - 1);
 		port->stat_base = common->cpsw_base + AM65_CPSW_NU_STATS_BASE +
 				  (AM65_CPSW_NU_STATS_PORT_OFFSET * port_id);
 		port->name = of_get_property(port_np, "label", NULL);
@@ -2848,6 +2906,12 @@ am65_cpsw_nuss_init_port_ndev(struct am65_cpsw_common *common, u32 port_idx)
 		return -EOPNOTSUPP;
 	}
 
+	if (port->xgmii_base) {
+		port->slave.pcsr.ops = &am65_cpsw_pcsr_ops;
+		port->slave.pcsr.poll = true;
+		__set_bit(PHY_INTERFACE_MODE_10GBASER, port->slave.pcsr.supported_interfaces);
+	}
+
 	phylink = phylink_create(&port->slave.phylink_config,
 				 of_fwnode_handle(port->slave.port_np),
 				 port->slave.phy_if,
diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.h b/drivers/net/ethernet/ti/am65-cpsw-nuss.h
index 7750448e47468..df2a6ef866ee4 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.h
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.h
@@ -38,6 +38,7 @@ struct am65_cpsw_slave_data {
 	int				port_vlan;
 	struct phylink			*phylink;
 	struct phylink_config		phylink_config;
+	struct phylink_pcs		pcsr;
 };
 
 struct am65_cpsw_port {
@@ -47,6 +48,7 @@ struct am65_cpsw_port {
 	u32				port_id;
 	void __iomem			*port_base;
 	void __iomem			*sgmii_base;
+	void __iomem			*xgmii_base;
 	void __iomem			*stat_base;
 	void __iomem			*fetch_ram_base;
 	bool				disabled;

-- 
2.43.0

