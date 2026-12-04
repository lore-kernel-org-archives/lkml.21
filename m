Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422034;
	b=srTXoFt/XqPueEOnIfRTxiab8x/0D35G+oeF0VzfVjYcfVX7DZelohFUworVZbGD2J+8
	 ZyvCSD3s6z4sAopk05LqVY1nEqGI4hbvmpvYDItm64EwqaCVDSkamOnTzHuj1jAPD9aZC
	 1W4a0SYZgK/AuhnEpmwb0J5w/doFIk+PmYheMEaL0+qjrSpVoIiB6laPM1X5zRDEqWKNz
	 w11lavK3Gmmy35C1dBebc0tlJeKYwPdakER3GZDCF2tgjjCO3OWvc+9+xPUosEFEL9pHX
	 ywSlTI+FMXZjNkPnYVCnBRrcWnJa3HKvM4bBhZwTemXDEnSLXbsBD2F/BDT2oqdUGtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422034;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=3SCBXI/e440adzEFhVgqwBnGYLLlAypFVmEJ6rWz9KY=;
	b=ANnjZE2MtUc1PsUpDAkHBfqfBulNqQyZULc0Oq5s28BxM412k+HZ2wPGOTPgcoiP1ZIH
	 GEx0mb1YtZR9G9O+NjR6wa42Qj/qmLAwQFfxpCNlLNJIE8kbRDXmB05KFoZPvCQYrl63h
	 le330bjf/BGhYyUZWSnrbni4ScoamSqNoZWiv3DPjFX3kgol5wLC/OsN85MDenQtMno0X
	 t3K8K0vymrXl3g9yxyrXYRLN7aKi5VORu+ns9b9iQ8wx4fF67DSe0vA9/UzBe61Mbljsw
	 R4iNw/bE2hVk92hJx2fQr5/nCwmGuuCeFxzzsEMao1vOCbmS6FnIujk5eix/pnQ8o+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FeSH7F7w;
	arc=none smtp.remote-ip=66.163.189.147
Received: from sonic314-21.consmr.mail.ne1.yahoo.com (sonic314-21.consmr.mail.ne1.yahoo.com [66.163.189.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F050606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F050606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FeSH7F7w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796422032; bh=3SCBXI/e440adzEFhVgqwBnGYLLlAypFVmEJ6rWz9KY=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=FeSH7F7wbcA5y5LgsVtUuwA79Ji43Lq+L6Y6+1iyEF8musbRRBfPLxaKHjMpa9vTHghB/jA76JJ
 8jCoVpfokY0tzomnZUYwumU2l0ySX44xeMKmU7cDqSGm8th8CiB3EPrnbrUUrf9CVlJX4fI7GyZLu
 6ihN7nKUzR/94IeIERaVl4vii4xDa9nbrb9iBALqSrC9OfC2QlRrMq8Sl7LzDIda72tanjNEB9LjK
 26zpAcAkH5Mh74puWteKTi3Vsx8uN6xs4pySFq+m4foGZ7D6yO8ef9gAsZ6zxb4A84I+u6yB95DCk
 0IpnfDAI3JgAl1gmjESIsDGrFCTmKJuYTu6Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796422032; bh=dyOoE2PZdxkprBn0dfXFxDMYqX7PYWxZ+VyLIm+rU+m=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=KAED5jViR8X6u7lv/Av8VOWQgFF
 Uf1OodYna72HSY9nKpodmHyJWkqwa5W+US6tHHTJpebKfn6SLyQ0VHQMVkQPIfx0KPSVXunBgznrM
 yq99+ioGh8tFKBQW0NMNDIOAd+G9iQL3E0LARXCNXkcoIIfhUxo6kDl4A9o+kB9a8Ym4NGmYqZnRm
 PxFXHQhtQwmbBALb4xDuQs5Q3OsKwFFSFwf//czH8AYL+wbH7euBQn9Ai167EW8yZE15LaI4YUqnP
 FRh0tci+x00wQh6b4/eoMkw4+QdTMzdx5MaM43KLYDQCeQxrCUDlt/xxR8lPb+H5MXttVZ5UCcaTN
 m301IFw==
X-YMail-OSG: rtgbqusVM1lL1sQJyFYIGUaoyYG2yWgI26N4qy2GvPq5gmvdDJuNrehJADbesBF
 2FI13eKxFasdt2LTOTgfAKleakdYfMpMfBpyvpeyvkeQ0O.0THGlg8462LHYLmbDrEnWcguUumch
 KrTdP_x4ULKWRZnFIHHcDZ0BPC56r7uD8ADvR11tuTzz.jjMeZtIOik4qLjUuGFj0OZh7Ab6lE59
 NRaoufvf6mxYPGLvpOOxgrJRxHSYOSSrreceaFA1RsrqqiQINVFLd4u5v_SvbPnRfvXSkE6PdgNg
 oqSSwh8ouEdiuaSmi9u3L0U5oVqKBEZ_RpZRQ2Z2voiGdKCuz5X3s5RFf_97E0.BUUWWudoPcgpg
 rV.ahJdFP7U9DJYvRP5fsK4dPHOCXcIMYvLh2wiNWYWJpkvbkmufA80W9H8Z3Y4cK36UMf5lqbQU
 ib93lH64c94D_tvOhjM9vWevh7QZDF2snzFinY69ADKCyXs0kBJqKGDvb__pt.OCyQrS3zkcrrBS
 el5LC0PHL3e9cbxjQFqyEMcmGKc23aKp6aY2MHuVDsv757yizucVTwJhDmZRrzinoYcDXNp61zq4
 igRWZmpghfrSHSnxvJZQLxRbwkIwzM3udlIBin5z6Mu9kMP7X4mOfJoUMqDZBLo5GpZDBiRSN4rr
 iPsxC.5LyhFv2ydWiiogCBrCLVc6Nau4VTFctqX2.FZVL1LUpa5OafvCDPyFyM0MaOsKogyx4Is7
 MRXIoq0dOpG7azK5o3ZZEkuJWD_33tm81R2GgujKx5saSdPc_JIzHTF_ycIsiZXX2Szvx1PqtnPf
 QLRo_9Jx1b1FdkCYy3mkmGfnqUhM_VK2kpoQuKSuxr77_kSUtQGl8MCrvAWMwbAkOuw_uZdST155
 XyLCyPIalIQU3dvqgvRRzaSpf1X1eCO1NGQFyAS7RG8SppT_yst6GkM.00uXKtao7LQnBY8CINhK
 UOlmXuljojwiFOsEY4LEKTXzK63jvh4ITaw1ss_LcVcVsDvwFZoogfWdl4wp3eyR7o9dMGsjQlNh
 w.1MEjHeL7nZjC2YmVQEb6jZTwOvHFgHQlpNT4qa.ZioT0DsdXNLPGZMMJandx_8WrEmgD5BZBpF
 RHB1BI0edBt_1WgpIYKLFfSg6.89oqDzP03Cp5T8mla09dOvRi.hKXnUfbfKQLGOZNdhKZ_5HBg0
 XkuOUO2_s9TGsAZ0DEAKc3xli1B7RYu5FmnFU01NrZn9Tabn5wXrviYd5oB5Pa8JSScAJyZsys5E
 l_Otf09dw.vC1WS4KDdRhQTJ.rIqGdKq3pWBNCxlnafTkhKInQGQ79lEbHLVTDnZqCEVll96jYyK
 Y4.3uupBnF2N39d9yALP7Ngr2AZlg7yx2IKpACtWBGvT.7aE8Dz_rDVFjwg_DbL3hvLRPUQP5yC6
 UiK3O06F.PiV5wcUVl.nZKObkEb0c7thJuzYzeRrAGvZnOen17GnbKHaUmgMPrQkKaW1a.aOtbjp
 bzwpspQeCzFw8uNla1D.epr9FUvyDbytYR5XOwxqm9h4MJu3tY__ddf9tOM0Q1dcNBOK9SiLVJ_I
 ntI28odpCnMv_WGcacpsv1A6LmjAiDCacBmTQ4.sB6kKmLkqa5ztKaBlMlN5uMr01jQ2F_HQEi6D
 syMvuPky9y4rP.TLDjxR_k8VqMoGn86ruDO6B9haFGpT7C_LGGvaX6UTK0MH3zji0.7.N6n.Y.Wc
 8a_yj11vrJY26HxGqEP4XvMulYQwOeTQqPTB8HpgEt1iqY3OpZIVxvMZpMUl_8I1qpiPbWRmf30f
 pJou7D1sZfPRKJ2oh9Xc4k2aGZI5oMP4d27G1fvE3DZQzKQXJKhpP2aEepqkZ0vWbZQMc5be3T.i
 WkgUfsYp20JHHy7VnffvHTYk95ySvGzsbSBkE9o5V.1zeoXMH7YL86jIow5oMKTMphrqZEZR62v2
 6c1VDRS4kxphwZ0fDeIGuYRVQQgih.BuwDEs.8bo2.AkaNnNePov7UYlIDTjijKUPk2lfNUrMoqB
 RU4dJrskN_W1dYmjLjrsD0AOaliw9CE4jc.gl2XwGBHbc0Stj6X1dvRAB7U7wB9YGcMo4UmomYpc
 bUqqsQsb.XlEX5utY5Bh86Ce0vZT2zbOttOxmlalvd.a.9XGP4REIsTUzhczOPFuHi4nA2jubCD3
 oqGUaYGfbJ6demHO.k_19gGhzjY.AbtAIqMTzEbw3cPbf1CrWVLkmynvm1N.ypPG2SdPg0G41IRz
 OijU2F1boLWcqNpNajFt27JOqWWgtpnh7Xo2DBtsIauRHnLzylmOS1UCRvYSFHbo0YS49UR73Rto
 oRgk2to6lWKOXdMLNauR.6rHE4NpUjumk3C3wfTrqK_i.6qA-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 2de4791f-0f23-4a3f-8036-61d41d8eae77
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 22:07:12 +0000
Received: by hermes--production-ir2-7c4859dc89-4b5bc (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 5125743ea3a032e89433a9745372f9a8;
          Fri, 04 Dec 2026 22:07:08 +0000 (UTC)
Message-ID: <a2d097bc-5ccc-4b7a-9917-7951b1dcd281@yahoo.com>
Date: Fri, 4 Dec 2026 23:07:06 +0100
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
Subject: [PATCH net-next v20 09/15] net: dsa: realtek: rtl8365mb: use raw VID
 for PVID on family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
Content-Language: pl
In-Reply-To: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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
together with the chip table entry in the last patch. They are
non-static and declared in rtl8365mb_vlan.h because struct
rtl8365mb_family_info in rtl8365mb_main.c references them.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c |  11 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 201 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   6 +
 3 files changed, 217 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 0aa4d96..4fd79db 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -2480,11 +2480,22 @@ out_unlock:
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
index 1463d5f..58e1c24 100644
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
@@ -1228,3 +1238,192 @@ int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 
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
index 62ee59c..d8187bc 100644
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

