Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797565184;
	b=VA175xW5eODoGCLvmXyYFBgLmJcI3VA8FiIx0nlNRgQU5rCbohHOnJV1ugA7dCLhy2yi
	 Jv4uhjVXU/TTCdv28s7S2WOso/Q2OASMuoI4c8clx8uXNqkpy54RXL9dvhReYIbM8wIwL
	 arllWEHimdC/qTuhxakANV3YMtT/vAG1794clR6XQqQfzXl2A/g8wg1FIUlJHUpAPkpsF
	 2JbAvRomnARRZHzSnOAQUTyFU+ABto1SSyOyzQRKod7uF7JtBFyJdjzO4wkQH5H9NSOmM
	 6D7VFe4ErhingIWWiizlrpPIYyRcSyz0+bSUikwnhGyinEEGZdU75Put2lUxtwrzwNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797565184;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=ogS4UQVYAVJwt6c2b7DZqJtJkk0Qtzu7KcagVfDViCE=;
	b=YYhcxwcSiNO73eqXWn/pIrD6hcHy2VEH8WG7yVJaV/9x6kdVXi7Lk74bzuiKu6762MsY
	 iahPx7C0F3yMJJ1rd08qJSSyl4rV7F4EStMs2dS0BxkDXp8LH1tDi70RvioGqE14Ff8hj
	 HqEQJS1LOCoN6m+QsWQm1bQXThRsAtYO2YvK7ZyDjcyRbUe1V/PApn8yyaBFLoolHPah4
	 IUmkezvF7fER5IwBCNZLgE3oFtcIxNHB7dJDVxFVb5k5J3y9qr0BQdxdfdEJgfoNWIB/E
	 p3A82w0H+Mx9VQIywWy8d9SA/A3UFILosFtARX2+Dgbi5rL2gClabsdwnwKh/acM0kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realsil.com.cn;
	spf=pass smtp.mailfrom=realsil.com.cn;
	dkim=pass header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=l9GPXvAY;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92A0606A32C;
	Fri, 18 Dec 2026 03:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C92A0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realsil.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realsil.com.cn header.i=@realsil.com.cn header.a=rsa-sha256 header.s=dkim header.b=l9GPXvAY
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BI3dHmrD2189798, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realsil.com.cn;
	s=dkim; t=1797565158;
	bh=ogS4UQVYAVJwt6c2b7DZqJtJkk0Qtzu7KcagVfDViCE=;
	h=From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	b=l9GPXvAYGY0na7rfZmaZbTeKv/Ku4G6Ry3m671LRz7JFCQUTx0QrMqYZS6qGpHEPw
	 ZSM1iMCK7AI6C718+maLmVIXi01zAzq0JST2EvXnbPd/3eadHOiHR+dcVyjN30Id/H
	 KSLtHi/g66Hjk5qgzJdwTubBJKi4yNfZoh33QZNkdoxRQo/31SRzRYZBMk/OCWtUJU
	 Ne6QDjOMhB7g2NYfzXmYMzhbpDbgXlRUv844cqn1UVV0GrFFMC2lbTok5ZzSpnDlm0
	 eF5maAYHuGiM4bvZxIurFtBiquZ0yLn6OR3078BOXToUyXkUXhW+S8f/ch0TbVAc9o
	 aHY/BkFo+sSOA==
Received: from RS-EX-MBS2.realsil.com.cn ([172.29.17.102])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BI3dHmrD2189798
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Fri, 18 Dec 2026 11:39:18 +0800
Received: from RS-EX-MBS1.realsil.com.cn (172.29.17.101) by
 RS-EX-MBS2.realsil.com.cn (172.29.17.102) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 11:39:17 +0800
Received: from 172.29.37.154 (172.29.37.152) by RS-EX-MBS1.realsil.com.cn
 (172.29.17.101) with Microsoft SMTP Server id 15.2.2562.58 via Frontend
 Transport; Fri, 18 Dec 2026 11:39:17 +0800
From: javen <javen_xu@realsil.com.cn>
To: <hkallweit1@gmail.com>, <nic_swsd@realtek.com>, <andrew+netdev@lunn.ch>,
	<davem@davemloft.net>, <edumazet@google.com>, <kuba@kernel.org>,
	<pabeni@redhat.com>, <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Javen Xu
	<javen_xu@realsil.com.cn>
Subject: [PATCH net v3] r8169: use new Tx descriptor format for TSO on RTL8127A
Date: Fri, 18 Dec 2026 11:39:16 +0800
Message-ID: <20261218033916.588-1-javen_xu@realsil.com.cn>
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
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain

From: Javen Xu <javen_xu@realsil.com.cn>

Running iperf3 with the legacy TX desc format caused heavy TCP
retransmissions and abrupt system hangs/shutdowns under 10G load with
ASPM enabled. Switching RTL8127 to the new TX desc format resolved
the issue by setting MAC OCP register 0xeb58[1:0] to 0x02.=0D
=0D
Also disable TSO in rtl8169_features_check() when gso_size exceeds=0D
TD_MSS_MAX so the 11-bit MSS field cannot overflow into the opts2 TSO=0D
flags.

Fixes: f24f7b2f3af9 ("r8169: add support for RTL8127A")
Signed-off-by: Javen Xu <javen_xu@realsil.com.cn>
---
Changes in v2:
 - add fixes tag and target the net tree
 - Document that TD2_GESENV4 clear selects IPv6 in rtl8169_tso_csum_v3()

Changes in v3:
 - Disable TSO in rtl8169_features_check() and reject in
   rtl8169_tso_csum_v3() when gso_size > TD_MSS_MAX
 - 0xeb58[1:0] is Tx desc format bit
 - return false on unknown gso_type in rtl8169_tso_csum_v3()
---
 drivers/net/ethernet/realtek/r8169_main.c | 54 ++++++++++++++++++++++-
 1 file changed, 52 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethern=
et/realtek/r8169_main.c
index b9068957ffa4..59d3905d8e17 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -687,6 +687,14 @@ enum rtl_tx_desc_bit_1 {
 	TD1_UDP_CS	=3D (1 << 31),		/* Calculate UDP/IP checksum */
 };
=20
+/* 8127a with new Tx descriptor layout, checksum offload bits as above. */
+enum rtl_tx_desc_bit_2 {
+	/* Second doubleword. */
+	TD2_LSO		=3D (1 << 16),		/* Large Send Offload */
+	TD2_GTSENV4	=3D (1 << 29),		/* Giant Send for IPv4 */
+	TD2_GTSTCP	=3D (1 << 30),		/* Giant Send for TCP */
+};
+
 enum rtl_rx_desc_bit {
 	/* Rx private */
 	PID1		=3D (1 << 18), /* Protocol ID bit 1/2 */
@@ -4370,6 +4378,9 @@ static void rtl_hw_start_8127a(struct rtl8169_private=
 *tp)
 {
 	rtl_set_def_aspm_entry_latency(tp);
 	rtl_hw_start_8125_common(tp);
+
+	/* select RTL8127a new TX desc format */
+	r8168_mac_ocp_modify(tp, 0xeb58, 0x0003, 0x0002);
 }
=20
 static void rtl_hw_config(struct rtl8169_private *tp)
@@ -5054,6 +5065,38 @@ static bool rtl8169_tso_csum_v2(struct rtl8169_priva=
te *tp,
 	return true;
 }
=20
+static bool rtl8169_tso_csum_v3(struct rtl8169_private *tp,
+				struct sk_buff *skb, u32 *opts)
+{
+	struct skb_shared_info *shinfo =3D skb_shinfo(skb);
+	u32 mss =3D shinfo->gso_size;
+
+	/* Only the TSO bits differ from v2 */
+	if (!mss)
+		return rtl8169_tso_csum_v2(tp, skb, opts);
+
+	if (unlikely(mss > TD_MSS_MAX))
+		return false;
+
+	if (shinfo->gso_type & SKB_GSO_TCPV4) {
+		opts[1] |=3D TD2_GTSENV4;
+	} else if (shinfo->gso_type & SKB_GSO_TCPV6) {
+		/* Hardware treats TD2_GTSENV4 =3D=3D 0 as IPv6 */
+		if (skb_cow_head(skb, 0))
+			return false;
+
+		tcp_v6_gso_csum_prep(skb);
+	} else {
+		WARN_ON_ONCE(1);
+		return false;
+	}
+
+	opts[0] |=3D skb_transport_offset(skb) << GTTCPHO_SHIFT;
+	opts[1] |=3D TD2_LSO | TD2_GTSTCP | mss << TD1_MSS_SHIFT;
+
+	return true;
+}
+
 static unsigned int rtl_tx_slots_avail(struct rtl8169_private *tp)
 {
 	return READ_ONCE(tp->dirty_tx) + NUM_TX_DESC - READ_ONCE(tp->cur_tx);
@@ -5099,10 +5142,14 @@ static netdev_tx_t rtl8169_start_xmit(struct sk_buf=
f *skb,
 	opts[1] =3D rtl8169_tx_vlan_tag(skb);
 	opts[0] =3D 0;
=20
-	if (!rtl_chip_supports_csum_v2(tp))
+	if (!rtl_chip_supports_csum_v2(tp)) {
 		rtl8169_tso_csum_v1(skb, opts);
-	else if (!rtl8169_tso_csum_v2(tp, skb, opts))
+	} else if (tp->mac_version =3D=3D RTL_GIGA_MAC_VER_80) {
+		if (!rtl8169_tso_csum_v3(tp, skb, opts))
+			goto err_dma_0;
+	} else if (!rtl8169_tso_csum_v2(tp, skb, opts)) {
 		goto err_dma_0;
+	}
=20
 	if (unlikely(rtl8169_tx_map(tp, opts, skb_headlen(skb), skb->data,
 				    entry, false)))
@@ -5192,6 +5239,9 @@ static netdev_features_t rtl8169_features_check(struc=
t sk_buff *skb,
 		if (tp->mac_version =3D=3D RTL_GIGA_MAC_VER_34)
 			features =3D rtl8168evl_fix_tso(skb, features);
=20
+		if (skb_shinfo(skb)->gso_size > TD_MSS_MAX)
+			features &=3D ~NETIF_F_ALL_TSO;
+
 		if (skb_transport_offset(skb) > GTTCPHO_MAX &&
 		    rtl_chip_supports_csum_v2(tp))
 			features &=3D ~NETIF_F_ALL_TSO;
--=20
2.43.0

