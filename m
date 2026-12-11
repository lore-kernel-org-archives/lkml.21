Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950746;
	b=hujQ+5am9p6JBO8sS07c72NPsIYm+muovjtyfTw/DgpNkniKggeN2Y/hwHmxP0amfD5/
	 5s7CMptIqB3mga1QBpiZaOHAKgLmksn4wgmBv8BrbXoxNR309oiWDjgGMMikC96eLeyEW
	 ILw7mqNHQr74bHS3QnuxS6XrHZro7Cwhjkfvqx0VKLHEchK1Q6CCmTnZTDZxOB6uqd609
	 /O7D6HyTabb98wlEqG9tqHg/EmRbl06YD4FfbEgO6ysqdoEnUWpeFQ1PCMPYuBjSo+aOm
	 WrzJk1UnxcZ39ZjUQPptBWX+ziGBDhAsA3VYNI0M7k+Cyc5tjjU3rPqHe+hLdsLQRng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950746;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=pZCLfruf36l+Fs71hLS2g04gA5PxRhlGDxUiRlRhU6I=;
	b=iNR3qRWqp3xevlTTTz4Wilmj0CmXrwMjyOmEAxv7iBHi65scx8rj3L6Bo9AGRTF2af/b
	 EPAsfBBO6aMk11UzzwR7I+RE5IQ9kWl6WruIYwlW3jNPch586NwRstT8EWvncExvRBCVP
	 CS4HovHRNSLbdl7RumL5/mkOUR/WChGjtXj6DeCC53J2LYJ4OmmWRIm6ntSwys2ZMVm4K
	 3oDNO2pF1f8A48ShmfooQR26hWifuXED7HT1eTgmJpHxOb1rtLBigbDwqqNo4uX2eUep5
	 J3OtRd1T2HSyPERmeg2pfqBWUMrOGt+RItsQVy3PEB8YnmeJlem59iGjKyFtMCxms/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=IJcBw8Sb;
	arc=none smtp.remote-ip=66.163.186.206
Received: from sonic310-25.consmr.mail.ne1.yahoo.com (sonic310-25.consmr.mail.ne1.yahoo.com [66.163.186.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDAA606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFDAA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=IJcBw8Sb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950745; bh=pZCLfruf36l+Fs71hLS2g04gA5PxRhlGDxUiRlRhU6I=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=IJcBw8SbLyCGd6awPclcfQdjGsG1qxvREQLh4XbtwoeeilieJSNaIV9iZ9PSbHTYh2m10Tzd3DO
 +lpXkT5s4ZjIaKS3ZpLsUsOqo0/x1LFF1XZ96chF+qjQZFb0DHTho12bgDLXyXd4uFNj6NMLn72k0
 gI1ZeO9sUGE5LKUytfvzg9wdf2vtOqdyAiW9eDjms00Nslna52ELQNeNHNpYBrlwdg8vQgTN98ACQ
 oUoCfoTIMFQghbLa2pD8NLMCmUgFe7OsyKcnqV8W+Axk9UjPy9Ju6pWsrPDGk1FZd3cri4/3vkKsg
 +Xl7MdOtkcWSqTrhNZTYO+GxhOODnT0tKnIA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950745; bh=ccpY+OeRpi3hPgkLxvl5+HpTmQ6kn57Gq0WjBXqdFUg=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Qm3GEClKnaZ++/W4t8Jq1cD5o91
 S+PanRBkyjs1MLcv2OmH4HjEYY9XoQ/9M0BqWYxinnwroMl73HZ7Ob7MqxYUY/hNqzAD1m4lUzs3L
 Tup+tAXMWzEQRkNTbaPbNDG/tYCcozQx0g1ZsFoaJKjrHvv+SUC2y6rxHExi3puQRV2kTPHOKlyVV
 hNyBP51lVKQaLQARlam7HCMz2nf8Wj2SlgKB6zRHm2FDq+GiOFObvWdLihhN4b0lKuF6X8gZXK2Tr
 WUKA9Ab2HPL87+yEPVrN62N/A/yVJnT37r5P1lpMj0+c+pOfcMLoTcZyVANka0r+P6q4vCgEIYmDe
 92oNKiQ==
X-YMail-OSG: UOVBoDMVM1lUf6Ts.yvy7pTumwC8dTWTkO_BD6Sb7ftn4uV3ZrIQNERq5h4DWDY
 bD2KcUeuWtZtxgGHvNrnRVx9cOvJwg2zG_TM7lXohHsT9ufes1GzRxaYN8W.zpFO0HM5FvA2orCt
 Z1flDgCzFdplsgbYF1qWuwKNiXfeer01V8UZ8Nsenupy38bpn0FYH0gDEFRrV5xbgQYnuprk9Kht
 x2aWZ_juoshiqqAoI0jbW4jPkQaFwTYjmZRfBJHis_3QzBY2J5RJ96N73i3o_nYp9oJUKTRhKTIi
 GxotQK7NyPqkb_Mi62bmYZsEH..4DaDnhYG5Hdy_rHfnA7g3_INvdn0ADhgo5ysCcJMhvhQelWIK
 omZcN.C8pWV4zRYeXJiTNHTxWSiKTbaab7djc.gpC..pI5B4yyqYmDBUto7Ps2OdTsJXMEB1SHcS
 eT1ZefM7Bcg0IjBJtISc6UuZRZdoxbl_yhUzVOZ7X_ctfVMSp.Cmxqb.0F3489Za7eqKimgcK1Vg
 g.HGWOybypPrPm93wT0yEVFPTYfq_ghn2bjCRfWk1lMDSSxfuTPtsTGzQdyQoiG.YHbZ5aFDOQaT
 E.U.Ko91J3xYw7.G3S1b5J5ppQ3AXGenPhbi.XjHdUQGHlj1TrC90mumHCloqM3EKUbnU0eBOTFP
 SpI5KUhn.KUVvAajmpgrzZQqktd.Khw6LqeqS_PHKUe25pzEeRGDy9rRpKPFh4Vchnwq.5tJ0EFb
 dpxYshgJz_7W2DEq3VMzbtvSsFtwhUXS9marqlHiQKbZ0Lsttt_t6SLASoiuLQoWg4b.52c0EP6f
 ag5U4FaeQJ8dvPPcM57rKAxwkHOhOxYMR_LBGzr36nXUM9TfI98olxQAhjmCse7a3hn6gzc9GbdC
 jQ_87C5955ln7No3OYiAEjcb1KLDAX5O266q_w__sHbB6raxeExERmVT3qIHl2HKmBSR6dMt3tQ5
 GlEwmO5kRdgycdf8d9t1JJnET9L5iJT5a.O2mMJuN8VPlfZwYbfHY2z8cSWpoT0yMLBzvJpflBx2
 _z3aUFU77vdDqhxLEGc0v6LPCMdwWvvtnq.KeU2XcfBBH8nK7.tZ490gqZiHOngPUJrA72E96SS4
 p5RCycGYFLUx11zCWIlJN0GNO7mKf0Jf2qi0yHgSloDK6YqiQRCz_fO.PS7e8vgvMBPvxu5aK7Di
 3_yYgelOvSv6R3puiKak0cOlZpne5rgA5paisdIpUSjsMxliSQS1nloF2.w_JcJ07qdCbNAAVePq
 zQ4CiMTPsUbHdVA0HO7XxohaX5_JIROAChSaAb.BbWx7OFrkc9uUN3sarHK5BZPY7UGepyaCWGjc
 H7UjzBG5t5rKVt1sJTjvF_T.mp06RZUKY1tJeHkR2hY.RPPVTsvBBUPuiQsMUtS89QcISnbCVns8
 BZbTmsGFBhbgBI47hTJA_BOKwo0eMdu06MUOVyUSY8930vh0OV1UcHbHHJLdSWeF17ozhHznKLff
 SHISRprce7TweKgY52.fmL4g8moM1qD4UOdIcYvVB3Fp285o1wsN_S8FfW4y5XMrMfEPxa7FIY67
 yOVjTjb5RsE8_Z_SJeOVOR8DARb5hardvVipxfihZWoerT2th1mn0WVh0vnYZ4.TM6ap4R4o49gz
 e9JYN8cXauPZuhsCacp7dfiijcbtcIJQ5Yhhj4Ee55stB_03kqbyQODaE_YmdKfupw.8OChXI6fm
 vGrFLNAAbRPiAsuO8j7fMeFC8M_PHza_.SypPVlecKeiqnQ633lCqYX2WPXhgpXrTzuM3y2gkU2k
 0tScP6YreeMvDyVK4kih6JuA3jb.DLUgUdpptMY3KSSLw2nW1vTrJIXGVMwMmVV27FYK4ibs4dWA
 BLYJrTDkvoDKUvcOM_ifWKLEQwGmKxmHjjm.2jslhi_KJhbaYAnqeWOYcZtKyxQ_M00797oPZAId
 pFBytMXjc7FubqHGqAgVJHG_0Gl.VQDKOXIzy1vtxwvzKp5.M1JBxqIBtylHkzvjJp5YnpEYcEeP
 FlTQUUlhSE6zhaYfIySk7KB25XWAS735cVeCYqVrxKX2RTICnQ38syMCEhz52yZU5ng5rz6nJr5p
 tj0D0Lt.aDpC5DFCemDj9PrE9hIOhKzx5BWz9YNVbJtaNblvERtHaKnfWzZS8AG2QXiX86Vb_S4O
 vmxigDx8QiYfEDNRi2_9jwm7hHovaFXnmaZdp7RQxhJYcnVKRaarzfxSJjpXsSJir124R9QOKT3v
 MePH5vU4OwQYFE9zJn1T7xBmkQn97CZI8UPl1txtBLuUj8g9ObdHqlJSjEv7UQkVcXePJCU_ajo8
 2tXVfQqWJ4sVuCYZCUg9JxjY25DPp24eX4C2xdGAZaKAp
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: a57736c1-5f72-45e4-a04d-7d872df986d6
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:59:05 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0ddee165e0ce243c2e36ab361bef111e;
          Fri, 11 Dec 2026 00:59:02 +0000 (UTC)
Message-ID: <cf86801d-1d14-439c-8652-ab7465f891fe@yahoo.com>
Date: Fri, 11 Dec 2026 01:58:59 +0100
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
Subject: [PATCH net-next v22 08/15] net: dsa: realtek: rtl8365mb: refactor
 PVID handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
Content-Language: pl
In-Reply-To: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

