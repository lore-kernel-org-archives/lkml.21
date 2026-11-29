Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964865;
	b=O/C8VLjqi9qFdcFptn6yHrvtlCcbq2qvW5nxr2/6LpIDZpGuSh6uIQtpODr3UurtO7Il
	 BSaobDAcSvHK9FAl8r/yezO9XdM9g9iDlJ7/U4qt/iLfR9iv1uo8fSc3G6WfIv0ugtVGh
	 gdHwR+tnrPBxyB0hycfmm3ag7SCcxhgmPhOZ5Zy5eEKOOu/ZK753f4jowTfznFAX63Xkw
	 t9fZfeMWp5r3tj7WHgO0LEu7IQqPaJXQuF5DmyOInDQWqp/J3aF1f3slDeAaOMavOT2OY
	 i5Ua1hEOO/tJ5aFzQZlf62er8dJwbOd4p9UjXmHUNTiS8elgcNGubVG/m8+hDtwO5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964865;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=gQo5bk/LbllLwdpChGfJLZomoyXemLTDxYu30cqahRQ=;
	b=D183N92u+8nD9nA+p50OHAGzYpE7dvPu9XqYTgXIcGhE3jaub7vtlXklUlPv/kyLpGub
	 9GzVUbgC64TXeGieKFuQNxpgw1bexM97udMq0mNPLrYF7f1ZEj64/X1xrB/9B5wauW2HC
	 v5b6QCCv755R/X5ocMDi3UAmeAMUsAWuTBQeyqAnfv/gf/as33xTqKzSPJm2Sd8hPVwoD
	 OnFnUw/7NBtsq1c1dzO18tM+L49oTcqUt9CIZyna7aA4mPGdlMdqy7ieH0rh8/As1KzE6
	 Mu6r5OeoTFHnLc1yY1niQ7IQ0R6mR2HJ74yKgMgqHIT/VAApm6FVScuSpUDlHsqVwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UGHHTh7D;
	arc=none smtp.remote-ip=66.163.184.43
Received: from sonic317-32.consmr.mail.ne1.yahoo.com (sonic317-32.consmr.mail.ne1.yahoo.com [66.163.184.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87192606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87192606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UGHHTh7D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964863; bh=gQo5bk/LbllLwdpChGfJLZomoyXemLTDxYu30cqahRQ=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=UGHHTh7DEElnd16wMYei8aq7uWctcCL2MidQ7pmd2MbNGQYyLEaV/EW4qoH5gVhnsfXYawC+l5PRH7rCPYR7h4mxU5s697qam+caaxubgZBvy4RpDHfEdNE8nvfqsDUDlVAxfUTScnlnTFk4BdRzWdS0LoXRzlt7ZpAKR2CxxJefA/m1Wwtjz+aXi8dSBiTW6Ih6cDfCxBpO3MBymSDhW7n/ezauimXugWmnH8VG5SmRR0skil5XUyihQ6E7j9eaLhl2Iv7RqBfmTMLsWWjz1B6TPVEA6164eMfsVZcPpLiccGnylutSoxqG+1+hvHSjpM5VpVU0QqRLiYgkq0gOkA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964863; bh=2oRQfekYXSp8sxRJKkZr9BCtANudXFcZLGbeImaSd3S=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=kONwFyILYRmvm8FaYXeQTD6EtEfWq7HzWenhNQrIUarn4bd1+44vFmWkfVVi0sF1l5FkVIx9D0aA1gJUE6dqsYBtDkHgOqawzhqfMB5T67FFK9ZEeaInKymHILv92VDeAVGc8z1PEs0zz72/rI7Lpkpk01TELghCV1vOwrZrKdoQOuKcDzL2MgLDwiqjKKLWqPbslWiik8wcfK39UUFATWWicSHtgNpB9wCG4nwBoYJgMvyMkfWJgvs0TLtze18qEpKL60XpwuvO2Bi3cVOkzhLYqO2FII8lZR2uCeGFfHmN5q5paUT2J955URpaDABRAaLLq4ohrnkZcYq6irc/Wg==
X-YMail-OSG: A0qJeUwVM1koG97xVTGSbk3yva.7FxRjCO6570ceriOBNsnsS5LJi8k6SoEE5DT
 BRosYG.Qo3KILoFkwDBw6DOsMKH50vJoDi64ZarOdFPq4Gqccwv_6EtI4gNkWnURB9hoY5LS_zTZ
 cPT2WxSqku5usPgdvP0YZy9RsPcbfQwpIMBYt.1KulY9QTgXciFaBZBvOTEdBZETse9AE0EDADgD
 qYdSQ12YiojxcmZ3LnsiKiK7sBXlwMuvxtI4dpk0FwcRYNRY6R45sDEhLwQpn.lg_yUGWFXDGJs1
 ws.rLVdwsXVRss6H2wpy1jNLZnl290In_YNe6FXZkSmoQXsz5wdR2rdpfq6VOeNNnf72l6I3jNBG
 xPLD4FIu426d37AI_tnvJFOvEkA8K8uYyMGnVaKqyXzI8l84M1jeA9gcbTNuDzoxJkiB8IG0QNr6
 AxFJLt5j286FKOrjbr1p326KjDTG1TZsbsi8BsNVo0p4nj2DZzPqr1ieZDwvxWoFS8YzwHRI.4mX
 7FIVSqEcU4nW.PUcOuslbUMxIUz1wHNvNlxJiNCy2TJNNde4bRdxa0nrFM9HXLALkEa_F_d_WytK
 m1_HZxP7iK0._q_SH269YypeyzRwhZYsBTYYiBSnR6PqRM.LE1pMVl45eaYgSKmDmT9u_auN72Nm
 2i.DvaubGaOuWmXd6mB2te33bLGnx.fSRPmtcInzXadLMeBYZ3QiZ0v_QxCmqHnenko7COwiaZVP
 YA7pTM3ryvsKmuXkuMXI_dUxXJzEA5hu4.XowT5khOHUF170V5xqNLtR3oFa8HW1a3pU.l6uZgCP
 5vGz4bmM3_b.cv0IkHc7vSFpADIlz8HZNuiWyC9i0cxS_66xsk.JJPYQWmigEseEVYQyNXtMRgEh
 LlO2.dozL9e1E5vmI0tMmcTt4DsT9TL9YqAi9xM7d3B8GuIaSogxlVFl4s.T7bw4q0GbjsRT6G_5
 T1V1r5nunnAMgJTlS07neepLhGVMB_NHn_AS1xQVO1WkJAQQvqWpYdd71kcSAl.da_0Q5tAVscgd
 mq0dDg6F_LYQhS6y9keOhuVoykA1l39g7.RChtgZMqw7u8N.UY8P0IXyNSgDjjJ1afd5nJV1Q85V
 Xz3DLNPyOeDm2ymj5Jh6Q1AIht037QKlxh5aiFbhGYs8ZhYQYwJjNyR40eRFS.7j8yySp_BQaWrn
 Vsr.mXKAzEso9AX5hdYwBPnCgTJUS4JUzik0pFp51VeZrgqglzg.Yz.uyNLnLrHNswcjYmHZYMX5
 JMNyNLH8LQ0xyySI_x4_mAX3dlFYZsOHp7zZKOcDxorxcrIUgjjFmcSmxkOFBee0B0tubKCvw4QR
 UzVz4v6rD1HZJN8NZDtIyFcCyQF7bQMhLxh6btIPAnkuhmIcAJzHDET565ZyCNLNf07H6bjdNshn
 bhZifOLaHaSZpDiydZQeN9r0ZU94Vhv6VMwDHzAP4RXnr6i6JQw0IMGkxaJH0Z9qgMePtw6f2BEz
 EiIWAVj1Vt72jd7b0A_f_QR8v5CW9OIpXwI2SfVjNDMoCdqO_hY40qt3FVJq9NQfc_UpfomKcyDn
 mlz1XrH28XCCiYFn0_IvI16pAXKswSh1Fvn9E_J6N9zLaoS62f4NmBx17lqb4jX7iXC9ZGAvVdk1
 Ma1eVmg4wBMa4BuoXrlfcbVgFF68ljh7cqN1DIIehV0jqC2k.fq6KHXierJc1eAUtyb8JT0nMk0L
 4BN6LFtL1rkZD0Phcouvh9byh77ZJp0WBQszfsV13WaSAE8Oka4yZwnk6WJ_J65MwVkph2BdEkfE
 lJXl8ZwVeaEZWwJe0gA1xSjXF_lKDhfGOA79VKe_4cHSz83TfU.erw__apFsxSuu2N6rylxGEMCP
 zeyqgTRRPPPtqmYdzHHLfs2DqpTg7eX1SseGByXxt_tf3XmnTT78CSE3Y4L4uU.3VQYo8vM.Tr6_
 1dKT.DYkJekhg8Z0EgZOQGiTS.XNidgVDwvf5bXydo96j0fZxB3fUhT43fgqZbO36ZSUNifgvhJ4
 H0x_YbA5kxFlVOZMDCyTy_4OtzKSbToXRXllrbfm2ekWxDkl9XH95r.ityNM1ZDW6a3KhHra_ld1
 ts5zpMKXfOcogaQrZN_MppbucPypjRu1oZoiNhR_NSfBN4tJd67VicSyQwEpCyprMvFNLDj7yH1c
 4LhM9MaiUUHMZi1SVo4OojXsLUZtTXcmqMKhxAE_5ZRmQjYKIK85ZDQw3ttXO8FK5JyKg.dyKERB
 vRfJX1BDXRvJIUlebnujGUxIXdrxl.LXcV12a4gh3zfvM782leobfHv5iGsaIfF8QqhsAT6rrVvq
 vFmM0C3DWBR9EZFtEak0IZvo_s5W5t2d8EoeoWk61qRU-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 67cbfc2d-c846-4192-845f-be1bbf6f214e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:07:43 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0a821a143201cffd980a6992ca5d6f5e;
          Sun, 29 Nov 2026 15:07:39 +0000 (UTC)
Message-ID: <9c65bc55-fbcb-497a-a95f-4a9793adeefb@yahoo.com>
Date: Sun, 29 Nov 2026 16:07:37 +0100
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
Subject: [PATCH net-next v16 08/15] net: dsa: realtek: rtl8365mb: refactor
 PVID handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
Content-Language: pl
In-Reply-To: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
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
index 208d7b9..a521eb6 100644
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
index e923c7f..509e9fc 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -856,7 +856,7 @@ static int rtl8365mb_vlan_get_pvid_mc(struct realtek_priv *priv,
 }
 
 /*
- * rtl8365mb_vlan_port_get_pvid - Retrieve the port PVID
+ * rtl8365mb_c_vlan_port_get_pvid - Retrieve the port PVID (family C)
  * @priv: realtek switch private structure
  * @port: port index
  * @pvid: pointer to store the retrieved VLAN ID
@@ -866,7 +866,8 @@ static int rtl8365mb_vlan_get_pvid_mc(struct realtek_priv *priv,
  * Context: Can sleep. Takes and releases &priv->map_lock.
  * Return: 0 on success or a negative error code on failure.
  */
-int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
+int rtl8365mb_c_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid)
 {
 	struct rtl8365mb_vlanmc vlanmc;
 	u8 vlanmc_idx;
@@ -880,6 +881,43 @@ int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port, u16 *pvid)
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
@@ -942,8 +980,8 @@ rtl8365mb_vlan_port_set_framefilter(struct realtek_priv *priv,
 }
 
 /*
- * rtl8365mb_vlan_pvid_port_set() - Configure a port's PVID and associated
- * VLANMC entry
+ * rtl8365mb_c_vlan_pvid_port_set() - Configure a port's PVID and associated
+ * VLANMC entry (family C)
  * @ds: dsa switch instance
  * @port: port index
  * @vid: target VID
@@ -957,8 +995,8 @@ rtl8365mb_vlan_port_set_framefilter(struct realtek_priv *priv,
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
@@ -1050,7 +1088,32 @@ undo_vlan_mc_port_set:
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
@@ -1062,7 +1125,7 @@ undo_vlan_mc_port_set:
  * Takes and releases &priv->map_lock.
  * Return: 0 on success, or a negative error code on failure.
  */
-int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
+int rtl8365mb_c_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 {
 	enum rtl8365mb_frame_ingress accepted_frame, prev_accepted_frame;
 	struct realtek_priv *priv = ds->priv;
@@ -1135,3 +1198,25 @@ undo_set_framefilter:
 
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
index f6230eb..b5b56ae 100644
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

