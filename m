Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676314;
	b=IseNXW0bEMlihg8T4UBkp+o6wQ6RyzydMRD3BxNpboi5L1Arr2SA22Z11OlzgLDJQ7+T
	 wBk0Vtp24xes8SeV5v8ItguYiw8jsnXlfAv3Sq8hcO0pDLslsSsAW7CP8d+dDr7B6YxSB
	 QlAwysa6JHu7XHb3tAC8Fni5bUrF7UYZgFIhq4H++cMBEEF2pZpg8UeJJq4wTQ6ejYSU4
	 WQ3TrsRpHNHv0dV0nBf8DOxSs4fIgRHiFrNXzBY19+DMkJo3BIqAQ/IAx2qnyvsqST37w
	 GuR8VTzhc9Sqk8rtstwcv+ayUmFCfgJMk0/Dq1jO5VQ1AZLYu9Ajj1YhiqzJna6vz3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676314;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=UEzAESRiOlorvLCms9iSrMLNz7+zucd/2ZzDu1GeQrM=;
	b=BXo/FRcR9gLE/D2ORzMqufUwwmxxW2b6g15kLTBIOq1CmmXEdm24398p5mGcRSbi0SMs
	 FqcgGnPhgFxaAG/Z0yVwxpQYtxUzf4QpWdsncb7JGKgOpDqypJ9Fu5KCT2SksanrjsF5F
	 Z2KeP+yVJF8qx06qwFcdQlBrOodAhEFDi0MLAGg/3Qq5HIVbyGJlpcql5CUKYuVp2W+yM
	 WM6KsW1RpYPQxhIkrBg7qTs/w1PyuCKd9bEmnUJ9AYpEO/rgTAKsIEgV+2LuwUpCtkc7t
	 rBrYTT53somJmG14TpECUPz26bNXUfPIJUneihzoQVOsBq46L4R5kef6YXfl4JnXKgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=WeJkzHFv;
	arc=none smtp.remote-ip=66.163.187.147
Received: from sonic316-21.consmr.mail.ne1.yahoo.com (sonic316-21.consmr.mail.ne1.yahoo.com [66.163.187.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1B9606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F1B9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=WeJkzHFv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676313; bh=UEzAESRiOlorvLCms9iSrMLNz7+zucd/2ZzDu1GeQrM=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=WeJkzHFvxui4vqsVgKrvISOY6aYiAguuzAtrKWA3buU7BELTolOPL2hDUJznv2lXWJC4Z249dYv
 E3QtMn4pXVD/ERE3qdeYpKVTe62ne2mDqjQmh+MgLNfxoV3lYPO9lTwn0g7uJi/pA3UgkXciWiyNC
 ph0Ps33RoytFKWBPYJwWFFAKZbS6x7l84cdtQzhJ7BX5JblMFtvZLOtktZxCV6OOcwnDKbwqVvR6W
 XsoGeLk7mmaAICYG+zb6zaixE7lAwKQnG7q4NtjA5ENezgB1CpHDNzsMBDZEKsasKTGCfYOPBQAxi
 L4wCGiccoep3hZ6doW70+PMVptzpIVpUuKcA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676313; bh=nI0HPKBijGvWuUfLDWs9T1B5132DAt/fT3D1gTr2ZS9=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=C8ko1k5BvzHGex9jiPvdtbmGMca
 vUFMJUxUX93VPoXAsYP7eYn+aJMPhD1bGOXgfhS8ZHfTez4avQsA3xI+JUrHvimmHsyScH/XPRXZ2
 xT+fMo09KLGX/eybsTn0WPaF8UPBWQgSh8q5/uifz4Nvyx0oblFan+PVKChbje0VB1pFTK1in3P+1
 sL8LTbf9T3//j6lDccqj1wZH7Km60SE8szL45xBpeHJGuGln07GOtW6cQ1DhJz/ZWm4V2hCrluFEE
 AarHJw7SsONGXfS003E061gh19NvYKt7Y3nJEgyv0TFHa+xcjckx+n5x9aDlUI0jZhFwo+8IrlkRX
 EwbYj4w==
X-YMail-OSG: igXaK9oVM1nbyDezzmfi6NpX0MJRk6fzW8CsB20qJ3NNTpELyIWz2mqg9p6EUuX
 6kptYxI9utB7MnSruqQVhgHz_n2pX6OwN2lNYj7haEPrk1mKfHGFrcNW_NjQETzbzsDWjA3Ze00T
 _NIw3CKHW.oRgSXEu364COZoPIqpfDff68UUlWXhcdGp0_ObkGA1ej.TnJgTuAza2atque6scSob
 WqCt1TwvjGkcUFfZ0dRcN2JAmbOpMUnQ3pDYwQEeGmI2OM74__aYSaaL.EBWKaWPynQhw9FNt_DS
 d3PVlXjtnPR6PuvPkqOhYF.qUsaeNF4uMCWgEjvVLFIlsVtmzD5ATk4eENj5m4Ub3QpE13nVJR55
 WLfum2BBRFJINBRlsPwz4jaq6K6YTcBl4CCxKSe7eq0ECUHkIK2ua9SdYWHhwoB3m8hDYA8a5C7J
 LWrOG2IRPgd8c2fvEYuTnklE8vztwdvDMnHr6_NZAgJPefCY7BzJS366YfBILTjM.IHQXVKHiXp7
 2HbI88SYPesJU7PH9K.o7CqX3c86JXT5Xo_O2LlVMEj7LgskLIDXZ3zVYGNVzBMa_YvtQLbvTBeC
 Cqol9Sn8q6sKT777KjlxZ2.qebrYF9WE40_1bbCJtxF7q3gSUmAdCHPd2L3UW8ogWYJTFCxzgYPn
 D7yMHhKksnsTIZH2rMWq9_8ZSRmH1bgeQbmkW3P3JgLfq4NvO3swuOKcwQPvQcxN2h1jGxJmLnCt
 98RUZbls2ncYzOw4PW6rj2EyKI4TwXPo.1k2CA.km9jbXo2nX6ZcstwGrJcIHtLQgt6Fg96tn0za
 msQh6Yg302.eVDugv6nSSzEcVRe.LtEwnhyTxRLZ7aT8cSSJIehAC1QPj2jllRl5v02B7LmLBd3Q
 s.O2JcGl.nEoaK7vPUTQDjvH09wOAVy0d8WMbOzRzNstnIW5oqK4thjrUgTtxZcLx5u3hC5DtARw
 pehNV0fr2QxnhF.x2b7fO117Gh44HcIbY2bSQUU853UHUg4rjiJXK3g5gNmleJwaxVOLW.oW2DO.
 oN2ubUrBuDnsIF05tHn3QZ.ZmzisqY4EcnIuezOEzXu74HEQVIZDMGxFCcXos4V4mWIkKsL0ySW6
 9Y9ggOWBKymKjcuW6K46XV2TpFKhr6vuk9ZEgBAT4GB3wVTLIDFsWPF_ZhiaONxe23LqxYsd88dH
 SKwhTGAab7lHTHkWbYDjWQbNGUqrgMfU4F8hEqNhXj78rWyqZkePTD32RD8nO9Uf.enxlL_vKfV5
 PoiI8XPlAGAoqQK8zVIsLnwtECqe7o.7ajyLYHlfNIbIDfTDdDjiLyKrFGJ1jWtv7pu0Izv.xaPs
 nLKe4Vk4idRvaHM1fjcEdZKdWHdNaFsVTATjB_j7s4nRIbknD2Z1dVVH7vhSz9XXekmCLhmIlCM8
 izlO4p9Qb4WHfbUr7xPwDylBwVpXn9eLN1siud95zGTaeEhdQBmBrs49XL4XMwVs9sQQ0OfjAo5u
 sr.ScW5NQzpGrEVhxkH8ZazZLGEWDZMSs_Zm0HGo1BTnqwlqe3uVOE3HPmGAA2Cai15WnuMTzuw8
 VIygH8_NkQT9HsKAFOuaIPpOMbLGlLxcmKBk9.2xSw37Ah1gGYo8DXbfApsbBr2nolVXfUbTJISA
 7XTXoupDsJOaxkKHOFIgvba18H7MbTbU5LMlqq5ew1lGR3jWumWYWAl2OAOB_5_kgz7l3o5dVXCZ
 C1NDotsa3orTGcgc2PzdDuNLGhFmURDXwYYS0GG4JjRQupvZMDVK67LswwRTWQLqI6gTylWZf2DY
 qHyEWN9Eu3Z9Tj_F5ymyUCKhMVFB9543nx21xcV6.2nkqw7XPLvpCOdr2K77COhSz2vqIN8anU.a
 oISuVwoW15eWvA0t6V5iUfOwR95gyBs1i2iMVHgDQv_a7h5PrMlcXFMMyKAYpRlmRMnk7SohsC7u
 q7hwW24EaZtxyTcHm2AcPwqkYNIe9gJKrJ6FP1Gwo.dBaSs_1W6BJLKhM9MHRuT7LqqH9Kk9.Wxu
 dZyn0xDB2p8QMvV1UGnn2BBwMug6tKoIMUuahwsaHRxQ9pFKoJTt6efAEIZ_A6Y4Y5rCD7qZo2Uc
 AtxXrBkeD1gX54KOmBWVb10vzGO5ScWAkzilCDsx0X8HR1DI82w3VVPaTmwusAjd6XdDWEucrxKE
 kHNBF9qsVC7OF6Evn6AGjeb6Y.Skh0YrOnErzb1EmQ3qXm1u9VaWnFGZHcWvcVqt7LTDlwOjzW5X
 6nbkWvR9Ab05LvEouXAXNaYd0_65OtZau2_85TGl3S2z3FqDI.0KYekr99hu_uYEjARmyJzb9JSg
 s_lXYHlzjWhZrNwJ9VPIiOWXhyppHkeyEGY8Y2DzxwCDM3oQ-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: cfa8fb50-e10d-464c-9e69-889e36258aad
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:45:13 +0000
Received: by hermes--production-ir2-7c4859dc89-lmzdv (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 42816d87973eff66b6eea96327c93903;
          Mon, 07 Dec 2026 20:45:07 +0000 (UTC)
Message-ID: <4233c911-ae09-4308-8728-8b9dbb42567c@yahoo.com>
Date: Mon, 7 Dec 2026 21:45:03 +0100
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
Subject: [PATCH net-next v21 08/15] net: dsa: realtek: rtl8365mb: refactor
 PVID handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
Content-Language: pl
In-Reply-To: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

The PVID helpers (rtl8365mb_vlan_port_get_pvid(),
rtl8365mb_vlan_pvid_port_set() and rtl8365mb_vlan_pvid_port_clear())
work on a VLAN MC table index, which only family C has. Family D stores
a raw VID in a per-port register, so it needs its own implementation, and
also needs its PVID registers cleared at setup.

Move the helpers behind struct rtl8365mb_family_info, as already done
for the VLAN 4k accessors: the existing code becomes the family C
implementation (rtl8365mb_c_vlan_port_get_pvid() and the like), and
the three functions above only call it through the vlan_port_get_pvid,
vlan_pvid_port_set and vlan_pvid_port_clear pointers in the family
info. Also add a vlan_port_reset_pvid hook, implemented as a no-op on
family C (rtl8365mb_c_vlan_port_reset_pvid()) so existing setup
behavior is preserved. The callers are not changed. The following patch
adds the family D implementation without any is_d() check in the shared
code.

No functional change.

The family C functions are not static because they are referenced from
the family C info in rtl8365mb_main.c.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |   8 ++
 drivers/net/dsa/realtek/rtl8365mb_main.c |   4 +
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 101 +++++++++++++++++++++--
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   6 ++
 4 files changed, 111 insertions(+), 8 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index be0f49e..c59e657 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -9,6 +9,8 @@ enum rtl8365mb_family {
 	RTL8365MB_FAMILY_D,
 };
 
+struct dsa_switch;
+struct netlink_ext_ack;
 struct rtl8365mb_jam_tbl_entry;
 struct rtl8365mb_vlan4k;
 
@@ -23,6 +25,12 @@ struct rtl8365mb_family_info {
 			    struct rtl8365mb_vlan4k *vlan4k);
 	int (*vlan_4k_write)(struct realtek_priv *priv,
 			     const struct rtl8365mb_vlan4k *vlan4k);
+	int (*vlan_port_get_pvid)(struct realtek_priv *priv, int port,
+				  u16 *pvid);
+	int (*vlan_port_reset_pvid)(struct realtek_priv *priv, int port);
+	int (*vlan_pvid_port_set)(struct dsa_switch *ds, int port, u16 vid,
+				  struct netlink_ext_ack *extack);
+	int (*vlan_pvid_port_clear)(struct dsa_switch *ds, int port, u16 vid);
 };
 
 const struct rtl8365mb_family_info *
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 61ab324..3f8b557 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -765,6 +765,10 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.ext_config_forcemode = rtl8365mb_c_ext_config_forcemode,
 	.vlan_4k_read = rtl8365mb_c_vlan_4k_read,
 	.vlan_4k_write = rtl8365mb_c_vlan_4k_write,
+	.vlan_port_get_pvid = rtl8365mb_c_vlan_port_get_pvid,
+	.vlan_port_reset_pvid = rtl8365mb_c_vlan_port_reset_pvid,
+	.vlan_pvid_port_set = rtl8365mb_c_vlan_pvid_port_set,
+	.vlan_pvid_port_clear = rtl8365mb_c_vlan_pvid_port_clear,
 };
 
 /**
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
index 897a13b..b02b8ae 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -887,7 +887,7 @@ static int rtl8365mb_vlan_get_pvid_mc(struct realtek_priv *priv,
 }
 
 /*
- * rtl8365mb_vlan_port_get_pvid - Retrieve the port PVID
+ * rtl8365mb_c_vlan_port_get_pvid - Retrieve the port PVID (family C)
  * @priv: realtek switch private structure
  * @port: port index
  * @pvid: pointer to store the retrieved VLAN ID
@@ -897,7 +897,8 @@ static int rtl8365mb_vlan_get_pvid_mc(struct realtek_priv *priv,
  * Context: Can sleep. Takes and releases &priv->map_lock.
  * Return: 0 on success or a negative error code on failure.
  */
-int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
+int rtl8365mb_c_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid)
 {
 	struct rtl8365mb_vlanmc vlanmc;
 	u8 vlanmc_idx;
@@ -911,6 +912,43 @@ int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
 	return 0;
 }
 
+/*
+ * rtl8365mb_c_vlan_port_reset_pvid() - Put a port's PVID in its neutral state
+ * (family C)
+ * @priv: realtek_priv pointer
+ * @port: the port number
+ *
+ * Family C is left as it was before family D support: its PVID registers are
+ * not touched at setup, to preserve existing driver behavior.
+ *
+ * Return: 0.
+ */
+int rtl8365mb_c_vlan_port_reset_pvid(struct realtek_priv *priv, int port)
+{
+	return 0;
+}
+
+/*
+ * rtl8365mb_vlan_port_get_pvid() - Retrieve the port PVID
+ * @priv: realtek switch private structure
+ * @port: port index
+ * @pvid: pointer to store the retrieved VLAN ID
+ *
+ * Returns the port PVID if defined or 0 if not, as implemented by the chip
+ * family.
+ *
+ * Context: Can sleep. Takes and releases &priv->map_lock.
+ * Return: 0 on success or a negative error code on failure.
+ */
+int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
+{
+	const struct rtl8365mb_family_info *fi;
+
+	fi = rtl8365mb_get_family_info(priv);
+
+	return fi->vlan_port_get_pvid(priv, port, pvid);
+}
+
 /*
  * rtl8365mb_vlan_port_get_framefilter() - Get the ingress frame filtering mode
  * for a port
@@ -973,8 +1011,8 @@ rtl8365mb_vlan_port_set_framefilter(struct realtek_priv *priv,
 }
 
 /*
- * rtl8365mb_vlan_pvid_port_set() - Configure a port's PVID and associated
- * VLANMC entry
+ * rtl8365mb_c_vlan_pvid_port_set() - Configure a port's PVID and associated
+ * VLANMC entry (family C)
  * @ds: dsa switch instance
  * @port: port index
  * @vid: target VID
@@ -988,8 +1026,8 @@ rtl8365mb_vlan_port_set_framefilter(struct realtek_priv *priv,
  * Takes and releases &priv->map_lock.
  * Return: 0 on success, or a negative error code on failure.
  */
-int rtl8365mb_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
-				 struct netlink_ext_ack *extack)
+int rtl8365mb_c_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				   struct netlink_ext_ack *extack)
 {
 	enum rtl8365mb_frame_ingress accepted_frame, prev_accepted_frame;
 	struct realtek_priv *priv = ds->priv;
@@ -1081,7 +1119,32 @@ undo_vlan_mc_port_set:
 }
 
 /*
- * rtl8365mb_vlan_pvid_port_clear() - Remove a port's PVID configuration
+ * rtl8365mb_vlan_pvid_port_set() - Configure a port's PVID
+ * @ds: dsa switch instance
+ * @port: port index
+ * @vid: target VID
+ * @extack: netlink extended ACK for error reporting
+ *
+ * Configures the PVID as implemented by the chip family.
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				 struct netlink_ext_ack *extack)
+{
+	const struct rtl8365mb_family_info *fi;
+	struct realtek_priv *priv = ds->priv;
+
+	fi = rtl8365mb_get_family_info(priv);
+
+	return fi->vlan_pvid_port_set(ds, port, vid, extack);
+}
+
+/*
+ * rtl8365mb_c_vlan_pvid_port_clear() - Remove a port's PVID configuration
+ * (family C)
  * @ds: dsa switch instance
  * @port: port index
  * @vid:  VLAN VID for PVID
@@ -1093,7 +1156,7 @@ undo_vlan_mc_port_set:
  * Takes and releases &priv->map_lock.
  * Return: 0 on success, or a negative error code on failure.
  */
-int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
+int rtl8365mb_c_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 {
 	enum rtl8365mb_frame_ingress accepted_frame, prev_accepted_frame;
 	struct realtek_priv *priv = ds->priv;
@@ -1166,3 +1229,25 @@ undo_set_framefilter:
 
 	return ret;
 }
+
+/*
+ * rtl8365mb_vlan_pvid_port_clear() - Remove a port's PVID configuration
+ * @ds: dsa switch instance
+ * @port: port index
+ * @vid:  VLAN VID for PVID
+ *
+ * Removes the PVID as implemented by the chip family.
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
+{
+	const struct rtl8365mb_family_info *fi;
+	struct realtek_priv *priv = ds->priv;
+
+	fi = rtl8365mb_get_family_info(priv);
+
+	return fi->vlan_pvid_port_clear(ds, port, vid);
+}
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index 625d4c1..62ee59c 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
@@ -28,6 +28,12 @@ int rtl8365mb_d_vlan_4k_read(struct realtek_priv *priv, u16 vid,
 			     struct rtl8365mb_vlan4k *vlan4k);
 int rtl8365mb_d_vlan_4k_write(struct realtek_priv *priv,
 			      const struct rtl8365mb_vlan4k *vlan4k);
+int rtl8365mb_c_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid);
+int rtl8365mb_c_vlan_port_reset_pvid(struct realtek_priv *priv, int port);
+int rtl8365mb_c_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				   struct netlink_ext_ack *extack);
+int rtl8365mb_c_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
 
 int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port,
 				 u16 *pvid);
--
2.53.0

