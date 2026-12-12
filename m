Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075135;
	b=xMurJ7ZROwrHZOTBjvOmywVcNKXTcEUr4MacNuXnuHqinK2l3RrPBGFZiaS2MtwOWtc+
	 +bJihhWd+6/D+KJQOzQlXx6ZbFkmL3RRACBhL2MljeCD0K8Lx4xIQ8OWZBY2Nz2GiCl+d
	 vWIVX+2uK/TX+wpR1hZI+BmwUJg4HeTs/341b9Uxrkmn73nL2mRlmlWQJwP1hkCahWzfa
	 B+GW/JXXcKjNX3JDVAd8azj/kW4TA4xTXlV9X5nNxNLXvWfzLy6ri8j4aajb8xR4IZEZE
	 1SOAEzSktqMBzRqP9p0Mqmro81seVRyyo2xfh+pjglvV8LaDInXqD8fFstRATrGqgKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075135;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=g+AZVvyU4e1sRy05Mz7ZrqJ8BtydAUKcOGHh+nfDaN4=;
	b=bl73vDxRJG0BwRFm3RObVE+ssS330mAtFFcP38GsHZhZOtIbuyMEyUbjYhqiztEPFQsf
	 QmSXd/FBiFmzZCH4Oa3E9dq4fnwtOT5s+UqfdwUL4ZHP6Lee+zUc35ykJUll8S1DXB3PP
	 KRL+/ofGHBx6cHBR8fg9vbUs2NVjxaMXSpWFS1m9f/LrcB8jsX4+kO59smpIfSaKd5sZj
	 O7EZRqCEuJUmQh6NKPuu2P6AX66BBPHA1XBuEY55zmqkxnR0GDmx2V0ruB5ZePvFmUH7k
	 asMMrUgcuhtbCUpDDJ2HAF6iScF1i3T8W8H/9tv1dX1tE1Ux9xnNqSW2dnY7u8qcJ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=YByvOCFl;
	arc=none smtp.remote-ip=66.163.189.82
Received: from sonic306-20.consmr.mail.ne1.yahoo.com (sonic306-20.consmr.mail.ne1.yahoo.com [66.163.189.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD41606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=YByvOCFl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075133; bh=g+AZVvyU4e1sRy05Mz7ZrqJ8BtydAUKcOGHh+nfDaN4=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=YByvOCFlDPysEKIGSI3o7bTMDWqGLhkKKue0v6sBawcILPsiAemx2hDTcP9+Z7xId3JqhL8hREE
 OXYzL114a04JFbJSTXJnUFkv1QF3Bkngd8RfRdG90NMPd18g7Gj6nBiROuu+yCnuXYS14rr3mda7x
 gi8uaW5+lS5Sh1oQ3O65SgUbHILd7nX6eiGyVMPqR7doos1nvTStN8w/ixf3zTWqm16EAPQqYwEHj
 syowY8B0v+DajgCapx36ZGjRJXZiFyYqRrO2dWKC7jVo2Ft2SoPoxxVZGvjTzHurdVjk7ELBBcvNI
 amGL5VjNvsrZTfHaBIMdKX1e4/BoN8TEikEA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075133; bh=s8APU8Y+8aSgSfbW6hED/rqg9dl/W7/5f9M3llLwCle=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=B1Jy9ikvq3/QyCgxRBEgzRq41J7
 8/DBz4yuZ+ZUYz8HayZf5AG46hBz9q/Kvez7ro4vBM7n1v4ZDt1o/2OUpnbH7qykcftmKuP3f8klY
 BX6MWLeePA+D8JzQ+iYIg+Akcgyz12eBDevYVI5RWTX3tkR2CYKI4i2rDvucacQmILccyxld9232k
 tSwdoERlq1QnIfnQDYqGvSyIpI3NcBbzdpdUtOURq9V9DTZMeV1H5l+vpgx1b8CL/GSwaeswSm+/U
 cbILJerf799vMDZzurulJ0WsVck9Byx5DdDHjfvna46I4TWog39SC1+TnJMGeI/JIvI8ZxC9Q1y+y
 d/fzVEg==
X-YMail-OSG: zp7_9qEVM1modc5GG3wWJpoEuJGwdjUvr.WvuQfImU2MuBer1xxjTuKftmTsrVL
 yYZnIhtDQ8EfFiAfAR26X.ncfiM1m6acD3rNVt.FqBNZ8stPQ7eSi0qXVmqUkM67DFoa0K5Y53vY
 abgPamm.lF67CVrqJCMTKhit0OoDJmywzec3zyFWiQqwa8YXBGnjiwk16e_aw03iQOgcawC9jsbE
 sor2C0tlvbnZoC03x.f53V7qW.puk0j0tG1yFAA5GmJcwaB9BF_aHsgMbyOpYe77_QzkXnxug5oz
 f5mIhcPVlZRVmgoTme89PRe3FjrxkMOEB0FKuh9dKNTBaE.kCzQGu0GcZOvKku0I9BvjbKi.sHPC
 HU9f28uBpbH66x5JNpJLnRr0REEvD5QJMHnymjron3CIuGUM_QE5tXYp7K10YBJ3ry5ADgT31Roz
 xKJ2oG5dpGrVgwhqEfrMn.ptrmirQAVDUG3djabTXWIrTBxLYUKPLwV7xjS7XCmHG_Luu2A5sydC
 NICJNaFL6ShTQBjn_WKkg0uSOa0A2eWF3r5qs.3AK6uCobNtl0pFdm.YQqPKJSPIzs3eLn.1qPr.
 OIJjThY_9Q_jSvCctYjYxw5w_Kk0Z_qWVO.Y4HA6IfbyHzXVnQkj.L1pft2LA_3LNGWskxGykoqB
 gVMqYSQIf8QFskFgPPzf5mIe7rFbFw67CUAT6iK.x5HCY8_wMm3ginFwbiA.z2Dsdyn3E7HPMyIF
 q7qbiMZMIPHLhBU2MzRgfvGMsSK_j3R4ca9jo8aKuM.2yZT1kV1yIew9PZOWkDM1uGHb6FCzg_Jj
 W5melrbZecHJVK6IRXXFXhdszjq83oz56FJW0Gz5K4PFbEfdcz40CXWCupIwhUJXeVz1eogNmF48
 OBmBOoymw7mQUv.h2bSPg91Qz4f.kneJorsAeGdGinNu0hosvF19VjikSnSLDSkyjuURBib9YyXX
 MbMdgTjZrs7ckqXrZpmNPSH0C2M3Fxp4eSSf95NCAPxljzIScTcEReqzJYwYEE.Q5o10Pc6gwvzz
 tAZ4yF1NMo17di3kTND5d4EmEkv.VnyZA1v.4rz.pcKZj2cVVpga88VvaFC85VmpSKUiH9T_1a26
 5Yt0gk9ro9RuA31Yhll5ZL63BbZQdFQhDGa3WkzQNTd5621je4QWhn6KaqPXiA7iPhSoVtA1f0Vs
 GL2GmnPgo6nPOpyLsdh8qpSc1UDM3d.NFHPfD5qCnPMHFoAZvOwqJ9x5A4pNSKdT8nUGoEOF7gS6
 LvB61syy4qG9iefCu7muD.nxnQkaVqDR.PJ32_FdSsYoSEHsWNBuaWlgR0rVE0m_RbrjYWlfh.Yy
 C_ARMhzBvZYTme1rFbBdeRvfaUYo6jdMpCh5cyKL20ftCAs0TIwAcinF5patj3n6bt0peVC6bTHd
 KY9A96nP8xBbaI0Gcw4G9GV.kB91K2VPlrxpk5enffaza8MOgp0Z2jmly74bDjnbAodBPF_Uql3o
 W7lRBUURv_6tZ16YuUoZi_1HTB.sV81qb47mKb8Ielw0PHlgDtcadQLGuVo086S0O0lX2wmWLYtw
 rzRGkryjEE.JODA0FrWVWmgSjwr1wWFaEpsB8HvdXBHgrW53Ot1pR5txQS59qpFh64nrK_F7mgmq
 8jNvdQ97DNXD8ynTFfVM7ARNi9GuKSZ3OrSPn2epnSSjA3OAOEHX50.MJ8AT2hGK_w8gCugoYpw2
 QioCNDW9qjMqBSOrs1xewRNlA0Or5f4X23nLy33ZUIU0yOS8aDDmBDupuY70kjCOMpVoQJZ.H.IM
 U8r4WylB5SJ0n58Bf.08.7JFzh_XcHq9GDw1_qOlgTJMQslmvyI0aqnKI5wUYi8MIHIditcXnnvG
 Zbdx_lbXdGmmAeO1AKn3trA2IX27CNvyVdYltVGzebIP4VW_Pu3xnSpHerxawQ.HX1P3mtr8guTf
 Xc7_PJCUAEUj00KI.vYu57TNxNA4ceez.NtDWgV7uiaM3QOqRiUyIM6Z9OuEDptED7fFwDOvN1LY
 BIGVhbZKUZAPRmaYDZkfbaBTVL9tzpH1Ham22pFZJaoxqqSUcG0DKf6jrX0_yBTiQ9NUd6KKTfpo
 8IOnVmIcFtxAE5QCJ_zW8EUv1vwsgQUzbONXdWOQEXeqVtW7qMz1ZcwCsNyvv7mK5SS6ypN2yS7M
 n58ZRTcXZSRw.FYcx3mStsNNW1QtO10K6tVmtQBRuvIyTv36hKDsJty2wdVbLHobFo6isFFOjZTF
 ARkQoOcGgUEKD0oIoBkRCj08jhVeKi3zueRuTqWzM6GC.UpFIFJyTmQq2j5mzPqabkeoqS86TIL_
 nsUXpVHglro4i.YC51_4E4dJzzC.ndQdtkvNe1fsOrUasVVw-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 7a8278cf-4433-44c2-b536-7cde0b09bf57
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:32:13 +0000
Received: by hermes--production-ir2-7c4859dc89-2h64k (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 828ca167accd5094d1994ddb61982ebd;
          Sat, 12 Dec 2026 11:32:09 +0000 (UTC)
Message-ID: <8137f0a8-1a36-4d20-b5aa-64c9d8551150@yahoo.com>
Date: Sat, 12 Dec 2026 12:32:07 +0100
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
Subject: [PATCH net-next v23 09/15] net: dsa: realtek: rtl8365mb: use raw VID
 for PVID on family D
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

