Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075140;
	b=0uYxL3airgVKZ/bdkmXayHA9d26FVYp1X/1PHJAKNn4A8y2MkrgSiFtUw0oEI9MJqLVq
	 mDsUbdQUKCQyMiQOYGx1XJPuw7o+bC/CZObhSMkmclg2gdPMoixfGRVXftTyj0JfBVUsj
	 L0OhsN4+xDwhWe82G76jCBOVpEgxP4Pn7+6FHvVHKFKoYtKLbvZzf3dDr5dYwA5VNCD7x
	 XI4oWtJ/wKDkSyLJgZr1ALwnAhu+m5UIL2JIWnMWCbhaXOU7cbFhZdbAeqdxZqau0gg0W
	 /AXYo9f0IYS5UoYXt+HXB98R9vEu4PXNwB/qp4FOjQN1XqOBIZdt3rK9jhDUgWOZZrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075140;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=9jI3TWfX+vp1gyTOFXa53h+79DBOOUhkgyQKzUM0Lc8=;
	b=l+Km/Pn6p+kisEBmR6XRpdK0kiLGvscwu6HN3KWpvky/WrX935/t8EYHvkLNocRTx7tj
	 AbtoB+QZ0wgc5/VRB7UsmYA+ccUkAixTXiH4dbbO4wpYO2MVZDacSKPGbrUo6RrqlPjcN
	 OW1GqoeWoFD2eJYjR2xsIxpp0TqUQj4iUp7u6IaFOYOx2nR7XfcjhryQ6db31Q3nwgQaJ
	 jTR8Q/BOOYlFd93gxHu+9XAmVf3liLDQzvZvRWHWiUwrhwUlH2qSjt0fthPOOQFGpXO8C
	 /zhMT+cxqdPIULc7WBr3fm0EgihHzkf7w1i6jsBEyw2/CtkqdI41PKkFrIeHFG8nZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gR5HDXoP;
	arc=none smtp.remote-ip=66.163.184.200
Received: from sonic301-31.consmr.mail.ne1.yahoo.com (sonic301-31.consmr.mail.ne1.yahoo.com [66.163.184.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645C4606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 645C4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gR5HDXoP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075138; bh=9jI3TWfX+vp1gyTOFXa53h+79DBOOUhkgyQKzUM0Lc8=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=gR5HDXoPIpgShRejBBwFRNE41jFRut8HFZakePB8LcglY1Qwa6qwB6L40DcrId2gcsHC0y4hx/D
 O7kJd4QfyrLO/7CX+UkX3v0XRRQkeqc2K8Ie3KJ4V9IExT+FJ2o/9K+zvOohvqAQlyO9zizJ5hLi0
 jqa/gjEowqm9dEQpoxRM7WOi5K6yZoSLJSgivTr8uyGlJcl0HtvHpHuv2tg9IohIrhoDfAtH3x8uN
 54kjcgPp2UEOi9kRmzhBL/naA7cbfWdKHoBNsFPPQijwG4g7Du1mrJTIynCgPYIs5xd0temJCmwgF
 Jo5NNcPoLKd3xqr5JFGG5l4xIX6EJVVFKmDg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075138; bh=742dmjr2PKPEXJ8zNTC0CF2rBR9XGYcD9FimWBdBZ/E=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=UwZRF6cFd3Ee0wpRHkK9pFg9OiQ
 N9wq5G5haiSUAfh6yYK6qVDfgzfQHawnMyhbYvXJhpJKbvHFoYKJKheWrw788Dw5lBWrlNBH3I9zk
 9MkXWFXQfnvzQK9TylJM+kl7oEQqm6EodTbQRfMgKjCsqa7rDjsZM+KEGaYXPo8IpKa0XZKvEX5Nt
 42TJMStdRxwkSHPVTAiDgIrJaadQuAu4x7X1gOmwuwKq2a7H5OCd/a/HVNgmt7DFT/Hb65715TMED
 ptOEWBPgY+KRyXn2FOvdeq5baPkw9b6VTXE+a/58vwnBwfwX9GBde9+oUGFt63y5d7k1XbHzMQJOG
 BxwvCJA==
X-YMail-OSG: NMrRcbcVM1nTCA6QFVYrNYgbDk6KSj8Q9t8pAPMo4Bo7hTtStNSZIebwVUm8ZrC
 n_hfHtbvPTJ4ycp8F8BBQMSzTifu6V5G_C7tOnSUoazcs66LKqVX9yaCide3L0ih3PIbRHxJFFjB
 rbLUTcpraSRC3zKXaE3f8t1yNWL1DnBmDoICWwVIFpOHL.WmIkAIldu4gwLMivBMLWehjc4ZcsAC
 DyfbqUlQUkrWshuw6HUj8RPZ8qe3EuimtNy1SHR7rZ7HgDfLVbkFfO6EhIShNuJU.tDDOcxyZm9U
 C0s3IkRB_r0s8KJogPFr5VKKBu4dFqtaHMz4tpRzR0iTdnSUA9_IK1E4Y6aA0Cp5Nye_mOfbCjDb
 Fc60dkkq6POqAeN9By7OA9FzSZC0EFMQ2YrmYZtuAdZmEeYmXRcEHDJrk596_2BKHRTRfrlrtgTj
 hjvc2GUH9TsElDHl1UcsUUSMVPiCAI0ju2d1CJAReNYffGkNOI2Bwu_6REpv9bXedLKk6f_zVrUi
 c93i4DTQJkS50RCDoNdTHgWVrPbt6kcntTFuLjU4Cfnpq_lHVkV.RXkoRcRWtlW2D0EgDErzoU3v
 MNbNp7jLQwvmLhicC8Qs7phR_jnla4.qiwDcJ02ji.32CqtIgphyy.Vs6Vkkh2lUcxoTaPsSNhe3
 sqzp..EYUzdCfNFqahd8_yqsgtKMxeNHi0HpTrLoSWaS_mKLQ86efLV9BXjOcD8oeTsahE6nwnf6
 oiKQKRqz0Or.00EfTAfklKHsEXc.k6ER1waytyd477VgZysGSDwiNynhZwxw2CHMHJ_g6KTT7KbK
 8RkysHKk3KA2bXkil1zzoEdBqg.b0a01R6UIJMoZlpeORU1KeveTMUi9Av1pWRlLefrSzmDHGx09
 t2G5RSLecw9EkvL9SigOfLRuTbQlp5be.PyT10D99DS0dV0XdW3KEsuEH4w8Oy4TiF6ujAY2Enga
 TwMktusVHSv3Jl4pfAcw.GxOm7AgH7VyCu8nlbc7mt6BuGKzODYiOWU5mvn4Ar5DSu.tlOhDxwU9
 OI_i1Jvz.nQ53AQBbbbLaRXXjBAna4pcz1nTqO7ja0o2MsCsielqGzECdrEUM6NZmJuvM23SkPAo
 eAZ3SHm3AlQW53QshsukOAqa.rkpp8k_GHRQ6wVnT962mVwp7g5S1tNfTD9vbdwXi4P.AmsKyakC
 JJj5Rif.89Ncs0.aaDngrH9id1PAJigSU6Xcxlt8jpM3lVVLhBW4uMcC_aUnaaPIriGypmK3YCf0
 KItfAJho4Ne6oXsz8NLsF1GCoR6R0x24zO7fnUG9prDS12pJAWrxWJGml_eUHz07fOdooaRKrnbX
 97Ap40v_uepV2TdvE0.W7S2pgcy0.olE.h2oe0JoHRpjT__ofxzP0PrlmZjpuqPjizIzKx27ZKa9
 exkkK.VWlMZ9RiOyzlLn20v5b1FzTjQqE66AQcN9SRzAwq62aAENhz7smxPM4ZV3LAfUqs9Tzp0c
 XefH6kjiyMaw5p7bZtddG_B5IspNOnrJcr7g86qk37YejAQHT9E6FfDIxYiW6p_e0zZYdafEFgf_
 L8OfUJaBDtQ.a5xiL03N.EU8QxapTt4zgcuql8U7j4HkRThcFoFPnvBCEca2b9nII1ckQRqZ4J7I
 5M9Hyw4p_OvgkLHeCw_UuqgXyC9bGc3sAnXjGF26Y3X60C04ITWP6byWeuOohHl9MRQlXNXzoUHY
 OZTNyk24Gbe9Wy37bBLHZF043txUG6Z3NRPvekT6W2spi1aU7xktsuTMzTry3aTwoILb.j2Sm.CI
 p20tcWugmw36IkqqitQtaljRRY5f.sTavUdnNoo6NNlkqAHDHjkIFQSVwoLI04XSGAx_Rjj2HN1e
 iIRsbPRC9GKmyjq3rbn0qXHfAkxn8r3q.oCSxk3.5RpZerTjRrI0OErlr8bjAzGMvZ0A2vqxcbD.
 gjt.ppCzGUd.hZFTvB08XvQD7I2pWSHlpF4ljoEPaPuxAvMLHwQOwiq_bjDDttYS2vU7m9HI09AY
 IT99p2Mt1DJTaJkTYXQD5IeeHlLXgCdNsW4Md4cxsJ5bI0kEIzdGaMB.eRUQ_E6v1vCrCMrSGhtW
 b4ToQlGcqH1JXRVxBfizU2vHhDxYVV461DAHqOxpKVZm.dAps7ezSuBEKbJZ.6Izrcd5mRRmaId1
 XklkgYN6Qq77KHryXOPTKg7_V0juRQFj.Cd2751cpJ34S3.O5aiyxV.4G73XnrDuWbskWn2NIyXE
 nCIs5B28LztoUYUTlwUFw3sKz_1v19jzYE37ofU7dGS6MwQkM7xmfhsFqInBKaiKR4bDLtCV5XYX
 8q_3uCRe7jf_QkWypZd2lUkXFVSlUDk1Jyy65SLFWUEgrGNY4pQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 6ceaccff-cfb9-471f-a02d-981935ef9c67
Received: from sonic.gate.mail.ne1.yahoo.com by sonic301.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:32:18 +0000
Received: by hermes--production-ir2-7c4859dc89-2h64k (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 828ca167accd5094d1994ddb61982ebd;
          Sat, 12 Dec 2026 11:32:15 +0000 (UTC)
Message-ID: <8f8eefc0-c6af-4c16-bea9-76b761933f2e@yahoo.com>
Date: Sat, 12 Dec 2026 12:32:13 +0100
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
Subject: [PATCH net-next v23 10/15] net: dsa: realtek: rtl8365mb: add family D
 SDS13 PCS support
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
Content-Language: pl
In-Reply-To: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Extend the existing RTL8367S SGMII/HSGMII PCS implementation in this
driver for family D switches, whose CPU SerDes is reached through the
indexed SDS13 window and whose SDS_MISC fields differ from family C.

The register sequence and tuning tables are derived from the GPL-licensed
Realtek RTL8367D port API distributed in the TP-Link ER7212PC v2 GPL
release 2.2.3 (dal_rtl8367d_port.c: SGCfg[] and HSGCfg[]). Keep the
existing family C path unchanged and select the new behavior from the
driver's chip-family metadata, making the implementation reusable by other
family D boards.

The SerDes line rate bypass register (RTL8365MB_BYPASS_LINE_RATE_REG,
0x03f7) is laid out the same way in the RTL8367D port API as for
family C: one bit per port, with bit 0 being port 5 (the
RTL8367D_BYPASS_PORTn_CONSTRAINT_* definitions cover ports 5 to 7). The
existing mask for port 6 therefore applies to family D as well.

This patch only prepares the family D paths; they become reachable
when the RTL8367S-VB chip entry is added in the last patch.

On family D rtl8365mb_sds_probe_option() does not read the family C
option register. It sets sds_supported only when the chip metadata
describes an SGMII or HSGMII external interface, so family D chips
without a SerDes do not get the port 6 rate-limit setup. The only family
D chip in this series, the RTL8367S-VB, has a SerDes interface on port 6.
Reuse the same extints[] metadata scan for both families, then return
directly for family D before accessing the family C option register.
Its port 6 rate-limiter register addresses and field masks have been
verified against the vendor RTL8367D API and match family C.

On family D the SerDes mode is selected by the SDS_MISC mode field alone;
DIGITAL_INTERFACE_SELECT is not written for the SerDes port, as extint id
1 is the RGMII port 7 on the RTL8367S-VB. The EXT0 field of that register
is therefore left at its power-on or strap/EEPROM default, as the chip is
reset before the PCS is configured. This follows the vendor RTL8367D API
(_dal_rtl8367d_setAsicPortExtMode() in dal_rtl8367d_port.c, TP-Link
ER7212PC v2 GPL release 2.2.3), which programs only the SDS_MISC mode for
the SerDes and writes DIGITAL_INTERFACE_SELECT only for the RGMII port;
family D has no jam table entry for it either. The link came up on all
tested boards.

Nothing on family D programs a SerDes rate for 10 and 100 Mbit/s:
pcs_link_up() does nothing and the MAC force register only sets the MAC
side. It is not known whether the SerDes follows that register, and only
1G SGMII and 2500base-x were tested, so do not advertise 10 and 100 Mbit/s
on the SerDes port of family D.

On family D only the MAC force register carries the pause bits; on
family C the SerDes TXFC bit is what gates pause frames. Flow control
on the family D SerDes port has not been tested.

Serialize each complete SDS_INDACS transaction with map_lock and use the
non-locking regmap while it is held. The data, address and command
registers form one shared indirect-access window and must not be
interleaved with another read or write.

Co-developed-by: Fabiano Tassotti <fabianotassotti@gmail.com>
Signed-off-by: Fabiano Tassotti <fabianotassotti@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c | 348 +++++++++++++++++------
 1 file changed, 266 insertions(+), 82 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index f176726..1987e4d 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -264,7 +264,10 @@
  * interface, indexed by the external port number with port 5 (the first
  * external port) as the base. Other RTL8367 families index this register
  * differently (e.g. the RTL8367R uses (id + 1) % 2), so this mapping only
- * holds for the RTL8367C-style parts this driver supports.
+ * holds for the RTL8367C-style parts and for family D, where it is the same
+ * (one bit per port, bit 0 being port 5), as in the vendor RTL8367D API.
+ * Port 5 is not an external port on the RTL8367S-VB, whose external ports
+ * are 6 and 7.
  */
 #define RTL8365MB_BYPASS_LINE_RATE_REG		0x03F7
 #define RTL8365MB_BYPASS_LINE_RATE_MASK(_port)	BIT((_port) - 5)
@@ -286,6 +289,7 @@
 #define   RTL8365MB_SDS_INDACS_CMD_BUSY_MASK	BIT(8)
 #define   RTL8365MB_SDS_INDACS_CMD_RUN_MASK	BIT(7)
 #define   RTL8365MB_SDS_INDACS_CMD_WR_MASK	BIT(6)
+#define   RTL8365MB_SDS_INDACS_CMD_INDEX_MASK	GENMASK(5, 0)
 #define RTL8365MB_SDS_INDACS_ADR_REG		0x6601
 #define RTL8365MB_SDS_INDACS_DATA_REG		0x6602
 
@@ -315,8 +319,10 @@
 #define RTL8365MB_SDS_REG_LINK_STATUS		0x003d
 #define   RTL8365MB_SDS_LINK_STATUS_LINK_MASK	BIT(4)
 
-/* The embedded SerDes can only be muxed to external interface 1 (MAC8),
- * which is port 6.
+/* On family C the embedded SerDes can only be muxed to external interface
+ * 1 (MAC8), which is port 6. Family D has it on external interface 0
+ * (MAC6), see RTL8365MB_D_SDS_EXT0_INDEX. RTL8365MB_SDS_EXT_INTERFACE_ID
+ * below is the family C id; the SerDes port is 6 on both families.
  */
 #define RTL8365MB_SDS_EXT_INTERFACE_ID		1
 #define RTL8365MB_SDS_EXT_INTERFACE_PORT	6
@@ -334,7 +340,25 @@
 #define   RTL8365MB_SDS_OPTION_ARM_KEY		0x0249
 #define RTL8365MB_SDS_OPTION_REG		0x13C1
 
+/* Family D uses the SDS13 indirect window for its MAC6 SerDes.
+ * RTL8365MB_SDS_MISC_REG is at the same register address as on family C
+ * in the vendor RTL8367D API, with the bit layout below.
+ */
+#define RTL8365MB_D_SDS_EXT0_INDEX			13
+#define RTL8365MB_D_FIBER_CFG2_REG			0x13E8
+#define   RTL8365MB_D_FIBER_CFG2_RX_DISABLE_MASK	GENMASK(7, 6)
+#define   RTL8365MB_D_FIBER_CFG2_RX_DISABLE_SDS0	BIT(6)
+#define RTL8365MB_D_SDS_MISC_PA33PC_EN			BIT(11)
+#define RTL8365MB_D_SDS_MISC_PA12PC_EN			BIT(10)
+#define RTL8365MB_D_SDS_MISC_MAC6_SEL_SDS0		BIT(9)
 #define RTL8365MB_D_SDS_MISC_MODE_FIELD_MASK		GENMASK(4, 0)
+#define RTL8365MB_D_SDS_MISC_MODE_SGMII			0x02
+#define RTL8365MB_D_SDS_MISC_MODE_HSGMII		0x12
+#define RTL8365MB_D_SDS_MISC_CFG_MASK			\
+	(RTL8365MB_D_SDS_MISC_PA33PC_EN |		\
+	 RTL8365MB_D_SDS_MISC_PA12PC_EN |		\
+	 RTL8365MB_D_SDS_MISC_MAC6_SEL_SDS0 |		\
+	 RTL8365MB_D_SDS_MISC_MODE_FIELD_MASK)
 /* Shared "disable" encoding for both SDS_MISC's and SDS1_MISC0's
  * 5-bit mode fields.
  */
@@ -731,6 +755,21 @@ static const struct rtl8365mb_jam_tbl_entry rtl8365mb_sds_jam_hsgmii[] = {
 	{ 0x0424, 0xD810 }, { 0x0001, 0x0F80 }, { 0x002E, 0x83F2 },
 };
 
+/* Family D tuning tables from the Realtek vendor port API. */
+static const struct rtl8365mb_jam_tbl_entry rtl8365mb_d_sds_jam_sgmii[] = {
+	{ 0x0427, 0x4E0C }, { 0x0428, 0xAA00 }, { 0x0425, 0x5189 },
+	{ 0x0424, 0x8414 }, { 0x0423, 0x1020 }, { 0x0410, 0x0002 },
+	{ 0x0484, 0x011B }, { 0x0421, 0x8E13 }, { 0x0422, 0x1140 },
+	{ 0x0004, 0x074F },
+};
+
+static const struct rtl8365mb_jam_tbl_entry rtl8365mb_d_sds_jam_hsgmii[] = {
+	{ 0x0427, 0x4E0C }, { 0x0428, 0xAA00 }, { 0x0425, 0x5189 },
+	{ 0x0424, 0x8414 }, { 0x0423, 0x1020 }, { 0x0410, 0x0002 },
+	{ 0x0504, 0x051B }, { 0x0421, 0x8E13 }, { 0x0422, 0x1140 },
+	{ 0x0004, 0x074F },
+};
+
 enum rtl8365mb_phy_interface_mode {
 	RTL8365MB_PHY_INTERFACE_MODE_INVAL = 0,
 	RTL8365MB_PHY_INTERFACE_MODE_INTERNAL = BIT(0),
@@ -943,8 +982,10 @@ struct rtl8365mb_port {
  * @mib_lock: prevent concurrent reads of MIB counters
  * @ports: per-port data
  * @pcs: PCS for the SerDes external interface
- * @sds_supported: SerDes tuning parameters match the chip option, so the
- *                 SerDes interface modes can be advertised
+ * @sds_supported: SerDes interface modes can be advertised: the tuning
+ *                 parameters match the chip option (family C), or the chip
+ *                 is family D, which does not use the option but must
+ *                 describe an SGMII or HSGMII external interface
  *
  * Private data for this driver.
  */
@@ -1380,68 +1421,97 @@ static int rtl8365mb_ext_config_rgmii(struct realtek_priv *priv, int port,
 	return 0;
 }
 
-static int rtl8365mb_sds_write(struct realtek_priv *priv, u16 addr, u16 data)
+static int rtl8365mb_sds_write(struct realtek_priv *priv, u8 index,
+			       u16 addr, u16 data)
 {
 	int ret;
 
-	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_DATA_REG, data);
+	/* SDS_INDACS is a shared indirect-access window. Keep DATA, address and
+	 * command together so another access cannot retarget this transaction.
+	 */
+	mutex_lock(&priv->map_lock);
+
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_DATA_REG,
+			   data);
 	if (ret)
-		return ret;
+		goto out;
 
-	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_ADR_REG, addr);
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_ADR_REG,
+			   addr);
 	if (ret)
-		return ret;
+		goto out;
 
 	/* The SerDes indirect access engine completes the command within the
 	 * register write transaction, so there is no need to wait or poll for
 	 * completion before the next access, matching the vendor driver.
 	 */
-	return regmap_write(priv->map, RTL8365MB_SDS_INDACS_CMD_REG,
-			    RTL8365MB_SDS_INDACS_CMD_RUN_MASK |
-			    RTL8365MB_SDS_INDACS_CMD_WR_MASK);
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_CMD_REG,
+			   RTL8365MB_SDS_INDACS_CMD_RUN_MASK |
+			   RTL8365MB_SDS_INDACS_CMD_WR_MASK |
+			   FIELD_PREP(RTL8365MB_SDS_INDACS_CMD_INDEX_MASK, index));
+
+out:
+	mutex_unlock(&priv->map_lock);
+
+	return ret;
 }
 
-static int rtl8365mb_sds_read(struct realtek_priv *priv, u16 addr, u16 *data)
+static int rtl8365mb_sds_read(struct realtek_priv *priv, u8 index,
+			      u16 addr, u16 *data)
 {
 	u32 val;
 	int ret;
 
-	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_ADR_REG, addr);
+	/* Serialize the complete indirect transaction, as in sds_write(). */
+	mutex_lock(&priv->map_lock);
+
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_ADR_REG,
+			   addr);
 	if (ret)
-		return ret;
+		goto out;
 
-	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_CMD_REG,
-			   RTL8365MB_SDS_INDACS_CMD_RUN_MASK);
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_CMD_REG,
+			   RTL8365MB_SDS_INDACS_CMD_RUN_MASK |
+			   FIELD_PREP(RTL8365MB_SDS_INDACS_CMD_INDEX_MASK,
+				      index));
 	if (ret)
-		return ret;
+		goto out;
 
 	/* Wait for the indirect read to complete: the engine clears the BUSY
 	 * bit once the data register holds the result.
 	 */
-	ret = regmap_read_poll_timeout(priv->map, RTL8365MB_SDS_INDACS_CMD_REG,
+	ret = regmap_read_poll_timeout(priv->map_nolock,
+				       RTL8365MB_SDS_INDACS_CMD_REG,
 				       val,
 				       !(val & RTL8365MB_SDS_INDACS_CMD_BUSY_MASK),
 				       10, 1000);
 	if (ret)
-		return ret;
+		goto out;
 
-	ret = regmap_read(priv->map, RTL8365MB_SDS_INDACS_DATA_REG, &val);
+	ret = regmap_read(priv->map_nolock, RTL8365MB_SDS_INDACS_DATA_REG,
+			  &val);
 	if (ret)
-		return ret;
+		goto out;
 
 	*data = val;
 
-	return 0;
+out:
+	mutex_unlock(&priv->map_lock);
+
+	return ret;
 }
 
-/* The vendor driver selects between two sets of SerDes tuning parameters based
- * on the chip option register. Only the variant for a non-zero option has been
- * tested on real hardware - the RTL8367S parts seen so far all report 1. The
- * variant for option 0 uses different tuning values that cannot be verified,
- * so probe the option once at setup and only advertise the SerDes interface
- * modes when the tuning parameters are known to match, so that an unsupported
- * variant fails at phylink validation time rather than when configuring the
- * link.
+/* Determine whether the SerDes interface modes can be safely advertised.
+ * Family D chips use a fixed SDS13 programming model and unconditionally
+ * support SerDes modes whenever an external SerDes interface is present in
+ * the chip metadata. For family C chips, the vendor driver selects between
+ * two sets of SerDes tuning parameters based on the chip option register.
+ * Only the variant for a non-zero option has been tested on real hardware:
+ * the RTL8367S parts seen so far all report 1. The variant for option 0 uses
+ * different tuning values that cannot be verified, so probe the option once
+ * at setup and only advertise the SerDes interface modes when the tuning
+ * parameters are known to match, so that an unsupported variant fails at
+ * phylink validation time rather than when configuring the link.
  */
 static int rtl8365mb_sds_probe_option(struct realtek_priv *priv)
 {
@@ -1462,6 +1532,10 @@ static int rtl8365mb_sds_probe_option(struct realtek_priv *priv)
 	}
 	if (i == RTL8365MB_MAX_NUM_EXTINTS)
 		return 0;
+	if (rtl8365mb_is_d(priv)) {
+		mb->sds_supported = true;
+		return 0;
+	}
 
 	ret = regmap_write(priv->map, RTL8365MB_SDS_OPTION_ARM_REG,
 			   RTL8365MB_SDS_OPTION_ARM_KEY);
@@ -1496,7 +1570,8 @@ static int rtl8365mb_sds_probe_option(struct realtek_priv *priv)
  * the cap has been observed on hardware. Raise them likewise, to 0x7FFFF
  * (~4.19 Gbps, above the HSGMII line rate). The related HSGMII scheduler
  * line rate register (LINE_RATE_HSG_H, 0x03FA) is already set to its
- * maximum by the family C init jam table.
+ * maximum by the family C init jam table; family D has no init jam table
+ * and leaves 0x03FA at its reset default, matching the vendor RTL8367D API.
  */
 static int rtl8365mb_sds_raise_rate_limits(struct realtek_priv *priv)
 {
@@ -1532,31 +1607,54 @@ static int rtl8365mb_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	const struct rtl8365mb_jam_tbl_entry *sds_jam;
 	const int id = RTL8365MB_SDS_EXT_INTERFACE_ID;
 	struct rtl8365mb *mb = pcs_to_rtl8365mb(pcs);
-	struct realtek_priv *priv;
+	struct realtek_priv *priv = mb->priv;
 	size_t sds_jam_size;
-	u32 mode;
+	u32 misc_mask;
+	u32 misc_val;
+	u32 sds_mode;
+	u8 sds_index;
+	bool is_d;
 	u16 val;
 	int ret;
 	int i;
 
-	priv = mb->priv;
+	is_d = rtl8365mb_is_d(priv);
 
+	/* Select the appropriate tuning table and SDS mode */
 	if (interface == PHY_INTERFACE_MODE_2500BASEX) {
-		sds_jam = rtl8365mb_sds_jam_hsgmii;
-		sds_jam_size = ARRAY_SIZE(rtl8365mb_sds_jam_hsgmii);
-		mode = RTL8365MB_EXT_PORT_MODE_HSGMII;
+		if (is_d) {
+			sds_jam = rtl8365mb_d_sds_jam_hsgmii;
+			sds_jam_size = ARRAY_SIZE(rtl8365mb_d_sds_jam_hsgmii);
+			sds_mode = RTL8365MB_D_SDS_MISC_MODE_HSGMII;
+		} else {
+			sds_jam = rtl8365mb_sds_jam_hsgmii;
+			sds_jam_size = ARRAY_SIZE(rtl8365mb_sds_jam_hsgmii);
+			sds_mode = RTL8365MB_EXT_PORT_MODE_HSGMII;
+		}
 	} else {
-		sds_jam = rtl8365mb_sds_jam_sgmii;
-		sds_jam_size = ARRAY_SIZE(rtl8365mb_sds_jam_sgmii);
-		mode = RTL8365MB_EXT_PORT_MODE_SGMII;
+		if (is_d) {
+			sds_jam = rtl8365mb_d_sds_jam_sgmii;
+			sds_jam_size = ARRAY_SIZE(rtl8365mb_d_sds_jam_sgmii);
+			sds_mode = RTL8365MB_D_SDS_MISC_MODE_SGMII;
+		} else {
+			sds_jam = rtl8365mb_sds_jam_sgmii;
+			sds_jam_size = ARRAY_SIZE(rtl8365mb_sds_jam_sgmii);
+			sds_mode = RTL8365MB_EXT_PORT_MODE_SGMII;
+		}
 	}
 
+	sds_index = is_d ? RTL8365MB_D_SDS_EXT0_INDEX : 0;
+
 	/* Hold the embedded DW8051 microcontroller in reset and keep it
 	 * disabled. The vendor driver loads firmware into it to manage the
 	 * SerDes link, but the firmware only duplicates work that phylink
 	 * already does: it polls the port status and forces the external
 	 * interface configuration in the very registers this driver manages.
 	 * Letting it run would race with phylink.
+	 *
+	 * The CHIP_RESET (bit 4) and MISC_CFG0 (bit 5) bit definitions
+	 * for the DW8051 reset and enable controls are identical on both
+	 * family C and family D switches in the vendor SDK.
 	 */
 	ret = regmap_update_bits(priv->map, RTL8365MB_CHIP_RESET_REG,
 				 RTL8365MB_CHIP_RESET_DW8051_MASK,
@@ -1579,34 +1677,67 @@ static int rtl8365mb_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 
 	/* Tune the SerDes with vendor-prescribed parameters */
 	for (i = 0; i < sds_jam_size; i++) {
-		ret = rtl8365mb_sds_write(priv, sds_jam[i].reg,
-					  sds_jam[i].val);
+		ret = rtl8365mb_sds_write(priv, sds_index,
+					  sds_jam[i].reg, sds_jam[i].val);
 		if (ret)
 			return ret;
 	}
 
-	/* Mux the SerDes to MAC8 in the requested mode */
+	/* Family-specific post-tuning configuration */
+	if (is_d) {
+		/* The register and field names follow the vendor RTL8367D API,
+		 * whose SDS numbering differs from the SDS13 window used
+		 * here. Bit 6 disables only the optical/fiber RX path (not
+		 * SGMII/2500BASE-X used by MAC6), and as in the vendor
+		 * sequence the whole 2-bit field (bits 7:6) is written, so
+		 * bit 7 is cleared as well.
+		 */
+		ret = regmap_update_bits(priv->map, RTL8365MB_D_FIBER_CFG2_REG,
+					 RTL8365MB_D_FIBER_CFG2_RX_DISABLE_MASK,
+					 RTL8365MB_D_FIBER_CFG2_RX_DISABLE_SDS0);
+		if (ret)
+			return ret;
+
+		misc_mask = RTL8365MB_D_SDS_MISC_CFG_MASK;
+		misc_val  = RTL8365MB_D_SDS_MISC_PA33PC_EN |
+			    RTL8365MB_D_SDS_MISC_PA12PC_EN |
+			    RTL8365MB_D_SDS_MISC_MAC6_SEL_SDS0 | sds_mode;
+	} else {
+		/* Mux the SerDes to MAC8 in the requested mode */
+		misc_mask = RTL8365MB_SDS_MISC_MAC8_SEL_SGMII_MASK |
+			    RTL8365MB_SDS_MISC_MAC8_SEL_HSGMII_MASK;
+		misc_val  = (sds_mode == RTL8365MB_EXT_PORT_MODE_SGMII) ?
+			    RTL8365MB_SDS_MISC_MAC8_SEL_SGMII_MASK :
+			    RTL8365MB_SDS_MISC_MAC8_SEL_HSGMII_MASK;
+	}
+
 	ret = regmap_update_bits(priv->map, RTL8365MB_SDS_MISC_REG,
-				 RTL8365MB_SDS_MISC_MAC8_SEL_SGMII_MASK |
-					 RTL8365MB_SDS_MISC_MAC8_SEL_HSGMII_MASK,
-				 mode == RTL8365MB_EXT_PORT_MODE_SGMII ?
-					 RTL8365MB_SDS_MISC_MAC8_SEL_SGMII_MASK :
-					 RTL8365MB_SDS_MISC_MAC8_SEL_HSGMII_MASK);
+				 misc_mask, misc_val);
 	if (ret)
 		return ret;
 
-	val = mode << RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_OFFSET(id);
-	ret = regmap_update_bits(priv->map,
-				 RTL8365MB_DIGITAL_INTERFACE_SELECT_REG(id),
-				 RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK(id),
-				 val);
-	if (ret)
-		return ret;
+	/* On family D, SDS_MISC selects the SerDes mode. id (1) refers to
+	 * RGMII port 7 on RTL8367S-VB and must not be overwritten. The EXT0
+	 * field of DIGITAL_INTERFACE_SELECT is intentionally not programmed:
+	 * the vendor RTL8367D API programs only the SDS_MISC mode and does
+	 * not write the EXT0 field for the SerDes. The link came up on all
+	 * tested boards.
+	 */
+	if (!is_d) {
+		val = sds_mode << RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_OFFSET(id);
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_DIGITAL_INTERFACE_SELECT_REG(id),
+					 RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK(id),
+					 val);
+		if (ret)
+			return ret;
+	}
 
 	/* Take the SerDes out of reset. The vendor driver does this only
 	 * after the SerDes mux and the interface mode are configured.
 	 */
-	ret = rtl8365mb_sds_write(priv, RTL8365MB_SDS_REG_RESET,
+	ret = rtl8365mb_sds_write(priv, sds_index,
+				  RTL8365MB_SDS_REG_RESET,
 				  RTL8365MB_SDS_RESET_DEASSERT);
 	if (ret)
 		return ret;
@@ -1616,27 +1747,32 @@ static int rtl8365mb_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	 * This flushes the FIFOs and ensures a clean state for the link,
 	 * preventing silent drops and CRC errors.
 	 */
-	ret = rtl8365mb_sds_write(priv, RTL8365MB_SDS_REG_BMCR,
+	ret = rtl8365mb_sds_write(priv, sds_index,
+				  RTL8365MB_SDS_REG_BMCR,
 				  RTL8365MB_SDS_BMCR_DPRST_PHASE1);
 	if (ret)
 		return ret;
 
-	ret = rtl8365mb_sds_write(priv, RTL8365MB_SDS_REG_BMCR,
+	ret = rtl8365mb_sds_write(priv, sds_index,
+				  RTL8365MB_SDS_REG_BMCR,
 				  RTL8365MB_SDS_BMCR_DPRST_PHASE2);
 	if (ret)
 		return ret;
 
 	/* Keep SGMII in-band autonegotiation disabled: the link parameters are
-	 * forced from rtl8365mb_pcs_link_up() instead.
+	 * forced from rtl8365mb_pcs_link_up() instead (family C), or from
+	 * mac_link_up() (family D).
 	 */
-	ret = rtl8365mb_sds_read(priv, RTL8365MB_SDS_REG_NWAY, &val);
+	ret = rtl8365mb_sds_read(priv, sds_index,
+				 RTL8365MB_SDS_REG_NWAY, &val);
 	if (ret)
 		return ret;
 
 	val &= ~RTL8365MB_SDS_NWAY_EN_MASK;
 	val |= RTL8365MB_SDS_NWAY_RESTART_MASK;
 
-	return rtl8365mb_sds_write(priv, RTL8365MB_SDS_REG_NWAY, val);
+	return rtl8365mb_sds_write(priv, sds_index,
+				   RTL8365MB_SDS_REG_NWAY, val);
 }
 
 static bool rtl8365mb_interface_is_serdes(phy_interface_t interface)
@@ -1661,18 +1797,27 @@ static void rtl8365mb_pcs_get_state(struct phylink_pcs *pcs,
 {
 	struct rtl8365mb *mb = pcs_to_rtl8365mb(pcs);
 	struct realtek_priv *priv = mb->priv;
+	u8 sds_index = 0;
 	u16 status;
+	bool is_d;
 	u32 val;
 	int ret;
 
-	/* In-band autonegotiation is not implemented, so the link parameters are
-	 * forced from rtl8365mb_pcs_link_up(). The real link state must still be
-	 * read from the SerDes itself: the embedded DW8051 microcontroller that
+	is_d = rtl8365mb_is_d(priv);
+
+	/* In-band autonegotiation is not implemented, so the link parameters
+	 * are forced from rtl8365mb_pcs_link_up() on family C, and from
+	 * mac_link_up() on family D. The real link state must still be read
+	 * from the SerDes itself: the embedded DW8051 microcontroller that
 	 * the vendor firmware uses to poll the SerDes is kept disabled (see
 	 * rtl8365mb_pcs_config()), so the link status register can be read
 	 * directly through the SDS_INDACS window without racing the auto-poll.
 	 */
-	ret = rtl8365mb_sds_read(priv, RTL8365MB_SDS_REG_LINK_STATUS, &status);
+	if (is_d)
+		sds_index = RTL8365MB_D_SDS_EXT0_INDEX;
+
+	ret = rtl8365mb_sds_read(priv, sds_index,
+				 RTL8365MB_SDS_REG_LINK_STATUS, &status);
 	if (ret) {
 		state->link = false;
 		return;
@@ -1683,6 +1828,23 @@ static void rtl8365mb_pcs_get_state(struct phylink_pcs *pcs,
 	if (!state->link)
 		return;
 
+	if (is_d) {
+		if (state->interface == PHY_INTERFACE_MODE_2500BASEX) {
+			state->duplex = DUPLEX_FULL;
+			state->speed = SPEED_2500;
+		} else {
+			/* Keep what phylink passed in, but never report the
+			 * link up with an unknown speed: mac_link_up() cannot
+			 * force the port with it.
+			 */
+			if (state->speed == SPEED_UNKNOWN)
+				state->speed = SPEED_1000;
+			if (state->duplex == DUPLEX_UNKNOWN)
+				state->duplex = DUPLEX_FULL;
+		}
+		return;
+	}
+
 	/* The speed and duplex are forced; read them back from the values
 	 * programmed into the SerDes MISC register.
 	 */
@@ -1724,6 +1886,12 @@ static void rtl8365mb_pcs_link_up(struct phylink_pcs *pcs,
 	u32 r_speed;
 	int ret;
 
+	/* Family D forces the external MAC ability from mac_link_up(); its
+	 * SDS_MISC fields do not share the family C link-force layout.
+	 */
+	if (rtl8365mb_is_d(priv))
+		return;
+
 	/* The speed field has no value for 2.5 Gbps: the rate is determined by
 	 * the HSGMII SerDes configuration, and the vendor driver programs the
 	 * 1 Gbps value here.
@@ -1986,10 +2154,17 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 	}
 
 	if (extint->supported_interfaces & RTL8365MB_PHY_INTERFACE_MODE_SGMII &&
-	    mb->sds_supported)
+	    mb->sds_supported) {
 		__set_bit(PHY_INTERFACE_MODE_SGMII,
 			  config->supported_interfaces);
 
+		/* The SerDes rate is not programmed for 10 and 100 Mbit/s on
+		 * family D, see rtl8365mb_pcs_link_up().
+		 */
+		if (rtl8365mb_is_d(priv))
+			config->mac_capabilities &= ~(MAC_10 | MAC_100);
+	}
+
 	if (extint->supported_interfaces & RTL8365MB_PHY_INTERFACE_MODE_HSGMII &&
 	    mb->sds_supported) {
 		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
@@ -2068,7 +2243,7 @@ static void rtl8365mb_phylink_mac_link_down(struct phylink_config *config,
 	/* phylink has no pcs_link_down callback, so on the SerDes path only the
 	 * MAC external interface force is reset here. Clearing the MAC force is
 	 * enough to bring the link down; the SerDes keeps presenting its last
-	 * forced state until the next pcs_link_up() reprograms it.
+	 * forced state (family C) until the next pcs_link_up() reprograms it.
 	 */
 	if (phy_interface_mode_is_rgmii(interface) ||
 	    rtl8365mb_interface_is_serdes(interface)) {
@@ -2103,9 +2278,11 @@ static void rtl8365mb_phylink_mac_link_up(struct phylink_config *config,
 	p = &mb->ports[port];
 	schedule_delayed_work(&p->mib_work, 0);
 
-	/* The SerDes forced link state is programmed by the PCS in
+	/* On family C the SerDes forced link state is programmed by the PCS in
 	 * rtl8365mb_pcs_link_up(); here only the MAC external interface force
-	 * is configured, for both RGMII and SerDes.
+	 * is configured. On family D pcs_link_up() does nothing, and the MAC
+	 * external interface force is the only forced link state, for both
+	 * RGMII and SerDes.
 	 */
 	if (phy_interface_mode_is_rgmii(interface) ||
 	    rtl8365mb_interface_is_serdes(interface)) {
@@ -2118,18 +2295,25 @@ static void rtl8365mb_phylink_mac_link_up(struct phylink_config *config,
 			return;
 		}
 
-		/* The SerDes has its own pause enables; program them from
-		 * the resolved pause modes, as the vendor driver does when
-		 * forcing the link on a SerDes external interface. These
-		 * bits, not the MAC force pause bits, gate pause on the
-		 * SerDes external interface: flow control testing shows
-		 * that pause frames are only emitted with the SerDes TXFC
-		 * bit set, while the MAC force pause bits alone have no
-		 * effect on this port. This is done here rather than in
-		 * rtl8365mb_pcs_link_up() because pcs_link_up() carries no
-		 * pause information.
+		/* Family C: the SerDes has its own pause enables; program
+		 * them from the resolved pause modes, as the vendor driver
+		 * does when forcing the link on a SerDes external
+		 * interface. These bits, not the MAC force pause bits, gate
+		 * pause on the SerDes external interface: flow control
+		 * testing shows that pause frames are only emitted with the
+		 * SerDes TXFC bit set, while the MAC force pause bits alone
+		 * have no effect on this port. This is done here rather
+		 * than in rtl8365mb_pcs_link_up() because pcs_link_up()
+		 * carries no pause information. On family D the vendor
+		 * RTL8367D API controls pause only through the MAC force
+		 * register (TXPAUSE/RXPAUSE, set by
+		 * rtl8365mb_d_ext_config_forcemode()), and SDS_MISC has no
+		 * TXFC/RXFC bits, so the SerDes pause enables of family C are
+		 * not used. Whether the SerDes port sends pause frames has
+		 * not been tested.
 		 */
-		if (rtl8365mb_interface_is_serdes(interface)) {
+		if (rtl8365mb_interface_is_serdes(interface) &&
+		    !rtl8365mb_is_d(priv)) {
 			u32 val = 0;
 
 			if (tx_pause)
--
2.53.0

