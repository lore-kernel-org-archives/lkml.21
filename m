Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797291525;
	b=E/rxCWo/iXoUJbWgNYQxb2wa6SxT89hI+3FuOuwKLZ5R7NClnFBmkFu4utfKOULD8KGs
	 FVL0ahLPc69E7VJpwTvS1T3P3dMmlgWjW3KiRG4lxTK6MeWbA2U+MsY5GBfqmTzog9Fzk
	 WumleRFxl/TLuTt+SgYz2hclEtbfGjv0ccgZE/1QZ+AHc9zp+/2K3vpffh0YmtH6aWWEd
	 jFP81bFktStsf3o30nyUGr9qwBtZIem8SaX9F68TeoLbkZ0a6k4OHMbjLlf+NtGYfKCbb
	 Z8uyGnDn0xgezWx0Sl5jSIeWaW5F3TeNNmFGheUTBBn6Olj9S+yyDu6MPZ1VDV9w19A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291525;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hHaHfhia24NVKzQHiSPe9zZDlb+9zKYZrqUed+eBidI=;
	b=GW3ROltbwCKOX3oCtdeWRTykYV6oYOoaAhDjYAw7Ygt6uTQ3AHpPaf+K5PIhqOQ88Rdt
	 EsBBr8a3h/yulOpym3h+1/d+yeHkqIHuOsfSsmd5C12qyxk1R+rsWuct3obSqgdvfAS8F
	 XRYhxwUsGddW833S00/WOu8DtWzwSMq+QMvl7q/nRhfoNdIFp+xRe9Wdqv/TdeMFP7vnF
	 gP0mIjJ+XJY4KttZ0BB4l8py+iWTGpetx9vsfM/i27m3hgUMIFkHpDZKk7Btyr1ZqUIBS
	 9+MqQ6Zz0yRauqSK2Vda7MRYn0T8Zif1qBK4FmTDO/OyK9SVdWmtxkFfQ+5cvdzHwuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdCe4RmC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7ED60A2611;
	Mon, 14 Dec 2026 23:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WdCe4RmC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797291525;
	b=mip5U6PrZuHO+7CrfZripCUn0X8PBZZ6GB9LIwRvyyZTV7bLFFH2YwsPfS3pjc8D9UQk
	 DAIYJBcQOzQvoAkZOAyrQ69ykR6F9R6RovZcdVi2i1ZW3O1ozSwniQPlInyM/SyoPfqZh
	 ceYfZyv+W6F6r9vQa2Z+uCQGxERanoLnotIzQxZLoDsCJFIiNqCDcQBSip/t88GzzhVCg
	 1LEjNLZCbsw9hMHK3dknJ4hvcSvsN5AvBZZUVl9z+bikRV7oGZCVgKFtjTVla/U4dLz1T
	 bGtngUHxgsAsEeFO54OXNte6+rOalfmY6wgr8hs2Lro+ZVhdlFLFSG8Baoh/fboeNaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797291525;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hHaHfhia24NVKzQHiSPe9zZDlb+9zKYZrqUed+eBidI=;
	b=cHafVzDDiU4VlS82j/ZR+SBU43McqwhGqqLQfSTlmL9oi96fdXEChVL0LzdHp56hZH5g
	 9GAa51clVoVBd6T3aZTxOjDexuN2+kvOxItErG/MpksCdxh2Ap7dJD1BMdA9Iw8xLOuLP
	 cZECyYOl4H5/JY86VqnT7r2XJmmAD0mdHsDSB8wqdqChSll9rRNYXkY42IILcwPGKIlLZ
	 mEMbwtracSKe8aLcbjnhH4x4yH9EK74w5cOOQMrj1fucjyqHypfbVQS+MLCx6GLdZ6mQS
	 2uIh7jrhAB+Tdjbrey1TKnG4Ns+ZXOuO+NxmW479jvYz145j4k2nrJb22AbqufVNtbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 30A581F01569;
	Mon, 14 Dec 2026 23:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797291525;
	bh=hHaHfhia24NVKzQHiSPe9zZDlb+9zKYZrqUed+eBidI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WdCe4RmCHQMQ7Xmxc/hKE4+v40KUV32saIYSbD0WKuQ1BOHq28CTHv+DslLb6Zvhm
	 U+xi8GQW7dRue7Z60rJawb6NsACQRhMYmgl1sgtaOTc3v83oNQPPQN1mdtleayNNCa
	 yRO6IfP7j7LLp/L02Kz62+fCMpSmz6YDlGH+6dhGCLJtrWfBbdcXHVY7spkuSFXEBK
	 r4aKauicNzPnSwIKNIDOCebx32ORwQuT0/EaaNvXnba+YCUd87jHnMfpDs43mPUAIU
	 ahdAH7XpAl+W6G14tnsPkEHULTs+lEykmXzYfJfQ/0WJlioP9cWyuzmYwA8QHn9/Mb
	 XVGSlFI5a7KTw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 886A653DF8;
	Mon, 14 Dec 2026 23:38:39 +0000 (UTC)
From: Selvamani Rajagopal via B4 Relay <devnull+Selvamani.Rajagopal.onsemi.com@kernel.org>
Date: Mon, 14 Dec 2026 15:38:09 -0800
Subject: [PATCH net-next v14 10/15] net: ethernet: oa_tc6: APIs to
 customize CONFIG0 settings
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
Message-Id: <20261214-s2500-mac-phy-support-v14-10-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-0-75475944266b@onsemi.com>
To: Selva Rajagopal <selvamani.rajagopal@onsemi.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Richard Cochran <richardcochran@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, Eric Dumazet <edumazet@kernel.org>, 
 Piergiorgio Beruto <piergiorgio.beruto@gmail.com>, 
 Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>
Cc: Selva Rajagopal <Selvamani.Rajagopal@onsemi.com>, 
 netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Jerry Ray <jerry.ray@microchip.com>, 
 Ciprian Regus <ciprian.regus@analog.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797291488; l=8045;
 i=Selvamani.Rajagopal@onsemi.com; s=20260531; h=from:subject:message-id;
 bh=+59wzdr5Km1XxCVOKQBdwzQtvUSYTPIE770uLrwS7HU=;
 b=wBsH5GklMFQ8m4M3wQxeimud9kz0C/3k+mh9kx/K2RDt/8T6I+Ur5dm3278NooHdZZQexifTD
 wLC+HUBBKVGApSroJzCmsiMV/dcEQ8EMpmIQ9m5s/n64Q0B5fppU/yA
X-Developer-Key: i=Selvamani.Rajagopal@onsemi.com; a=ed25519;
 pk=5QRdM0HS/LGWWcUZZ9hVfZ+qbPQGZCumcTXOiN7Fyug=
X-Endpoint-Received: by B4 Relay for
 Selvamani.Rajagopal@onsemi.com/20260531 with auth_id=803
X-Original-From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>
Reply-To: Selvamani.Rajagopal@onsemi.com
Content-Transfer-Encoding: 7bit

From: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

Add oa_tc6_tx_credit_threshold_set() to let a vendor driver set the
minimum transmit credits the MAC-PHY needs before it asserts the
interrupt.

Add the OA_TC6_CONFIG_RX_CUT_THROUGH quirk flag. When set,
oa_tc6_init() enables receive cut-through before the SYNC bit is set.
This can't be done after oa_tc6_init(), which sets the SYNC bit.
The flag is ignored if the MAC-PHY does not report cut-through
capability.

Existing drivers are not affected: the default credit threshold is
unchanged and cut-through stays disabled unless the quirk is set.

Signed-off-by: Selvamani Rajagopal <Selvamani.Rajagopal@onsemi.com>

---
changes in v14
  - No change
changes in v13
  - No change
changes in v12
  - Moved the TX credit threshold API and the RX cut-through
    quirk out of the S2500 driver patch.
  - New patch in v12.
---
 Documentation/networking/oa-tc6-framework.rst | 20 +++++++++
 drivers/net/ethernet/oa_tc6/oa_tc6_main.c     | 63 +++++++++++++++++++++++++++
 drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h  |  1 +
 include/linux/oa_tc6.h                        |  7 +++
 4 files changed, 91 insertions(+)

diff --git a/Documentation/networking/oa-tc6-framework.rst b/Documentation/networking/oa-tc6-framework.rst
index 8b936a0ed382..697d93e1d505 100644
--- a/Documentation/networking/oa-tc6-framework.rst
+++ b/Documentation/networking/oa-tc6-framework.rst
@@ -475,6 +475,9 @@ The quirk_flags field supports:
 
 - OA_TC6_BROKEN_PHY: Leave MDIO bus registration and PHY connection to the
   vendor driver instead of the framework.
+- OA_TC6_CONFIG_RX_CUT_THROUGH: Enable receive cut-through in the CONFIG0
+  register. It is ignored if the MAC-PHY does not report cut-through
+  capability.
 
 A zero value for vend1_mms means no Clause 45 ``MDIO_MMD_VEND1``
 mapping is requested; it does not select MMS 0. For any nonzero value
@@ -518,6 +521,23 @@ Zero align receive frame feature can be enabled to align all receive ethernet
 frames data to start at the beginning of any receive data chunk payload with a
 start word offset (SWO) of zero.
 
+.. c:function:: int oa_tc6_tx_credit_threshold_set(struct oa_tc6 *tc6, \
+                                                   u8 thresh)
+
+Sets the minimum number of free transmit credits that must be available
+before the MAC-PHY asserts the interrupt. The default is one credit
+according to OPEN Alliance 10BASE-T1x MAC-PHY Serial Interface specification.
+
+The thresh argument is the encoded TXCTHRESH field value of the CONFIG0
+register, not the credit count:
+
+- 0: one or more credits (default)
+- 1: four or more credits
+- 2: eight or more credits (OA_TC6_CONFIG0_TXCTHRESH_8)
+- 3: sixteen or more credits
+
+A value above 3 does not fit the field and fails with -EINVAL.
+
 .. c:function:: int oa_tc6_ptp_register(struct oa_tc6 *tc6, \
                                         struct ptp_clock_info *info)
 
diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
index 7ff6233a4bdc..bf22c42161a1 100644
--- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
+++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
@@ -275,9 +275,29 @@ static int oa_tc6_update_standard_capability(struct oa_tc6 *tc6)
 		return ret;
 	if (regval & OA_TC6_STDCAP_FTSC_CAPABILITY) /* Timestamp */
 		tc6->ftsc_capable = true;
+	if (regval & OA_TC6_STDCAP_CTC_CAPABILITY) /* Cut-through */
+		tc6->ctc_capable = true;
 	return 0;
 }
 
+static int oa_tc6_rx_cut_through_enable(struct oa_tc6 *tc6)
+{
+	u32 regval;
+	int ret;
+
+	if (!tc6->ctc_capable)
+		return 0;
+
+	ret = oa_tc6_read_register(tc6, OA_TC6_REG_CONFIG0, &regval);
+	if (ret)
+		return ret;
+
+	/* Set Receive Cut-Through Enable */
+	regval |= OA_TC6_CONFIG0_RXCTE;
+
+	return oa_tc6_write_register(tc6, OA_TC6_REG_CONFIG0, regval);
+}
+
 static __be32 oa_tc6_prepare_ctrl_header(u32 addr, u8 length,
 					 enum oa_tc6_register_op reg_op)
 {
@@ -1629,6 +1649,39 @@ int oa_tc6_zero_align_receive_frame_enable(struct oa_tc6 *tc6)
 }
 EXPORT_SYMBOL_GPL(oa_tc6_zero_align_receive_frame_enable);
 
+/**
+ * oa_tc6_tx_credit_threshold_set - function to set the minimum number of
+ * free transmit credits needed before the MAC-PHY asserts the interrupt.
+ * @tc6: oa_tc6 struct.
+ * @thresh: transmit credit threshold field value, e.g.
+ *	OA_TC6_CONFIG0_TXCTHRESH_8.
+ *
+ * Calling from probe is recommended to avoid concurrent CONFIG0 updates
+ * during the read-modify-write operation.
+ *
+ * Return: 0 on success, -EINVAL if @thresh does not fit the TXCTHRESH
+ * field, otherwise a negative error code from the register access.
+ */
+int oa_tc6_tx_credit_threshold_set(struct oa_tc6 *tc6, u8 thresh)
+{
+	u32 regval;
+	int ret;
+
+	if (thresh > OA_TC6_CONFIG0_TXCTHRESH_16)
+		return -EINVAL;
+
+	ret = oa_tc6_read_register(tc6, OA_TC6_REG_CONFIG0, &regval);
+	if (ret)
+		return ret;
+
+	/* Set Transmit Credit Threshold */
+	regval &= ~OA_TC6_CONFIG0_TXCTHRESH_MASK;
+	regval |= FIELD_PREP(OA_TC6_CONFIG0_TXCTHRESH_MASK, thresh);
+
+	return oa_tc6_write_register(tc6, OA_TC6_REG_CONFIG0, regval);
+}
+EXPORT_SYMBOL_GPL(oa_tc6_tx_credit_threshold_set);
+
 /**
  * oa_tc6_start_xmit - function for sending the tx skb which consists ethernet
  * frame.
@@ -1790,6 +1843,16 @@ struct oa_tc6 *oa_tc6_init(struct spi_device *spi, struct net_device *netdev,
 		return ERR_PTR(ret);
 	}
 
+	/* RX cut-through must be configured before setting CONFIG0.SYNC. */
+	if (tc6->quirks.quirk_flags & OA_TC6_CONFIG_RX_CUT_THROUGH) {
+		ret = oa_tc6_rx_cut_through_enable(tc6);
+		if (ret) {
+			dev_err(&tc6->spi->dev,
+				"Failed to enable RX cut-through: %d\n", ret);
+			return ERR_PTR(ret);
+		}
+	}
+
 	ret = oa_tc6_unmask_macphy_error_interrupts(tc6);
 	if (ret) {
 		dev_err(&tc6->spi->dev,
diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h b/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
index cbc4fd661113..f952322c9f17 100644
--- a/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
+++ b/drivers/net/ethernet/oa_tc6/oa_tc6_std_def.h
@@ -140,6 +140,7 @@ struct oa_tc6 {
 	struct list_head ttsc_skb_list;
 	struct ptp_clock *ptp_clock;
 	bool ftsc_capable; /* Timestamp capability */
+	bool ctc_capable;  /* cut-through capability */
 	u64 tx_hwtstamp_pkts;
 	u64 tx_hwtstamp_lost;
 	u64 tx_hwtstamp_err;
diff --git a/include/linux/oa_tc6.h b/include/linux/oa_tc6.h
index f34ed8218a7c..35b536741d01 100644
--- a/include/linux/oa_tc6.h
+++ b/include/linux/oa_tc6.h
@@ -20,6 +20,7 @@
 /* Standard Capabilities Register */
 #define OA_TC6_REG_STDCAP			0x0002
 #define OA_TC6_STDCAP_DIRECT_PHY_REG_ACCESS	BIT(8)
+#define OA_TC6_STDCAP_CTC_CAPABILITY		BIT(7)
 #define OA_TC6_STDCAP_FTSC_CAPABILITY		BIT(6)
 
 /* Reset Control and Status Register */
@@ -30,6 +31,10 @@
 #define OA_TC6_REG_CONFIG0			0x0004
 #define OA_TC6_CONFIG0_SYNC			BIT(15)
 #define OA_TC6_CONFIG0_ZARFE_ENABLE		BIT(12)
+#define OA_TC6_CONFIG0_TXCTHRESH_MASK		GENMASK(11, 10)
+#define OA_TC6_CONFIG0_TXCTHRESH_8		2	/* 0b10: >=8 credits */
+#define OA_TC6_CONFIG0_TXCTHRESH_16		3	/* 0b11: >=16 credits */
+#define OA_TC6_CONFIG0_RXCTE			BIT(8)
 #define OA_TC6_CONFIG0_FTSE_ENABLE		BIT(7)
 #define OA_TC6_CONFIG0_FTSS_64BIT_TSTAMP	BIT(6)
 #define OA_TC6_CONFIG0_PROTE			BIT(5)
@@ -82,6 +87,7 @@ struct oa_tc6;
 
 enum oa_tc6_quirk_flag {
 	OA_TC6_BROKEN_PHY = BIT(0),
+	OA_TC6_CONFIG_RX_CUT_THROUGH = BIT(1),
 };
 
 struct oa_tc6_quirks {
@@ -104,6 +110,7 @@ int oa_tc6_read_registers(struct oa_tc6 *tc6, u32 address, u32 value[],
 			  u8 length);
 netdev_tx_t oa_tc6_start_xmit(struct oa_tc6 *tc6, struct sk_buff *skb);
 int oa_tc6_zero_align_receive_frame_enable(struct oa_tc6 *tc6);
+int oa_tc6_tx_credit_threshold_set(struct oa_tc6 *tc6, u8 thresh);
 int oa_tc6_mdiobus_read_c45(struct mii_bus *bus, int addr, int devnum,
 			    int regnum);
 int oa_tc6_mdiobus_write_c45(struct mii_bus *bus, int addr, int devnum,

-- 
2.43.0


