Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069491;
	b=HRUV1UHGBQXj7DHWXhxO09wEEkUdIvAlNB4mj0iCyNkn4jdNOtZK+4wHuD3DKK81e+bU
	 k0fOpRU1SfMWUdG/ugf9o76L5aTLFvC5ZABm73x+QBhfyqf1rwOMpgKJB3Z7pDgsBKmRT
	 CQB6gDEB1WJtFVMuVuUTVWo/GJ/rL2jt0qjzsuS5jyQZajeelcR4Qu5vQ9WSdc5Z1ZkGe
	 t9rbszluJG0C5r7k15frdMFSS8IPA0hQzEsD0E9ZQA7dPHhCQn0mNooxoUiqe5YRnZFWo
	 QOO4elcVlK0B2YQwUjWO4K1qDj3Lmnj+oCwk089aG39Py+AsOs0bgB2JMOzxaycxyWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069491;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=4c+BjYfvrFVEYuXt+v5Wz+Ezuy0f6TlmFzaOXdjEl58=;
	b=UrrGWk0La093HLjM7zT9pm7rCF3YfLbfpJM2wdPCJu72Nu5s/sGEV4KPQ/LHp0gwQCw8
	 WmMfOZbeSWjRRHUtT8WKpJPQOEcs8ktfAHGsg67wX1TZjXxKMMh5Oy82Kq4xpl7tUR/0A
	 ZuwdEAJ1AtZY1keKEpxi56IQEtobxbinEo0MOVaDFVZw8zXcce+brJL/Y+PhyANbfK3Em
	 uapTwcnqf3LVjT1aLOPihIomov1gvxq10fNMX8DS4LMnm4DVMocMu1msijbnSKasTyerL
	 pv8+IYHQAkup1+46dMUAqHZp+e7H6fDw3tmgqy1/seZHfSbju2U75fadNTwJYD+I3eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=BafoBBDk;
	arc=none smtp.remote-ip=66.163.189.147
Received: from sonic314-21.consmr.mail.ne1.yahoo.com (sonic314-21.consmr.mail.ne1.yahoo.com [66.163.189.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20BB606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20BB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=BafoBBDk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069489; bh=4c+BjYfvrFVEYuXt+v5Wz+Ezuy0f6TlmFzaOXdjEl58=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=BafoBBDkoukXFPH9Iqj0ja8i8kLy0+DUQ8pXX87fF9vgZEMXOsV2zBiQs9H6OZRNZglOzvhtSKtFz6ZzuqmNEoLXCmCFLUGdNZNvcze1+Cs0E8xKsyyHHiNFUex+KSF7PD3HnFwqjVmS0bRnNutF8iO3UCYfCwWkQ3BKRKCrbql2Su4LgeOCqRec/jpudPVZs8PCktnvvfabwshukfCqzacNFv7vYvM+eb8ZUP8CuWQXmxrQNTT0FfP7tkWzrSuqCVpbdgrZlQ8j1tLAnfWR0TdmkKDJz2r1L6xttsUNUYUcvzypYVOfpDo4M59Q/4iknsvTa6TmXTpmX36bBjH2mA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069489; bh=hLzZkNHrbkD0tApS6l0GXH1y7VKf+m5z760fHkVe6pI=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=WeUCQUQqRo1mKkKFWe88pQ8XYrBfNpgDK7YdvT20lEAUK9yC3AIgDUEXSZLRCzOBdSvD/FrAgDePezzkhOOdnk8S0Zgc4esqeUpK/2CDDGdVEQdhYNao6Zwa04HPdzVvLL23GLUIXnTj3hj105ahq1mrZw1HOWS424kFzz9icQ8Dr29DzHIDXjcqgoFIrG6T/2BRYnEgCO+eK0KpVqSJixmrhhaK8NH2d6Xk+X4uXszk25/+eYy1+y/oJH1wdZQzKCPDOYUiXqKYr0tWdI2F0cRoLDd/lL35WGqhgqBf9dRxb6jFdmhOPP6P5yNjIpmw8CJ306FdrMQK7y99ikb6bA==
X-YMail-OSG: U0EfPT8VM1mgJvDtjlxNbJKMlJ3pLssOnouepqWbqd4FtcXNSDsFbYEKKC5zH1e
 AMfAvxF5wSuhKo83gd10Wvc9BhVtOkYZIygEJU7YM0l7NoVHkH3jCpjiaG8JMQwXRPgzBi.DU.0i
 uUfXkDzSZQJE0WSRUT4OuOZcf4oRlgDpOmxczSHDVPgai1QRxdsxs.IoV519Q5AiRqKpqV2OJoQp
 8md2SuP.q5DFKmm2xPcWZTN5USh8RRfHdMaEPmnObkJBNlEhrQLjnUG4l2fYIGV3UPbdB610uohA
 ZnWqGHLG5dSG80gqrJNo7_HVoE3n6PQjIA.0IMJ.7Ionz5AvhJStD4LB7C_TUlDylpDXF4VCvI6A
 IwIn5UbeAAsLZy3ZkaehxM89Lj1x1U9vViDfs8D0IVZALHCyfDZWZLFvyWvt6XyWa_zBlwW__quT
 XJy66jxPGnCbRpFxDJiiHhjm4tYV3YoTOyoOcgRGWHLUkIvj8dq0ey6HMocjJHDl8bL2prWzUOqG
 C1aCN64dJI7bXEigbNn9Fov17VBwG7UVU4tkHZL1EKx_XGry0QPXpBS8wMB57s31WcTpt1P0k6CU
 W1DyoIjChfwPZOmiUbZRNA5wYGsErY0LKODo8WDktCt3d7Msiq2SbUuCv.NaFVfoJBlEN1DQDpPX
 wu4_8oDCZ5rrqEQ2jEfNLnvi7kdaVum50laGAe7B6zE9tJIf.w5oMeDKTX4UJ1ZfzBA0MVnFEMvR
 GUXb0mYNCIz2emPrrL.bcQqmuexbhJe5haTflIIsnjqPySl3D3FmZg23BfNEIwUPfmsbVVz7ITSz
 Q7X54UEbRkfXb4ehGGrJvUJyPjErpMUYBwzi2w6MP8fpVeDkfKoBAaQvhYZbYeeV6EEIw2BETmvU
 41kFHWyQfDl5NNSXJzcc4au.wbBy1N0VT6RbLefKrDmcU2XdlPz8PjKdg0mTJRqLhdq.HOBcMRNs
 ROVjjTIpYdyrYgXqK8JO0teZ1UIF4rnGCEO6lLvp5XjI1RWd7HPV95RsLAF2EpKiSLllD2gU52aA
 n9PibREGbt93rXWIM0wMQUF8idd6y9oRRVk12jc4nZvup.1gyFlJWbjdpGiC7R0YicjDFB2Dj7zr
 3Jz5zLL8BFzp_c4qZd5Anoxkbap1ZHwM5toBF7DjMBYS4OfAqg2P71ao6T8n5TerYW8XezLX_M3k
 _hOL6h9RCPsyzoGpe7KymqRp4NOrXPNnvxVGh6KdY_PR1aSe_0gndxh0bhBr7Z7OoyulZy1aAOW8
 cmMOV65bQlrQJ.3OEXS1cXIDc4eWfMNaE8jHckBQJsVE20T_fw45elWeEpzROTZExSd1PZ4Q9SgZ
 _shFAEJYV6tmd2HwJ.H9r.oAgfpEv3YuA8dGjGm.BPVjK1PTI3Am9K2G4uTVbCk5mpmzpclUSAul
 wiA6PPbkWD3jZu.jtOOIIDwTclF.DgEJdCBqIuZOBZ6T_eoi8MfUAkA08BxWkkJ75t5WNWkMSAJZ
 YQCxwuGwiB.bLjPbk6R0xYvbaWdpjZbyqFuw3tpGoLwNYUv4GpaIkznwhwkO7PKLP486v85ecFmu
 rIkmFvmEggGWfe9OY__fi6WgCF_tyJzASsfzD_Zn9Bsiay0QlPP2dwEQKpNcqnAe.HNNjqDO7cTC
 hLze_YA_I2F3ryvLjDeT0GNMvRWLzdO1yDYhwH2GTRGwXP3sAyjVKTi9dVZvLVUaLo2mhPy4WuFN
 pI_45_Lcj_nkq4sokaM_4M9H1rqrOGvocpJcI7ki_ikHp5ngqTmFSn5Q8a6wivcaMj_RbFZf_he.
 AszL7tBb7HY_89wDLoVbd..etXEyLPK1dDOKOEvyPDPasBa09edbldK5cj22WgDGB6qs59ugn_l9
 9Z.5RHle92InJ6oiwHOrEJSi85bNFHKgxCYmSzOgANHbCqsGUztVD33J306tBcK_HatMl.7ruJGO
 bo98X9Suk1kfshBfU5hlRF27LUoo0d2mZvx857oQhE5Atksw5hmpZ4_kjNZadeVfeSfKezJbPqtK
 SeCnQo0QEjVjZs2mW9XpsfhTpAfmQ.s4OpBZjU_Geu_DAnj_ahZvOEc3qmKfWi8VvMWZuT8UWBrL
 l6w0uJqO32dpG2PBxc2rWTUlYO662Yo1sua_cSC21bdshXCPpD0FDxvB1Wm0oAgT_cFitLh3B9cI
 5tWVUnxkeguzJrsNIE.AAiVJjt1pvz6UOjokS3ibV259fVG95R5CkkG2jaj9WWYHdO.LNF7CvyZI
 btIYQ9_YvFfvSqX0_ZlwjE2k465p6uloIb.Gylo9JlhcudK9ygZMYIlUO4yfwpf35ySwn_yxmBo9
 6KLJU7t5MeCp2LqXGiv1pQXpbsMj1mzxWVZ_bBt74WUV5fq79yxJW
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: b19f8490-2ae4-4e83-88c5-c544cf38109c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 20:11:29 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ce0c487cd99fc4712f0c7b480b1d9b08;
          Mon, 30 Nov 2026 20:11:27 +0000 (UTC)
Message-ID: <db0092bb-ceba-4f1d-941f-b830c909699d@yahoo.com>
Date: Mon, 30 Nov 2026 21:11:23 +0100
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
Subject: [PATCH net-next v17 09/15] net: dsa: realtek: rtl8365mb: use raw VID
 for PVID on family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
Content-Language: pl
In-Reply-To: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Family D has no working VLAN member config (MC) table. Its PVID is a raw
12-bit VID in a per-port register at 0x0700 + port, whereas family C
stores a 5-bit MC table index, two ports per register, at
0x0700 + (port >> 1).

Running the family C code on family D therefore reads an MC table that
does not exist, and writes an MC index into the VID register of port
(port >> 1) instead of the one of the port being configured.

Add the family D implementations of the PVID helpers,
rtl8365mb_d_vlan_port_get_pvid(), rtl8365mb_d_vlan_port_reset_pvid(),
rtl8365mb_d_vlan_pvid_port_set() and
rtl8365mb_d_vlan_pvid_port_clear(), which skip the MC table. They keep the
family C frame filter handling and rollback on error. The shared code
reaches them through the vlan_port_get_pvid, vlan_port_reset_pvid,
vlan_pvid_port_set and vlan_pvid_port_clear pointers in struct
rtl8365mb_family_info, so it needs no is_d() check.

Also clear the family D PVID registers when the VLAN support is set up.
Unlike on family C, where VLANMC index 0 is the neutral PVID, the
register holds a raw VID, and after a reset it keeps its hardware (or
EEPROM) default. Without clearing it an unconfigured port could report
a stale PVID from rtl8365mb_vlan_port_get_pvid(), and
rtl8365mb_port_vlan_filtering() would accept untagged frames into it.
rtl8365mb_c_vlan_port_reset_pvid() does nothing on family C.

No functional change for family C.

Nothing points to the new functions until the family D info is added
together with the chip table entry in the last patch. Until then they are
not static and are declared in rtl8365mb_vlan.h, so that the build does
not warn about unused functions.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c |  11 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 201 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   6 +
 3 files changed, 217 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index a521eb6..7500ea9 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -2479,11 +2479,22 @@ out_unlock:
  */
 static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
 {
+	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
 	struct dsa_port *dp;
 	int ret;
 
+	fi = rtl8365mb_get_family_info(priv);
 	dsa_switch_for_each_available_port(dp, ds) {
+		/* Put the PVID in its neutral state, if the chip needs it */
+		ret = fi->vlan_port_reset_pvid(priv, dp->index);
+		if (ret) {
+			dev_err(priv->dev,
+				"Failed to reset PVID on port %d\n",
+				dp->index);
+			return ret;
+		}
+
 		/* Disable vlan-filtering for all ports */
 		ret = rtl8365mb_port_vlan_filtering(ds, dp->index, false, NULL);
 		if (ret) {
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
index c3c55b8..974e7e0 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -44,6 +44,10 @@
  *
  * VLANMC index 0 is reserved as a neutral PVID, used for standalone ports.
  *
+ * Everything above describes chips that have a VLAN membership configuration
+ * table. RTL8365MB_FAMILY_D chips do not have one: their PVID is a raw 12-bit
+ * VID in a per-port register, and no VLANMC entries are allocated.
+ *
  */
 
 #include "rtl8365mb_vlan.h"
@@ -123,6 +127,12 @@
 #define   RTL8365MB_VLAN_PVID_CTRL_PORT_MCIDX_MASK(_p) \
 		(0x1F << RTL8365MB_VLAN_PVID_CTRL_PORT_MCIDX_OFFSET(_p))
 
+/* Family D: the PVID is a raw VID, one register per port */
+#define RTL8365MB_D_VLAN_PVID_CTRL_BASE			0x0700
+#define RTL8365MB_D_VLAN_PVID_CTRL_REG(port) \
+	(RTL8365MB_D_VLAN_PVID_CTRL_BASE + (port))
+#define RTL8365MB_D_VLAN_PVID_CTRL_MASK			GENMASK(11, 0)
+
 /* Frame type filtering registers */
 #define RTL8365MB_VLAN_ACCEPT_FRAME_TYPE_BASE	0x07aa
 #define RTL8365MB_VLAN_ACCEPT_FRAME_TYPE_REG(port) \
@@ -174,7 +184,7 @@ struct rtl8365mb_vlan4k {
  * This structure is used to get/set entries in the VLAN membership
  * configuration database. This feature is largely vestigial, but
  * still needed for at least the following features:
- *   - PVID configuration
+ *   - PVID configuration (family C only, family D has no VLAN MC table)
  *   - ACL configuration
  *   - selection of VLAN by the CPU tag when VSEL=1, although the switch
  *     can also select VLAN based on the VLAN tag if VSEL=0
@@ -1222,3 +1232,192 @@ int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 
 	return fi->vlan_pvid_port_clear(ds, port, vid);
 }
+
+/**
+ * rtl8365mb_d_vlan_port_reset_pvid() - Put a port's PVID in its neutral state
+ * (family D)
+ * @priv: realtek_priv pointer
+ * @port: the port number
+ *
+ * On family D the PVID is a raw VID in a per-port register whose value after
+ * reset is not defined by the driver (it may come from the hardware default or
+ * from an EEPROM), so clear it to 0.
+ *
+ * Context: Can sleep. Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_port_reset_pvid(struct realtek_priv *priv, int port)
+{
+	return regmap_update_bits(priv->map,
+				  RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+				  RTL8365MB_D_VLAN_PVID_CTRL_MASK, 0);
+}
+
+/**
+ * rtl8365mb_d_vlan_port_get_pvid() - Retrieve the port PVID (family D)
+ * @priv: realtek_priv pointer
+ * @port: port index
+ * @pvid: pointer to store the retrieved VLAN ID
+ *
+ * Family D has no VLAN MC table: the PVID is read straight from the per-port
+ * register.
+ *
+ * Context: Can sleep. Takes and releases &priv->map_lock.
+ * Return: 0 on success or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid)
+{
+	u32 data;
+	int ret;
+
+	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+			  &data);
+	if (ret)
+		return ret;
+
+	*pvid = data & RTL8365MB_D_VLAN_PVID_CTRL_MASK;
+	return 0;
+}
+
+/**
+ * rtl8365mb_d_vlan_pvid_port_set() - Configure a port's PVID as a raw VID
+ * written to its dedicated register (family D)
+ * @ds: DSA switch instance
+ * @port: port index
+ * @vid: target VID
+ * @extack: netlink extended ACK for error reporting
+ *
+ * Reads back the previous PVID and frame filter first so both can be
+ * restored if enabling the new PVID fails partway through, matching the
+ * rollback behavior of the family C implementation.
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				   struct netlink_ext_ack *extack)
+{
+	enum rtl8365mb_frame_ingress prev_accepted_frame;
+	struct realtek_priv *priv = ds->priv;
+	u32 prev_pvid;
+	int ret;
+
+	lockdep_assert_held(&priv->vlan_lock);
+
+	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+			  &prev_pvid);
+	if (ret) {
+		dev_err(priv->dev, "Failed to read current PVID\n");
+		return ret;
+	}
+	prev_pvid &= RTL8365MB_D_VLAN_PVID_CTRL_MASK;
+
+	ret = rtl8365mb_vlan_port_get_framefilter(priv, port,
+						  &prev_accepted_frame);
+	if (ret) {
+		dev_err(priv->dev, "Failed to get current framefilter\n");
+		return ret;
+	}
+
+	ret = regmap_update_bits(priv->map,
+				 RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+				 RTL8365MB_D_VLAN_PVID_CTRL_MASK,
+				 vid & RTL8365MB_D_VLAN_PVID_CTRL_MASK);
+	if (ret) {
+		dev_err(priv->dev, "Failed to set port PVID\n");
+		return ret;
+	}
+
+	/* Changing accept frame is what enables PVID (if not enabled before) */
+	ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
+						  RTL8365MB_FRAME_TYPE_ANY_FRAME);
+	if (ret) {
+		dev_err(priv->dev, "Failed to set port frame filter\n");
+		goto undo_pvid_write;
+	}
+
+	return 0;
+
+undo_pvid_write:
+	(void)regmap_update_bits(priv->map,
+				 RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+				 RTL8365MB_D_VLAN_PVID_CTRL_MASK, prev_pvid);
+	(void)rtl8365mb_vlan_port_set_framefilter(priv, port,
+						  prev_accepted_frame);
+	return ret;
+}
+
+/**
+ * rtl8365mb_d_vlan_pvid_port_clear() - Remove a port's raw-VID PVID
+ * configuration (family D)
+ * @ds: DSA switch instance
+ * @port: port index
+ * @vid: VLAN VID for PVID
+ *
+ * Reads back the previous frame filter first so it can be restored if
+ * clearing the PVID register fails.
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
+{
+	enum rtl8365mb_frame_ingress prev_accepted_frame =
+		RTL8365MB_FRAME_TYPE_ANY_FRAME;
+	struct realtek_priv *priv = ds->priv;
+	bool filtering;
+	u32 cur_pvid;
+	int ret;
+
+	lockdep_assert_held(&priv->vlan_lock);
+
+	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+			  &cur_pvid);
+	if (ret) {
+		dev_err(priv->dev, "Failed to read current PVID\n");
+		return ret;
+	}
+
+	/* Port is not using this VID as PVID. Nothing to remove. */
+	if ((cur_pvid & RTL8365MB_D_VLAN_PVID_CTRL_MASK) != vid)
+		return 0;
+
+	filtering = dsa_port_is_vlan_filtering(dsa_to_port(ds, port));
+
+	/* Changing accept frame is what really removes PVID. But only do
+	 * that if VLAN filtering is enabled.
+	 */
+	if (filtering) {
+		ret = rtl8365mb_vlan_port_get_framefilter(priv, port,
+							  &prev_accepted_frame);
+		if (ret) {
+			dev_err(priv->dev,
+				"Failed to get current framefilter\n");
+			return ret;
+		}
+
+		ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
+			RTL8365MB_FRAME_TYPE_TAGGED_ONLY);
+		if (ret) {
+			dev_err(priv->dev, "Failed to set port frame filter\n");
+			return ret;
+		}
+	}
+
+	ret = regmap_update_bits(priv->map,
+				 RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+				 RTL8365MB_D_VLAN_PVID_CTRL_MASK, 0);
+	if (ret) {
+		dev_err(priv->dev, "Failed to set port PVID to 0\n");
+		goto undo_set_framefilter;
+	}
+
+	return 0;
+
+undo_set_framefilter:
+	if (filtering)
+		(void)rtl8365mb_vlan_port_set_framefilter(priv, port,
+							  prev_accepted_frame);
+	return ret;
+}
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index b5b56ae..270f88b 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
@@ -34,6 +34,12 @@ int rtl8365mb_c_vlan_port_reset_pvid(struct realtek_priv *priv, int port);
 int rtl8365mb_c_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
 				   struct netlink_ext_ack *extack);
 int rtl8365mb_c_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
+int rtl8365mb_d_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid);
+int rtl8365mb_d_vlan_port_reset_pvid(struct realtek_priv *priv, int port);
+int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				   struct netlink_ext_ack *extack);
+int rtl8365mb_d_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
 
 int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port,
 				 u16 *pvid);
--
2.53.0

