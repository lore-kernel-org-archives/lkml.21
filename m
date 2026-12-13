Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179036;
	b=ddQshW7eJo/s0wDQsNZlODU7IF4DIj5dmTcB59g23UESjsXL3UnbFeOtH/9MtuSqcDS6
	 jlM32922Ni4ywISVNF9jpzEgcTE754rF3z7nLW/LwEVeOFKZsu+Yn4kNdMOUlbTMEytwh
	 RHfO5d57MsSy91OTjjMHn09SKjJybc4e9XeFCwUZJiXzI95ZlhkFWbz9dptCx73wlOPzO
	 ym9Ge3YwLdoQiIQys+No414NuWF2Zoso4i/zOin2L8blJcyVfierzLMQWfFdwOQN1DJmv
	 SEYIWFYFJ61EI0eJyHjT9kDxid5euuiie+hUyjpFA5NAm6D+38ksymUpNmy8cZ9aaSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179036;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=Av4CthsPE1E89Cs+D2pTPm6bpuIEXdDh0x4p7k+MkU0=;
	b=T/Zzd2mD/jJun1EDRHVhChg+E2Skmz8xl6AziPNV173RPUOIIjwMIwHqGBmKV3c9Z8tO
	 7AZTat8RbCbSBhMm24aQVGd7cPnJUAXQjzFLEqj7vZRm4wcgiPWodmjJ8+fSaNqo26h1g
	 +TNiDLDohXHZllxEOHd0hP5v5EGLynAg2YfHd1maltPYTiL0xNesA0J+5fC8h4MJDa0wY
	 4dVotEr9sKJFdOpcBdinVu/TftXiWZWpIlzTLlUu1EJpamS6msZXkCV8i+ydnGwn/Bxg2
	 icwK4ji0HTWHxueTIECAe9qAATVAUaLZb8pH0B5yZcOrd/WOUbZ96aaK0QN5Y1qNj+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="O/5o7KUN";
	arc=none smtp.remote-ip=66.163.186.147
Received: from sonic302-21.consmr.mail.ne1.yahoo.com (sonic302-21.consmr.mail.ne1.yahoo.com [66.163.186.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D10C606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D10C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=O/5o7KUN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179035; bh=Av4CthsPE1E89Cs+D2pTPm6bpuIEXdDh0x4p7k+MkU0=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=O/5o7KUNptojL/md0Glw7/FXJGt4kRSH0LqlrkFohpyQ4uWOA/zt8dPhARS6TUn9Vi8+Uyl7GBX
 5HE4M2XXVtBAqJ/gWrEKWcrbUdDFiBTaHWuS5opkFCxqkuDElc8Rirbf3GZEGCvi56rBz8+E5HDZI
 sKuc0zBrcyEtsXoyrw7AOekAtRfOnNX+HuZMRc4tVTQs+y2Xkm9dwj1JQ1IWIrUwlebIjaM6ni4a5
 jmDDvQUuepzkXrl9JL3QLhOE5Mk2mrhXIV3h1qmmfGq1fzp56v9/x84RS9VnA+dml6nnHEa4Ka6R9
 Yu3LNfuy3P6+xapTtDReJA7i5Wzy9m0N5v2g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179035; bh=gCTPLV8a7tFvkSaH6Y/M7FHqIsRatMA1It9CBJQpwkN=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=pFJg42nv6l5XbzqRjvB5RgoLlW4
 I823UM2Hpa1s27FHJXUsG9yzxUikwWw3k6Seus/RwfOnBPT33gqEYAiHz0bTdGX8DL0rCBKFi2afZ
 Iv7eT9MxDUhpjfraOTe56gRoNFfhQNCFYB5JKTy4SMo11RdNP8d3ABr+ZKTKC1uTmfn13Px4lFIGa
 6S3hzoOcnRuYRpXRUbD7fCC3oEWTxKmvNdH4+S52vgaNZWl4PXwxX2X5R/PDyG9xMXpomMD06B80d
 STRcIT7ML1WKDdhUeLc21MfTY9zwAq/7tZ5Y89dn1jivCP6gJzPtLhyUN6dXaRLruHSYdSuRBw1qw
 rPCNIrA==
X-YMail-OSG: mAN5BLAVM1kSl2kBs3ClKAMQF3dph7DqN6teCx._V6mJGkmdq5uOViVdmuJ54v1
 udB9wYvFFk.3heK1K2jy2Nf5XPgdslebJHCh9zP5FVpA9CWOlmn.LRsxWAVCJpD2RGipOjULNh7x
 Cirk8eAj3mgQ5VRMwqUFJj8Y9xE9BECYKaqg3DcGUXRNztNqLckbMuQSqs1hby.lJ3n3j1JrsxCl
 Y9MNQNR015WxcoeWWO1hFJz8RRKzXb_o8xbTjLE9R5xX6pdLMFj1hH6HsTb5LOxLeTpiLLWd9a47
 GE9mSWc2cCWUksS0kBuZPI6FxdzbQBZsFNPx5Gnpq1bgmw2Z0IvshKtiY9Ywa3n1Imo97MVs4nxY
 1p_f4EIP7t9oyAvXlqQyNROzpLlWCYWciAJ3QjywPj0zAB9_U24pEhEB6EcfQCorGAT5ZHTtutvB
 KGvkJ8.x9dqNaVYjhxDzLNIvM7DlMhxOJeZIHmlJnhNrFIsH4q9wEdVjxjqexc2d7OBCtADVNBAS
 EHtTnNqK3bYCHb.AQCA8fiR1lY9A2f.k3e4giJ23ccdtQKdjbPUJUjpfqqQaDQDTn0ndFvr3a2vW
 Yzz80SkAczkcFvrGkMw0AKszFGc4egevHIFz7xrSjKsQZpFmaRKplO3vgHxcu.7N.lqVOtjWpfFh
 5ax0EcdNRGv_gm5yllkjICRmSltuOpGXr0N_mr9MJxeVuI0qbozIRRE4pIHN52f3BZW3hR3g9mRR
 rOa_yfl4RSmcSCBqbjupcJiyYTjZRRLR6hAw91w8_7t0V.fuVNmRriD2lxpxqWPaF5cnr9TuVcz8
 OYu1vBW50k.dACjjz_m52nynArdkuTDEMuFMXKnPuMbCOFwZd3HYfTj0EoKqDi.mYz758fOkFo33
 XbvFhhI_AGLpw8vXXA5E6X93DlypSFspwmBuQnBKbhNnr9X6Wb7ipQqZD5P7dwfJDMDPLeW_9fqw
 tSw1jeVkMBgljaM46mbvnr_D4HRuCD9U6ZdVks5xjByfS5cAG5Y26rV5Sh11ml4R0lpBFVvdBU71
 0HK0bAV6A2auSGAtP_tcnAs0gZA4XtKoMhNfEPpBDFjp_bLuf7XT5rfCpELy.YQN0XntZkvHMnIU
 9ID.nTDa5TJrNmDc9LY8biGTAu7rLj9Nz7VABPi4nIhOvUM_TBHzlD7wtaK_QETEqq5WS_9T8TK9
 eBbTgSAAg4kg_hBle7fLov52zd9py56h4b8GSFWGiYPGhjENULkOUlhJzLfDVq2nLgkRpMCBehD1
 0ZHq1z7TwMYR6LGx77Ddsm4AsxjDMvhyAExUQ2g8zcyNmjHcmt74hCoXdcNWHAxLgA_mRiUHRV5o
 OpkVBJACiUHGLy_GCJbydbYU4v9Y8lKbTlGBiV5zSNzixrok.RreBV.9eYB2WgRbPDuEemPA8YBp
 9OSrhlhRGQX1Rj53sePRQWSUiH_hwoSZNrn9vbb2ELXVW6fs8Q6MLZ38vLrv4Zf_HvMHgU.D.MTp
 F8RfFVOiiI5BO5.juiDFmcUDRDiZHUZBMeTuctq5Jqo.NNibg229mqAHjS3skuIgbxDmYQK6FMyE
 k8Cc4jo.xlkgEI0VOY6i3Ijt.1iy0HU7udA61YP16vr5OngA7KsXhIR_zEplyCNsJmx8v4s9CmA4
 1FfV8wdyS7zc7OE4m6SZipn85IOK.hDthdobhnfO6yb0AbUq1_WaL563SiaeBJw.rDyTLUYNa8nK
 AVFvuAxAMg1pq.fuidFLn2fWHbo6qu0Cyc5YPyc9gi_45f6vRD8Pr0ltkoTVohWK_8zHjlniJ.Qd
 9BHyoIksB27qtW3ENpNYk7a0iNB8lzkzGjQ.Ih19y_.bIqCAPFD6YoKKb8a0XDodbim5x2JN76jr
 QWWUrqQYKBpYLMmBQGUSHA_dV43IZ52UWt_1GoIknQqdXHfidFc4cIPqfUMneI8xpBt3UN2_h5xm
 c7gFlwxpnGvvqNAEYKoCfIinLxgyIHRMytYP7QSBYjj5RKk6aj61vfLbT7O8dbNHVLpkFUPMugJ4
 UVJwX.VLg6MLZABkV8IUVvdcsEOQbXmzmk43iyPHklQs88lTD7TRJV6AFZvtU2jGLEepJUeE9XuE
 Uy0XPuqPl.ZuaY_msAn3pydJTgmsgRGbkZFlNKaxrWlisil7EwzfqLgUzhGudMKZhlUpKBB3U_Fw
 cM2pSG4BOZbUtDXOue7uAtNR829U4e8A6B4n9JxufD5.n19cH.ZcVyQsBVwalBbdAoAoxl2m2miO
 0dwapAV1cxWUdzvj6CDrcThUZRWfSMaOvnqpVmcj3eMOjwbw3u8V88YWxoxTMA5Irj6E.DxX2Teq
 lhBZLcFvCjeiNMDxBWFvWdHUrcOY6vbsAhLjiQXrxA3WfrkOHcaLQ
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 3aa19ec4-a3c0-459d-af0d-33f6c758d7be
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:23:55 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 3906a41762a8087b71ee3c3c9f732ea4;
          Sun, 13 Dec 2026 16:23:51 +0000 (UTC)
Message-ID: <e498ae80-9519-4409-b011-8810b870bb21@yahoo.com>
Date: Sun, 13 Dec 2026 17:23:48 +0100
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
Subject: [PATCH net-next v25 08/15] net: dsa: realtek: rtl8365mb: refactor
 PVID handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Language: pl
In-Reply-To: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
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

