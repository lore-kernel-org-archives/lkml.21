Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263907;
	b=YVpM2neaa9S0Nrx244aeRGiy6XCtPCjF/xOfiounKPEJ8mlICL+Wb2/tKUNUqial4ptZ
	 zlV6nlKHv1PCBBg+f97mPjAKtIZWWcJxLwzP61YPvNr+gtm6n1lGd7dTDdLAuSZWeFdXy
	 tMC/Vg9C6obkP2Um20PF68kFYdBC69W61THZeFHMZsstvqvU76YbCSD23L2Y61zYD13f5
	 k2+MugK/6YBAzE5tECmDOnMQNNvvuPX0VGcqg+2YspoOs0I20higl8XSgQbygUiHu8Ed9
	 Gdra7AqARLv095eupP4aBmJ3HVe4kl2uR4858VtZ0EVsNkrodsnVZ+sSXFhrXXP6ukQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263907;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=BETJmiIRxWLcYPPvMCwx44q7oGU969/HFjJ/uW6m9Qw=;
	b=qOwcaSJpdbaRQnWUmyZ+qMMBNaO2mB8+KAC+AxaQpqDuJDQ8uYMm1okylf4SuVjyU2ho
	 55OLPaW7D5CvBnJoWJf7gwQ4zraAVssCIryCY8K6/O8ONr32w9PcEn8/S3vyrGPMaLPWY
	 GbvXiJhHTasKi6StudFR/DGni7rzizZRp0/dgpxB95BU6iZ6EogZEjMswJLOnE5knqxCU
	 hjzrkJCMKSIsgnmy4v7JA2EITe3e3wn7gOMwLJf1Vi7K4BuePdUyB2MUi0HAV6hbGWitE
	 BZ0YmlrViE6Pfl1vmb18FUar3cpsCq/Tt7vzRdbLHeJhtWXsP5RNHCPapoE5BKjROvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=JOmorgfg;
	arc=none smtp.remote-ip=66.163.186.146
Received: from sonic302-20.consmr.mail.ne1.yahoo.com (sonic302-20.consmr.mail.ne1.yahoo.com [66.163.186.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F812606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:11:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F812606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=JOmorgfg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263905; bh=BETJmiIRxWLcYPPvMCwx44q7oGU969/HFjJ/uW6m9Qw=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=JOmorgfgJHYgoDi10SsJUDrWFnYjTyCJ4vlxFY74BTN1Qhnn+JoHITxSAWE/EBFeHN/o2v0JlMbg1Eyg7LOu6sHSAch9HeZUySaC78WquYnK7G3ews2m8jwYK3jumaPsMPAUF5KhvqKZJom5ocRqWGBZn6r6D1X8D2Uw+KZwo47JGsqkBMdUbfStLSLoGWNeDyc9cQG6fukBfJ8d9YzYLQ1SLB6PauXJO0WSW0HssNsu0kPUx/btV8ou2pcR3GjiGMjwcy8m/zOpgrAvGhp36DkcAfRN9yc2014R2YfgEr79O8bMm2Itqe8h62HHBaGVB8EUT3rjT9JNuQEntDF4uQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263905; bh=5XpuW6OOSmWen0Lf4AkSE9Cy1GSvzJgF3EM6jduzPu5=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=KRHcVF2UniN29v8EaaYGvYveOK4pCnWd8fR2bjgnziVuUZzrTjIAQ76iErJ6wHEaDixo1JdSYQ+gtYcLP8aq3B1fdVYLtKJjHIqNjvdIuiAqHkFz/6vUVHLzEnuZElwEC86uLImX6kDDouv7o4mxoyRRlSJsSBexvcIejdB5ee2onw3cbdvQl8K5LF+FAs44ReFltsHBJCuPA7+DCUCpD1dI2bbHOVf9jMZeKWoG9PKR+2e+4nSvCfLLqtO/ERj5IrP6TNUuSRE566qkw/sX4FphU4K5T+iQmpwSI5eeYvZ7XiunA1hFEqXb2eFFfeLpg6JvxgD4T86YK68jnRkexw==
X-YMail-OSG: dpXIPkUVM1l_Tcb7FMmKqhktC_rPNQZ1Js4oWn6Gq7DAi8GRGwDdW6Vtrfow4Fk
 NGMqSlk1TkLHApEQBk5EKftN4bw7UCxX1G9Hal_t37T3HcMSQBe50_PNVPkgV4GrHEYJk8SnP4vZ
 IFIx7SzSjT0GYMx.q2tkHvAbLoy9.RIflbPbQYic39J007FObY0RgOW4jc_ZxClRh40uMvVDRCIp
 DwkuIrPBGJf1b2SdGdZ3i34C0jmuNW9eDZXtJw0a5T01s_AB38QWNFfG.jSPUQaUn8q8GqtxHUOr
 gPWljp5t55Ko6cx8Z3_hxT.LHNMNFSI8Hkuby8MI_0ZOeHQuW9XIScOCy5uHfENfOw8tM7xdZbOD
 pHb2p6QGftzUE_nP1NeMu9qyhPjPposvs_Oh4gKtrRt080xpDhenFx0VHsuqiQr5K32P2l2kB7Qz
 u.3H.4jdO_4U1jf4jvkYIlj2iXnmdpccILYQ.v6QtKYeOjwIgSVFC_wc8KlzTQJycIDBD6aoa7mu
 eeHppusrGDqPEtcr1rQCCf9TMH8f.YvFH3TvFqsR3bceKr9oz2rsUq1q7IwBzfvHkDRC1ISmmw3n
 EpjEugSffe2S9BYhJt7tEwSmVuYPlHbznGEeNyYndesuKxDjE7FtvvwfCw5I1.oipHb3BCjWfYon
 rQiff6sfNNTGfJFbf14sq.n3aVjBNiu85ofWAzE_111BJflnUzVsZJ6ODGvkHZd68br8nOkyKRcW
 gxNOEJJWbEyTx4.HCbs4HKNi0BzElCs2cEH2y_Yp0u2qel.n.Pimhot5SyHymQg.Cl4M9cUTYXuD
 6_ZzIdOqPTAgbM.sf4.SHdbA4uX3tbMe6hV1b3bO0M2myvlEXKVoMjsQSgp0YaDPERLvsdrTw45i
 A6SMC_cLIVQEz9NmHukgiTNug5UK1jIFG4Lw9.Z5Qkzc7lGARHsQE9prrSRflTOJnxFO_oY.GR5n
 nU5iDApMbMeWNgYYm5flEAsiXf1JO.jfCFq6iFyPC0hsoiAF1oPNh8H0EvU61E80vDnL1NHw.3HV
 jGH0vbGUCuaaZqx6.yIKQK5MToB50VJNztvVfG28J1yl1yyP2L9PipJPyAhySfX0BSPQWQq4XhcN
 1_uHNJaM15j22Bq6BFEMqxcqXpGMTViWQxTcazIrQjXs2YyYFasU4xBXGH7f6TTqAJIv0eQRfBmy
 lqFNkCNpfrl_xsuxrNCOoL5DPWjhdFxYax.sRTuvc21GPMN4LrChGvmIqMsEcSpubmyoBp1YCVlc
 SiQm_Bt0YwR6kL0RE8I5X9pCbspew_XFf2egfeskWfMuoix2NdWGgL0eDlJBx3kHCdwtUPObz35I
 GoUxcKZCnX7WLrpg7vWMnf.CwTH4vyEfrjhNyaDrkgOvoAFZUYWSg1WYKMiFyo8AK.QlJ_yHyLaW
 lVYK9qTwrrBFHIm609M32cI2S2bRZ5rRslD8zyD3zD._zJVMXqQgaCv74Qzpy2DIN._0NVNxxOUa
 mYCQ4GUy8okHK3nc9LguhgYxjAINp0Hkst_6ZU4v.hgwdTiVDmdJowBTR_9LZKX5p.ZT74TJuI.1
 kJaZrXoB1twgfjvyOFJ8T4Dx9EJ2kqDkyGCvE1CirmhhhqIhe6t.217yKzYPrlJKlSRxffqC3JNf
 zQtLKEkc5i4gp9P0OfaGy7gK7wfEtpg1BIEhxPHFasbNvToCvsDRZnUJFo0o6ZAGCQ2LxERDuGYX
 Pe.pLAbJM2wCZ1738kOOADliRMxj3sOTctMCxgiAlu1_OluQnLtNt5ZD3LgSMMSErng3Sf8oVH0L
 KnGxwv7vJTwIRHYn447Iq50jWYZVW_sLyQG_4dW.jLfqVL3UBMpCOeQ0aIEfBLEhPHR24e3OEm0a
 P4b5CCcEGJ1KbaW_TSgPOi0RYEX7bk_gr6TwzfctLM.MSeZ0OiNZfFyjHXscY4L4yyqBucvYlJA8
 4g.NvoYeaodP5CqJr6RPZOlxepReaGN51G74yY_lsXh47yIqRJpB9PllV3GuBzHnIsZRUxE6nP39
 s.Ro0tk_HpYLhArver9icviQs3c3iuPaCC_KSmqBjVrab7emAquZtdeLzw8QyOqvMirRV9zYG6qg
 bka_4DHfm6p97J5RdLhx6pn2e3AK_q8Ygts.JiQGRWPsPTtjICFvrFvZ9Z2h0fVNovwQIwe12Y4g
 LcMd2hIfoHDx.p7D2Mu7NC3sgo5NcUO_5pleuABcwGQAz_4fqdlm9GG_IFy.MA02xjgBY9AlOzNA
 VmtFuLUinZopIjB_iBPawl.xCtc7Z0iqCeFlr0_wnAknBGF5HbqtR7HLJVZWE9F6ubr3odLWicHe
 .iRD1GtPSRf_bYI6N9jUfvQRxosO.YOiNbYI8vNmP
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 442efc90-cb88-4550-8fb9-35c5d2a2aa8b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 02:11:45 +0000
Received: by hermes--production-ir2-7c4859dc89-cgshs (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID e1e8690fa08bb975a793d5631df8af9d;
          Thu, 03 Dec 2026 02:11:40 +0000 (UTC)
Message-ID: <0f304b1e-6ca4-4f7d-83fd-5f0c0d581914@yahoo.com>
Date: Thu, 3 Dec 2026 03:11:37 +0100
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
Subject: [PATCH net-next v19 08/15] net: dsa: realtek: rtl8365mb: refactor
 PVID handling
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
index d1f1b4a..0aa4d96 100644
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
index ca2815b..1463d5f 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -864,7 +864,7 @@ static int rtl8365mb_vlan_get_pvid_mc(struct realtek_priv *priv,
 }
 
 /*
- * rtl8365mb_vlan_port_get_pvid - Retrieve the port PVID
+ * rtl8365mb_c_vlan_port_get_pvid - Retrieve the port PVID (family C)
  * @priv: realtek switch private structure
  * @port: port index
  * @pvid: pointer to store the retrieved VLAN ID
@@ -874,7 +874,8 @@ static int rtl8365mb_vlan_get_pvid_mc(struct realtek_priv *priv,
  * Context: Can sleep. Takes and releases &priv->map_lock.
  * Return: 0 on success or a negative error code on failure.
  */
-int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
+int rtl8365mb_c_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid)
 {
 	struct rtl8365mb_vlanmc vlanmc;
 	u8 vlanmc_idx;
@@ -888,6 +889,43 @@ int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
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
@@ -950,8 +988,8 @@ rtl8365mb_vlan_port_set_framefilter(struct realtek_priv *priv,
 }
 
 /*
- * rtl8365mb_vlan_pvid_port_set() - Configure a port's PVID and associated
- * VLANMC entry
+ * rtl8365mb_c_vlan_pvid_port_set() - Configure a port's PVID and associated
+ * VLANMC entry (family C)
  * @ds: dsa switch instance
  * @port: port index
  * @vid: target VID
@@ -965,8 +1003,8 @@ rtl8365mb_vlan_port_set_framefilter(struct realtek_priv *priv,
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
@@ -1058,7 +1096,32 @@ undo_vlan_mc_port_set:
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
@@ -1070,7 +1133,7 @@ undo_vlan_mc_port_set:
  * Takes and releases &priv->map_lock.
  * Return: 0 on success, or a negative error code on failure.
  */
-int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
+int rtl8365mb_c_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 {
 	enum rtl8365mb_frame_ingress accepted_frame, prev_accepted_frame;
 	struct realtek_priv *priv = ds->priv;
@@ -1143,3 +1206,25 @@ undo_set_framefilter:
 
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

