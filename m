Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950739;
	b=JQYg336mtdNXT9kEEceK6fmZaxcpD8M/rrf/YR6HjJHAXc4ArKWl5NYlcqn5YkCm3xQj
	 aCSD19SKyB1voZKc8pugq9ajJ0yOSJPwmuGyo3vOzv1usU1cNko7IBfB9Ux3YT5zt0Gnh
	 iUrwdTNanfTCejLg0a4hfLQcYx4k0WXh5ajCImIKy/odyZMfw3kvU/IEQRaYZmQX4jd7t
	 oGLP/vZm5gFEndEgww74ik4uKJ5ubGiikzR/9EVrvCBi+q+qJcFIvgdbLY6EB5m0oz549
	 27tHZX+RknGHSh6c274NTBLqop30SgC7rHdABXs06a3/keIepXestjMuAMG6L8p0YEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950739;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=XnSQw++9U8vF+X4PXMdQArWKEbxC9xpZmZWnd5vbupE=;
	b=hggwEGCih9pZ3JF1VY6GByZzktzsnhHPhv9olGz4MnoLtEJS4M/ZXAu7FzBR1OcG0qzO
	 k4LaRBYKVvTNJAIxLn2theT0ngzxTrcxEFuqKtzeEcRvmRGIjdhXaTn4Yaz8gcslvlYZ/
	 znJb6S70mlKb3u+9Qm6NkeDphxDtIRrpYDLsSqv6s2+jVmeNf2FXB8/uKqw4WhXY4yVdA
	 TGXy8ijmPuaTjwPFJQhTXIx41E/WUMKqLLZPwGHVMwZwvgU7wiPPAHXM3Jp9nX1n3Hqxz
	 7GKwyjs9Ps9msQYmc3gJjzKs1NUUi4rEU72jvOrHZdrJgLllnQUAocGSaXQwMpYXTwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=C5xGBH01;
	arc=none smtp.remote-ip=66.163.184.199
Received: from sonic301-30.consmr.mail.ne1.yahoo.com (sonic301-30.consmr.mail.ne1.yahoo.com [66.163.184.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D337E606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:58:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D337E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=C5xGBH01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950737; bh=XnSQw++9U8vF+X4PXMdQArWKEbxC9xpZmZWnd5vbupE=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=C5xGBH01jftX+B12c0La6XHcufMU0JrbImlDuAMdHEY1Q1Jo+7QvAzFZtqyn3jeglTWSe5d+Uxb
 Y6eoHk5cVtnzibUiVdTwOAY3CHX7oCAqaf8u9dpFW7KRWz7Ts9wPBMasFHtXzOHD/0LFrIBDTyFHM
 myC1bucjIAthdx+guT27qRfKFWybPcRMPLidKlhZ1xXstUmGaXzsZcD09Xoin5CSFTEgN1A7ofY/C
 yfGVpQyuDsjrIoi/ioaFocJfugoANnMXX697oHoMbDuJ+BFiu+5Bw+SbR5+uacyoOeOrvVJiZ4lik
 2aRgS37L6NiZDpw8DCXFntXFyZe09UIWjttg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950737; bh=IDF5/EpkhKB4H6/5b7xOHcXx4qjFaUMu0z6vLX9A9sy=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=f+ib1JrpqWirG2tVLvYiQqzd8JN
 GroyveQG4tJgvCrd/clK8FWDg8q5Y/5tAFyus03wYSTJu3NFRVTus6Otok0z6DD8HafdVFtt7ftXd
 2mYz3ZlM/r0pqPpm6PjwJi89M6ovt7GGVuLfKT6L1gRLH/pm16tKu3m3sNsZulYttvClPpX9QahOS
 +z8x5bgWhaOlMpXR01wfjxBoQy8zvAlg2u91e8+3mp/c6+7yhceT1A8Ds0x43dF/1HpAGQyPQrYUT
 Z3yGIUBGQ8yEEh1Z9be/5u//25/ow13mq95uEGt69OXYLx1A5UnVn1/TbkRijw8HDNZtaiaobbOHD
 B1ZW+Ug==
X-YMail-OSG: URlnkbgVM1lhvAkbDBUt4hU_Z3iEtXwt1wYTfthZM7Fk_hZXC2hSvZDjdE8lpwq
 IkozLGSCUCKUJqcnFJWhawIF_ONBfI6JgnvoEQKPo2OhmRgVP14lmgSnG3ri7p.3RtUOFq9r76CH
 7CfmsTbe24_LWzEAfrKC6VgFavxu_mlQXokiVeFkFCc5jAwK12lgEETQ5jfAdSgHVNZeXNClcCtg
 oTjlaEHbYpTzqvlf9X95XmZIA.RdAg950IQ5fxxcjz9YbKH3KMEZPc5DLrJAJ.ihT3y063vftH64
 LXYpvGck0_UkJ0pFpWOuyn6KvpHfclczDM3aOQoQ0CjcXXIQ6FZgHR7zKJBr3shLGlI4QALCUJ8y
 DA6sGP.q3LvGCTq0GdnmbfymHuHmq776sPYf.t3hu0ta6LYRF99oYod9..p9xV7_xSC_RrsTNNS6
 BLMlwUuGEo9kfcA4AzoQak9YlGpXQtueXJB0CwSWax0bxHYOTvPrAGOk33Aq1p5bXgBVhY65Nrek
 B_HLfL7J1pEDtCjG6I9atTpQ7T34487XPCe5YBxNahwW6YNCgVZ7EWlNipgUnSR4C9YCfVqex8H9
 erc6v8c69FWteBcmqsTckbD2IQkKDSezheN.wL_N3cxg5wLgoyyPzGlRS.535XV_1HpGoxLpb41h
 bnZLRMofme3w_MfnxU8q3uHMN1gQU0Jyi_5VnG6Grcqh5AuabmvyTLDPEuZMV6_E3t.bxgoR7gkd
 9bWwfAnU1Zlsrg4Lc5kph4P3qhhMNjU45Sv7d9sURvs3AVyx1_f5_zEvhDMmhH.qAt4WenvvZsa3
 p1WZhGLCNoUmto0EkmLhb89DUpA.k4orn5B6kJrdixvRmq6WmuZ.z8bayfOhG1S3kK7oCFoyl5Qd
 a3b7s9uTfRm9YprXhzroHN41pl8nViNoALhd2IYYTNvE41gbQMNnfU_8oDz32XH1Fb2eWnoU0lgd
 _AA0d4u.hO1whHIxdHovUJBWZgUPlyQ255ozSpd_QTEHV28m2A90Y3t0zcQdsbxlJK4Gk54D4JzP
 x1.2W9pihP8iKKANGqE3c2bexpTsDRYaZWYHNQ3N8vl_iOYOB_YqkL5Vp.kg40b.dnLQKo9jpqGh
 kEaNOY7PrnxudtHOa5CVejt03IT.L89s0EYLm8lMHgyP_xGDFHj0MvCCPAhVDZxtALEUVgyPTNhl
 ADOuI362nya59n8SIkPuqdfaEqFe0gJf45E1ARQM7UGyoB4wI_FxUYmp7YEOLDNvi8cNVFjdHb7u
 SgUmJTS.06HjZt4kMUepc_HR.uuEk0OwwHMn6EpXkcMDMSJtOdAU8Ks85SvSxHbooVr_SfIKblOe
 ASETxFttxy29Uoba08q43VZyAyYHPJRZS36aITvtY.WXWO38lIMpOUQJmCz7mKXH5MX38sEvUqvE
 tvvvtItxFAJobs1w_yXI9wIZvw811i9ihPY.aX2LDgWRlddf9yBjUjjacSkwMY1cgXcUbFfIQOiW
 YwiF5lbCOmHdxlFoegg92WtHs3qpUeljozOWtvTqzhrYSZS2mIjGNKOFFFvNQTZeAuOVEnGBJj1A
 gQVDMU6xrhUrCO_03Mq9RGkqsnct0MDBYJ_KW4qi0u3cD1KyjBnYq7TlXsp9.98irAl6H6J5kmNi
 qfkVtnZuCNUVKB6XHPQgXUd38ikhxejgjQhbW2iHIwYtu.HkKkpccJWYu4d94utouUnc3gG5fLj.
 UCbxy5qFPajGDoCKXb32fM0Kidh2cb9AbEWRlwV9do8lZgQWT.WuSm1OuRuQM7u4I_gdqO48CeYC
 BzCERz0759tn9AYkt4Ysa.n9zmIGyWIEuKf_m15e8JiTbRRIEPM0ydp8840rxuRJG8VLeufMwIvd
 PF1P5mzoTRp5lavGWC0ZPjW8nt1kxaQFYGgISU4N0gjNk9HeUugOiWnNIhoCEze8ClfxyCGKCTlp
 e0.0WFvemBfSPVrK2a9j.dO2Mc5BJNsHq_GQvG161eIBnvOmd8T9dpzZ3stANbNCAGzpQDq8c0kV
 Mq.c1l0itIvEnJWOqlGZFxLc0TeAFuzVmCKjthicL7a1XutJL3ia0XNtyRlfiY5HtYGlxnol0w.a
 Fo9eeW0zGG8QEM6dP3RVMLN4E5O_PMcg8WTP9DFVbgUlVcAF6Ek0j3TK3Y3oSVfNOqrT9agJSgQI
 DmdOOS6gJ2vRZvFPqoBVsYKZy9nrb29qIulFpbwaq2AhBmD6IE6Ljgipb.GBjJUaAxEtIzNGwjj6
 sIsyi8ohCWE.dm_2q2Lt_y101NjXyANeTdhMixb2pBasQLoFr50e7454FoRqt3Q8hwGOvgNdUkAS
 yfKHQuAoO7M4w3hE1_qAWIW4WzLiIOiT5Jqp6VZPQqOE-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 4e1b6d98-8e6e-4a23-8274-773dddcd41b8
Received: from sonic.gate.mail.ne1.yahoo.com by sonic301.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:58:57 +0000
Received: by hermes--production-ir2-7c4859dc89-qhgqd (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID e84ed732c9d99e70aa11dd1e0099b1c1;
          Fri, 11 Dec 2026 00:58:50 +0000 (UTC)
Message-ID: <9ddd942a-616f-4585-aab5-382689e21edd@yahoo.com>
Date: Fri, 11 Dec 2026 01:58:49 +0100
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
Subject: [PATCH net-next v22 09/15] net: dsa: realtek: rtl8365mb: use raw VID
 for PVID on family D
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

Successful family C behavior is unchanged.

Nothing points to the new functions until the family D info is added
together with the chip table entry in the last patch. They are
non-static and declared in rtl8365mb_vlan.h because struct
rtl8365mb_family_info in rtl8365mb_main.c references them.

Apply the same best-effort recovery while clearing a PVID: restore the old
PVID if clearing it reports an error, and restore the previous frame filter
if programming TAGGED_ONLY reports an error, since either write may already
have reached the chip.

If removing a VLAN membership fails after its PVID was cleared, first
restore the old VLAN membership and then the PVID. Restoring membership
first avoids assigning untagged traffic to a VLAN from which the port may
already have been removed. This shared error path covers both families.

Use one family D raw-PVID write helper for setup, normal updates and
rollback, so every path applies the same register mask. Also report a
rollback failure if port_vlan_add() cannot restore the previous PVID
after the VLAN 4K membership write fails.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c |  60 ++++--
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 238 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   6 +
 3 files changed, 292 insertions(+), 12 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index a15aa17..c300eaa 100644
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
@@ -2461,15 +2470,33 @@ static int rtl8365mb_port_vlan_del(struct dsa_switch *ds, int port,
 		return -EOPNOTSUPP;
 
 	mutex_lock(&priv->vlan_lock);
+	ret = rtl8365mb_vlan_port_get_pvid(priv, port, &pvid_vid);
+	if (ret)
+		goto out_unlock;
+
 	ret = rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
 	if (ret)
 		goto out_unlock;
 
 	ret = rtl8365mb_vlan_4k_port_del(ds, port, vlan);
-	/* There is little incentive to try to undo the removal of PVID (if it
-	 * was really in use) as an error here might indicate the ASIC stopped
-	 * to answer.
-	 */
+	if (ret && pvid_vid == vlan->vid) {
+		/* Restore membership before the PVID, so untagged ingress is never
+		 * assigned to a VLAN from which the port may have been removed.
+		 */
+		rollback_ret = rtl8365mb_vlan_4k_port_add(ds, port, vlan, NULL);
+		if (rollback_ret) {
+			dev_err(priv->dev,
+				"VID %u: failed to restore VLAN membership: %pe\n",
+				vlan->vid, ERR_PTR(rollback_ret));
+			goto out_unlock;
+		}
+
+		rollback_ret = rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid, NULL);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"VID %u: failed to restore port PVID: %pe\n",
+				vlan->vid, ERR_PTR(rollback_ret));
+	}
 
 out_unlock:
 	mutex_unlock(&priv->vlan_lock);
@@ -2484,6 +2511,7 @@ out_unlock:
  */
 static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
 {
+	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
 	struct dsa_port *dp;
 	int ret;
@@ -2497,7 +2525,17 @@ static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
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
index 9eb58f8..6225e5c 100644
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
@@ -1289,3 +1299,229 @@ int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
 
 	return fi->vlan_pvid_port_clear(ds, port, vid);
 }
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

