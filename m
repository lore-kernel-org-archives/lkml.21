Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177862;
	b=OBlEowoofDRSKjW94IwdXnE8R/65hJJnIW8V8sRNrM6G2pCgodRWzpIKB/5kGe5KV3GT
	 tPQyd9NY+fgidlDEmWETDusD07v6kWyYEMXMcqkmNV3edj0EWZvuElL49Qsjf9bxcJybm
	 bPkz//o2IP3ISMlPIZHKo7kV7OwB3JhHjBwcHGOnjZIJg7Hc5lAIJy8IDW8nzspZqADaa
	 cACrev54kNQO2kwGklqutT3EVjKulr0T4SDAv/9IWEM435f89EHKc3QGbllrTpDL7agNU
	 2aEWv19koSXxVnxs0djmD5TSSppKtXdeCv3zLT3ZyZEWHsyroSmrVoeph0z0O4hR03A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177862;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
	b=HhAKFl1lFTi0Msfrxv8l6oP37mbAN+upps6etlYu7pMXzkhqi3g174GGk/zCUNR9dlnC
	 xzQesF8W6fqEVK4eLlnZLI8yKgcsQ4EWI5+tcTOHmbGRulK9GfVko0xOzS6M7sNLRkD3X
	 4FqRMRl+q05pt83GXtO48SFxk9tf58OELOZTsn000+OZ1xHAfJqnKBrpllGhKg1EgYZwK
	 VJyeF0UurWA3HKuNhJts5pMHA3//q9AJsyBJ6N8WhssEarFop2bKNzInZROLuZVqx3rQ9
	 eaELI+Fil2KgFFEMzbxoq++Qk8hXYVnqUPXBwkQLo7d78KSeK+xWU/7FkDpT7Q72beA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UA3WxHhb;
	arc=none smtp.remote-ip=66.163.189.83
Received: from sonic306-21.consmr.mail.ne1.yahoo.com (sonic306-21.consmr.mail.ne1.yahoo.com [66.163.189.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2C5606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2C5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UA3WxHhb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177860; bh=5DYBiOHoS8ywn8sWaub44sqv4ebjRp/LsKbLUfCRUD0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=UA3WxHhbRBFNVqpIjL9pGatEYqBUiXMFeyuT1xtx+zanVVm2OgyJXeICxTgtReqKHDZtZf3QEaY
 SnlEaW9CTFpDiZ8obbFFGhQ7PFrFcVkPXTy7pxQTj8e6XH+sGeGOdLGGMaJ/EhviWaiJJysYid7GE
 VOaEfWXcN7PxQf4ES936/024P5ozcuXV+RwslRutM+id3yBHKQ4qI2vhLmbAricKZOBAZBbkA9eSw
 9UcHOJpCSG34xh5nSfBVSa8ufr1i3nTuRy66p6FPtGX5o5sMgOs41TMSwwrtUOt5yC+MNPhXt15Ct
 9X+uMKToTwmVt6yI1FpzSLsG0XVyHnCWRraw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177860; bh=FG4Bf1Gj1mleB+lBXWyxiwBDAjUXYA1mcu73kyPrxF4=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=tOMwHzgMocVzBFyRupZBkFg3WmP
 nXSTpKedCUgmYN+2QPJWpxmwEtcPlFIjP5e3G64B4VgoTg/PUXAzmMHqy1fA04IIxzqLT8mLkO7k5
 Za85+gm+1p2EF1YSSeVRIRrmn9stYHp2g+uxXVTy9jrSnJVu0zQU9bXhm2ahbB0RlL5vqnBPDj3ks
 xiwEAO58jg5rHynrCDS++Ht7do9tpZSsn2MPTGJW30VFRmBNOVjCB/UfP/HqMr3jAfNPf7M4qFuAw
 413EfW/GSqGnIUPNYrG30yKZMw411ClXS8uLmw/pun5bL7hxNCfK3iioK8hq1LxazjgKwvp2gtPQE
 DrX5M7A==
X-YMail-OSG: kaRUCakVM1nVqyrz_5RrEMAg401h5CRYkwgo.eIlk0_Rnty3m37ANaXHEI4vaxU
 Sxu2Jp8HHpT5.xjycTaiMKNMlWnZvZxAv1ePrwT9N.EIm3TjYB6YG3IucpeJSYKEVzUoyEVl655U
 yPJze0PEImDNDQILL5F_a5gUl9BIaVvBIq748Eyf8Thl4PFeG4uoutrUiOU9OY5g22IpYgGYrE.W
 5uxDySgQTVBWhke7kHM_JMtIgerG5Z_X_ITmWL3e9m7o5jMKYZxPC0vAydrGkXJzORQXVh.RvKLj
 14zDsKVPn3EEohDG0mIzHPfngH9Rh_jDzQdKAJl19vRBYd_RHBlXCgExx5rnv5U6VSc8pdUuu21M
 wsjXH2BdwBldcAHCUfsKnQTO8k_TDmJQ6A_GIGTjmIn77KYRo9FXnRHic24miuBYB_2FpTTz51Qf
 cuvB2uZWb3sjSKhGKJkHaCgw5k0xggGKszrvtP5H5ACgnWoUvmEI3QPr_G4OXeqwdBUYDCnunLCJ
 9gm683FXlo5TeKKWXbCWNea4FaPljXDs_EuYKAfQHGhB5AVbG2JwPZk4UoiutnKm7kEEQyvqXzGS
 NI7cEU4H5EvmZSKqUg2yo7lC44gFhYz4cp4gmof36lPnkUo36GrY4qD0gWrsy9kMbp4E5WitZxoz
 EUrxYQIsJSbfo6FpLvfjlhgz4KvZzirskJeMXdpWECcjoQk.YAy3oeTbt4h7GVuwj5_d.TcGbmKv
 mOyHS4dxFSRDVq5GdQaRYEu7D0Jp.PztvipEszQGb7Nsul8bl.QyLT01DDEWc9VXzYDKPKAWqwG0
 V_6AaWHWTdjEqxOboJ5l01X.H4kQEorLV89dXJkHIXqRmCiKw05fUFsfdpEVRraPeGCgO8I8ixdl
 Rgl.VEsaS8yXm4di3i7yVZQxvUxOFtEEp6Y4K0uvqkpqBejVfEw_7.VhkGsTqw9HopegNmKYuYxV
 xUDe7yotXEmtcBjsc8pWjpZEFtlQK5xB3CiT0XS8qXljmN0BpkgIK0.OBHNGv_Z49DmQVKGhYXb1
 hJWOqUc2GNeAmmDRHVN.fMYSIR7JY4VWXab7FVQN8zvUu6NxenBSTj3PMCZdJp0EqWeOLdmww_9K
 vTLgaU_EU5synKDgN.Tt7GvW9qeDdI8LGT1iv_XiTUdfzRGqD8Rsdl_c.6xdMjndbqeCoQ5WHx1O
 nxkEefYWQjW89.ALBwwby0QK185q9UoO2q12kdIlQcnF182FEFd77tU6WN7WeS_q.oS9FcS0bUEO
 ZYyWPypE43CPrCjjrkHjFm5hM0Jdc.QkexS7oixRqwyxfK.ET9IaXq485uRyO.tdPfb2svHTl68u
 8oNIDvedpX2jj.BPAXBGHpeuvzRrfv0rHnK4dxCULIJFSWiovn79bxd5pTTU8uawObdZ7EtP44uC
 tpHsaWWyGE3nV2ldsPSBtcvMimswjtZqkDV7uKK_WYFHYesWlOMBTqHOuRh5VH4A0xd7mZ7cNZa2
 2dMZ3ZsrmXA62Qnbx03ji7yAT1..VLtX9kXB9i.I1ojqAPSLrvunZM_6NCYz9o_aZGpXtaTJdn8X
 DJB.iW8_2CDBmcOBHJXWQdzcCvRGoXAjy2tLHyn3h5enwkOOgVVwCOyjO9oQzqCwTyU0sG6FxmlE
 Hx0RFZ94VBmdI2VAbbXZ497RoFkKpZdh2SXHWJ6b6R_WQDuyZaa._z7_cvoK.6jZnQwDIr2BV7nG
 0L4_tsKot1sb7vtdWtuOCBucbmU6BgzYzyA7APn_LoLqO49YwBvxLnHthR96LDo4Ui06BiVNwyX7
 oudTMCGPpApw9U9OZqvI4aeaa.BEezrFGU1IW73PHPfxKxpsbKgmOSDysSUsYsV.jUY8afiaKY5N
 RMZOE74rMgcHj.rWIYOsw_mZvCPToQmWrR4DBFECuuU4YYnWGLfkaKeNyrikM4nstrKXkyw4AgpT
 RfdplbtXgy3eGHM2RjCzOwwdyuRlC.wosCxMLqU1qm2zKzRpeFGEwcl02aiSn9lQkEOhbyQwQBCJ
 k1r0NdQSOOVcWTKE98TASdwFsdVw.TTwfR2pYcSm0j75ugVyc6KlG57nB_WEywqRQaKnAUylflzn
 FG8Q7lpW.SB5y8MkJQDmhTUIxQ97T7DRUs4O5gXUDpn6G8yIugWH4Medc2MszP9uTWG7mCF7_3p0
 IqyTfNa7Pf57lbRHAUdLDEzYfjs2Yp25iMzxAvdOOgLvinHRrK6oucfheyc6_CpJpqG.wqRzJV8T
 mmuQLidQm6pOw2Wey6rpxd9NsXWnclvKpYJVsVzO4qMTAL7jp4mywDx9LYspO6F98a7VzJGfkwDN
 Xk.RiKsJu1yvBIGb_iuqiQ_DxqOpxIiQf2qO2sQ3FRtQ.DmVxBRx.
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 21eb2e94-af69-4122-96e7-6fda826d6346
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:04:20 +0000
Received: by hermes--production-ir2-7c4859dc89-8drgr (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 20d8cf4194787f3a08735d7d9f4a17c1;
          Sun, 13 Dec 2026 16:04:17 +0000 (UTC)
Message-ID: <9be407c5-7b4f-47de-87dc-271dbb29d0a1@yahoo.com>
Date: Sun, 13 Dec 2026 17:04:13 +0100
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
Subject: [PATCH net-next v24 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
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

Family C has separate per-port registers for the 802.1p PCP given to
untagged frames (0x0851-0x0852) and for the port's default internal
priority (0x0877-0x0878). The shared QoS layer hands the backend internal
priorities that are 802.1Q traffic types (Best Effort is 1, Background is
0) and writes the untagged PCP separately.

Family D has no 0x0851-0x0852 registers: its per-port PVID register at
0x0700 + port holds only the 12-bit VID, and
dal_rtl8367d_vlan_portPvid_set() rejects any priority != 0. On an
RTL8367S-VB the PCP of a newly inserted 802.1Q tag follows the frame's
internal priority, so writing the traffic type as is made untagged
frames leave an egress-tagged port with PCP 1 (Background) instead of
PCP 0 (Best Effort).

The vendor API numbers family D internal priorities like PCP values:
dal_rtl8367d_qos_init() maps each PCP to the same internal priority, sets
the port priority to 0 and leaves 1p remarking disabled at reset. Do the
same for the PCP mapping and port priority, relying on the hardware
default for remarking. On family D, convert between traffic types and the
chip's numbering at the register boundary: for the port priority, the
PCP-to-priority and DSCP-to-priority tables, and the priority-to-queue
table. The PCP of a newly inserted tag then matches the traffic type
whichever source classified the frame, and each traffic type still lands
in the same queue as before.

Add the family D implementations of the qos_iprio_to_hw and
qos_hw_to_iprio hooks introduced by the previous patch. Make the
qos_set_untag_pcp hook optional and leave it unset on family D, which
cannot assign a configurable PCP to untagged ingress frames. Use the
absence of that capability to reject PCP trust, while keeping port-based
default priority and DSCP trust supported. The family D hooks are wired
up by the patch that adds the first family D chip, so this patch changes
no behaviour yet.

Also reword the apptrust error message in rtl83xx-qos.c to
"unsupported apptrust selector or order; dscp must precede pcp": the
error is also returned for a selector other than dscp or pcp and for a
repeated one, not only for a wrong order. This changes only the message
text.

Gustavo Foletto Mora, who reported the issue, confirmed on a TP-Link
EX511 v2 with the baseline QoS configuration (no CONFIG_DCB) that
untagged frames leave tagged with PCP 0, tagged frames keep their PCP,
and the QoS registers read back in PCP numbering. Neither the rejection
of PCP trust nor DSCP trust was exercised on hardware, as both need
CONFIG_DCB.

Reported-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-7067296792
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/realtek.h       |  7 ++--
 drivers/net/dsa/realtek/rtl8365mb.h     |  3 +-
 drivers/net/dsa/realtek/rtl8365mb_qos.c | 56 +++++++++++++++++++------
 drivers/net/dsa/realtek/rtl8365mb_qos.h |  2 +
 drivers/net/dsa/realtek/rtl83xx-qos.c   |  2 +-
 5 files changed, 52 insertions(+), 18 deletions(-)

diff --git a/drivers/net/dsa/realtek/realtek.h b/drivers/net/dsa/realtek/realtek.h
index ffaf901..3f8e2d8 100644
--- a/drivers/net/dsa/realtek/realtek.h
+++ b/drivers/net/dsa/realtek/realtek.h
@@ -190,9 +190,10 @@ struct realtek_ops {
 	 * priority. A *_prio getter returns an iprio or a negative errno.
 	 */
 	int	(*qos_get_port_prio)(struct realtek_priv *priv, int port);
-	/* Set the priority of @port to @iprio, and make @untag_pcp the PCP
-	 * given to untagged frames on @port. @untag_pcp is an 802.1p
-	 * priority, not an iprio.
+	/* Set the priority of @port to @iprio. Where supported, also make
+	 * @untag_pcp the PCP given to untagged frames on @port. Hardware without
+	 * a separately configurable untagged PCP must reject PCP trust.
+	 * @untag_pcp is an 802.1p priority, not an iprio.
 	 */
 	int	(*qos_set_port_prio)(struct realtek_priv *priv, int port,
 				     u8 iprio, u8 untag_pcp);
diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index b87b7bc..0ada87b 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -36,7 +36,8 @@ struct rtl8365mb_l2_mc;
  * @l2_mc_to_data: pack a multicast L2 table entry
  * @qos_iprio_to_hw: convert a traffic type to a hardware priority
  * @qos_hw_to_iprio: convert a hardware priority to a traffic type
- * @qos_set_untag_pcp: program the per-port untagged PCP where supported
+ * @qos_set_untag_pcp: program the per-port untagged PCP, or NULL if the
+ *	family has no configurable untagged PCP (family D)
  */
 struct rtl8365mb_family_info {
 	enum rtl8365mb_family family;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.c b/drivers/net/dsa/realtek/rtl8365mb_qos.c
index d422955..a525fab 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.c
@@ -22,8 +22,11 @@
 #include "rtl8365mb_qos.h"
 
 /* The shared rtl83xx-qos.c layer hands this backend internal priorities
- * that are 802.1Q traffic types. The chip's own priority is derived from
- * them through the qos_* hooks of struct rtl8365mb_family_info.
+ * that are 802.1Q traffic types, one per traffic type. Family C stores them
+ * as they are. Family D numbers its internal priorities like PCP values, as
+ * its vendor API does, and takes the PCP of a newly inserted 802.1Q tag from
+ * the internal priority, so it converts them at the register boundary
+ * through the qos_* hooks of struct rtl8365mb_family_info.
  */
 static_assert(RTL8365MB_NUM_INTERNAL_PRIOS == IEEE8021Q_TT_MAX);
 
@@ -63,11 +66,11 @@ static_assert(RTL8365MB_QOS_PORT_QMAP_SEL_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 
 static_assert(RTL8365MB_QOS_QMAP_DEFAULT < RTL8365MB_QOS_NUM_QMAPS);
 
-/* 802.1p (PCP) -> internal priority remap */
+/* 802.1p (PCP) -> hardware priority remap */
 #define RTL8365MB_QOS_1Q_REMAP_REG(_pcp) \
 	(0x0865 + (_pcp) / RTL8365MB_QOS_SELS_PER_REG)
 
-/* PCP given to untagged frames, one 3-bit field per port */
+/* PCP given to untagged frames, one 3-bit field per port (family C only) */
 #define RTL8365MB_QOS_PORT_UNTAG_PCP_REG(_p) \
 	(0x0851 + (_p) / RTL8365MB_QOS_SELS_PER_REG)
 
@@ -83,7 +86,7 @@ static_assert(RTL8365MB_QOS_PORT_UNTAG_PCP_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 static_assert(RTL8365MB_QOS_PORT_PRI_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 	      0x0878);
 
-/* DSCP -> internal priority, one table for the whole chip */
+/* DSCP -> hardware priority, one table for the whole chip */
 #define RTL8365MB_QOS_DSCP_PRI_REG(_d) \
 	(0x0867 + (_d) / RTL8365MB_QOS_SELS_PER_REG)
 
@@ -152,8 +155,9 @@ static const u8 rtl8365mb_qos_apptrust_src[] = {
 	[RTL83XX_APPTRUST_PCP]	= RTL8365MB_QOS_PRIDEC_1Q,
 };
 
-/* The 1Q source also classifies untagged frames, by the PCP given to untagged
- * frames. Ranked above DSCP, it would hide DSCP from untagged IP frames.
+/* On family C the 1Q source also classifies untagged frames by their configured
+ * PCP. Ranked above DSCP, it would hide DSCP from untagged IP frames. Family D
+ * has no configurable untagged PCP and rejects PCP trust.
  */
 static_assert(RTL83XX_APPTRUST_DSCP < RTL83XX_APPTRUST_PCP);
 
@@ -240,6 +244,17 @@ int rtl8365mb_c_qos_set_untag_pcp(struct realtek_priv *priv, int port,
 						 untag_pcp);
 }
 
+/* Family D numbers its internal priorities like PCP values */
+int rtl8365mb_d_qos_iprio_to_hw(u8 iprio)
+{
+	return ieee8021q_tt_to_pcp(iprio);
+}
+
+int rtl8365mb_d_qos_hw_to_iprio(u8 hw)
+{
+	return ieee8021q_pcp_to_tt(hw);
+}
+
 /* Convert an internal priority (an 802.1Q traffic type) to the value the
  * chip uses. Return the value or a negative errno.
  */
@@ -270,10 +285,13 @@ int rtl8365mb_qos_get_port_prio(struct realtek_priv *priv, int port)
 int rtl8365mb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 				u8 untag_pcp)
 {
+	const struct rtl8365mb_family_info *fi;
 	u32 reg = RTL8365MB_QOS_PORT_PRI_REG(port);
 	u32 mask = rtl8365mb_qos_sel_mask(port);
 	int hw, ret;
 
+	fi = rtl8365mb_get_family_info(priv);
+
 	ret = rtl8365mb_qos_check_port(priv, port);
 	if (ret)
 		return ret;
@@ -282,10 +300,11 @@ int rtl8365mb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 	if (hw < 0)
 		return hw;
 
-	ret = rtl8365mb_get_family_info(priv)->qos_set_untag_pcp(priv, port,
-								 untag_pcp);
-	if (ret)
-		return ret;
+	if (fi->qos_set_untag_pcp) {
+		ret = fi->qos_set_untag_pcp(priv, port, untag_pcp);
+		if (ret)
+			return ret;
+	}
 
 	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, hw);
 }
@@ -369,8 +388,8 @@ int rtl8365mb_qos_qmap_init(struct realtek_priv *priv)
 	struct dsa_port *dp;
 	int hw_prio, ret;
 
-	/* The table is indexed by the chip's priority, not by the traffic
-	 * type.
+	/* The table is indexed by the chip's priority, which is the traffic
+	 * type on family C and the PCP on family D.
 	 */
 	for (hw_prio = 0; hw_prio < RTL8365MB_NUM_INTERNAL_PRIOS; hw_prio++) {
 		int tt = rtl8365mb_qos_hw_to_iprio(priv, hw_prio);
@@ -523,6 +542,7 @@ static int rtl8365mb_qos_apptrust_check_shared(struct realtek_priv *priv,
 int rtl8365mb_qos_set_apptrust(struct realtek_priv *priv, int port,
 			       const bool *trust, unsigned int n)
 {
+	const struct rtl8365mb_family_info *fi;
 	u32 reg = RTL8365MB_QOS_APPTRUST_REG(rtl8365mb_qos_apptrust_src[0]);
 	u32 mask = 0, val = 0;
 	bool any = false;
@@ -531,10 +551,20 @@ int rtl8365mb_qos_set_apptrust(struct realtek_priv *priv, int port,
 	if (n != ARRAY_SIZE(rtl8365mb_qos_apptrust_src))
 		return -EINVAL;
 
+	fi = rtl8365mb_get_family_info(priv);
+
 	ret = rtl8365mb_qos_check_port(priv, port);
 	if (ret)
 		return ret;
 
+	/* Without a configurable PCP for untagged frames, the switch cannot
+	 * assign the requested PCP before 802.1Q priority classification.
+	 */
+	if (!fi->qos_set_untag_pcp && trust[RTL83XX_APPTRUST_PCP]) {
+		dev_err(priv->dev, "PCP apptrust is not supported on this chip\n");
+		return -EOPNOTSUPP;
+	}
+
 	for (i = 0; i < n; i++)
 		any |= trust[i];
 
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.h b/drivers/net/dsa/realtek/rtl8365mb_qos.h
index 70c50ab..70608fa 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.h
@@ -35,5 +35,7 @@ int rtl8365mb_c_qos_iprio_to_hw(u8 iprio);
 int rtl8365mb_c_qos_hw_to_iprio(u8 hw);
 int rtl8365mb_c_qos_set_untag_pcp(struct realtek_priv *priv, int port,
 				  u8 untag_pcp);
+int rtl8365mb_d_qos_iprio_to_hw(u8 iprio);
+int rtl8365mb_d_qos_hw_to_iprio(u8 hw);
 
 #endif /* _REALTEK_RTL8365MB_QOS_H */
diff --git a/drivers/net/dsa/realtek/rtl83xx-qos.c b/drivers/net/dsa/realtek/rtl83xx-qos.c
index f294222..37b8450 100644
--- a/drivers/net/dsa/realtek/rtl83xx-qos.c
+++ b/drivers/net/dsa/realtek/rtl83xx-qos.c
@@ -196,7 +196,7 @@ int rtl83xx_port_set_apptrust(struct dsa_switch *ds, int port, const u8 *sel,
 
 		if (slot < 0 || slot <= prev) {
 			dev_err(priv->dev,
-				"unsupported apptrust order; supported: dscp, pcp, dscp pcp\n");
+				"unsupported apptrust selector or order; dscp must precede pcp\n");
 			return -EOPNOTSUPP;
 		}
 
--
2.53.0

