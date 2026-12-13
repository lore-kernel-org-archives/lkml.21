Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181169;
	b=LrX7+nZFpx2eN29jOI3s1yStIxtZ2gBlQ2SMSNYw6phIz2YVqtick6pNJfB7l3jdN/eX
	 98faUM3NAG4cdarXCrA8lRLyE/dOStVpga0MeNLG4WeFKuDz7bkycV5uFwbnBGBaoIv0L
	 AjyBKBUHLJDo8QvUWoIZwongPMmJmnPtYZesCFhFjOrikxpIuIFghfYG8Fn2RD3ijwHZl
	 BKB5mXeT0eVl5e5/UfPYAxJ89eo5SfnU66pwXPfF9wZqdq8WMz9CbS2I2h6K+q8Pa+TXB
	 vrN6nFApRtAZPSrNSt7jbJFhR/3jOTn4s9ZsdfsE1WNW6qXIyrzWGjJRTMzy5IK36dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181169;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=/9Htx5XCFgQ26ySZNfEGtLKjgITq7IEXoYTOZDYh9po=;
	b=L5zb+5v+eIZ+PYkk4roYrRus2VPcy4FniPGQf2jfBT+YyRgBwXTqqule4HRxmIxJhVJp
	 3BvNRQ6qnqRqhiSqQM4tKvNKbwQpsZVth2p6L3DgwJ6GOkErPoobi4qUNVrGeHDergk8b
	 9Otiix5dYtWO3r3TuPLuatnuSePOVUrKP4NaeXWMbYYVXdj3AKPn48TdpsNdpkf0gig14
	 oNWRwReZCcYugRL5TBPvpt487k57ziLDS8cBC9s85L7TLruv/ysMug0nSQbGHL+DRquY/
	 VQCIINJRbKLBoZIN6Tfm/sf6B9iUP5kHM7I2f4ReSrMTWKCTj38gaCVgsgeb6KXt8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=BzrgGpjU;
	arc=none smtp.remote-ip=66.163.185.147
Received: from sonic305-21.consmr.mail.ne1.yahoo.com (sonic305-21.consmr.mail.ne1.yahoo.com [66.163.185.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FC2606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FC2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=BzrgGpjU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797181168; bh=/9Htx5XCFgQ26ySZNfEGtLKjgITq7IEXoYTOZDYh9po=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=BzrgGpjULtcsx5OiVki51EIXbSjZvn8cZkOk4NzZnthRZChF9R1U+DE5ljcY06pBgKz1JBjg2nG
 lVQsaRnycJHFcLJ91p+IbMhd4Df8QjzrGya2ou6lwP6Er0VyoGQNndKz0AWqKy/MHvsQ4kPulEPou
 0xjopPpE3e9rlTqeRJZZpkjDXR8aLRAPf6E8ZzxHI5e9VlsG6e3zeoitXdhZiLaXQAc6yaZ13NdvG
 IsvEWo11FynU+RTFBg7of1zOC60gdQfL+xe9P87cP2+MK4bTJ4k5GBd6jnEdpyZRLN9cSTe2TzhSg
 MI5fhjHdQG1wFZO10UzYQyqM1v4CgYMNDNEw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797181168; bh=196DkJS+2lEVM90THSxwqYaBOxezo5XUcMRXOP2N8X1=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=BYCiK+Byh3VA+KikNwWlo5tts/+
 nEY3bJ5OBsDf9hiAo+jzgZo+GGCnYzl0z5s2C7WG9RXCBH1JXuEuenA3xOxduTgEdQ/iWGYy3xovT
 DWCQPGkSJ+aUAqV9n1mnwoyz0H3xxvYZhQUr35GYdVj+Yakaf230gKVPEjWNgfcPH+QuYKTREUvss
 viCVDNDuMRhlqR8noVebKANxKD1cLomW99DvOZgVBEpPey7oA0rB2citgZRxtHv/zzQEY6CbhAaC1
 ZHAascg5kE+uvyGzdHo879sP74nKuEKM2e+rfysWTF77IczIZnSadZxjsMArW8kVJi1zS35sNXBGt
 Q9tUpLQ==
X-YMail-OSG: haBn59EVM1lnLAe0GEhQ9LtYEg.7Va.xiLpHHb6hu_uMtwinYYqxNNCfzhukI6O
 iQFpWSukH73sHMsSlflU26pmJgCEXHOQP99olDdPF7UEgX3l.2.GXqeuRTnxPMDVn18BSjy3mSX8
 DxYfmSSC0NFyoot124GHuCO..H7YYrMCytRaAAcrp2dgLrSqD7x_Sx4TjCpzzKeQQXvJnrA8JYv5
 pqYMbV76eI61wjBaMQIQBc2UhvWrJJcHwQkiJ7yoBmVo6cL3.yA1b8dk7NkK33u8F9FCdwHagay6
 xCAw7sOLX2zIVe..m2DaSgDe8AuHhf_2fWurpub1gxdHKuBTy3xQ_W7w3NwhF9neOwPJTWa_GV3b
 sS0YPpR2npv7L..Vcxsw7MpPRcw804FjkRH56yAUhb7KmYG0DLjHTtICVaP8mCQ44oPa9I_lB_Mw
 Rj9z_oeHWBjFQBosoIWHRlKQ9oEnes85UfiUOsfigcrvzN8gLbWi3x4tagQgWyqJo71rA0NFNXN7
 cI2Zn6ZmwXY9KzhYMU5QFMRIhTBBAC5zsW8nmWb9r57Fdy9uAeEqpW1137FJfTvJVgZiXgUGfANl
 HOyj2ZEucMb2IgSI1yHRVf6nEat5zRvK_amgiyeC32XCS_G3jkdYx3grSFVa8uOnxPKkuHu0ZxND
 gmOHXUPd569Ez383jMz.XCHGWxNCnSPXwLz6GXS0k5PncPxBmIVMwExmtAcr_.rjspkVkTM3rjOo
 pLGMvgGwLee0VglKbKPWBtFEdT_cYUN476F6RuOuEB1wLwI4u33wr3JuKpuuh0LNsDWvlxBUTuv1
 uZsScGavCax3Piqo751Ik4Xe8x.6n5yLA9xCTR_oQxduCWMi4UvRMkJcKFPeP.uqNlfSks37TSFr
 LjsQ6r38wrc29S.KEvembDb5pdii4AMG.9B9.aPOfSAeo0pRKYNB7YBbGufRVoM4lDc71PpdXSI0
 ZMLkeJx3U3kbpkwoEWpznD4nhxLNXuzSc1UDbRBfZyzAFxf6n6edxEDKcMJvrVpehBSeHXkTvOsv
 l.LUIqzNUfGjdP1vozTuAz0u8s_dmHjQ4uOlcmsFjw65L5LWixq4h72QG9gxomALy1PVu9k7wgXX
 1l0i9P1794NkATfTpbMo5bz7zXK9yOezl7Bbv64nXr6g.h4XFZXKPkgGrZBdueEqR6I3HfJCAH_z
 .Qp3bkRvFeVo6Knzx7lHQWKAKyJUWGCjbtbR3xREJ6AhR_.RHyHJIYLkCXPg3C9rzoKGxF_Xmgqe
 A8QbS6L.rmKzueWBmVnffT9Nxvn_5pWzySY5.yLHB8AH3dePxbRAG50zdABT5OdAduRpwve6SZO5
 rbpG3jy7DLaRKO7am5ocnZxY8Krp1ekF0ixn6ecmnX.4t0v3RfkKV_7HM9zBhYOxQWFQn2Dl4NoY
 4W_OjimYLSLEwt9sOFZrxZkN5mWMyR7b.tkbzThv.evj.wsgA7129JpTS.O2TxSGOwty6asOy9Wh
 p.EyJKcqCh_dkhf7xL.iWMDR2U3pSbXjmduSNTa5Pm4Lye2Nro5cCFNUplL6x3p0vl4jyQtlzQze
 QbDEefbcXZtzbgnyoxPN.ZNN6S1VRZMeII4GA6L7CRL3I6tO1En4NcCwy7PFJBtDf6DUf7nrSPz3
 g_yfDNeMLMFbeYEDUfm7g2hEDPEMbI.hN.5FJQOG73fK3YqBhRAiebsZPwXOZ00JWz.aIFGBPpih
 iZ2HlyMkJKQ6Yxmh.KAc4cc6EmOnKqzVtp4SUm3G.UNejBuxhZCuY6w1H6dh5z6vfx.SxkbmHfBa
 hFAv2MTEzzMCESaj_b2hN9TrXLa_V0kdvAUGpAtKzoLHnBOzNzTxozN5b8kvLBblwwDOiCyL.zYo
 9ER2IYlMyuC2VIkEQWawvoDqlPe_KcYCotFTydaF_.sKYv2RpLhE8uDskbMED48yAZas8GxNH8VN
 PMYCXBGRlF068xqGdd_GzA2MkSi5f4tSy4OpTryVxYJvTwjHAE91wdWtVlzrlsokj_UiL95.5J3.
 NcgQ0ILUnh7Yfm5.2.cYfXWn0bYcgKjtCxIWZs6QdW_EIcCVjPXvu3dhI7bHikM6zyLmxUzFXVpd
 FzbTifjekMf.NsSHrEL.TToZQE9GbauwKYfUpw3DPabzLd7DndrrfSxGbcXjMSEp2ecMb40C.Kr3
 TbOuxXUUGL3ODaqfVP0dm9R8q7.wYVclkCyw_NkMfUnvPH_hGS5DE4QFtIHXSIpeKx5mMbPe2pmH
 .W2MsCcTv3XmX5W5oPfXeTcMs0P_Ls6wPAAzAAkOmFxFYu5__XKvEKp3b63oz0Zp2HXMtlcN1eHm
 K4oOsIqd3XTSoJWMMbZqxU6SpvBL_a8vF2JV4MIDxo.rFAg--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: e76a0f8a-979b-459c-888d-60fa94879c95
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:59:28 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 9966893878b08eaa43071d3c6e8b130d;
          Sun, 13 Dec 2026 16:59:22 +0000 (UTC)
Message-ID: <2fddb667-3e4e-4521-92c4-f246551f7643@yahoo.com>
Date: Sun, 13 Dec 2026 17:59:19 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH net-next v25 15/15] net: dsa: realtek: rtl8365mb: add support
 for RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Language: pl
In-Reply-To: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Add the RTL8367S-VB (chip ID 0x6642, version 0x0010) to the chip table.
It is the first chip of family D, whose handling was added in the
preceding patches, so this is the patch that makes it reachable.

The chip exposes seven ports, numbered 0-4, 6 and 7, which port_mask in
its chip info describes, as for the other chips. The SGMII/HSGMII
SerDes sits on port 6 and the MII/TMII/RMII/RGMII interface on port 7,
as on family C, but the external interface indices are one lower (EXT0
and EXT1 instead of EXT1 and EXT2). rtl8365mb_family_d selects the
family D implementations added in the preceding patches: the force-mode
configuration, the VLAN 4k accessors, the PVID handling, the L2 entry
(de)serializers and the QoS priority numbering.

Unlike family C, rtl8365mb_family_d leaves jam_table unset (NULL), so no
family C initialization jam sequence is run during switch setup; the
subsystems touched by family D program their required registers
explicitly. This matches the vendor RTL8367D API, where
dal_rtl8367d_switch_init() returns without writing anything. Several
addresses of the family C jam table are other registers on family D
(0x1303-0x1305 and 0x13F9 port_macForceLinkExt, 0x13EB combo port
media, 0x09DA mirror leaky/keep, 0x18E0 RLDP). Tests on an EX511 v2
pass the same without the jam, although 20 of the 26 jam registers then
read differently than on an image that still writes it.

0x1200 and 0x0884, which the family C jam table sets, do not control
the maximum frame length on family D (0x1200 is the egress threshold
and IPG register there; 0x0884 does not exist in the vendor RTL8367D
register map). The frame length limit is taken from 0x088C.

The L2 learning limit is the same as on family C (2112 entries), as
given by the Realtek rtl8367 common API (rtl8367_common V1.4.2), so
RTL8365MB_LEARN_LIMIT_MAX needs no per-family handling; only its
comment is updated.

Tested on a TP-Link Archer AX55 v1 (RTL8367S-VB, CPU port over HSGMII
(2500base-x) to an IPQ5018) with bridge VLAN filtering and per-port
PVIDs, and on a TP-Link EX511 v2 (RTL8367S-VB, CPU port over 1G SGMII
to an IPQ5018). On the EX511 v2, jumbo frames up to MTU 8992 pass at 1G
with only 0x088C written (0x0883 = 0, 0x03FA = 0x0007 after reset). RGMII
mode and throughput above 1 Gbps on the SerDes port have not been tested.
See the cover letter for details.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
---
 drivers/net/dsa/realtek/Kconfig          |  3 +-
 drivers/net/dsa/realtek/rtl8365mb.h      |  4 --
 drivers/net/dsa/realtek/rtl8365mb_main.c | 59 +++++++++++++++++++++---
 3 files changed, 55 insertions(+), 11 deletions(-)

diff --git a/drivers/net/dsa/realtek/Kconfig b/drivers/net/dsa/realtek/Kconfig
index f1530ba..e366632 100644
--- a/drivers/net/dsa/realtek/Kconfig
+++ b/drivers/net/dsa/realtek/Kconfig
@@ -35,7 +35,8 @@ config NET_DSA_REALTEK_RTL8365MB
 	depends on NET_DSA_REALTEK_SMI || NET_DSA_REALTEK_MDIO
 	select NET_DSA_TAG_RTL8_4
 	help
-	  Select to enable support for Realtek RTL8365MB-VC and RTL8367S.
+	  Select to enable support for Realtek RTL8365MB-VC, RTL8367S and
+	  RTL8367S-VB.
 
 config NET_DSA_REALTEK_RTL8366RB
 	tristate "Realtek RTL8366RB switch driver"
diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 0ada87b..bdcd6c2 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -70,10 +70,6 @@ struct rtl8365mb_family_info {
 const struct rtl8365mb_family_info *
 rtl8365mb_get_family_info(struct realtek_priv *priv);
 
-int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
-				     bool link, int speed, int duplex,
-				     bool tx_pause, bool rx_pause);
-
 static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
 {
 	return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 5425604..ddff052 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -89,6 +89,18 @@
  * things will work out-of-the-box for other chips, and a careful review of the
  * vendor driver may be needed to expand support. The RTL8365MB-VC seems to be
  * one of the simpler chips.
+ *
+ * The RTL8367S-VB (chip ID 0x6642) is not part of the family listed above. It
+ * belongs to a newer generation, which this driver calls family D. Its
+ * registers differ in the VLAN table, the external interface speed and RGMII
+ * configuration, the SerDes, the L2 lookup table (FDB/MDB entry layout, no
+ * EFID, LUT configuration registers) and the table access control register,
+ * so the code paths specific to it are selected with rtl8365mb_is_d() or
+ * through struct rtl8365mb_family_info. Unlike family C, it does not use an
+ * initialization jam table: the vendor RTL8367D driver leaves switch_init()
+ * empty, the max packet length is taken from 0x088C (selected by default
+ * through 0x0883; the alternate config at 0x088D is not used), and 0x03FA
+ * is left at its reset default.
  */
 
 #include <linux/bitfield.h>
@@ -119,9 +131,9 @@
 #define RTL8365MB_NUM_PHYREGS		32
 #define RTL8365MB_PHYREGMAX		(RTL8365MB_NUM_PHYREGS - 1)
 #define RTL8365MB_MAX_NUM_PORTS		11
-/* Valid for the whole family except RTL8370B, which has 4160 entries.
- * RTL8370B is mentioned in vendor code but it might not even belong
- * to the same RTL8367C family.
+/* Valid for the whole RTL8367C family (and for family D, RTL8367S-VB)
+ * except RTL8370B, which has 4160 entries. RTL8370B is mentioned in
+ * vendor code but it might not even belong to the same RTL8367C family.
  */
 #define RTL8365MB_LEARN_LIMIT_MAX	2112
 #define RTL8365MB_MAX_NUM_EXTINTS	3
@@ -827,6 +839,10 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 					    bool link, int speed, int duplex,
 					    bool tx_pause, bool rx_pause);
 
+static int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+					    bool link, int speed, int duplex,
+					    bool tx_pause, bool rx_pause);
+
 static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.family = RTL8365MB_FAMILY_C,
 	.jam_table = rtl8365mb_c_init_jam,
@@ -848,6 +864,24 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.qos_set_untag_pcp = rtl8365mb_c_qos_set_untag_pcp,
 };
 
+static const struct rtl8365mb_family_info rtl8365mb_family_d = {
+	.family = RTL8365MB_FAMILY_D,
+	.ext_config_forcemode = rtl8365mb_d_ext_config_forcemode,
+	.vlan_4k_read = rtl8365mb_d_vlan_4k_read,
+	.vlan_4k_write = rtl8365mb_d_vlan_4k_write,
+	.vlan_port_get_pvid = rtl8365mb_d_vlan_port_get_pvid,
+	.vlan_port_reset_pvid = rtl8365mb_d_vlan_port_reset_pvid,
+	.vlan_pvid_port_set = rtl8365mb_d_vlan_pvid_port_set,
+	.vlan_pvid_port_clear = rtl8365mb_d_vlan_pvid_port_clear,
+	.l2_entry_size = RTL8365MB_D_L2_ENTRY_SIZE,
+	.l2_data_to_uc = rtl8365mb_d_l2_data_to_uc,
+	.l2_uc_to_data = rtl8365mb_d_l2_uc_to_data,
+	.l2_data_to_mc = rtl8365mb_d_l2_data_to_mc,
+	.l2_mc_to_data = rtl8365mb_d_l2_mc_to_data,
+	.qos_iprio_to_hw = rtl8365mb_d_qos_iprio_to_hw,
+	.qos_hw_to_iprio = rtl8365mb_d_qos_hw_to_iprio,
+};
+
 /**
  * struct rtl8365mb_chip_info - static chip-specific info
  * @name: human-readable chip name
@@ -938,6 +972,19 @@ static const struct rtl8365mb_chip_info rtl8365mb_chip_infos[] = {
 		},
 		.num_tx_queues = 8,
 	},
+	{
+		.name = "RTL8367S-VB",
+		.chip_id = 0x6642,
+		.chip_ver = 0x0010,
+		.family_info = &rtl8365mb_family_d,
+		.port_mask = PORT_MASK(GENMASK(4, 0) | BIT(6) | BIT(7)),
+		.extints = {
+			{ 6, 0, PHY_INTF(SGMII) | PHY_INTF(HSGMII) },
+			{ 7, 1, PHY_INTF(MII) | PHY_INTF(TMII) |
+				PHY_INTF(RMII) | PHY_INTF(RGMII) },
+		},
+		.num_tx_queues = 8,
+	},
 };
 
 enum rtl8365mb_stp_state {
@@ -2043,9 +2090,9 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 	return 0;
 }
 
-int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
-				     bool link, int speed, int duplex,
-				     bool tx_pause, bool rx_pause)
+static int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+					    bool link, int speed, int duplex,
+					    bool tx_pause, bool rx_pause)
 {
 	u32 r_tx_pause;
 	u32 r_rx_pause;
--
2.53.0

