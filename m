Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264322;
	b=Hw6y+STEdnCC0bRUF7w/KW47uinZUFdpP5x/D4l3g9WilER9vG5peNkLsWZj+ngTFDFe
	 k8CT/oOtX/ibY+jI/SMlyOjWR33NCoN/WuOJtXkFgkMJRpyfFjOrZ9ZBjc7rnK4+sxtuE
	 9N0ew+2cxp38XP0/BQSFXOR8uCRgAP9TExJYdsZMJiMbnbn86Qd+WAfepGZbQpMKM/Hcu
	 uI5Gy4N9mf/LKNIgU8uJdJskhJudyEH8BdC3HR3lJFLhm/9MPT2UJQKsY/fNwAqEyJ8wu
	 FAj8Dr2hhrv1OlrDDaek5FdHOxY18+KOmRBwaLOoCVk/waqyFcwjxDI1i7VOSTBDS/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264322;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=GKYLKzvKvBxlIEHDU8xbkvZ8Ioi/oyQYUjNhF09IRzU=;
	b=t5AQ/30yriFfUD2he52fnN2oSSlPfYyEuvshg+kap5+x54F2TjXMLgdhD5CFPTyftcSM
	 n7kzAk6XrQppJUYaf2L+bA47biRs3t330tV68WWf8fyw2Pq3x4ube2YJ8RPuQ2mOnKQVa
	 UdvdVMhXCM+H/1XHe2anlOySE9zFwd/1NnyFkXFft/vccKiRNexWU9UEMSeHvi6p1sUc7
	 w0tmP3KMx6U7gHKsx4q53N9ff0WspE/kOxbdrNx+fd5eyE/S7ntyi2AZqIrvmX3qJ04kQ
	 PPKn6FYP8AsB7jKJd7noi6phugmJ16FW154st+87qoaLekl+Al2yb3J8Z7g79A471nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=OD53bX8S;
	arc=none smtp.remote-ip=66.163.184.44
Received: from sonic317-33.consmr.mail.ne1.yahoo.com (sonic317-33.consmr.mail.ne1.yahoo.com [66.163.184.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF1F606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF1F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=OD53bX8S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796264321; bh=GKYLKzvKvBxlIEHDU8xbkvZ8Ioi/oyQYUjNhF09IRzU=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=OD53bX8SZw6Vz+tO0xeCM4SomGt2+DYbsUxdXaNtGh+VolVwU/OjoxrDaRCRUAZh2FHz1t8ZLn6tIemEhqRT85RIhrHKgA/1E9zx7jfdrpytDWHs+FDGuWhCsfQOuE6uRDp9Am7tz9wotSasr/939UqNkOUv4K5IjUdWovpzlflqSwzPnF3nO/EH9DODUFGMUAyiP6ccr+WUPUA0Shd/5tAwhVt9x2yDxZc30OgT9vPH6aySfumVShsN0KY1Ke2YumBS8DYGgjqz2K8O9teuyFClDdUKPIO3y/gOKkvqUTldFztDm1faU2cdSamD7a8j4LCzcXf019n5wVwDFpkZhw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796264321; bh=b8k2wPvxmvL8C5dJtWqtmGAjTNoLu2lBJeQyas3DKf4=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=IJ8vNgUa5MCX92ae0dxF7M7RFXcgnne9kQwa1SBqbV1uMEtyquZLp9XrudgNn0Si3rg0aUvzgh6qsgyqDIad0FOtr4i4+6Y+Tyc1Biprgx1vIC3fYSW/udlsSKPMy7r792NOI8WREle/JFol1Td/b+ESmzoaIxzrRUd3RlT5zAxKaVfJ7NN0D2WHEKGxTzsG5aC9MxbssUzJArSVuJdw8uJYTLRvuwe+xGJgOtTXta0WOQvIj3jwN/pUkDmuhThpfU8cPU+REDgby+jr32ChLrJO2C6O/tyq3+8TiVdH853HF8DVtQdWAu1kCWfYWLy8x8yv0kr27ANoB4WrWPaayw==
X-YMail-OSG: E3W9Xp8VM1l76rPD_8ufQYxdJJhXLVRrL88FEb7CHEmSg.N7KVciPNHG.LJ2PPD
 RsREoj1is.Ysoh84FxuU6I0dY1CpHrXpikhv8YagIzvT6Tpgj7KxeidBg.WGhi.PZXsprxWLce.f
 HvgKF.AEtbHI.0f.uVpwvidSB_dx8s48M7I3fxWLtDpd33nxBR4OCttblPVKmK3OVSK9tVRaqRIp
 Lrrcnommjn63ccewJmVfJxTKJtLgHRFewxhVl.pWOK1Nzh52SWbU8WDr7qileKee2PyjAdUer.OL
 mTuWQKmCkSLOqSmIukRYptiWrhctU1na6odWvdQy2RbvRaYH6mZKU0I7i.bG5Ar4OGCpdGsNKnaY
 04G4UKOkOLqWfIe50iTY1_ftwXYinxQg8OY.KuTerOFTVKPwc.CV0nA2vscrIw7q1pRltlREJ.zb
 vBghZprS7DDmuNpMzaCmxuhIK1zQOT2br.qc3FSKumVsOCbdHxSL8DFtidem8eBG8vkkuQ2UJNOl
 e39sigxaY9QX40Say7hmGclWN14F44XjxDmbXpUXXrVqwnPn7Q3jcHqj4P6GH85Xy5VGb_zZqwvV
 uotsMtK2qESK0zdjbzhXxG7S1Ha_cspUufQB1eRtgv6N2exSJbm9OTPq2pdQCbjpR1UB0aJqjOj2
 pn2wvmroPvMwOc_vcFVXvxjQKVFrfq7VaI44qKgzzWa0kFStI48eFrzUkBeeQzZgYnvPVk__ogJI
 zVq4e3U3.DuLRf.HWDRcs.eIk2vF64SHnrFZXvYfGZ8.q93r4BV3TbizEqaDt.5H472OCsW.h_IR
 JlfzUGul9T_pX56SgRl5iO8Ks7XRJqtp8acBSD.mrqV5PVqeQoBOFlGO3V9g7L2dzYutg4Ciw4Fe
 5SlJRidQoSseNfaczcpaiREEc7a._HWZUy6FY60e70iUErJ_.wSWrPj87eCPQ5iSIKOjDo_NeiH0
 pcCvsPKe54Sl4B8Ri9Y3SKYZkkzMFMR5s.nimvHc9WrITFfgJC598S1ejvGlbtIdhPfTEARLjkPX
 jSFv_08TjCq0eAI.jAegsGegI6fyO.R8EYJS3Vd3LYMhGeN5sII1cwEgMm1wzofntjLZ.rcMGkif
 6Cu4eYkl3mergU2AYyYXV7R8iMEPpzI_OdBTabHF6UIM7zS23GzehcZw9G3UeD1IK1qTnHxkSYnU
 G808WuY8rnMGfDtWPnnuAB09vySH9L8dCEHrMzpgwtBdAGlG8kvX86DUdaBcuulQUkixLI3Kz4l5
 whQUuOUzUTIZCYX6wB3ghAKPpLdjK3tY2MiNZBBocnC7dHoQalte_PtyAedW4OXvdjlLvxsoqjNT
 kcNl0JeCVBm4npRT76fig03U4_MTyS7cotdFskmf.Wydcd2RxlnRNeOdTunqJq_KCf_0u4RH_vOl
 BipPHHQa6m3IkaOgs_oz6KL_SSWLi6nkFOd2Orkn95B36jsi1tdxKl6lPh6xRia8waEgOG1wvLye
 EfRT_pfFB2r7Dr4qC.ocFWk0wXeiNXo6XO7Wl5NP512Ptlzy4i5IzqzWfBzG_B7zu8TD6A7CM4Gq
 .HPFCLo3lLWCCws0T4RXe.TQz4j5Mf2o8NSmKZd0D4lYGJ2.bFnwtb0tx3S75ofdjUYYBLXVdsbV
 rFFgqx71dxu9Wo5jzl18DGFmRtmIJBrKlwPu7E8OPDW9NWUNJ_BnY6hDlUZcyV.TkLrBeQIEDLxl
 42aaCBi0VDvuUij1aJMHAPGtEcYVyVho8wHdmfDeaTUrS9uHi5T__5I7M1N0VPPg3sgeynPU5IP6
 b89PDhTZoo6FdYce6jkUQlZCLrNfbrHNlqHUdiPDUyJFvyLcnTRQA8F2I.7D3xEgeWW1ZE6bpqOp
 f.ySKMoAJzLbxgloFezGhnTP6hFw0SRfPXxXPRHbt6CUGgEdakRaf3mcMnDgAb_VeEIzLBGTI_rW
 HJJ1QtZb0caaKQ.9DCLxY0TvzHx8oMCyEW8xDRTv63CKnnPPfM0rXt3jS_41BLug79TMoMWd4KuN
 rd1yENc44i3VOwd4kNQJ4BVmBNhMOZAdBxzFrpOQDTtiH7aqhRzlmlOrdfpRsR5fmAdjEdkfevC0
 Yb.8MzSp2IKOgaFJKBrss1cNtFYUX60enAn9DViLX26aNqBCSJAWUN.MiKlF5FB8oc2g3fcEqeve
 q3KFdCWQ186HzzAqX1UuMYqjkzzrGW6upy.SC1Fdhv4MZj6jyCL6LE_PXkMkVeWxXFatoIfnPWuy
 Ataj.3EUje9SNXQhMfid6lEEFQrbfw_qFTyJOyxIJc730pj5iLXfiZ8lwvFDkxwFVgnj3Fuh5QNq
 N4sG4qRXD997RvGx8hBEPiIpmzZx7ZzzvPc9HnD480ci7Qik-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 5b17c23f-76e7-43d5-8a95-852d3a54f74c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 02:18:41 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 74ae91108705dca086e5fdc8dc1463fd;
          Thu, 03 Dec 2026 02:18:35 +0000 (UTC)
Message-ID: <b894096a-5620-4a31-b2b4-4979e29e7ac1@yahoo.com>
Date: Thu, 3 Dec 2026 03:18:31 +0100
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
Subject: [PATCH net-next v19 15/15] net: dsa: realtek: rtl8365mb: add support
 for RTL8367S-VB
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
Content-Language: pl
In-Reply-To: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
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
index b3fc6fb..2b7b364 100644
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
@@ -824,6 +836,10 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 					    bool link, int speed, int duplex,
 					    bool tx_pause, bool rx_pause);
 
+static int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+					    bool link, int speed, int duplex,
+					    bool tx_pause, bool rx_pause);
+
 static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.family = RTL8365MB_FAMILY_C,
 	.jam_table = rtl8365mb_c_init_jam,
@@ -845,6 +861,24 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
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
@@ -935,6 +969,19 @@ static const struct rtl8365mb_chip_info rtl8365mb_chip_infos[] = {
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
@@ -2030,9 +2077,9 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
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

