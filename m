Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177870;
	b=P9xo8pOd9kP4iuJAagXXwVBXNbh+Pk58HeJ2DRKgJOf0dPdL6zhCDUBCqCCeVsuBxp3D
	 7g1cp46XbA9dGU8o2PP0oLfWn14EXvQtGaqpPPZ5BQ5oKHVxVwo7mJ1FotWTdWi+YAkpH
	 99ZP5D1ajV2m8O1Ko+Uwj2JSs1xDjAs0xvBgtyaKBGyp5oI/4ju0qax+sUrkb9lZRqQyH
	 2YlTuSgj6byllEO/7Bbj++xrFleUtfglAGDuWJ0sVx/7cA+mbyTab8fEq/TKscohUMsJL
	 1TSoU9OQbEQbnLY0C46bjYSh15L90p5l2fhy2YSxoV3WgHS/q4i1UpXuPK9ZPQo9l+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177870;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=/9Htx5XCFgQ26ySZNfEGtLKjgITq7IEXoYTOZDYh9po=;
	b=auHDW2BqhYF4lnFDLtq5BFk1S+fI/1YPopE0kN5jglUK/p1ErnjV74eB+ZCfkrY9jkvs
	 4OZ3v4UH4S78l85rNHw1iGSP/JALQrGWN4ecneTzcTHisPgNbJxkCKoRMw4K2aFv6E5dc
	 CfeMrO3PhjXelp9odOfQPUHS2LIcJfGx90s6Vt+6fJ6MNTecAKQbC37rRHKtlyZGWVsdR
	 CXfP8iyOz++Vvdd3q8Fxfv+V/f9EKMr17f2Y62bELyLYzYb73xvYE/Pr/TwI5rDz8wHOm
	 aBPIHwAY8cwvy0r5481JkdNGmsBPvUpMucJouxEk1w8bgOiQL4lZRoQ2gH3Ck5WJkpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=D5suOgRc;
	arc=none smtp.remote-ip=66.163.191.147
Received: from sonic304-21.consmr.mail.ne1.yahoo.com (sonic304-21.consmr.mail.ne1.yahoo.com [66.163.191.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A50606A336
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4A50606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=D5suOgRc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177869; bh=/9Htx5XCFgQ26ySZNfEGtLKjgITq7IEXoYTOZDYh9po=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=D5suOgRcLsq4lafsr2buug4NVuWauWWOlYNuu6n29lDk8WYd/DNQRK96QurKEVUN50vB0y67YvY
 aXVBx6UsEFwOKAjpYC2x7BQEjdPVDwzhUzHifNbCAuZxFB9rCKfzoq6ZiPNa0rA7F863OgBtA6/hQ
 rSg8TBPM62SJT+0ZNPgAepTbk72KiAkr47+VcJ6zl+/V1rung3nOgos5dVzJHoynGeBmt/2O+R2nt
 eQ7V70bMsn3XOpVwNikrLXpW5R2OK68KjokWfVbFKoui9W0G/DRrvrRpA+w/txtGkyGno+ULN2oOg
 GS9GYZCzZ2kApNk93hVeJnEV4sEItUdL+LBA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177869; bh=+N7DvZQS+14oqbv4HaSGKSVlCkjWgWFL1we83LYUBje=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Et2J8E5zLKpWdLZIplvAmXj1XOE
 KTkUEtlTN9FOA4SkLMCah5bvzvl538++GglZiVWKMfBdbHCpwv+v+nFWr7yrFznHHylUwEhu7dDuQ
 YP4cBaW+a3yCg0sARFyKNUILwefGt8Z4ZbSfhaUXiGnUslQkCzc7p1+pX4MQ86YQer9PvJIqt7S+u
 raxX3IQWEolIlnqSp6IZ1nux0/gDtJUjDk2ERe0+6NAIIsBlO4izz3l5KKEshKLZ6TVDWcP+A4nVR
 aGiL7f+niiwrQ5yJ76xlU8oYCg94/v8YFsuzsFlRn3QUiy78xIZrQmrfm72RH4yT3PaGSQMo1RgrS
 B+z4Mdg==
X-YMail-OSG: C.zN.zcVM1lS4hQx_Iz4knBY8VBggCpLY0Pbt56ziiWumH.8BaHTUZqom1nNBgm
 wJF2mwiEEdY4wyM2clGpdmvPuzU13Jmlc8xNFSNRwuAKEBfOU6M.SyWc3t9uvCW7ahgMJ88.jbvC
 Wg5MhZfuU0DOj3dT7gnGuzBFzJHeWWrhsD6EmgmyhPvDpFl3fFwWzS9gDvl6mK3.pr8Dcb0W4YAt
 d.4DC9jQZY4q8Lbp2Gl7VJbTrRyHsuqupexuVcEXclvbpjjg2JxKJaT9ANsr3X6ht8c2C8v8Ilfo
 CnyYxoUcG5Ic8zRy3fE1PXpSle.w_FGgVbSlXgcsgFLXjE4By4zp8kqqVzC0gzjGAqTp.rlV0MEc
 oiJrqlFRptMdt81_q18IjmWL.l7lh6yGTWkJJOoOfoMLW9qpe2TjnCfD48XlvD9Rn_EgdmWaAZUS
 1Iefg9GLWip5q_S4FD5rUIUqtSQvWG7VGlwvU7vQSoCXBvGfyo_HjIaRcLNLkbB0nlJ_rZW08Ndh
 k2eCFqZen2jTvrcGscIIrt4br2HM557hMBl8hinEjYDr8Dj69DHCbroEQAtkkjZN66nvAETeos4m
 f5xv25iElGGOdoxGyKFjeW0p8qr2QyBMdGBEHloWUBUZkRIxuaLYm6lkhsMAglEtFb8Q8gDjFBLD
 9X_jtFOecb1RGNMjwYbUqMX9umf43QJk6H7ce9wtDC7b4N6_6OzqGOLUtx6NgA9JQ9RBaRfArVvf
 pvmjcqJifxk44VFh5L.zytTHVdu6ovgvJU5VzhFva9dU7QAquJJc535jLNsql8mdlklKfcmNPLxT
 WCJTg5IyUvDgUqu8BukMd4l04.L9s2n5bxFr211Kvjoa31Z595ay.iO5iUiTJt4GGBtNNl97LMJz
 EK6LWhKAVs7zxjzlGIEDWXSM3NbhO5EfFsO23MgDFqWkksp4PFEEvrIPl2fXN5QeQEb1X1XP5FX0
 9v3MiY6ssptGd_MR_r2IP7XVe36I_lnD0psiNrFkqFSbtBMa6ORiGux2uvo92MlDGT0dc4Rd9UAj
 4.4zfpeXxIVKbAUaI6Wr7DJ7aoByWfl.7zoj9yDL4euayptio12Xh8RkA7DPxihFJO5il3DBHvxU
 99opsK6pxe1T62cXawCgq_0_wjsMuI76l8M8yXoE2a17HWw2TKZlwUU1ptHMkFd1TCGaPbi2qPH4
 5i91.PGGMWuO9mRBRAUWbPFTrf24x3rVYacn89brZ3qykfXJG9x.LJEWfOs3lU5QgnwXmryK5.9e
 usOdMycSXpPPOfn3SjRm1dW5_OL7ramCg7VJjpGU67YC1bm3YIUerkGUhYS43cC2OSV0qdMcZ636
 Ky_bGL1BKP.lmBNT11qkX.uHup_veLqBKKWs70pG7L1v6AVI69XedWpyG3TOxrZryVC3whABWw1V
 hUXn.kIIfs1UtKA0rkb1wXtaFYq3DYC_PI0omlj2GbgmED8sSRlMkLnF5YebC.QiYGe_SohiebXu
 i_tbI6TAZ4VP3KDry3xXxxP8NB5YgJnDpbuou5O0gLFYwGpHgIe3GD0qn13VxMLIAUdLRlNp670p
 RKS1ZxoEMFKBKYd8Z7iUd7wKjsb4l.AgeE7cNnu0V8VdrgevjZ9NtIEL.I48ZyxQ8.O2eqksSf0h
 JJzu9Hu8sw7z_zzOyL77m.U9zmi9.IdQcZefUd76z8wLCLkSvO9mHo8IG45mDdhHmmHEfR4xfqD2
 gd22Gl1cFD24B.aWWzRihjc3QMLwAby7wHM_W.BTa1QhmT.4x.Efxi7qEHxu_yLoGJ.APDUQXKjZ
 sp6hQMpEry5u6avKJ.8e4h3LmzxyE.zjVBKPtoV2P05jHa3OV3RnJAALZrU1apwoEqAgXoBAN6y2
 sWmvL3duBFT3D7NEipuYthA7T_S1Bqh_fmnI2VRjRgNNNPlZhp4BIMZGTJj_cWThvm.LVkt1aBXc
 b.7hRz3QWR0m1UTAHFG.LVhYwZMMUbHa65mXhOfGrHhJA2xpyNUU.fNTyuV8wCWdagTZVrfV8Ujw
 LMd9YwipiZkjelGjAbWQ5v38iBiwEqLcvHnXzW2oo.mhliCwwXcOR92TkFEqPeYurYE74gG.KSX8
 MkwOxNrPazO9nTETlJQ.h.9AL6DzpDRNzxq0zOOsFYR6u2dpFWdjLWwecwVpKyA_e5Hp4N1qVwA_
 8XcnqhaAmxgGD8oeDx3bxdXccTkdkaFjnK6gonfzUMX4LzO_DXSCRmbL_OR1t7s45aIWvL32kTZK
 YryULVNuUz2EuI3NLgtuNzyKqm4zgzohXOMGd580ibFbiZUF2cZuRCwn3cxQ96gkxa024982Rc7T
 xzjr034lIuvi6EpdcLJat0mUU5OsSoEKDZZUmOyzcGRkR8ibWXggX
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 70f8a95a-7e07-45f9-a92b-55e1ad67f22c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic304.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:04:29 +0000
Received: by hermes--production-ir2-7c4859dc89-8drgr (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 20d8cf4194787f3a08735d7d9f4a17c1;
          Sun, 13 Dec 2026 16:04:25 +0000 (UTC)
Message-ID: <212cce41-5d09-491f-9a4f-0e04aed64098@yahoo.com>
Date: Sun, 13 Dec 2026 17:04:23 +0100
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
Subject: [PATCH net-next v24 15/15] net: dsa: realtek: rtl8365mb: add support
 for RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
Content-Language: pl
In-Reply-To: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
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

