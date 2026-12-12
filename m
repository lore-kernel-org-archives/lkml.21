Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075129;
	b=UZqiOxBCUOKVxfNsLdyUw1CB5xsYm1ARak5HEEIiplk12psMY/fpG0hnIaduh6N0iErk
	 KgCbQ8VXnQVldlrYINzLSK50d6mmpva9RQItdOCPIhvbGvM80zhP0M7V98+700cZW60LN
	 HXQ6Y6uSkHA94nKrxvIm1LAX/eiqhuwv2uLWXIT/ktOVy7BdBAh/A+o+sm++IfQtrkjYI
	 L7YGGWdswItPhNmiwDYSVsULRu1MSnQERZdd05Mgi3gIr+E+/s6r9ncxLS/6P3x/vuftO
	 EEDn/2chgeQBORYDtG+4eshv7nFSOEDWMtHPelEbavSm3dI0XZnRa1i0/9QY8gLdItA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075129;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=pZCLfruf36l+Fs71hLS2g04gA5PxRhlGDxUiRlRhU6I=;
	b=t3wvuaNK5j3goOvCPNsV0sgd/V0ZI62SQ/83zt83yrFGCHIzB6nnXeKtZC7luEyl13ie
	 AymoMJCnOeMFLEp7ONyXWVYLmVGbYv/7HntRSnTUctVPM24wh78IKVwHG8njCQrm9PbUj
	 1A1Uyl99WarFffTAm10XO4mk3OvjtJxtzsMryJkThrLbzgvmtc9o1kHSrf/0W178lDut4
	 QlX9E5qvMYrV16dL+yZzIT65cfdQJWzyp0IiPbNyOnaNiceea5h1qooxpo6/TCkMNhElT
	 Vlc+dl+FFnYitMld0+gjgjj7o6+RXujmfS0OcRBmtDXcnqwBEhi74N8wkq/X6ObBNcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=LFh6pU0O;
	arc=none smtp.remote-ip=66.163.188.147
Received: from sonic303-21.consmr.mail.ne1.yahoo.com (sonic303-21.consmr.mail.ne1.yahoo.com [66.163.188.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC4A606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=LFh6pU0O
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075127; bh=pZCLfruf36l+Fs71hLS2g04gA5PxRhlGDxUiRlRhU6I=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=LFh6pU0Oqo+JHDdVnU5WPeJP33/iVmZ4P43XrE6zyIxkNiZqIWQ5e/BarQJiDpnvB1E3DXvpP4I
 4QcZ8PPCSrOVCNvvUUxc+YWh4G0XwCb45wsYO/1lrIlbgDhBZgXZfSMzDmupFlg6V4bqLztVrTJas
 zRhDzgPuhc+RycLpTpBrqyT6NSo5whgLtPMVii5agZLMObsQMvXcAX4FUNF4HMp4zoDmKR/IYb3zZ
 JFa6wRoDi/wJI2nxfuegLsrs+kyTVAJPO6/52lv0Hxqlr34FMA6WTZinvD8/gy7ogjfdfdBH8ZnC2
 hWnE+4JiNOg38HshVgQ149F+IKFsn3AUoSww==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075127; bh=+2yKqEqzfRFkzdNPgxnrZ9glA0Q3AOjoKljzNKQPY66=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ac8GgBGR4Aqotmea9oAUVNpxBcf
 HodXBRs7dsmOEiUU0GYENt9Bn/wZYVFwrIgWLHtYbLQtXEFBxrjyv3IR24izQC1oKTspORmYfyyHb
 OsXtABuemTnFCRlPQX3u+y5LvVw7UzSKAKwjQbzAWoWn/QDFalDLTTxNiZsULWu0f+FWsu3M7IqMB
 0xdM5R9BmwAssxUg+U0R7XGqoffghRHtQOt8mRE1AY+EJcK3yI/dQmLKmAhXmebDNzU64SO5RLzNF
 StNsxLknUu7M2JSTRYoke9OdQlhg2fgA6ZODwCIUzS07qkm/X5AO4zcGjrta55tb961Kh/Q1S7shI
 3e2QbxA==
X-YMail-OSG: EBAS9R0VM1l2yQPK8SN1POegRipGbJaO.eOb3ItvRw0WXiDN.MxPk_EDK0bLBXJ
 DUm6TzYoot42kLLCccTgGQJK2w5sioXaV4v9yNbk6H.7Hc4mNkd0QE9WpZjyxTLka.gcRLAz8hkx
 T_jLp4fVW2sorVpINmDuPbouSl__.7AxE3n83RQbyWCqG7yatPwl._4ScFaychdngdMbfFm0eDdH
 wGUTXt3NyKINQFMNkfLZfQjlQp8aE.9b4plLe8aLkop3dIC0ob0jozOsjMNL_ghmMWhU0aEFGk3p
 2CDQVKAMLqg6SMhEhd1kdKvh7ItvIKMYTui991k1CkDD_l7QLczGofXYpU9n_3YcRFsjd51jAUPf
 YMJ8gJK4hkKUdvMoRZhxHfGRC.hZ.d3D_ojqiwNjOwc6fmV2ThSRbgT8FCvaUt_4KGBO5EDD_HEZ
 Ba61f_oGT48NjXXiaynMbQ7_RaMX.z3..UNh5dDB7XTSoLlBVCb0Iy7fJAZl2jns2VpzKCE6mLO.
 mBMMM8MAA8Mj7R3k83pHhdsMXAwR6loLuk3PyipU77oPNQkz4iOslaQdmFndVr2ZhhqRaGuKwS0j
 p1hC.Q.SrHn1MuENJmU8hzjT5dRB2u7nB2rc2Yz7_xyrwOh3KKjLb.D.zAu_z5wb_M6bkY.Dod1z
 6dkVP.cMt.8rgmzFG74ZOeCJNGuZBDXLviNfolpnVBXYzhR4DcSH8J7h4XL_wPEx77vVut8aWKGm
 iJDcjE8.N3p2P8eNDBv9GfR8i3hb8izBQVb3KPujzNYvfp4yR9pxXrmWBg_Dog0esnqqsk8wX29F
 nlPAVnaogb7_DvdkA2js7MSXfC6aGlSnFjMMCpYp4lfeq89Q6Bhu4jECbJ2sckOSqfainaf45Qzb
 3gSJre2iwva1U2HNtyr_Pb2jkQ0MlevmSW.FlXFOZ4egU9tL4nE9AOM5QY4WOheaO57A4ds.sawb
 v_AWMiwM2P6vccKJgJEqsQAC71BR9PUvCr2jH9h5cHL3sZmeXYra9maG386fllNL8LTXmXtukon4
 YPFh8r0G6hS67WPcHdlQIcjNUFMulmUNDZ1XnyzbC1t6RzjQUX3psBv8oTHF4Kwr6eK3IJBJMvb0
 PvBRNZp0Fn9oGWfMzi0XnA1lqgSYO.KXTwjGThbhXCAKV1ncZZYzDzXVQWCGGO12pjQpzBM5BcPn
 _WxUMcVv2rAkhS1V6qrDJSC8.V2I4gA5tdIiuxgxEZl5ANAm4ev9aGumT1CiUQGkEbSBCGw6IVKS
 W98W5oYCr1W9bhorkK0sJToje30Cj5a50S1oqycaCeYAzdx9WskGdQpCIfi3elZbmgbaU3foHDpH
 IigOykIJ7zNm3rctLd2ZH.eVTteVOtwOzs7UjS8nBzFoBDzqDDm4G6JI0S67.PLp2VB9IfSNJp9K
 iRPBvGTmOQNEgzBYHkXMe8TGme6EDpL05UkssFzGIYqK7ZVFB5yDnrZXnBU1dnA_wgH5BSPyTHjz
 iuxNz2j5tY72R6JNXADPo6d27J87_sq2Lw9IzBoQl8S63d_pqNw8EvCFh72MK4yP4JZX5YKv1lNU
 fz.E9e7257Do7kVLWqMgFATKFou46eo8CUPNukfQnJk8VLb3_xxjJI74zDCOL1FNJTn2U1RbFt8C
 Vy9ppcxx7Q2YuPkE1LUvxuCsVh.TzoABAWTeIMHgeX0Rc_CFqXWzkBLIdb446jIfANnfKERuZRSH
 Mip1CbLFdTVD6C.M6VbmKmX7V44taCBcoQVM1nmmYfKjZpc10MPdeYkF5mNbKjGrFJn3jx_yNARb
 VtTpWikKwbKvEZUdK1kjeVhVXgVHMYk8n5P0FfTqE2DpqlRH60Dil69yOHutrAiOE_i.B_QMahPE
 hPvBUyyDMZFcxpzz1QtDXc4yjM9bm5bTaI.p1.7lSSBEeTZ_lMOjsQxvFnGffK8Ug6NYYSc1Bs05
 ZSA295b7j0V1sOUcxR7m9n9gwHatQ.zS0LHDr.GGlaE60hfsF6ZNfDD.4zVqhKK6t7RCQPCtM2ce
 a3UIqKDVT10yPe_MtzkRgqMf78qDyPkqNiV7QxCoUSeQzvp_qzFrMOJP6RjGB6BFIh_lReJnNDVM
 XwBpH3NxWR.v3z2CAFhOGm1PtSVAJ13GcgRnKNZpgcJFpZ2Y.zrraSQXlM5_cC9ympYPN7P4sNsp
 .pMRQjs3YAL7v9fMHDGy8jV.L9JQhSbgt5LovhpIYxikY5CaK9Ha16cx3rrvNeLlXIhT4_Q1JzDc
 JyC.tEVYWpfLNLXfNkvUPaOuV411qOmec9ijk.12KIZ5Z2_82F1M2VrxCmPGbiJZDGVlvfYvzoDY
 anJcLcaioHZl0nj6vBgoU9iJCyb_oTLeHGgJsUaKYz_lsDfA-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 9cb40500-acf6-40cd-a4ce-38a5ae5375c4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:32:07 +0000
Received: by hermes--production-ir2-7c4859dc89-2h64k (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 828ca167accd5094d1994ddb61982ebd;
          Sat, 12 Dec 2026 11:32:03 +0000 (UTC)
Message-ID: <1369279f-9ff5-4ada-ba7d-5abdcd08cf3b@yahoo.com>
Date: Sat, 12 Dec 2026 12:32:00 +0100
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
Subject: [PATCH net-next v23 08/15] net: dsa: realtek: rtl8365mb: refactor
 PVID handling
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

