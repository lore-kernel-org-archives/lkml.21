Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798596781;
	b=tge+ZoDZWAChDSmK4lgVyXLVpwqRuhdXmWX11LxZ2yvjSSw8uQPIGbc5jO21AFC1x0bF
	 m8qlr37F/Z26/hJvmUjuKKgqVmEm7y8nXWEhC+iV5V/to2r4WYlGf82cI5y1C0GIGI90P
	 ZZ5kCOgdhGhWp1XOlAdBCdDu3nytdts6uU6LyTDnUAybLOb8HOTQHQ6XgLMtnwx87fPWx
	 5oVxbMN3ne9aCH68ORu5oqRlQxR9x281u4HtHUGaqNYDVodOKweT48ONGXo3ctXGcVSbo
	 Nphrzw7IjBe4xM+y8gG10cxEWioXmJm/43REAFn7+Cfyqpl+ZkTtfSa/fREmc+KpNHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596781;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=K6uhHmSTzNT7QkqZ5Ks9RW/S7z/14Q1ve3n1HCthzVw=;
	b=R5pta9mrIbgcs423i4j4XB1u1USBnPdvxzupL2SkhrVybwQcBqEd9QfQCx5Luq+3+N4k
	 pSo6ueo5VJvWVGl0CHG9JMGh0piIzKAvLDS1d8vfbQwZJAyuA7Fkoj0YudWoObyIsdoEF
	 9p7On9AippnbYO1poxgC2wNrvhSUjFYH2A/7egE+p6Cv6nH7jJHN6sr2oWffh+sMyqp3V
	 PqZtnYU0ZBypDKBwxR52dJO8kO1+enO8/GnxteI3+AEikv09yuAg+W71HuQTrOU24YkuV
	 1V/ODrvH70x8KZ8bRhP89LEEwdtIkWJoFI1kAhXftwLRPkwBxNhnZ0dgiRZavi3gexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=FfcyRL3o;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31784606A682;
	Wed, 30 Dec 2026 02:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31784606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=FfcyRL3o
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BU2CewtE3781929, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1798596761;
	bh=K6uhHmSTzNT7QkqZ5Ks9RW/S7z/14Q1ve3n1HCthzVw=;
	h=From:To:CC:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	b=FfcyRL3oDau0qEeIJNrcDpMP1esqeaOoNP6umpAus8mJppkxlA931YFV+dLu3NC/k
	 Ic4T5XPoitNSQHVmL445IdEzjg5n5RYQEY4tfqtUrtdz15DmLi8TRgYwa0Ow9Bj198
	 6L21As7sICHYbSiqoT10j/FT+ysZHahe0k9pZ1iSEF8iSOxxvCjb5OjASbt/3iO+bW
	 4h/S4mA5Q3zCZKF1HxnXLNSdRwc8XeMlpPG9Ohv1ldd60UeU0ccGzeU47Yw5Bw96UJ
	 I/n17vrAiOoiO/BgRKBk1KmD5ssF/lgOqWa/VmEqEaPnXq6wv6jbROCQHyueZQinPQ
	 Mt7Fw2CZrnY5g==
Received: from RS-EX-MBS2.realsil.com.cn ([172.29.17.102])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BU2CewtE3781929
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 30 Dec 2026 10:12:40 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS2.realsil.com.cn (172.29.17.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 10:12:40 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Wed, 30 Dec 2026 10:12:40 +0800
From: javen <javen_xu@realsil.com.cn>
To: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Javen
	<javen_xu@realsil.com.cn>
Subject: [Patch net v1 2/2] r8169: use new Tx descriptor format for TSO on RTL8127A
Date: Wed, 30 Dec 2026 10:12:17 +0800
Message-ID: <20261230021217.2005-3-javen_xu@realsil.com.cn>
X-Mailer: git-send-email 2.50.1.windows.1
In-Reply-To: <20261230021217.2005-1-javen_xu@realsil.com.cn>
References: <20261230021217.2005-1-javen_xu@realsil.com.cn>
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

From: Javen <javen_xu@realsil.com.cn>

Running iperf3 with the legacy TX desc format caused heavy TCP
retransmissions and abrupt system hangs/shutdowns under 10G load with
ASPM enabled. Switching RTL8127 to the new TX desc format resolved
the issue by setting MAC OCP register 0xeb58[1:0] to 0x02.

Fixes: f24f7b2f3af9 ("r8169: add support for RTL8127A")
Signed-off-by: Javen <javen_xu@realsil.com.cn>
---
 drivers/net/ethernet/realtek/r8169_main.c | 51 ++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index e234ddefa430..2e681e8b1e89 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -687,6 +687,14 @@ enum rtl_tx_desc_bit_1 {
 	TD1_UDP_CS	= (1 << 31),		/* Calculate UDP/IP checksum */
 };
 
+/* 8127a with new Tx descriptor layout, checksum offload bits as above. */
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
+	/* select RTL8127a new TX desc format */
+	r8168_mac_ocp_modify(tp, 0xeb58, 0x0003, 0x0002);
 }
 
 static void rtl_hw_config(struct rtl8169_private *tp)
@@ -5054,6 +5065,38 @@ static bool rtl8169_tso_csum_v2(struct rtl8169_private *tp,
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
+	if (unlikely(mss > TD_MSS_MAX))
+		return false;
+
+	if (shinfo->gso_type & SKB_GSO_TCPV4) {
+		opts[1] |= TD2_GTSENV4;
+	} else if (shinfo->gso_type & SKB_GSO_TCPV6) {
+		/* Hardware treats TD2_GTSENV4 == 0 as IPv6 */
+		if (skb_cow_head(skb, 0))
+			return false;
+
+		tcp_v6_gso_csum_prep(skb);
+	} else {
+		WARN_ON_ONCE(1);
+		return false;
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
@@ -5099,10 +5142,14 @@ static netdev_tx_t rtl8169_start_xmit(struct sk_buff *skb,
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

