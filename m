Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.71.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796443274;
	b=QZjp8rMlpFfZWYG3HS6sORazguIPjaGlWJvQkyEPdcLwdNtaKZjTiRrFgLWTHho/M/3q
	 HBq4s9/WLuLsNAIA9/Mj/kRmZuXfo+tbxW1WFq1D03IROQM0UTUwwpKOg371y3Kx8aLlC
	 6Wbx4uKiVWwEqIrwLPiWYZNKOzIbdSz8g2BBlp86Ndw2gtZOyVhhCmijoJO2SzoLo3tX8
	 nCCc9SemNmxStRMIc+826Ew63rJOOyrtN73JNpv5YZ97QEmTBJWwMbIDZ3hP0HNOJEkWK
	 IQRn4LJITa9HejkdaZOsXHtYBJhOp/Eid+0ZPynxmv7iaf89yHYAianSfvee7cTOBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796443274;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Report-Abuse:Feedback-ID:X-smtpcorp-track;
	bh=dPGDBYotLe1rj8UWR7q7xd3vzP0auRPbSFL9xM2oA7I=;
	b=Br7eSaHiOgGR9YbFrmQgMOs+mlyok23uubVWHK9TPMZJ6kIHraTtQddorP0hzQYQ3uA3
	 xQTD13S+QCaI9alJwQ5Sp+a3jO8pJNDMahMCBQA9MB/xE3uZcJg++WfTuDHvO2b8lBUtv
	 0AExq/tEpc4EA/kDBRCMt3dgsi0qjWG1CFmEjnmZ2oRsSolOSDWW6qN25+QYmIUemk75P
	 oOgmz4B8Ig1ZeakRDEi5pvAfhfQiUmHohnEw+2XznRoNpbfZyWm+c+4BQNYGBRX5S/+fI
	 FQ4GbiOa9CfpZLnG+u6iHqqi3MHx/33RQV4HDzfKSTButVpgQgAwBQkqet/TZPqpe2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dilluti0n.com;
	spf=pass smtp.mailfrom=em840244.dilluti0n.com;
	dkim=pass header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b="jUzh/sMB";
	arc=none smtp.remote-ip=170.10.71.231
Received: from a5i231.smtp2go.com (a5i231.smtp2go.com [170.10.71.231])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239FD606A69E
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 04:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 239FD606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em840244.dilluti0n.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilluti0n.com header.i=@dilluti0n.com header.a=rsa-sha256 header.s=s840244 header.b=jUzh/sMB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dilluti0n.com;
 i=@dilluti0n.com; q=dns/txt; s=s840244; t=1796443267; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=dPGDBYotLe1rj8UWR7q7xd3vzP0auRPbSFL9xM2oA7I=;
 b=jUzh/sMBPJ2qpUK2un/HY8jE/nrNP5XxGSe38hqPPrbL10ekMHzSzze/draR2RVxoWxXb
 TrrA1rsPxce+2/VUtYDyR4OwYJjYefMs5AH/yyVcjUPxIHNeA8kgsSeRHuAJ83Rq94b4DgQ
 +MPbi7DRnDPTVjSbjvuhF98nfcpY1HpQ3HeVkmsFOyav7Vjn7Cv7Be8Nsv1F+Ny4xpXY9dg
 kUAehXdQCrO4KP7Hif/NpU35E5zGRaL3K8ztQfeWVoejdfcC5iHC6TO8V4F+Q2zQwRVUKbS
 BTJmLkOzLMU16wUXnt9us1lwPfN/bZ66xkkHQex+AJ0ltDuB2ElUgtPMIIlw==
Received: from [10.40.244.132] (helo=dilluti0n.com)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.1)
	(envelope-from <hskim@dilluti0n.com>)
	id 1xZgxJ-AIkwcC8maps-5sxd;
	Sat, 05 Dec 2026 04:01:01 +0000
Received: from localhost (<unknown> [10.42.0.2])
	by dilluti0n.com (OpenSMTPD) with ESMTP id a89061f0;
	Sat, 5 Dec 2026 04:00:49 +0000 (UTC)
From: Hee-Suk Kim <hskim@dilluti0n.com>
Date: Sat, 05 Dec 2026 13:00:39 +0900
Subject: [PATCH net-next v2 4/4] r8169: enable Giga Lite on RTL8168H/EP/FP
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
Message-Id: <20261205-giga-lite-v2-4-5b84410edb9f@dilluti0n.com>
References: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
In-Reply-To: <20261205-giga-lite-v2-0-5b84410edb9f@dilluti0n.com>
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Maxime Chevallier <maxime.chevallier@bootlin.com>, 
 Daniel Golle <daniel@makrotopia.org>, nic_swsd@realtek.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, linux-kernel@vger.kernel.org, 
 javen <javen_xu@realsil.com.cn>, 
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, 
 Hee-Suk Kim <hskim@dilluti0n.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3408; i=hskim@dilluti0n.com;
 h=from:subject:message-id; bh=zAusn3Gl3ZcAI+1SqkNj+Q1w281Ra+KnaixH446F0qE=;
 b=owGbwMvMwCncbZ4x63W37CbG02pJDNnCPQVBUUVPtab+/PBrXseHDZnfE+oaNYsucz7J+c3mJ
 pvxLWFjx0YWBmFOBksxRZab/rP/p6t7n5uaPcMJZg4rE8gQaZEGBiBgYeDLTcwrNdIx0jPVNtQz
 BDJ0jBi4OAVgqve/ZKwPEF4QdN9c7M+Cj594XrmqveESN+gLf1TYVzfLeKem8eysT19uq77vNIi
 07zLa9ujQphuMNTz939kZtd5+OjC/5HHeE0uHi855YRL3b2/9qRZ3ruPevs0pprePH3OI1TrCOs
 Xujj0TFwA=
X-Developer-Key: i=hskim@dilluti0n.com; a=openpgp;
 fpr=3D4686CAC75A49A69E49692099A8DC6DA49AB13C
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 840244m:840244atORciv:840244swCEjBTVAG
X-smtpcorp-track: 6iq99SPMkM8G.WNk7XJ9nKvhL.z21sJgi48qx

Giga Lite is a Realtek proprietary mode which runs at 500 Mbps over two
pairs. Set RTL_PHY_F_GIGA_LITE and MAC_500FD on RTL8168H, RTL8168EP and
RTL8168FP, so that the PHY driver exposes it as 500baseT2/Full.

The vendor driver enables Giga Lite on RTL8168H and RTL8168FP, but not
on RTL8168M, which shares its chip version with RTL8168H in r8169. So
exclude RTL8168M by its XID. RTL8168EP is not handled by the vendor
driver, but Giga Lite was tested to work on it.

Signed-off-by: Hee-Suk Kim <hskim@dilluti0n.com>
---
 drivers/net/ethernet/realtek/r8169_main.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index 1da64c6e39e2..59a6c3a5a645 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -28,6 +28,7 @@
 #include <linux/bitfield.h>
 #include <linux/phylink.h>
 #include <linux/prefetch.h>
+#include <linux/realtek_phy.h>
 #include <linux/ipv6.h>
 #include <linux/unaligned.h>
 #include <linux/u64_stats_sync.h>
@@ -884,6 +885,7 @@ struct rtl8169_private {
 	struct mutex led_lock;	/* serialize LED ctrl RMW access */
 
 	unsigned supports_gmii:1;
+	unsigned supports_giga_lite:1;
 	unsigned aspm_manageable:1;
 	unsigned dash_enabled:1;
 	dma_addr_t counters_phys_addr;
@@ -2290,6 +2292,7 @@ static const struct rtl_coalesce_info rtl_coalesce_info_8169[] = {
 
 static const struct rtl_coalesce_info rtl_coalesce_info_8168_8136[] = {
 	{ SPEED_1000,	COALESCE_DELAY(5000) },
+	{ SPEED_500,	COALESCE_DELAY(5000) },
 	{ SPEED_100,	COALESCE_DELAY(2560) },
 	{ SPEED_10,	COALESCE_DELAY(40960) },
 	{ 0 },
@@ -2662,6 +2665,20 @@ static const struct rtl_chip_info *rtl8169_get_chip_version(u32 xid, bool gmii)
 	return p;
 }
 
+static bool rtl_supports_giga_lite(struct rtl8169_private *tp, u32 xid)
+{
+	switch (tp->mac_version) {
+	case RTL_GIGA_MAC_VER_46:
+		/* RTL8168M */
+		return (xid & 0x7cf) != 0x6c0;
+	case RTL_GIGA_MAC_VER_51:
+	case RTL_GIGA_MAC_VER_52:
+		return true;
+	default:
+		return false;
+	}
+}
+
 static const struct rtl_chip_info *rtl8169_get_extended_chip_version(u32 xid2)
 {
 	const struct rtl_chip_info *p = rtl_chip_infos_extended;
@@ -6291,6 +6308,9 @@ static int r8169_mdio_register(struct rtl8169_private *tp)
 		return -EUNATCH;
 	}
 
+	if (tp->supports_giga_lite)
+		tp->phydev->dev_flags |= RTL_PHY_F_GIGA_LITE;
+
 	/* Keep EEE off but the version stays EEE-capable so that link-up
 	 * still clears the MAC TX-LPI bits.
 	 */
@@ -6664,6 +6684,9 @@ static int rtl_init_phylink(struct rtl8169_private *tp)
 			if (tp->supports_gmii)
 				tp->phylink_config.mac_capabilities |= MAC_1000FD;
 
+		if (tp->supports_giga_lite)
+			tp->phylink_config.mac_capabilities |= MAC_500FD;
+
 		if (tp->mac_version < RTL_GIGA_MAC_VER_61)
 			phy_mode = tp->supports_gmii ? PHY_INTERFACE_MODE_GMII :
 				   PHY_INTERFACE_MODE_MII;
@@ -6869,6 +6892,7 @@ static int rtl_init_one(struct pci_dev *pdev, const struct pci_device_id *ent)
 				     "unknown chip %sXID %x, contact r8169 maintainers (see MAINTAINERS file)\n",
 				     ext_xid_str, xid);
 	tp->mac_version = chip->mac_version;
+	tp->supports_giga_lite = rtl_supports_giga_lite(tp, xid);
 	tp->fw_name = chip->fw_name;
 	tp->speed = SPEED_UNKNOWN;
 

-- 
2.56.1

