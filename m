Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179299;
	b=oneFWlbboRq7keywcCfvCcL8INbCEacw6/vXu3G9G04DI9dugbC4DgbpvusrFIls1XLE
	 lbKblr3liEc0QP4eZEQ1oprbtfmNuQn5ZVmD7Q5suko6MGngjyZZ5Lz3obYjRn5SHR5wD
	 fuBEX3ingwUHakxP51+jfpEXkm6bBdkphExd9UutugRlkBKGul47DpigExN4DvXIckGQa
	 D+wInR0gkUfWoNad616mXeRjObkUpA2Y3cU0UJMocaefnl0nXTkl1ClAO3wGs73o+nlfw
	 JPPPt3f5+FN/UIh1egX9fsQwFwYH9bSA8SATcgxEo/NcP5G6g7cJLtrR2VCFwt+0fxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179299;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=gvug1VWnVnhfmKCBeFdtyT/npTKpku+Pg43GIXJlcFA=;
	b=cMpEZJ1Zy6Z9NdPVy/IecTDEVxjlxap2PtyMTAoKPiD78yvji1Hip2DAKe+UFFUvditq
	 ASgqzjp4syg7sGOKjUji6JSYjAU9gG5g0pfRIunhvZGUWFj6cP0tXFtZn1zrBitrtO87R
	 aAwSvPzzAdke1/y8jDQ3NPl6sy2IBsROhzPz1Roc5diZVskoTmneu3m06hFv8Qd1EpWCD
	 BIDLe5UACu1W0rZi65T2Nb4bYQHuiJvotPuloylQaq9srxnC3l5ncTPofPiMotBLvJH40
	 Caj/Gwp7X2p35tpPi+J8qnEpo+duo/lGwEjGrwXNj0UWbJ8U0HxjplhrDsweY//YRDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=WVDd9v1b;
	arc=none smtp.remote-ip=66.163.184.147
Received: from sonic309-21.consmr.mail.ne1.yahoo.com (sonic309-21.consmr.mail.ne1.yahoo.com [66.163.184.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AE0606A339
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9AE0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=WVDd9v1b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179297; bh=gvug1VWnVnhfmKCBeFdtyT/npTKpku+Pg43GIXJlcFA=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=WVDd9v1b6XKggIIs71eESn3kmDCHjEGZJuXz6u0qXXc2jXH4RGA/6eYk9x8lu/RetWpWjdS8P0K
 qJrxN168I79gpgpr66l9s3r2l0dyKUj6+4iUbTVGz8pqttioTtbJ2ES1VxeIQEVZv8VCaGqZXzrNa
 5DqkPOOp3QbuqLX3MN9NJgXX+Y1+Ypm3AWlNdvMwz7BQYAiogQV5+YbYly59WBNIf/lnqyTwnwA+k
 Zxghx7E1WJ48VVm2nQqdo7Q5dEhPyM0WTTGg3Vr+htHSPRZmgCrPF3Dp+haipPmcNsah49LXanoe6
 f2uH4H9UJgDsYbJRDoN3kYWfOVM27/aGSOAQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179297; bh=25bVUilTN1MRF3amHv5nTtwYyC8jP3owErUZCbH1DTA=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=FOmJgCwgQHbTYsyfSjw0wjF+5al
 gF1UT0bpzww8YlXxk6ad35n3PSDuth2j6ou8ri4jyx7drmep/yn7OvHZhThpOASqqyhV0Fy05ZFi7
 qwLU6qQjf9QA2gFChDZClUiyNEWMV5nc/5TVRYXOs4E2hxtAL1SHO6/Ae9OtEiL2k81fwjZ5Lnmug
 9UKWqI0T6SPEWhWDYWgGJ2ni5jOwxd5s1nqn8lAjVOyinyB/Gk6nSd6cxi/tqdBiXeIk4X7logNu/
 s4SRWIWbdoWJtYXg+F0oRT2zvAjDwx+wJwZs0d+7YrZuJa/TkjacGdtLpmF3Ank1HjeZoCcZd1cx/
 R0LzJ6w==
X-YMail-OSG: BlTLuxYVM1kK_xXCeNIcMNdwq1wdkOIwTH0JmQ0oeAmzQrDSoqrHVRbFgqufoJP
 TL_WehfzvXs2a1XOyFeMoB1ByVkFFlBeZfhAw4r9x4HDaJXLeF85qYFxqxf2NPKX5b1JG4QVI3jq
 9pKGIqoh8qrjhFVnOmaOPkOnIh4oQa_vZ.Pc3U8gy98qLcqrnvhhUyLMoSgzxd.bYIoX7bPG9xgP
 UrI_kuLzzKLTQxe0PwaC6CcQvfMBCdajRPBiSF9u0.XD7W0E3jvIcMKNJvCRaM5hL6mbPmWRJKXH
 7i1NAJeS6dMQSh_24mWIQERN.CR6sfCZYdtA8m12RxQWkZ7fsXQgN5OSTA.CIRD7vRx1lsIpGED5
 WkbjbQLFlocjj4YlzjQDXLElLsDDeZx0e0ylgUoGPymAhRcl9pnOvXKHzvyuuuLuEzhJ9FqBuCCa
 Eq9Yn7z1pRU9kX8jgtN5I3BeeGNJhzpozXzVr0fX6.e38aRcHM2sOae6ynQS0.lLso1ihKMlhaiF
 ag7h7UfuQLZC0j26VmfTT6gcP88qDqrGMEd4lI48d8fQMQJ9Vl9y6BAe0XkquUifHPakmr9jgACG
 M2UqWrpz5FGWm6dpzY7nBScpPM7Y9LSKpdr6QH9BYysOC0LjcDsjxapMEaYZIIQFNNnWKLrbcf4m
 nJfixouPrL_5DgyuCqs38lEEwOdXEJ57JB04OX6AB3oFZfuQMm3DMF0R9YPSNMNCwEjoFQSjZEsg
 eZpqKscd4QquLVBkfLVqz7MtTcdiEPdIRESABrrAbSFTjALyyNvLvRf0LQxuyK8K39MwWmr_pckF
 GlamiBppkgDsTINhsyKpXRaVTDkKMttY0_lRwhccVhZcCTYXmqOKcpgHwlU1Lu6wgE2zTgX9O3gf
 hk.NCR8wRphZ_oN_B3sf1CWAY_oX0vt_5zzAhDqgw_MCZSICMgz9M_WqK.AW0pGVU9pPXwIxeJmo
 76yTJpohAKnCmO7Lgpv02Hz_1.OUeC6ZNZEWQfH0GrtD5CsvHOB_fPGVrcG0_YbKgzpRI0Q4d2d7
 sQYPWMnjVw4_52eafnzyiDBXDWZOBjBxkeJEFsLBq4.u9bn5Wo05vHNBrc_d0yufR5EeXnKplVKo
 p3rb_Mxe8C2LmZ00QW4iwAE8P_iNiVxwC120AtNnFz4ghsADEtOpNYNqkVV0YBKqM3eAalsASW68
 aHBMp.NuWVIg2sfZ2coTFyqjShIXOxNsl5fq648hWsJ.ErsENmGe9jWlMILhixv3sy9hXl1oEP4A
 izmHLf3SNOmAsX9BQEcCyyJULVEECUVqAVwFpVgtV15YrszStfBho3mTZ4u57qEsEP46T8Hwkb6i
 TI1wsCRAFUWeRPFB6VMRhe7TCLmEiKwRG9mu_DeIUwBrmItBpPiVZSpA4iUsQNZzuDCxXoh7yt_N
 6vAuZE9Og7bggh.qXYkMvVxXVwNO_Ra7wKaQBwZIlUDOdRI9FA_I8SM0KhQ0sHzUL_tcsnlaUO2q
 eCDYIjiLhdyOzKVRT8JwUxip4J2gVRK3hPXPqViZHdVxJwmnfejLU8EOqK1EeQYvJRV0waUJUOTw
 l2t2dZcQTH0W6DCudV84V5jaqUekbVkvVUIxqoEkXj1UcqO3NyYAbV_csoqCQ2Lz6L1NBdbuhEB7
 wAQSaJLOkm3B2388.l1f.imt9o3Ghx5g8W_Ds9dmuQbS_meczrtZUj4z1osKggYaaxJHW6HLALWP
 LB.438xzJVQZEv1I.pTQD.nZd0sgepiRoNfGhjEPQmBrRsf.RhR4HmXLMcaeMMC3waBFqmGM3Pn4
 EAr0zXfgAF_wHQdjDBB0jc4.MHQH10jDCcQ4MC0oMl5fj0RH03Wt_XtwGgGpXPLqsjy6HxwK_Ik1
 dlQJQOgmO_WIV_8WZ4w5Aw0JP572x2P02SD.LFFDMPc0ARTdlhCHxXInag0EimO1Kx3gBmD5IAp4
 NZmf7SNbAWQ5XsYjieH9EzMSQKPlV6DL9_vpeOyXV8_YTPLjvKdVwHzHwSrvVJXcclHVf0wY.vsn
 s8enKaYVC0M1CUkcgfnaFQNpfElF0la8ujcQkqBWNsLtA8hRJ8lcD4zVLYOTYQIYnCE0_lBmpl7m
 uJ9eGkebfitngy7uMISaQOVL79ufQs0g3iUxd4d_Z2uNZsF2upfuK5rWB6pGFenHiAKailIzHeBg
 A56aDviOWFgoQT1qSMSBg32ucC2olu3H1KWUK3AFb3SN5EyZnP4MlTI6YvJnNKWv_g8L197KGay9
 TB2Dk51dVcSIqVi3OMKYxhREi8irTGucbiL7L8ldYG3wc0kCxmlc3kljBOU_kdJk.u0YImaAcyXF
 LJpev_l.hH8VALJHhgeAhExzwsVE3Ml.Qd1lMxdKbMLfaK28nW_o-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: de468c77-8e84-4420-be35-61df99b02d2c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:28:17 +0000
Received: by hermes--production-bf1-8768df57c-qwldp (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 5057cbfeda2baced45387bb6a0c806fe;
          Sun, 13 Dec 2026 16:28:13 +0000 (UTC)
Message-ID: <c1ccac7f-9d76-44a1-9a95-67509039cc95@yahoo.com>
Date: Sun, 13 Dec 2026 17:28:06 +0100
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
Subject: [PATCH net-next v25 09/15] net: dsa: realtek: rtl8365mb: use raw VID
 for PVID on family D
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
when the initial register update reports an error. Report an additional
error if restoring the PVID or frame filter fails rather than silently
discarding the rollback result.

Also clear the family D PVID registers when the VLAN support is set up.
Unlike on family C, where VLANMC index 0 is the neutral PVID, the
register holds a raw VID, and after a reset it keeps its hardware (or
EEPROM) default. Without clearing it an unconfigured port could report
a stale PVID from rtl8365mb_vlan_port_get_pvid(), and
rtl8365mb_port_vlan_filtering() would accept untagged frames into it.
rtl8365mb_c_vlan_port_reset_pvid() does nothing on family C.

The error-path changes in port_vlan_add() and port_vlan_del() also apply
to family C, including the membership check after a failed deletion.
vlan_setup() calls the new reset hook on both families, where it does
nothing on family C. Successful family C behavior is unchanged.

Nothing points to the family D functions until the family D info is added
together with the chip table entry in the last patch. They are
non-static and declared in rtl8365mb_vlan.h because struct
rtl8365mb_family_info in rtl8365mb_main.c references them.

Apply the same best-effort recovery while clearing a PVID: restore the old
PVID if clearing it reports an error, and restore the previous frame filter
if programming TAGGED_ONLY reports an error, since either write may already
have reached the chip.

Remember whether the deleted VLAN was the port PVID. If membership
deletion fails, use a shared VLAN helper to read the entry back and
restore the PVID only if the port remains a member. Keep the VLAN 4K
entry representation private to rtl8365mb_vlan.c and assert that the
helper is called with vlan_lock held. Do not reconstruct the previous
VLAN entry from the deletion object's incomplete flags.

Use one family D raw-PVID write helper for setup, normal updates and
rollback, so every path applies the same register mask. Also report a
rollback failure if port_vlan_add() cannot restore the previous PVID
after the VLAN 4K membership write fails.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c |  70 +++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 268 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   9 +
 3 files changed, 334 insertions(+), 13 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index a15aa17..f176726 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -2385,10 +2385,11 @@ static int rtl8365mb_port_vlan_add(struct dsa_switch *ds, int port,
 				   const struct switchdev_obj_port_vlan *vlan,
 				   struct netlink_ext_ack *extack)
 {
+	struct realtek_priv *priv = ds->priv;
 	bool untagged = !!(vlan->flags & BRIDGE_VLAN_INFO_UNTAGGED);
 	bool pvid = !!(vlan->flags & BRIDGE_VLAN_INFO_PVID);
+	int rollback_ret;
 	u16 pvid_vid;
-	struct realtek_priv *priv = ds->priv;
 	int ret;
 
 	dev_dbg(priv->dev, "add VLAN %d on port %d, %s, %s\n",
@@ -2432,12 +2433,18 @@ static int rtl8365mb_port_vlan_add(struct dsa_switch *ds, int port,
 undo_set_pvid:
 	/* undo the pvid definition */
 	if (pvid != (pvid_vid == vlan->vid)) {
-		if (pvid_vid)
-			(void)rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid,
-							   NULL);
-		else
-			(void)rtl8365mb_vlan_pvid_port_clear(ds, port,
-							     vlan->vid);
+		if (pvid_vid) {
+			rollback_ret =
+				rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid, NULL);
+		} else {
+			rollback_ret =
+				rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
+		}
+
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"VID %u: failed to restore port PVID: %pe\n",
+				vlan->vid, ERR_PTR(rollback_ret));
 	}
 out_unlock:
 	mutex_unlock(&priv->vlan_lock);
@@ -2450,6 +2457,8 @@ static int rtl8365mb_port_vlan_del(struct dsa_switch *ds, int port,
 	bool untagged = !!(vlan->flags & BRIDGE_VLAN_INFO_UNTAGGED);
 	bool pvid = !!(vlan->flags & BRIDGE_VLAN_INFO_PVID);
 	struct realtek_priv *priv = ds->priv;
+	int rollback_ret;
+	u16 pvid_vid;
 	int ret;
 
 	dev_dbg(priv->dev, "del VLAN %d on port %d, %s, %s\n",
@@ -2461,15 +2470,41 @@ static int rtl8365mb_port_vlan_del(struct dsa_switch *ds, int port,
 		return -EOPNOTSUPP;
 
 	mutex_lock(&priv->vlan_lock);
-	ret = rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
+	ret = rtl8365mb_vlan_port_get_pvid(priv, port, &pvid_vid);
 	if (ret)
 		goto out_unlock;
 
+	if (pvid_vid == vlan->vid) {
+		ret = rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
+		if (ret)
+			goto out_unlock;
+	}
+
 	ret = rtl8365mb_vlan_4k_port_del(ds, port, vlan);
-	/* There is little incentive to try to undo the removal of PVID (if it
-	 * was really in use) as an error here might indicate the ASIC stopped
-	 * to answer.
-	 */
+	if (ret && pvid_vid == vlan->vid) {
+		bool member;
+
+		/* vlan_4k_port_del() attempts a full-entry rollback. Verify
+		 * membership before restoring the PVID; the deletion flags
+		 * do not describe the previous untag state.
+		 */
+		rollback_ret = rtl8365mb_vlan_4k_port_is_member(priv, port,
+								vlan->vid,
+								&member);
+		if (rollback_ret) {
+			dev_err(priv->dev,
+				"VID %u: failed to verify VLAN membership: %pe\n",
+				vlan->vid, ERR_PTR(rollback_ret));
+		} else if (member) {
+			rollback_ret =
+				rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid,
+							     NULL);
+			if (rollback_ret)
+				dev_err(priv->dev,
+					"VID %u: failed to restore port PVID: %pe\n",
+					vlan->vid, ERR_PTR(rollback_ret));
+		}
+	}
 
 out_unlock:
 	mutex_unlock(&priv->vlan_lock);
@@ -2484,6 +2519,7 @@ out_unlock:
  */
 static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
 {
+	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
 	struct dsa_port *dp;
 	int ret;
@@ -2497,7 +2533,17 @@ static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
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
index 9eb58f8..6f9fe50 100644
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
@@ -124,6 +128,12 @@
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
@@ -175,7 +185,7 @@ struct rtl8365mb_vlan4k {
  * This structure is used to get/set entries in the VLAN membership
  * configuration database. This feature is largely vestigial, but
  * still needed for at least the following features:
- *   - PVID configuration
+ *   - PVID configuration (family C only, family D has no VLAN MC table)
  *   - ACL configuration
  *   - selection of VLAN by the CPU tag when VSEL=1, although the switch
  *     can also select VLAN based on the VLAN tag if VSEL=0
@@ -1289,3 +1299,259 @@ int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 
 	return fi->vlan_pvid_port_clear(ds, port, vid);
 }
+
+/**
+ * rtl8365mb_vlan_4k_port_is_member() - Check VLAN 4K membership of a port
+ * @priv: realtek_priv pointer
+ * @port: port index
+ * @vid: VLAN ID
+ * @member: set to true if @port is a member of @vid
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_vlan_4k_port_is_member(struct realtek_priv *priv, int port,
+				     u16 vid, bool *member)
+{
+	const struct rtl8365mb_family_info *fi;
+	struct rtl8365mb_vlan4k vlan4k;
+	int ret;
+
+	lockdep_assert_held(&priv->vlan_lock);
+
+	fi = rtl8365mb_get_family_info(priv);
+	ret = fi->vlan_4k_read(priv, vid, &vlan4k);
+	if (ret)
+		return ret;
+
+	*member = !!(vlan4k.member & BIT(port));
+
+	return 0;
+}
+
+static int
+rtl8365mb_d_vlan_port_write_pvid(struct realtek_priv *priv, int port, u16 vid)
+{
+	return regmap_update_bits(priv->map,
+				  RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
+				  RTL8365MB_D_VLAN_PVID_CTRL_MASK,
+				  vid & RTL8365MB_D_VLAN_PVID_CTRL_MASK);
+}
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
+	return rtl8365mb_d_vlan_port_write_pvid(priv, port, 0);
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
+ * Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				   struct netlink_ext_ack *extack)
+{
+	enum rtl8365mb_frame_ingress prev_accepted_frame;
+	struct realtek_priv *priv = ds->priv;
+	u32 prev_pvid;
+	int rollback_ret;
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
+	ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, vid);
+	if (ret) {
+		dev_err(priv->dev, "Failed to set port PVID\n");
+		/* The write may have reached the chip before the transport
+		 * reported an error. Restore the previous value as a best-effort
+		 * operation.
+		 */
+		rollback_ret =
+			rtl8365mb_d_vlan_port_write_pvid(priv, port, prev_pvid);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore port PVID after write error: %pe\n",
+				ERR_PTR(rollback_ret));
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
+	rollback_ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, prev_pvid);
+	if (rollback_ret)
+		dev_err(priv->dev, "Failed to restore port PVID: %pe\n",
+			ERR_PTR(rollback_ret));
+
+	rollback_ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
+							   prev_accepted_frame);
+	if (rollback_ret)
+		dev_err(priv->dev, "Failed to restore port frame filter: %pe\n",
+			ERR_PTR(rollback_ret));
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
+ * Reads back the previous PVID and frame filter first so both can be restored
+ * if clearing the PVID fails partway through.
+ *
+ * Context: Can sleep. Must be called with &priv->vlan_lock held.
+ * Takes and releases &priv->map_lock.
+ * Return: 0 on success, or a negative error code on failure.
+ */
+int rtl8365mb_d_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
+{
+	enum rtl8365mb_frame_ingress prev_accepted_frame =
+		RTL8365MB_FRAME_TYPE_ANY_FRAME;
+	struct realtek_priv *priv = ds->priv;
+	bool filtering;
+	u32 cur_pvid;
+	int rollback_ret;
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
+	cur_pvid &= RTL8365MB_D_VLAN_PVID_CTRL_MASK;
+
+	/* Port is not using this VID as PVID. Nothing to remove. */
+	if (cur_pvid != vid)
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
+			goto undo_set_framefilter;
+		}
+	}
+
+	ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, 0);
+	if (ret) {
+		dev_err(priv->dev, "Failed to set port PVID to 0\n");
+		/* The write may have reached the chip before the transport
+		 * reported an error. Restore the previous value as a best-effort
+		 * operation.
+		 */
+		rollback_ret =
+			rtl8365mb_d_vlan_port_write_pvid(priv, port, cur_pvid);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore port PVID after clear error: %pe\n",
+				ERR_PTR(rollback_ret));
+		goto undo_set_framefilter;
+	}
+
+	return 0;
+
+undo_set_framefilter:
+	if (filtering) {
+		rollback_ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
+								   prev_accepted_frame);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore port frame filter: %pe\n",
+				ERR_PTR(rollback_ret));
+	}
+	return ret;
+}
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index 62ee59c..a5d4906 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
@@ -34,6 +34,15 @@ int rtl8365mb_c_vlan_port_reset_pvid(struct realtek_priv *priv, int port);
 int rtl8365mb_c_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
 				   struct netlink_ext_ack *extack);
 int rtl8365mb_c_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
+int rtl8365mb_d_vlan_port_get_pvid(struct realtek_priv *priv, int port,
+				   u16 *pvid);
+int rtl8365mb_d_vlan_port_reset_pvid(struct realtek_priv *priv, int port);
+int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
+				   struct netlink_ext_ack *extack);
+int rtl8365mb_d_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
+
+int rtl8365mb_vlan_4k_port_is_member(struct realtek_priv *priv, int port,
+				     u16 vid, bool *member);
 
 int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port,
 				 u16 *pvid);
--
2.53.0

