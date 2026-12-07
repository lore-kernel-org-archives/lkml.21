Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676318;
	b=JS1T2NMKBII+s2YbKqxrmS9X0qmgfTXJqMUIwYsMeJlFTWCz3KmUgTtB4U5TUfDTRyBk
	 7By9om3AAfJgnLcU6HdEaXUmSMPI9Lz8otYYS/YAcQi9B0BppLFaggbqQR+0uXaBV1mNH
	 cgPlod33qRZgVmQhH98lg2iPOM36EjFmc1KQAZg0pM00l015UA/dkWm/nItcviBik2Ggz
	 ZjpgCe+nJSzcaEPoodSTm/OeuVuyg/0BBh+VXWXaym3uZ6cZQ84Itqz5MDjorNqwiiuxx
	 7X+PVLaucvrt6lAK6q7Ki1gwcUeY4V3GicFa4ezDUmPtoK2MswNL+8WhvrTlFaCGOGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676318;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=nhOAzM+/fWkrCa2OEYQnxOyDg9SUbIoRMrv0szMNMxY=;
	b=H0+vU/qwea4q+7Mk7ip1wEi97My4UlnJC+V+c9+Ask2Atw8I8Rm4VW2fjg15xzpfkfKi
	 XEe+wB+fCHuxgeJ6s/OrCJMhOwUwSB3cZ3egEaoNrb5iAHblpl7GrPrRs7LC4EXYV2OCC
	 XyF9pE0noilNxIPWismzGGJwIIjbVoyL3Chq+D/s2BhcPwHJg6lKze4BS3mMk1vJlUmvH
	 mPClaM2McBoTcXpGBgBMC2swzo+0vWYZu5J1RZFcdXjQ+jI1e9It0by7CrwT/26oOHG57
	 zYtEkw7GEFfWge0brOmohxCs9UcD3GAC5C7Frmx8sH3jh8z9/yifzDMAeMr2sFpBWSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Ma6g+Goz;
	arc=none smtp.remote-ip=66.163.189.83
Received: from sonic306-21.consmr.mail.ne1.yahoo.com (sonic306-21.consmr.mail.ne1.yahoo.com [66.163.189.83])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FD9606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FD9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Ma6g+Goz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676317; bh=nhOAzM+/fWkrCa2OEYQnxOyDg9SUbIoRMrv0szMNMxY=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Ma6g+GozNtbhAVOa7ob4/ff4eh+juzHzri6s6HMyomXt0nTUx++rwuhtOtIWZbnthz4LM8ZiQj9
 FGe4Y4YoUU8HLPdh+UBGIcvrpTWcmPMIEW5diBw5AcUd3pL6NbXtGC4AdOh4SgQRp37QC0dIhqAVj
 /+gTc0/QDaY3rgG1lwX0kT3Mz/FWdSwgebJDztVm35bjU3JAb2OLI0O5OAr3Fvt2ZdA7M60RDgCwE
 QnUheA+JqgQVAFZgKel6Um+vggx2pasgQeKrN0fRxvmB46rVvlPmfMjq8od2F4rIwixZZ9jG4jQS3
 LeDVub/Nq/6FuUVd/c/9EIewD8t0ldLEJHkA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676317; bh=OXFklIYo0pKXT1b0ZU5iGJ8OrfC009h/oCx2IbHnoas=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=rl/RTycX1wUUCY6h53++R8Akwe4
 PGrZZZ/m+snF9Y6GC5qEXuDkUN6uybQ2Ot0bVdXxRzNy6reeJ7/8jcyNWOhfa6h5kqYhphDQgpqb6
 n11CQwayRiAKp0TcHbtIvniMcfBECq/NticEfnq8GWrlpc4WwJ2muS3sSdbDq7/7Nv/d9cACMcESg
 66HJ5gdxhTHixHMzvueqZpHsv2DJ1CUDkVSlIRBlEONfvwf1r8Sw/7xmtgEjsEqL+P5QvAtZ3ncEf
 bEcS0T5GBqiq6EU6VBU6kF0pZFpS84LStxxf936oX9XtFjLNKLqsYDk5xpiKBQUGveDMpcMs1r0E+
 9b5QEfw==
X-YMail-OSG: vNvuzSUVM1koGZkFfwz0uhf2Btx9L_ikRs9manJwnyXIpuQbL..omnz3416XrEV
 0Q3WpmMGnUOzS4.zYdITNcgFmNW12G1z74I5OTEY7BS5OqC4sZxY5EaVAgIw66.ZiF6Td4URKD6p
 _xZWraJ2OX4mC6TbbhIbzfwtPCahrZPXDBM7irMkveWzSFgC94O5xPPnyICpoS.bgKRzb1Z39ZmO
 05Eya3ZMKab3.FpuiS14NAxnxWf3gRmVA4EEVx97GWK_lOwLtDj_.CXvKYBCXMunZ1Vm.HcxzFKY
 Ag6Y7.55xdqXiFSv_bRHet0af00f3Oo8sieAtCe0vCGCpNTQiwg19WwSdFIHkuRhvZYZuiH.n1tg
 Zah6ZIZrMHocpn7Oy_kN_TlH4t9wgu7EpIF1Jqb2GVP6iriegZ2lXb8bIs9wqhJpF9o10S2viLaE
 oWrFz6uU8fTWmMyiMLrxK2Vjqeq23B.EzpolDuDtE.gcd3Gq0D1I.cEJErs241m16.nj20lqlCcS
 .EynhVmBn_I78QoMi.z4dsTrwcn35ncXaX6RfmAW8ifBnMtL6kzhAJ01FrXKGEd_SMi5xrcjSqh9
 wiX3kB_LB7AX6l3KZ3Hl3mFES_eNZodbMv42mP54pGloV5aI0VQjHkM3HyJKJoIYtdarqIrb6zQT
 EG3U4eqxYy3WJmZskr_pY_kIgDupCV7fck0Jz0fSBEACOXDtp7M2WAVVLKDnorS_zbbVxIUf5XTr
 IdK_LUCCFAiSjtGjddoKJ.t8zUBRjZKgdAFCe2nate11x9TJYnVCl8uE7K6Yepo.qIx42GEyWT_m
 SP1udr8nAo2o6yUVg9HXO3BtIzCD.bUGrYi549izpWKF0G_hxcQmpnAb9z6XSmp8DcmHqjAknAfH
 psdBF5Nqz.ws6YNqVXED6eRDatjCU1Wz72cwL_PuPcefV8WiX8q1Nel1W.hjl7jRDnmhK9f3zxwq
 xSDFVi6_NNIHlN89VLNKXwPR3FnyZ6QpAWaawjLbDH.EZZoQR0lY7iEcSh0BS3T05CIwEnQJqbYN
 60bowAXrbZ_SOX5iHRFAXLuFRTeRzLvSXMFSDPVQGwxPwSsuye0voi4PF8lzjaUHmnoebrCVVcLY
 nqS6eEMgL.Ny0dCDjHD5lNleLJ1Ift2qP7JZVSPv9vOmLtWhi_saChj8cwMaVmjNA2JDO0Dnnr.x
 ogMx.1tcfojaeDDQAk82fhUe3Eon.GbdKtMqQm6NbrPEkK_GzG5FfiQjjRf_XxYvMhFOMbtwjXeC
 8ryInv4DhmlBVKaQCKg3OWxm97Hs833sprtHpw.7sFtn7mgYGtks9v87DoJiEQ551rmpuitpuJWA
 e7Ki.RbY7GTatG0SiPqO0SGA988g5MLT1jkHKpTtTok7ic67VgOmvAhVEgAoQuQmf3jjwV3MEq4M
 XZtBCU_77EG7T8JFpqrFoW4DtLQlY81zKJZyyxX2aLKcAOJsC1F74M15AMUMdTtonfDMmLBBITjQ
 6T_NF_zJj8MdnJU7gOuujHYxnrKTMyouX0zhk6cX5GKfz5HFuMsmZOf_mlVGqSSaGC2V31jA05_5
 wMyPgKcjxWr_BIU9gidpuAV7a64nkNLMCyArdQz3dgA8rnYQyiKpssCLSxOde0r_l66j4GsQAG9R
 jAWZykkUCFBktlMiwmnKLSJcHMWmSsNVny.v4MpwgX8GkAX5G83FZ8Sx_jlJqNF8v7eWKjCWYlQh
 k5S8QksgrksVvy95CLrAJK8fsskqQslZ_SjjZDEj5Nc7hI3RndYPao5hEZYQB4dr9JOTO_q6WIvD
 FX1dRyLg1o5gya1lMFGSPMTAo0yPEDLFL0attopzbiZa8f8cqStV71Y6_GYNaYsRbMnWw9ChYL6w
 JITjmefwXecOQh9sYi51Da59_evmxplIBl7nVX4MVVs2GkaOe._1cfLjeoOoPNpugbbikh7Xsi7x
 D2b9jxFXG.9WuZ0HqaBINZLrM6S9xD.ayTztj4plAHH1vBwzFy5GQU8l6F1PZj_O8lL8FgaFp_Np
 oGpXBvgx17gb0PRSu4Zrl60Mb57pSJ5Y2cikU1C8CAMgTW6bkcuymvkfa2rhJ24jsvvlhsg9YOtb
 keLqnC73bwABHKniIvRuLNrExewuwrjxxTu3WPzQl6MZZEa0iP_fbhtpvn1UPLR8mDIGOACMqxx9
 BL0X7VzivTNhzcKSkX4Ll8Qix3.tpsKoCZBmoQpc94UNrVe4N_LDiQZsPqd0epFtRsJAfu7ewnJE
 jrhvMYp5wT2rpN4EInSY9gQaCYeNdk2PWHjp6r4uAlxF1iu6cu0KEHuCoo9F0SekhrVqsFxHY7no
 KnIv1MQzoIRKlIrJywkafG6d0hYo7PpsRgNas_zAx7KWuXZY-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 505e877a-a7c7-42b3-92da-1508cfa10cae
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:45:17 +0000
Received: by hermes--production-ir2-7c4859dc89-lmzdv (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 42816d87973eff66b6eea96327c93903;
          Mon, 07 Dec 2026 20:45:15 +0000 (UTC)
Message-ID: <51e2134d-5ff3-4e0e-a69a-7365036576fc@yahoo.com>
Date: Mon, 7 Dec 2026 21:45:13 +0100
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
Subject: [PATCH net-next v21 09/15] net: dsa: realtek: rtl8365mb: use raw VID
 for PVID on family D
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

Because a transport error may be reported after the new PVID has reached
the chip, also make a best-effort attempt to restore the previous PVID
when the initial register update reports an error.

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

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c |  11 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 209 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   6 +
 3 files changed, 225 insertions(+), 1 deletion(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 3f8b557..124c4ac 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -2480,6 +2480,7 @@ out_unlock:
  */
 static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
 {
+	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
 	struct dsa_port *dp;
 	int ret;
@@ -2493,7 +2494,17 @@ static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
 		mutex_unlock(&priv->vlan_lock);
 	}
 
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
index b02b8ae..5a36ca9 100644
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
@@ -1251,3 +1261,200 @@ int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 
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
+		/* The write may have reached the chip before the transport
+		 * reported an error. Restore the previous value as a best-effort
+		 * operation.
+		 */
+		(void)regmap_update_bits(priv->map,
+					 RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+					 RTL8365MB_D_VLAN_PVID_CTRL_MASK,
+					 prev_pvid);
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
+							  RTL8365MB_FRAME_TYPE_TAGGED_ONLY);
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

