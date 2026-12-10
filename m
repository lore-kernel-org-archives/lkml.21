Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796868472;
	b=ggmmCL3HhnuokFhrHWtFFCI5z3fDpaDMaOC5s3Fdx294/OuO7kODSKHm9Y76dBfutssa
	 000HsaV26MURF8rqH9J4EZ1mLC14Fq857yShQR736MRWZdcKa5zgGeFjsv299BpYY4fja
	 CAw6E1JG02T7vzmjHo8MtTZvbQgrSbg8J0iPmfRqe8WKUPlfiFKivb92ru2I0DqXQHrPR
	 CMl2swYRB9jhHCKfeFUr2O3iDSLrtxYObaQdd9jK/7TWKHQYZ/penUuwC0fyHx/LhDhTz
	 9n1zdF8AQG5hByYiyl12RP4KRgLyd7ddF9XIHecxVwfZ5t4a89Sr1dSeO+oF85T0Kow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796868472;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=H3X4a4eKPFIMCdsR4zSgnTKFPq2F2LZKH9ueaKQ1+5A=;
	b=AnklOKMt0x3I/P+B/gncRsktH1WUFnNY5Pqvke3JGNb0pCN+yQYOg9i9VyywnNuEySi4
	 ZMyioV8qcUNgBOJWP2dWwUMXg3HYbz4gep9YUV8Q92oJerMiOi/Us8VFRn4iDrcr9ABY1
	 Gc8lyxJx9yPvHuiYv8voe2DjZMMlyVyqL7u4k9RJ0EzltPtjUcK4gFgZN8hIXUWDjIvrH
	 GAFznm/3/pCkOJY5JHq5lU6RNvb/bFsZ6H430hoT8pmv++5j5TTRiyJQqwCTVFbJLwkm7
	 zmM2vCxs/zwJhdYByD1fWbpmowrWsc0z/35uh1nlB9IkiMg6aDJW9pNWupPw8TCBJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=I3G4g9gv;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799A4606A31A;
	Thu, 10 Dec 2026 02:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=I3G4g9gv
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BA27RBH03233883, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1796868448;
	bh=H3X4a4eKPFIMCdsR4zSgnTKFPq2F2LZKH9ueaKQ1+5A=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=I3G4g9gvFiRU35KZn3e9e5x5lCVyuBJy3fnpFrc1Wc22qjvtsayU8Ew9vM6Cseonw
	 umd/GtjBKilh13nfTgq98elH9bhroeSKCP40NCbD8ivSy0Zj0UISDIZLKt49PuFGrS
	 UEga4wR/imCVkLjt6Gc1oWt09Xd0Zq59b3BPAQhzRYAmUVoiY0YMYeJtep6CmzxY3P
	 f82AGjgiutW3l9Am/YnTX0Uc7//+iygNDtugP35iP48OrZ5yG2/drdMRg9fiJzKU8s
	 D293HtTa+BGjASsCFYYiFryqm0q7yfzw3MlGLuWhWmDePHZHC7u7pJzeOtQQKaGLRF
	 caofi7wxvyWmQ==
Received: from RS-EX-MBS1.realsil.com.cn ([172.29.17.101])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BA27RBH03233883
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 10 Dec 2026 10:07:28 +0800
Received: from RS-EX-MBS2.realsil.com.cn (172.29.17.102) by
 RS-EX-MBS1.realsil.com.cn (172.29.17.101) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 10 Dec 2026 10:07:27 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS2.realsil.com.cn
 (172.29.17.102) with Microsoft SMTP Server id 15.2.2562.56 via Frontend
 Transport; Thu, 10 Dec 2026 10:07:27 +0800
From: javen <javen_xu@realsil.com.cn>
To: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net-next v1] r8169: use new Tx descriptor format for TSO on RTL8127A
Date: Thu, 10 Dec 2026 10:07:26 +0800
Message-ID: <20261210020726.607-1-javen_xu@realsil.com.cn>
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

Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
---
 drivers/net/ethernet/realtek/r8169_main.c | 46 ++++++++++++++++++++++-
 1 file changed, 44 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index df531d1848ff..2962ec0c3e56 100644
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
@@ -5054,6 +5065,33 @@ static bool rtl8169_tso_csum_v2(struct rtl8169_private *tp,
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
@@ -5099,10 +5137,14 @@ static netdev_tx_t rtl8169_start_xmit(struct sk_buff *skb,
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

