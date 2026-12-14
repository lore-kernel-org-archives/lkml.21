Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236654;
	b=CPJjegIawchb5YlJbxovS4TqYzyRPJTWrUKV/5vo52Ktvc/rVpWFT3WWsw1Po+C0UJUG
	 WwzD3Q1/vDJuh64bOXBuUIu2elh9rZp7fbn3RftsmB/bHZIYjp/BfJlv8UKagQf4IX9fI
	 frsBkS561Pj/XWGf87byynzMSr2FEPacr7Cwof2D07smX+oJfT3JOUHWohcj7DPl4bS5q
	 zwnDdG2YOMGlN6IZJipHYyth3IyQWCkeD5wPDF4gmiMH+iHbqI6VfZ3EiGCE0letWv+/j
	 5x2ptl+QAJfNU0xcKbds7rD8Hkk7mCY9H3ZXH09HbWxfFANP/mijUSXWvAJE99McNcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236654;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=ffCIyPPQY+G9lq2W1n46tKue9sRgwgvBvPx3XR6oX3o=;
	b=xCS/Te+sLX6XS4crvtUbL1omkfXBtk/X7XHgpjjUI0UGF6DB3g0dm4QHAqTYp117MCo2
	 nUSBZTVs8afTkm1MIn5mdkImMSKRv6AoiCZQ+t7kAB7eq4MkbAezO+m2JWn+s6arrIpQj
	 mQD+PoBSm0J++G856CcUoXmFxLSmNZuX1ycGrHmN57ZZfahduniEPQNeffyJlRaqyj5AA
	 e+taRk3A53kOiaX/Eg2KPQQeXVMzqtsOI277oQ7+47Dlrycj3YsYMeV4z+F47JSwS/tfU
	 yXEX7MuYyNeb3p//H8sXsI3sV/wxWIKPWzxvclLY+DWoBBWEjCOk2184dpvgCkrTpCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=R5BMLlQl;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACC7606A31D;
	Mon, 14 Dec 2026 08:24:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=R5BMLlQl
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BE8Nk8rA2932326, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797236627;
	bh=ffCIyPPQY+G9lq2W1n46tKue9sRgwgvBvPx3XR6oX3o=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=R5BMLlQl+FqeqzLGw9P8rHMP8zkBCQXiEkTpnsJIx376vrabDub/XeDTbJOLZRw4n
	 K4qeOlCbKjkCz5Lze5USxJ+7AcOPc2OTf6s87cWWPNn2XSflrS9al2DBs0z82ERM6B
	 bGzXQuFTbqN+CxL1VnAuBFW93ZV0XiEMP5jV3VYwbs+Q6S/tLEBU6tIlgBuwYdysVS
	 4nauJNaRWTzjj/I4IOb4d/GNu+88Hoq7FOKKKP+7KibJImr/7hRoPwZn466kcH4oS9
	 JkL6NcfRcWtvEqx4/mASedzlkZkLmOpCPvRPENZv2pbEQWUgz/UlPP0NvCOVDf5B0M
	 Qe1c1HVkTpbcg==
Received: from RS-EX-MBS2.realsil.com.cn ([172.29.17.102])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BE8Nk8rA2932326
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 14 Dec 2026 16:23:47 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS2.realsil.com.cn (172.29.17.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 16:23:46 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Mon, 14 Dec 2026 16:23:46 +0800
From: javen <javen_xu@realsil.com.cn>
To: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net v2] r8169: use new Tx descriptor format for TSO on RTL8127A
Date: Mon, 14 Dec 2026 16:23:44 +0800
Message-ID: <20261214082344.1762-1-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain

From: Javen Xu <javen_xu@realsil.com.cn>

RTL8127A should be used with the new Tx descriptor format, where the
GiantSend (TSO) flags live in opts2. With the legacy format, TSO
traffic may hang the chip.

Fixes: f24f7b2f3af9 ("r8169: add support for RTL8127A")
Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
---
Changes in v2:
 - add fixes tag and target the net tree
 - Document that TD2_GESENV4 clear selects IPv6 in rtl8169_tso_csum_v3()
---
 drivers/net/ethernet/realtek/r8169_main.c | 47 ++++++++++++++++++++++-
 1 file changed, 45 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index b9068957ffa4..a884ac07889d 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -687,6 +687,14 @@ enum rtl_tx_desc_bit_1 {
 	TD1_UDP_CS	= (1 << 31),		/* Calculate UDP/IP checksum */
 };
 
+/* 8127a with new TSO descriptor layout, checksum offload bits as above. */
+enum rtl_tx_desc_bit_2 {
+	/* Second doubleword. */
+	TD2_LSO		= (1 << 16),		/* Large Send Offload */
+	TD2_GTSENV4	= (1 << 29),		/* Giant Send for IPv4 */
+	TD2_GTSTCP	= (1 << 30),		/* Giant Send for TCP */
+};
+
 enum rtl_rx_desc_bit {
 	/* Rx private */
 	PID1		= (1 << 18), /* Protocol ID bit 1/2 */
@@ -4370,6 +4378,9 @@ static void rtl_hw_start_8127a(struct rtl8169_private *tp)
 {
 	rtl_set_def_aspm_entry_latency(tp);
 	rtl_hw_start_8125_common(tp);
+
+	/* enable new TSO descriptor layout */
+	r8168_mac_ocp_modify(tp, 0xeb58, 0x0003, 0x0002);
 }
 
 static void rtl_hw_config(struct rtl8169_private *tp)
@@ -5006,6 +5017,7 @@ static bool rtl8169_tso_csum_v2(struct rtl8169_private *tp,
 		if (shinfo->gso_type & SKB_GSO_TCPV4) {
 			opts[0] |= TD1_GTSENV4;
 		} else if (shinfo->gso_type & SKB_GSO_TCPV6) {
+			/* Hardware treats TD2_GTSENV4 == 0 as IPv6 */
 			if (skb_cow_head(skb, 0))
 				return false;
 
@@ -5054,6 +5066,33 @@ static bool rtl8169_tso_csum_v2(struct rtl8169_private *tp,
 	return true;
 }
 
+static bool rtl8169_tso_csum_v3(struct rtl8169_private *tp,
+				struct sk_buff *skb, u32 *opts)
+{
+	struct skb_shared_info *shinfo = skb_shinfo(skb);
+	u32 mss = shinfo->gso_size;
+
+	/* Only the TSO bits differ from v2 */
+	if (!mss)
+		return rtl8169_tso_csum_v2(tp, skb, opts);
+
+	if (shinfo->gso_type & SKB_GSO_TCPV4) {
+		opts[1] |= TD2_GTSENV4;
+	} else if (shinfo->gso_type & SKB_GSO_TCPV6) {
+		if (skb_cow_head(skb, 0))
+			return false;
+
+		tcp_v6_gso_csum_prep(skb);
+	} else {
+		WARN_ON_ONCE(1);
+	}
+
+	opts[0] |= skb_transport_offset(skb) << GTTCPHO_SHIFT;
+	opts[1] |= TD2_LSO | TD2_GTSTCP | mss << TD1_MSS_SHIFT;
+
+	return true;
+}
+
 static unsigned int rtl_tx_slots_avail(struct rtl8169_private *tp)
 {
 	return READ_ONCE(tp->dirty_tx) + NUM_TX_DESC - READ_ONCE(tp->cur_tx);
@@ -5099,10 +5138,14 @@ static netdev_tx_t rtl8169_start_xmit(struct sk_buff *skb,
 	opts[1] = rtl8169_tx_vlan_tag(skb);
 	opts[0] = 0;
 
-	if (!rtl_chip_supports_csum_v2(tp))
+	if (!rtl_chip_supports_csum_v2(tp)) {
 		rtl8169_tso_csum_v1(skb, opts);
-	else if (!rtl8169_tso_csum_v2(tp, skb, opts))
+	} else if (tp->mac_version == RTL_GIGA_MAC_VER_80) {
+		if (!rtl8169_tso_csum_v3(tp, skb, opts))
+			goto err_dma_0;
+	} else if (!rtl8169_tso_csum_v2(tp, skb, opts)) {
 		goto err_dma_0;
+	}
 
 	if (unlikely(rtl8169_tx_map(tp, opts, skb_headlen(skb), skb->data,
 				    entry, false)))
-- 
2.43.0

