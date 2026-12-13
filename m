Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177825;
	b=Le687F0cAFuA4uyK45lClrJlRjh3iUrhO0R8xQoXX26/gml8hUMHijIaN6Kyon+E73Cc
	 XUXQIWQwMGk47kx7WPOVW5UHaVFSpvIOitqhd/mljmcOpqxdrb+3acT/Kf5ueIq7iQ4KD
	 CmwYjNEKnbK2xsXnJRtCG6yGNSgQW97nkxQRbcTUnVWB5/7Hm9Pk67wALy/8TbF5iyF4o
	 4b2/Vs4YftQNaSWDKCuNfKCka3c2e57p9Q1C3rpLFvZsMpug5S2/2TNQuTzJCEic3U9Jc
	 YiJRT7R9wg5VJcNqJWoAAZ29vRa7sbOO7b/cq28f8yI759zFPrNRj0pRw1QUfXt6icg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177825;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=Av4CthsPE1E89Cs+D2pTPm6bpuIEXdDh0x4p7k+MkU0=;
	b=CA+VIOamnU6weJB7ET79e/N2ZOVahAaHDDoL/H1/fD3Z+dim/Lg4r5B312llarGi4L4m
	 7RGiDev4qk39SvUUX6NEZ6xi3fEbxcAcH2ofxXQ92THiTw4Tkhg4o9lj2fKDkSjWgLbis
	 e+oafA6KZ99hk9S2kPGRIqYpXlFxk7ZN5axbpQ01HsWVeDZVx2a9mErlLTqb2AH/VQ0LR
	 HZDJsDNM8Hm7QDvqkhCEUVbJym5UUT1xWdSn2HbEfto6gSnT763VIeKNGVptmSYtUvaJJ
	 JUwf570pk8I4NO7uHev+E3qqbhFhxCXyVE6OV7Ui6jRo8iBAgEYdpFfHNbMNp+rqA/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Tny6wWVS;
	arc=none smtp.remote-ip=66.163.189.146
Received: from sonic314-20.consmr.mail.ne1.yahoo.com (sonic314-20.consmr.mail.ne1.yahoo.com [66.163.189.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82B98606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82B98606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Tny6wWVS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177823; bh=Av4CthsPE1E89Cs+D2pTPm6bpuIEXdDh0x4p7k+MkU0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Tny6wWVSVXyNuT0jp/oTkvgCpzJ3qWEqqogwK4QL53sW3xtA1hKaBzU2/RM/MGVK4I1M6UGuZ3m
 dkYeXOwIjyi6Pw+uSxUsc+dxPPfp8mTmth5CbJ17P/lfUF5StJiefF3NpQ7e6Kw2TvJbljlewEivy
 zcB8K3/ZzTF2FisZzJT3Hw2UsmDSAAel2SyDypcnbFIBBax6JwKRHSqxFGLkmkZsJgTezOvpFKCwd
 4qyiqm815sTySjDAYUxoktspmxmXv5u1CtHUM8eGCVt8GEdVV+GXej/tgnr429U/CwUFJQu6rkiBD
 GUXWwwFVt9edj88ceVnoysW0NQXBLLkHZTjw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177823; bh=mwID5l1Hwf3BMmeRzfgCflMMJwgYHAl9ozekybZgdIz=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=UB8scXn3HnNwshJsaarJPPs8rKh
 NyDseK0KGkmNjSMMbIQplmY781PScsu6icYFUao9G8QWXTwjHZxsc5kGZOEsDq4bNzeMJTmCsBjPP
 xIzGPjqfLQubRV+PLnKQ/R7/txLaVDvPOjqrWo+CAA3dDCTrdx2tRj4odq34Cv6UqGXbFYTI6jdV/
 RmKWaW0abHKrJeBUkAUjEQGFb35nM/HaOSugA15GEz55tfFPsCmryLuMwDNL6fwQORjyoxnGswPDP
 Fc1A/0u1XDVnYv6f+T+W7Ny4xyxk5AnAx03938Au+S6UOlfJo4QbgFkPt+AcQh5Igd8BdZHGRYTNK
 WW0omjA==
X-YMail-OSG: cydyyakVM1m4Bri.CN.DFaLX0BrVsP0crzh6zwx3DP_Hxf7tN_nxdKqoGYelqg3
 cldIPqu_Ycju5aWuqxFkseMubw7vHVAS2yr9mOmK9XlduLvGqM757AXX4Wf3_Ko7.f59vZLtagdq
 bVBtUaTFRkbhIBqKIx4b3ILHjE3vK7HTKhpTibTG2c6YabESsRLnzon1iJRW9oHdPI8V.o6aW53d
 MGriaHnQHTF7.iY4WsPEpWN0v5ELOf0OvpJDXHrAYNYE0qtkHDT3SIPtMoB13mcUN5V96HyoFvHS
 KS_CiNSi_FYv1x7jFwj2fvh2b5lq_DAX3azMx4URiWY3dAPGKE0do5YIR410J6pc_3OPKLMLKXEk
 yLpHEg66.QFrRd9WlTTBZ10i9S.7OTH04MaBjxEHrPJYrcwpMLt1gXodpGpQf6P1RJyts60gWSyg
 E2CK8hiWaWszL74oCrCsELf6.ySef0PAzW9M6CFhbsw85I41scLQpa9FTztDMaHvkl2tzjWsSKBt
 bQ8JxZA9rw6TbslIQDeZ9nFQE3x5h8JuFITXy_xm68xBhaKDIGOBqyZzZ82z3y8ZBACCA9yXobue
 0VCTLDuptoiid0k3hbnAnj6GfueB5eqlidfEAPTbD4m80nx955boxZUZnhMlTBJ6CmTrDO1BxQoL
 TsPg5ju4Ev4G487ddnm76bmn4MAxeLdf3aAWQz1WxsvdMR.rt.IWt4NYfco2yisYE.s12vJotSH_
 hBbdDQUhAUflFyUmq0oTC7QW396ZJjn6umqxj3aePQ2JeYyr.EojnrbbBl3HwRb_9rIg_Rm.9uEl
 sw7BeVKNrTCdgEG92OhCRUYN2P08z6Rl49Kxm5R6g1kbLNEGJ.APlAnjE.9hWDdZt2xNcI_D4grI
 vEfVq49s5_94SOKQJVtjfZpBr0Z48fQg.a_9oGuErt2ZGzwRsaq5SftA.N6BmiAtfjPI81OFEwFX
 OF4h_6D2hMAcjq9feGly4Mdd0TMnFY3H_vB1uP..dR3KKMRFXIsapf9AhL0Upt9n4QuuEeMCWicE
 RG2OZNjpvKuO0BGyjrPN1GX6_CZgOA.K70dBl33bXoFR.FId1WX_mai3oYA5yleFpgGZxHP2._KO
 tzY3fF9gturveJKTW5BlXqVV8p0YPCSpk20sOawNVZEx6NykDZ1wquUkYRU1VFj7SUnR38TL925P
 O5u2aQfA7CFpSJ2cdRVzmXYoaEiGdxcDO_7xNR5FwD7RKxAPVJM3FMRfk.9CWb21buMJVxKP.ehH
 d3.x.vQe40KTmXPUyGTR7OxLJbnzTHndMZ.Sagox3MjlkN8dckpgfbw8uwKGbl2Zwknu60ea6DeF
 BBjsjNm8qLYHIqW.s5jkCpd5CiX0R1j3dpqkuV8PwAWVin2_S98o3QP5YnLR3HRTvS6LAi9Bup6u
 FBZQsXiIWLbakvotvoCukufFfPDsJ.treG1L4mwh6ygIHcaDs8weFfHOXCVb8B4TzissJDGetRJ0
 9bSpSiLtcKRIJTa8k5wqCbRrijKROLBPLq0zljAEjwvxPRyTiHoS_AmoIuEsqTrUsyorfOrFtVhv
 ztU1rJ7UssJwT8IG..pXj.bQHBZapDIWBQP2KInp6TM4y3ULc4xoeA54md2PAuPHVvB_t8ehIkRB
 tbjU.IxoCukdY1CQa9FC86f6aRO2_4QWuPsFJULVX26FrtfpdNRYp6gr6Xic95bKYYL9XAB6fwTE
 n3CDMzwnz6aNSlK3Cg4yvAv_6Qm4ZEucBvxvgn9.sArDNcVAotDWs_9HEx4w8kWf7AHx2FsiuAmj
 vOHOVrqBrrkGYM1U0lJkXMJLGADst_9eNA_Z6bmSkdEb62PnJK6txHSflRAtBdVGH9Ooh8m.64uW
 W1JWogCWsIWFBUlYNAUbhWz.beaJbM7dn7amTboI3WDZeXR0ewkVfZW1ARTxuQjKFBElKKMkw4Qi
 lOYXEV0AhNTRICYNylldE520lzda6floLCLW3T.fjPrIVWUBVGc4AxrKDUy0SVhgwMt6wmVcE450
 qUFmvUH7zbxZRP.x2bSnCP.RY0fwWsQsXDkULyvf5MZLfOh5QUrw7SxwDiQF4ka50RvKDfSWqETO
 2nJ6nRorOkf84_9rx2ar2RErvEHEOfNfcX9KcVw1qSLQCw3T0WOjyKUYrUa4fsBVhkZInYyAwJxT
 mq7SUNiePsN1ZZK89Z.BbzooXVVWS36rdOGsj_TelZyUP1bNL_5Bo.sK9T2IHHJvkuo0xJtGBRXv
 9CYctOQzXYMcO3ebIm3Bgn1M_tyiP9f9mzjFEAPFqTUEZ4EWbqEX9pBZ8SrItl.PTSY8aIOffFWx
 hdNxf87Xl8ovimdCBtd_a6QT5ADAXc1ZAoJ46Vh16trdfjx8-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: aa6def5a-821f-4ed4-a24f-c7273c20de79
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:03:43 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 802deb57d947008b26183832c99362eb;
          Sun, 13 Dec 2026 16:03:40 +0000 (UTC)
Message-ID: <903dcf51-0f6e-4e54-9a04-a22e668edec4@yahoo.com>
Date: Sun, 13 Dec 2026 17:03:35 +0100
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
Subject: [PATCH net-next v24 08/15] net: dsa: realtek: rtl8365mb: refactor
 PVID handling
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

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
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
index 9a0e6d9..a15aa17 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -768,6 +768,10 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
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
index e2b97f1..9eb58f8 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -925,7 +925,7 @@ static int rtl8365mb_vlan_get_pvid_mc(struct realtek_priv *priv,
 }
 
 /*
- * rtl8365mb_vlan_port_get_pvid - Retrieve the port PVID
+ * rtl8365mb_c_vlan_port_get_pvid - Retrieve the port PVID (family C)
  * @priv: realtek switch private structure
  * @port: port index
  * @pvid: pointer to store the retrieved VLAN ID
@@ -935,7 +935,8 @@ static int rtl8365mb_vlan_get_pvid_mc(struct realtek_priv *priv,
  * Context: Can sleep. Takes and releases &priv->map_lock.
  * Return: 0 on success or a negative error code on failure.
  */
-int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
+int rtl8365mb_c_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid)
 {
 	struct rtl8365mb_vlanmc vlanmc;
 	u8 vlanmc_idx;
@@ -949,6 +950,43 @@ int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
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
@@ -1011,8 +1049,8 @@ rtl8365mb_vlan_port_set_framefilter(struct realtek_priv *priv,
 }
 
 /*
- * rtl8365mb_vlan_pvid_port_set() - Configure a port's PVID and associated
- * VLANMC entry
+ * rtl8365mb_c_vlan_pvid_port_set() - Configure a port's PVID and associated
+ * VLANMC entry (family C)
  * @ds: dsa switch instance
  * @port: port index
  * @vid: target VID
@@ -1026,8 +1064,8 @@ rtl8365mb_vlan_port_set_framefilter(struct realtek_priv *priv,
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
@@ -1119,7 +1157,32 @@ undo_vlan_mc_port_set:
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
@@ -1131,7 +1194,7 @@ undo_vlan_mc_port_set:
  * Takes and releases &priv->map_lock.
  * Return: 0 on success, or a negative error code on failure.
  */
-int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
+int rtl8365mb_c_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 {
 	enum rtl8365mb_frame_ingress accepted_frame, prev_accepted_frame;
 	struct realtek_priv *priv = ds->priv;
@@ -1204,3 +1267,25 @@ undo_set_framefilter:
 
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

