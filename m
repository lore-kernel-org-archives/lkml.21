Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181149;
	b=Vc+XLR8FyOtV47Ck02U8YvZi5rVGJAnElvl3OrhyeiD13E6gd7BFUrgryaasAfYfz+ps
	 SoK4DYm8GRNjmwKxLJZHBo1WvrZqF3holuSgDYiyiRAXM1bm4F60m7mk/9wKLa2Ai8T+Y
	 3s50rnbtYgdfl4XyzHl28q/fdWj8X0mmg65e9MkaeoW/qow7GgnvVGLCQIOuHmqUfwYyj
	 RwcTmi+eexLmKe7kHli71yxEWE0vKEGfAfBxOwkffJ/nw+FfO7EI2Giza7iBPJMdK1D0N
	 ecAeI5GSxIOIGQPdSK6MUosKS6WwmZBm2aRUavY6kR7RKvTRMe9zkfeHaYs7n/9TPxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181149;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=AhwH6QSk9GfT2qdSQy4YNsJhKJrGyheE7lPP3PjSrUk=;
	b=kt58T4oxTI3MkrP07x5qaApcYgP/xWPPXtD7Ux/rhohTKVHnbUpoeTNEE7s26mbLojxS
	 KYXBO36HStma++ztcQL9u+595dwQ/iDqaxQlRtJqEa14aLFIKtizSbZnzxLT5McJ3Nrr6
	 2wp9v2OC5KshSJoYaA+yAUby+wB7yu/+rH+ZLQ+fSNIwqoKpDyhFEwq/HpKwJYxgfN8UE
	 6J1RYioctMMxaMXcZOdQyk1+gToM/kWesziBd/Vb4cbTQ4x8f7ua7pUVh61geQiJEOXnR
	 5u1ROpILazH4IdD626xZ3mL96UXtuDE5fCVyUwtlV6/MgEzbfRBDTMr9qhux7Y/1aSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="Cj/zF65M";
	arc=none smtp.remote-ip=66.163.191.205
Received: from sonic312-24.consmr.mail.ne1.yahoo.com (sonic312-24.consmr.mail.ne1.yahoo.com [66.163.191.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE256606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:59:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE256606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Cj/zF65M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797181147; bh=AhwH6QSk9GfT2qdSQy4YNsJhKJrGyheE7lPP3PjSrUk=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Cj/zF65M4DAHMrBzodyIIwYKz9kdqbMVR6m5NSr5R/BPRxCYVkLRp8xU5XKbY6Bsqcigsrjh3fg
 D6z5zvMvcwXcrm/4JVck9o7qjtrRXKo0/jfO45HbZpgfLNDeBZwBUEDRhBNhA/Qwn7z/sF+9RX6nI
 1iWBwhoud01+1253c1SjE5L05fhlSfs7k4Z47JhaUY4qAZMe2F6M2ItmAMy4UZmZS8dICVrEpqqm4
 kLokWY9m1KfkYNwxZIfWN1YHOIi7sk+SeuRscEoRPUWz4ZEpcgZcjQp1L04SSBr2hB6JTERZO45AB
 7oy9Balw3lRQHX+e4F2pbMqito8JtPHPmwfA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797181147; bh=Yn0mu6rjveSZfUlnLXvhjhWlExfor4eWm8To43KeMQ/=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=dZtjFjuFN5YO0IQFOIYP1bmnV5p
 QIXybrP2A18hNBKcK7xJhC9deM7TukgHYXXwRkV3RqraymJ4YVMDU5r+Hftt/12+zqSjVG4gVgVDS
 6WxdD2iv17OAN1K2eZ45hSHFVoj+xCxUvt6PGi2FFjODKBeblWtoXAPUUfqoWXoqHqZ/uNg353iEJ
 tOhh3AedkOmSaywKvGZk0VzsebWtRmuMUh6wItFjcXgPUWOe2kB85ZMPpK0wm4eF9uEsOi6JPE8uR
 u5OZnIbnp5A960h6r0jyZU2e5oZXBVV2MO7H7Lcr4cI2urCRaLn/duEKNSF53xyuiAz476F/i7W8G
 ddelcSQ==
X-YMail-OSG: FaMWOEQVM1mYlDOUotT5dXvMG2695m0sZvyPHorxVouxeg4nBnnazogVsV_3a7T
 g7frx7jCdEeC50Zqnxe.Xpc5vUKVPnxX9n24hsq30wxIlALRLmvgAp9IPpYjodVhdlDsyYBjt5aG
 gz3etfcUlZkq0yI9IzMEAxEiUfddkNPm3ueSj6r1X0YjeL_Px3og83xEtNfLY13Kiw1No5mB2xMw
 Br7txFS3e4bdjnyXeexVILnuVVkxBmFXEDNBWRF1AtYDyowin9fgMCKvNI7Y72KVSekj6QTyF6zh
 yI.EQAXXRxziRbnpwbD71tKnfuvt_hdtTtmysC2f8Re2c5_5ZgFrb2R4ZAQR8MU8aefd.F3GZWhA
 rJHVMC6eNa43VAEGq9xqWbnAyDBnfh0.aMgHZ3QxqJwmO7PtS_o5Bm5WJxemFZjwIem2rOaHTy4i
 qrtykDSG5Lk.CiCc8Ip0C5nUva6SY4AlHSOdDDtecwadRjuZuHdHl5gUpdDVFR67bTql0ouCrQjx
 hbvMP7FbIbAd1qYFHBGxR7x5Nuof2ggJeEYub6MrH0CmxtMVyClTC0G2Qwq2sqP1vfYkxIQGmKNf
 e3WQpnhPtlk2t33VxxLgvYSWEPz8CWFYh88wYe7JbU1juccDvnPitcfdEZtClRkcQLUH9e10QZMD
 w9kDXnAAivT7HE7Za8u3HEpLw6ykO9XxDv7BhGJrn6WgnfRJexNOyA3ne7h4nZAOkT6AD99Xxyp5
 qLVGQLWhvePJT4Qriy6gekYFlm0UVKqGizxjpRDca_hin7_nsoWwkxHzXVqxJwoXdJ0.fIYN1FIR
 WDu6WMC1mJHnVua70RRgYgRilXZLolNzTkbrFTAgVY8Ml5bk.pCinqSAfotw1FtfLzK8zhYJJgXU
 HMdAC5BG2S86_sLXpSEGZZNPTjL75etWPZyzKdEEFnShgVlos84k2OrenR8rr7pbGPDlzVMGyTdT
 3KbdS8dlHvTorPVh8pqCPDHf_XXf4O.paFAnJxRByrFdn2DB0phn0rLKP6R_8oXb4n_.ZHAfALpj
 IOJAV_2d29g9DWScK7SvOltrPwF3EJOiMopAN2gITGSkR26U9dX6ZCSzu7Xi9poBgOq5tbFaGUoZ
 .xQKjMzEMJHJmnBOZ5.4Jow1n1D2cLpilDEvizCpbOGFEJ0Mn7ja5TzeHyZQP22QMgRVc7UVxuIQ
 4BT1.EHnCEyazqfKKFvoH0b.mHpgKdfewuhWhYi72uS5KKk6tb6ny7VwoXIgd7lSrqaP5vCAweWh
 yUpClh0ZWJ3WxOujB05UtqEsPMBK7XZEy4CfTJlQvuXezl8nQ6OscAR96wnwym51NddOdoRIFuj8
 4z57cNv1uuWnKNH2XxX_0jEr3.ebn3fjL3WrHIk4FXyCioncYkURUpJ_uO8Q7H5c7kdpxYLP5vo.
 gOYtkisWxF9O7HRfFXNQZZV3Gcvk505M5YtXV.AoMM7oTm7QTff.n.MH5RB2my0cdB5S5JmtqsOZ
 wzzDT1lQHiKUdkxrSInQK0m.ZGBD6Un.F44nvXyAcTljjg.oBe3hNKDQCgn6QSUte3U6u2HltXrC
 GyJlt2cXzXF5_bf3yI5QYedtnoUql0251Mymte3zdUqeR4HgiBSxpbVjpP4PhEaha3WRVfOVM6VH
 4nFJ2tEDSrYISNLw2tXV_z2zcMabaZJql92cME2PIk9i3i7hL9DPq4aOXEi4JlQgzuKPp5Xi.8z9
 mokpghouNXp0rpCnCm2LCO4P6BbhjhZlWSBOe14PUE2Ib7jNJjTC9wu3lsOPF8SP2lHn5U78.bYT
 Yfth.EUZ84ZKHSTGh4YmZCyqy4KPl_ZKb2Y7HkdBaM9L8FHGpjpP6AE1a5na_IXpPWtSUSAWHxjc
 4AlQLyCT8SEmqllmD_EzcUIlbefateyJC4S4Qv.0LL924lckCOa5l6cvfCA_CC6bGlPdLof9ZUDe
 RaL8Zb4ZTHCxDkdEeNiL4Am_6LSfhX8vIG3dqdQgkA05amu7kzCTnXkb3KRh2UJrIFuaL9DJ9wA4
 ULvuyLsYWWscLNKB4QOn44y9HItewKEpkPJPSZGgclJZx9xkACPzDfuW56j_D0IPKTxEBSJ0wpnb
 Ir9u1EedLpTsY68hFvF0Nuw1t.2gih5AS8UOzMWroMNgVI5JJCNBBZGrKfeIHqbRGYw.NqOv3aKR
 6n5Y4JQxdrg9Fpj_XpKHk2hmkz.tEzsTmMgYdPumWooKIPhYj7hsavb0hr7c39FV_15uD607kwXU
 hxm8msazqQO3wrHnjHgj72lwq7UIeL6dDx_8OpeNHfkuwk7cAmP.nIQten3DBGmasMd6fUtKmbC.
 aSfjcT2VFycho_edvcPAktFBKDgKi16QfRJYbpyIEboubzBs-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: b8c1a19f-11a4-4785-abc0-873fd9d08371
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:59:07 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 9966893878b08eaa43071d3c6e8b130d;
          Sun, 13 Dec 2026 16:59:03 +0000 (UTC)
Message-ID: <0aebe97c-b124-49e4-9484-1ae5f087a1c3@yahoo.com>
Date: Sun, 13 Dec 2026 17:59:00 +0100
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
Subject: [PATCH net-next v25 12/15] net: dsa: realtek: rtl8365mb: make L2/LUT
 access work on family D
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

The L2 lookup table on family D switches (e.g. RTL8367S-VB) differs
from family C in ways that make the current FDB/MDB code misbehave:

 - An L2 entry is 5 words instead of 6, with a different field layout
   in words 3 and 4 (port, age, static and multicast member bits).
 - There is no EFID and no per-bridge FDB isolation. The register at
   0x0A32, used as the per-port EFID register on family C, is the LUT
   aging timer on family D, so writing an EFID there corrupts it.
 - In the table access interface, the SPA field is 3 bits wide and the
   address register is 12 bits wide, with no address extension bit.
 - Only ports 0..7 are present in the LUT, so the extended port flush
   register, which the L2 code only writes for ports above 7, is never
   reached.
 - A VLAN-unaware bridge reaches the driver with VID 0, where the chip
   learns in SVL. If both standalone ports and an offloaded VLAN-unaware
   bridge share SVL FID 0, a MAC learned or programmed on a bridge port
   is hit by traffic arriving on a standalone port and dropped by the
   ingress port isolation mask instead of flooding to the CPU.
 - Even with IVL enabled in a VLAN-aware bridge, an 802.1Q-tagged frame
   entering a standalone port with a VID used by the bridge performs an
   IVL lookup in that VLAN. Without EFID, hitting a bridge entry drops
   the frame instead of flooding it to the CPU, unless the lookup-hit
   isolation fallback is enabled.

Teach the table and L2 code about these differences. The L2 entry
layout is selected through struct rtl8365mb_family_info, the other
differences with rtl8365mb_is_d(). Family C behavior is unchanged.

Specifically:

 - rtl8365mb_table: use the family D port mask and address width, and
   read the hit address from status bits [11:0].
 - rtl8365mb_l2: add family D unicast/multicast entry (de)serializers.
   The IVL bit is set only for a non-zero VID, so VID 0 produces the SVL
   key (IVL=0, FID=1) and static unicast and multicast entries match the
   ones learned in a VLAN-unaware bridge. IVL_EN of the VLANs follows
   the VLAN filtering state (see the VLAN 4k patch), so the key matches
   the one the chip learns with in VLAN-unaware and VLAN-aware bridges.
   Entries read back with IVL=0 are reported with VID 0. Use age 6 for
   static unicast entries, as the vendor code does.
   Look an entry up before deleting it, so that a missing entry is not
   allocated by the delete. As the key has no EFID, an entry found on
   another port, or one that is not static, is left alone.
   Nothing points to the family D helpers until the family D info is
   added together with the chip table entry in the last patch. They are
   non-static and declared in rtl8365mb_l2.h because struct
   rtl8365mb_family_info in rtl8365mb_main.c references them.
 - rtl8365mb_main: use family D's port-based FID registers (0x07AC /
   0x07AD + port) in port_set_efid() and port_vlan_filtering() to
   assign FID 1 to the ports of an offloaded VLAN-unaware bridge, while
   standalone ports stay in FID 0. Port-based FID applies regardless of
   the VLAN tag, so it isolates the bridge's LUT entries from
   standalone ports and keeps 802.1Q tagged frames transparent on a
   VLAN-unaware bridge. It is not enabled on the shared CPU port, whose
   TX frames carry an explicit port mask in the CPU tag; assisted
   learning entries added on the CPU port with VID 0 use FID 1 so that
   bridge traffic hits them. It is disabled when a port leaves the
   bridge or when VLAN filtering is enabled on it.
   Centralize the ordered PBFID/PBFIDEN writes in
   rtl8365mb_d_pbfid_set(), shared by port_set_efid() and
   port_vlan_filtering(). Keep rollback in the callers: restore the saved
   PBFID/PBFIDEN state in port_vlan_filtering(), and fall back to the
   standalone state in port_set_efid().
   In port_vlan_filtering(), port-based FID is updated before
   refreshing IVL_EN (so frames arriving during the 4K table scan on the
   last port disabling VLAN filtering are never learned in SVL FID 0),
   and checked fast-age is called immediately afterward to flush dynamic
   entries learned under the previous PBFID key even when refresh_ivl()
   sees no switch-wide IVL flip. If the flush or IVL refresh fails, restore
   the saved PBFID/PBFIDEN state and fast-age the port again to remove
   entries learned with the temporary port-based FID. A bridge join checks
   br_vlan_enabled() of the bridge, as DSA has not yet synced
   dp->vlan_filtering at that point.
   In bridge join and VLAN filtering, treat a reported register write
   failure as potentially committed: include the current
   transparent-VLAN and isolation-mask write in the rollback, restore
   ingress filtering, frame filtering and egress mode even when their own
   writes report an error, restore the EFID or port-based FID and disable
   learning again after a failed EFID or learning write, and report
   failures while restoring. A bridge number rejected with -EOPNOTSUPP
   writes nothing and needs no FID rollback. For isolation masks, read
   back a failed update and retry it if the requested state is not already
   present. This keeps bridge join/leave fail-closed as far as a
   responsive management bus allows.
   These error-path changes also affect hardware supported today: family C
   and, through the shared rtl83xx_port_bridge_join(), rtl8366rb. Their
   successful behavior is unchanged.
   Enable the lookup-hit isolation fallback (bit 0 of 0x0A10,
   dal_rtl8367d_l2_lookupHitIsolationAction_set() in the vendor API)
   and include each port's own bit in its port isolation mask on
   family D. A LUT hit on a port outside the ingress port's isolation
   mask then floods according to the ingress isolation mask, reaching
   the CPU on standalone ports, including for tagged frames in IVL
   VLANs, while same-port hits are still dropped.
   Add a LUT init step that clears PBFIDEN, sets LOOKUP_HIT_ISO_ACT,
   clears IPMC_HASH and BCAM_DISABLE, and writes 3000 to the aging
   timer register, as dal_rtl8367d_l2_init() does (units of 0.1 s, i.e.
   300 s).
   Do not advertise fdb_isolation and set max_num_bridges to 1: the
   driver reserves FID 0 for standalone ports and assigns fixed FID 1
   to offloaded VLAN-unaware bridge ports, instead of allocating FIDs
   1..3 across several bridges, and rejects any bridge number other than
   1 in port_set_efid(), so distinct bridges never share FID 1.
   Conversely, if bridge number 1 is already held by a bridge that does
   not span this switch, a new local bridge cannot get a number in the
   advertised range and remains software-forwarded. The bridge number is
   also what port_set_efid() uses to tell that a port is in an offloaded
   bridge, so max_num_bridges must stay non-zero.

Register layouts follow the vendor RTL8367D API; the code itself is an
independent implementation.

Base L2/LUT handling and port-based FID isolation in FID 1 were tested
by Gustavo Foletto Mora on a TP-Link EX511 v2 (RTL8367S-VB, CPU port 6
over 1G SGMII to an IPQ5018), including register readback across live
vlan_filtering toggles and bridge leave, and unicast between standalone
ports through a VLAN-unaware bridge. The lookup-hit isolation fallback
(0x0A10) with self-port isolation masks was tested as well (no frame is
sent back out of its ingress port), including a VLAN tagged on two
bridge ports with the hosts on standalone ports of the same switch.

Reported-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-6708118180
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
---
 drivers/net/dsa/realtek/realtek.h         |   4 +-
 drivers/net/dsa/realtek/rtl8365mb_l2.c    | 144 ++++++++-
 drivers/net/dsa/realtek/rtl8365mb_l2.h    |   9 +
 drivers/net/dsa/realtek/rtl8365mb_main.c  | 348 ++++++++++++++++++++--
 drivers/net/dsa/realtek/rtl8365mb_table.c |  44 ++-
 drivers/net/dsa/realtek/rtl83xx.c         |  70 ++++-
 6 files changed, 560 insertions(+), 59 deletions(-)

diff --git a/drivers/net/dsa/realtek/realtek.h b/drivers/net/dsa/realtek/realtek.h
index 3d908ae..ffaf901 100644
--- a/drivers/net/dsa/realtek/realtek.h
+++ b/drivers/net/dsa/realtek/realtek.h
@@ -84,7 +84,9 @@ struct realtek_priv {
 	 * create/update it. l2_(add|del)_uc uses a single table op and,
 	 * internally, it might not need this lock. However, altering FDB
 	 * may still collide, as well as l2_flush, with fdb_dump iterating
-	 * over FDB.
+	 * over FDB. On the RTL8367S-VB (family D), l2_del_uc also looks the
+	 * entry up before writing it, as two separate table queries, so it
+	 * does depend on this lock.
 	 */
 	struct mutex		l2_lock;
 	struct mii_bus		*user_mii_bus;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_l2.c b/drivers/net/dsa/realtek/rtl8365mb_l2.c
index cd5b333..162082e 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_l2.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_l2.c
@@ -45,6 +45,21 @@
 #define RTL8365MB_L2_MC_D5_MBR_HI2_MSK		GENMASK(7, 7)
 #define   RTL8365MB_L2_MC_MBR_HI2_MSK		GENMASK(10, 10)
 
+/* Family D unicast (auto-learn / static) entry */
+#define RTL8365MB_D_L2_UC_D3_VID_MSK		GENMASK(11, 0)
+#define RTL8365MB_D_L2_UC_D3_IVL_MSK		BIT(13)
+#define RTL8365MB_D_L2_UC_D3_PORT_LO_MSK	GENMASK(15, 14)
+#define RTL8365MB_D_L2_UC_D4_PORT_HI_MSK	BIT(0)
+#define RTL8365MB_D_L2_UC_D4_AGE_MSK		GENMASK(3, 1)
+#define RTL8365MB_D_L2_UC_D4_STATIC_MSK		BIT(6)
+
+/* Family D multicast entry */
+#define RTL8365MB_D_L2_MC_D3_VID_MSK		GENMASK(11, 0)
+#define RTL8365MB_D_L2_MC_D3_IVL_MSK		BIT(13)
+#define RTL8365MB_D_L2_MC_D3_MBR_LO_MSK		GENMASK(15, 14)
+#define RTL8365MB_D_L2_MC_D4_MBR_HI_MSK		GENMASK(5, 0)
+#define RTL8365MB_D_L2_MC_D4_STATIC_MSK		BIT(6)
+
 /* Port flush command registers - writing a 1 to the port's MASK bit will
  * initiate the flush procedure. Completion is signalled when the corresponding
  * BUSY bit is 0.
@@ -240,6 +255,96 @@ void rtl8365mb_c_l2_mc_to_data(const struct rtl8365mb_l2_mc *mc,
 	data[5] |= FIELD_PREP(RTL8365MB_L2_MC_D5_MBR_HI2_MSK, val);
 }
 
+void rtl8365mb_d_l2_data_to_uc(const u16 *data,
+			       struct rtl8365mb_l2_uc *uc)
+{
+	u16 id = FIELD_GET(RTL8365MB_D_L2_UC_D3_VID_MSK, data[3]);
+
+	rtl8365mb_l2_data_to_mac(data, uc->key.mac_addr);
+	uc->key.ivl = FIELD_GET(RTL8365MB_D_L2_UC_D3_IVL_MSK, data[3]);
+	/* D has one shared VID/FID field, selected by IVL */
+	uc->key.vid = uc->key.ivl ? id : 0;
+	uc->key.fid = uc->key.ivl ? 0 : id;
+	uc->key.efid = 0;
+	uc->port = FIELD_GET(RTL8365MB_D_L2_UC_D3_PORT_LO_MSK, data[3]) |
+		   (FIELD_GET(RTL8365MB_D_L2_UC_D4_PORT_HI_MSK, data[4]) << 2);
+	uc->age = FIELD_GET(RTL8365MB_D_L2_UC_D4_AGE_MSK, data[4]);
+	uc->is_static = FIELD_GET(RTL8365MB_D_L2_UC_D4_STATIC_MSK, data[4]);
+}
+
+void rtl8365mb_d_l2_uc_to_data(const struct rtl8365mb_l2_uc *uc,
+			       u16 *data)
+{
+	/* A VLAN-unaware bridge reaches us with VID 0. Its ports use
+	 * port-based FID (RTL8365MB_D_UNAWARE_BRIDGE_FID) so the chip learns
+	 * in SVL (IVL=0, FID=1), isolated from standalone ports in FID 0.
+	 * Use the same key here so static entries match the learned ones.
+	 * Only a real VID selects IVL. IVL_EN of the VLANs follows the VLAN
+	 * filtering state (see rtl8365mb_d_vlan_4k_refresh_ivl()), so this
+	 * matches the key the chip learns with. An entry read back with
+	 * IVL=0 and FID 0 is written back with FID 1: the driver only
+	 * creates SVL entries in FID 1, FID 0 is used by standalone ports,
+	 * which have no FDB entries programmed by DSA.
+	 */
+	bool ivl = uc->key.ivl && uc->key.vid;
+	u16 id = ivl ? uc->key.vid :
+		       (uc->key.fid ? uc->key.fid :
+				      RTL8365MB_D_UNAWARE_BRIDGE_FID);
+
+	memset(data, 0, RTL8365MB_D_L2_ENTRY_SIZE * 2);
+	rtl8365mb_l2_mac_to_data(uc->key.mac_addr, data);
+	data[3] = FIELD_PREP(RTL8365MB_D_L2_UC_D3_VID_MSK, id) |
+		  FIELD_PREP(RTL8365MB_D_L2_UC_D3_IVL_MSK, ivl) |
+		  FIELD_PREP(RTL8365MB_D_L2_UC_D3_PORT_LO_MSK, uc->port & 0x3);
+	data[4] = FIELD_PREP(RTL8365MB_D_L2_UC_D4_PORT_HI_MSK,
+			     (uc->port >> 2) & 0x1) |
+		  FIELD_PREP(RTL8365MB_D_L2_UC_D4_AGE_MSK, uc->age) |
+		  FIELD_PREP(RTL8365MB_D_L2_UC_D4_STATIC_MSK, uc->is_static);
+}
+
+void rtl8365mb_d_l2_data_to_mc(const u16 *data,
+			       struct rtl8365mb_l2_mc *mc)
+{
+	rtl8365mb_l2_data_to_mac(data, mc->key.mac_addr);
+	/* key.vid and key.fid share storage; with IVL=0 the field holds the
+	 * FID, and keeping it as read makes mc_to_data() rebuild the same key.
+	 */
+	mc->key.vid = FIELD_GET(RTL8365MB_D_L2_MC_D3_VID_MSK, data[3]);
+	mc->key.ivl = FIELD_GET(RTL8365MB_D_L2_MC_D3_IVL_MSK, data[3]);
+	mc->member = FIELD_GET(RTL8365MB_D_L2_MC_D3_MBR_LO_MSK, data[3]) |
+		     (FIELD_GET(RTL8365MB_D_L2_MC_D4_MBR_HI_MSK, data[4]) << 2);
+	mc->is_static = FIELD_GET(RTL8365MB_D_L2_MC_D4_STATIC_MSK, data[4]);
+	mc->igmpidx = 0;
+	mc->priority = 0;
+	mc->fwd_pri = 0;
+	mc->igmp_asic = 0;
+}
+
+void rtl8365mb_d_l2_mc_to_data(const struct rtl8365mb_l2_mc *mc,
+			       u16 *data)
+{
+	/* Same as for unicast: VID 0 means a VLAN-unaware bridge, use SVL
+	 * with RTL8365MB_D_UNAWARE_BRIDGE_FID. key.vid and key.fid share
+	 * storage, so a non-zero FID read back by data_to_mc() is preserved.
+	 * An entry read back with IVL=0 and FID 0 is written back with FID 1:
+	 * the driver only creates SVL entries in FID 1, FID 0 is used by
+	 * standalone ports, which have no MDB entries.
+	 */
+	bool ivl = mc->key.ivl && mc->key.vid;
+	u16 id = ivl ? mc->key.vid :
+		       (mc->key.fid ? mc->key.fid :
+				      RTL8365MB_D_UNAWARE_BRIDGE_FID);
+
+	memset(data, 0, RTL8365MB_D_L2_ENTRY_SIZE * 2);
+	rtl8365mb_l2_mac_to_data(mc->key.mac_addr, data);
+	data[3] = FIELD_PREP(RTL8365MB_D_L2_MC_D3_VID_MSK, id) |
+		  FIELD_PREP(RTL8365MB_D_L2_MC_D3_IVL_MSK, ivl) |
+		  FIELD_PREP(RTL8365MB_D_L2_MC_D3_MBR_LO_MSK, mc->member & 0x3);
+	data[4] = FIELD_PREP(RTL8365MB_D_L2_MC_D4_MBR_HI_MSK,
+			     (mc->member >> 2) & 0x3f) |
+		  FIELD_PREP(RTL8365MB_D_L2_MC_D4_STATIC_MSK, mc->is_static);
+}
+
 /*
  * rtl8365mb_l2_get_next_uc() - get the next Unicast L2 entry
  * @priv: realtek_priv pointer
@@ -310,8 +415,11 @@ int rtl8365mb_l2_add_uc(struct realtek_priv *priv, int port,
 	 * OS's back. As a trade-off, these will show up as permanent to users.
 	 */
 	uc.is_static = true;
-	/* age greater than 0 adds/updates entries */
-	uc.age = 1;
+	/* age greater than 0 adds/updates entries. D has no EFID, so efid
+	 * is not serialized (offloaded VLAN-unaware bridge ports use FID 1
+	 * via port-based FID). Vendor code writes age 6 for D.
+	 */
+	uc.age = rtl8365mb_is_d(priv) ? 6 : 1;
 	fi = rtl8365mb_get_family_info(priv);
 	fi->l2_uc_to_data(&uc, data);
 
@@ -349,6 +457,38 @@ int rtl8365mb_l2_del_uc(struct realtek_priv *priv, int port,
 	fi = rtl8365mb_get_family_info(priv);
 	fi->l2_uc_to_data(&uc, data);
 
+	if (rtl8365mb_is_d(priv)) {
+		struct rtl8365mb_l2_uc found = { 0 };
+
+		/* Do not blind-write: look the entry up first (as the vendor
+		 * code does) so a missing entry is not (re)allocated. The
+		 * lookup and the write are separate table queries, so this
+		 * is not atomic; it relies on FDB operations being
+		 * serialized by the caller.
+		 */
+		ret = rtl8365mb_table_query(priv, RTL8365MB_TABLE_L2,
+					    RTL8365MB_TABLE_OP_READ, &addr,
+					    RTL8365MB_TABLE_L2_METHOD_MAC, 0,
+					    data, fi->l2_entry_size);
+		if (ret == -ENOENT)
+			return 0;
+		if (ret)
+			return ret;
+
+		/* The key has no EFID on family D, so the entry found may
+		 * belong to another port or bridge: leave it alone. DSA only
+		 * programs static entries, so leave a dynamic one alone too,
+		 * as the hardware may have relearned or aged it since the
+		 * lookup.
+		 */
+		fi->l2_data_to_uc(data, &found);
+		if (found.port != port || !found.is_static)
+			return 0;
+
+		/* rebuild the write payload: the read overwrote data[] */
+		fi->l2_uc_to_data(&uc, data);
+	}
+
 	/* it looks like the switch will always add/update the entry,
 	 * even when age is 0 or uc.key did not match an existing entry,
 	 * just to immediately drop it because age is zero. You can still
diff --git a/drivers/net/dsa/realtek/rtl8365mb_l2.h b/drivers/net/dsa/realtek/rtl8365mb_l2.h
index a9f9ae4..449ecca 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_l2.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_l2.h
@@ -13,9 +13,13 @@
 #include "realtek.h"
 
 #define RTL8365MB_C_L2_ENTRY_SIZE		6
+#define RTL8365MB_D_L2_ENTRY_SIZE		5
 /* Highest L2 entry size of any supported chip, used for sizing */
 #define RTL8365MB_L2_ENTRY_SIZE			RTL8365MB_C_L2_ENTRY_SIZE
 
+/* SVL FID used for an offloaded VLAN-unaware bridge on family D */
+#define RTL8365MB_D_UNAWARE_BRIDGE_FID		1
+
 struct rtl8365mb_l2_uc;
 struct rtl8365mb_l2_mc;
 
@@ -24,6 +28,11 @@ void rtl8365mb_c_l2_uc_to_data(const struct rtl8365mb_l2_uc *uc, u16 *data);
 void rtl8365mb_c_l2_data_to_mc(const u16 *data, struct rtl8365mb_l2_mc *mc);
 void rtl8365mb_c_l2_mc_to_data(const struct rtl8365mb_l2_mc *mc, u16 *data);
 
+void rtl8365mb_d_l2_data_to_uc(const u16 *data, struct rtl8365mb_l2_uc *uc);
+void rtl8365mb_d_l2_uc_to_data(const struct rtl8365mb_l2_uc *uc, u16 *data);
+void rtl8365mb_d_l2_data_to_mc(const u16 *data, struct rtl8365mb_l2_mc *mc);
+void rtl8365mb_d_l2_mc_to_data(const struct rtl8365mb_l2_mc *mc, u16 *data);
+
 int rtl8365mb_l2_get_next_uc(struct realtek_priv *priv, u16 *addr, int port,
 			     struct realtek_fdb_entry *entry);
 int rtl8365mb_l2_add_uc(struct realtek_priv *priv, int port,
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 12e9c3d..21e8880 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -440,6 +440,33 @@
 #define RTL8365MB_LUT_PORT_LEARN_LIMIT_REG(_physport) \
 		(RTL8365MB_LUT_PORT_LEARN_LIMIT_BASE + (_physport))
 
+/* Family D port-based FID registers (used to isolate an offloaded
+ * VLAN-unaware bridge in FID 1 from standalone ports in FID 0)
+ */
+#define RTL8365MB_D_PORT_PBFIDEN_REG		0x07AC
+#define RTL8365MB_D_PORT_PBFID_BASE		0x07AD
+#define RTL8365MB_D_PORT_PBFID_REG(_physport) \
+		(RTL8365MB_D_PORT_PBFID_BASE + (_physport))
+#define   RTL8365MB_D_PORT_PBFID_MASK		GENMASK(1, 0)
+
+/* Family D LUT lookup-hit isolation action: when set, a hit on a port
+ * outside the ingress port's isolation mask floods according to the
+ * ingress isolation mask instead of dropping the frame.
+ */
+#define RTL8365MB_D_LUT_LOOKUP_HIT_ISO_ACT_REG	0x0A10
+#define   RTL8365MB_D_LUT_LOOKUP_HIT_ISO_ACT	BIT(0)
+
+/* Family D LUT configuration */
+#define RTL8365MB_D_LUT_CFG_REG			0x0A30
+#define   RTL8365MB_D_LUT_CFG_BCAM_DISABLE_MASK	BIT(6)
+#define   RTL8365MB_D_LUT_CFG_IPMC_HASH_MASK	BIT(4)
+/* RTL8367D_REG_LUT_CFG2 in the vendor API: the LUT aging timer, in units
+ * of 0.1 s (dal_rtl8367d_l2_aging_set() writes seconds * 10). On family C
+ * this address is the per-port EFID register!
+ */
+#define RTL8365MB_D_LUT_CFG2_REG		0x0A32
+#define   RTL8365MB_D_LUT_AGING_DEFAULT		3000
+
 /* Port isolation (forwarding mask) registers */
 #define RTL8365MB_PORT_ISOLATION_REG_BASE		0x08A2
 #define RTL8365MB_PORT_ISOLATION_REG(_physport) \
@@ -2446,6 +2473,39 @@ rtl8365mb_port_set_vlan_egress_mode(struct realtek_priv *priv, int port,
 			RTL8365MB_PORT_MISC_CFG_VLAN_EGRESS_MODE_MASK, val);
 }
 
+static int rtl8365mb_d_pbfid_set(struct realtek_priv *priv, int port,
+				 bool enable, u8 fid)
+{
+	int ret;
+
+	/* PBFID is ignored while PBFIDEN is clear. Program PBFID first when
+	 * enabling and clear PBFIDEN first when disabling.
+	 */
+	if (enable) {
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_D_PORT_PBFID_REG(port),
+					 RTL8365MB_D_PORT_PBFID_MASK, fid);
+		if (ret)
+			return ret;
+
+		return regmap_update_bits(priv->map,
+					  RTL8365MB_D_PORT_PBFIDEN_REG,
+					  BIT(port), BIT(port));
+	}
+
+	ret = regmap_update_bits(priv->map, RTL8365MB_D_PORT_PBFIDEN_REG,
+				 BIT(port), 0);
+	if (ret)
+		return ret;
+
+	/* Best effort: PBFID is ignored while PBFIDEN is clear. */
+	(void)regmap_update_bits(priv->map,
+				 RTL8365MB_D_PORT_PBFID_REG(port),
+				 RTL8365MB_D_PORT_PBFID_MASK, fid);
+
+	return 0;
+}
+
 static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
 					 bool vlan_filtering,
 					 struct netlink_ext_ack *extack)
@@ -2454,8 +2514,13 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
 	enum rtl8365mb_vlan_egress_mode mode;
 	struct realtek_priv *priv = ds->priv;
 	u32 configured_ports = 0;
+	bool pbfid_saved = false;
+	u32 prev_pbfiden = 0;
 	struct dsa_port *dp;
+	u32 prev_pbfid = 0;
+	int rollback_ret;
 	u16 pvid_vid;
+	u8 pbfid;
 	int ret;
 
 	dev_dbg(priv->dev, "port %d: %s VLAN filtering\n", port,
@@ -2488,8 +2553,17 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
 	 * VLAN membership check.
 	 */
 	ret = rtl8365mb_port_set_ingress_filtering(priv, port, vlan_filtering);
-	if (ret)
+	if (ret) {
+		/* The write may have reached the chip before the transport
+		 * reported the error.
+		 */
+		rollback_ret = rtl8365mb_port_set_ingress_filtering(priv, port, !vlan_filtering);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore ingress filtering on port %d: %pe\n",
+				port, ERR_PTR(rollback_ret));
 		return ret;
+	}
 
 	/* However, we also enable/disable egress filtering because the switch
 	 * still consider the egress interface VLAN membership to forward the
@@ -2498,12 +2572,14 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
 	 */
 	dsa_switch_for_each_available_port(dp, ds) {
 		/* port isolation will still keep traffic inside the bridge */
+		/* Include the current write in rollback: an error does not prove
+		 * that the new value did not reach the chip.
+		 */
+		configured_ports |= BIT(dp->index);
 		ret = rtl8365mb_port_set_transparent(priv, port, dp->index,
 						     !vlan_filtering);
 		if (ret)
 			goto undo_transparent;
-
-		configured_ports |= BIT(dp->index);
 	}
 
 	if (accepted_frame != prev_accepted_frame) {
@@ -2512,7 +2588,7 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
 		if (ret) {
 			NL_SET_ERR_MSG_MOD(extack,
 					   "Failed to set port framefilter");
-			goto undo_transparent;
+			goto undo_set_framefilter;
 		}
 	}
 
@@ -2527,29 +2603,100 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
 
 	ret = rtl8365mb_port_set_vlan_egress_mode(priv, port, mode);
 	if (ret)
-		goto undo_set_framefilter;
+		goto undo_egress_mode;
 
 	if (rtl8365mb_is_d(priv)) {
+		bool bridged = !!dsa_port_bridge_dev_get(dsa_to_port(ds, port));
+
+		/* Update port-based FID before refreshing IVL_EN so that
+		 * frames arriving during the 4K table scan on the last port
+		 * disabling VLAN filtering are never learned in SVL FID 0.
+		 * PBFID is ignored while PBFIDEN is clear; write them in the
+		 * safe order: clear PBFIDEN first when enabling VLAN filtering
+		 * and program PBFID first otherwise. The saved state is restored
+		 * below if either active-state update fails.
+		 */
+		if (bridged) {
+			ret = regmap_read(priv->map,
+					  RTL8365MB_D_PORT_PBFIDEN_REG,
+					  &prev_pbfiden);
+			if (ret)
+				goto undo_egress_mode;
+
+			ret = regmap_read(priv->map,
+					  RTL8365MB_D_PORT_PBFID_REG(port),
+					  &prev_pbfid);
+			if (ret)
+				goto undo_egress_mode;
+
+			prev_pbfiden &= BIT(port);
+			prev_pbfid &= RTL8365MB_D_PORT_PBFID_MASK;
+			pbfid_saved = true;
+			pbfid = vlan_filtering ? 0 :
+				RTL8365MB_D_UNAWARE_BRIDGE_FID;
+
+			ret = rtl8365mb_d_pbfid_set(priv, port,
+						    !vlan_filtering, pbfid);
+			if (ret)
+				goto undo_pbfid;
+
+			/* Flush entries learned with the previous port-based FID
+			 * before changing IVL_EN. If IVL_EN also changes, the
+			 * switch-wide refresh below flushes all user ports again
+			 * after rewriting the VLAN table.
+			 */
+			ret = rtl83xx_port_fast_age_checked(ds, port);
+			if (ret) {
+				dev_err(priv->dev,
+					"failed to fast age port %d after PBFID update: %pe\n",
+					port, ERR_PTR(ret));
+				goto undo_pbfid;
+			}
+		}
+
 		mutex_lock(&priv->vlan_lock);
 		ret = rtl8365mb_d_vlan_4k_refresh_ivl(ds, port, vlan_filtering);
 		mutex_unlock(&priv->vlan_lock);
 		if (ret)
-			goto undo_egress_mode;
+			goto undo_pbfid;
 	}
 
-	return ret;
+	return 0;
 
+undo_pbfid:
+	if (pbfid_saved) {
+		/* Restore the state the port had before this call. On a join
+		 * into a VLAN-aware bridge PBFIDEN was already clear, so it
+		 * is not always the opposite of the new state.
+		 */
+		rollback_ret = rtl8365mb_d_pbfid_set(priv, port, !!prev_pbfiden, prev_pbfid);
+		if (rollback_ret) {
+			dev_err(priv->dev,
+				"Failed to restore PBFID on port %d: %pe\n",
+				port, ERR_PTR(rollback_ret));
+		} else {
+			rtl83xx_port_fast_age(ds, port);
+		}
+	}
 undo_egress_mode:
 	/* DSA calls this operation for an actual state transition, so the
 	 * previous mode corresponds to the opposite filtering state.
 	 */
-	(void)rtl8365mb_port_set_vlan_egress_mode(priv, port,
-		vlan_filtering ? RTL8365MB_VLAN_EGRESS_MODE_REAL_KEEP :
-				 RTL8365MB_VLAN_EGRESS_MODE_ORIGINAL);
+	mode = vlan_filtering ? RTL8365MB_VLAN_EGRESS_MODE_REAL_KEEP :
+				RTL8365MB_VLAN_EGRESS_MODE_ORIGINAL;
+	rollback_ret = rtl8365mb_port_set_vlan_egress_mode(priv, port, mode);
+	if (rollback_ret)
+		dev_err(priv->dev,
+			"Failed to restore VLAN egress mode on port %d: %pe\n",
+			port, ERR_PTR(rollback_ret));
 undo_set_framefilter:
-	if (prev_accepted_frame != accepted_frame)
-		rtl8365mb_vlan_port_set_framefilter(priv, port,
-						    prev_accepted_frame);
+	if (prev_accepted_frame != accepted_frame) {
+		rollback_ret = rtl8365mb_vlan_port_set_framefilter(priv, port, prev_accepted_frame);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore frame filter on port %d: %pe\n",
+				port, ERR_PTR(rollback_ret));
+	}
 undo_transparent:
 	/* The DSA core guarantees this callback is only invoked on an actual
 	 * state transition, ensuring the previous hardware state was the
@@ -2560,12 +2707,23 @@ undo_transparent:
 	 * from vlan_filtering, so they can be restored to the opposite state.
 	 */
 	dsa_switch_for_each_port(dp, ds) {
-		if (configured_ports & BIT(dp->index))
-			rtl8365mb_port_set_transparent(priv, port, dp->index,
-						       vlan_filtering);
+		if (!(configured_ports & BIT(dp->index)))
+			continue;
+
+		rollback_ret = rtl8365mb_port_set_transparent(priv, port,
+							      dp->index,
+							      vlan_filtering);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"Failed to restore transparent VLAN from port %d to port %d: %pe\n",
+				port, dp->index, ERR_PTR(rollback_ret));
 	}
 
-	rtl8365mb_port_set_ingress_filtering(priv, port, !vlan_filtering);
+	rollback_ret = rtl8365mb_port_set_ingress_filtering(priv, port, !vlan_filtering);
+	if (rollback_ret)
+		dev_err(priv->dev,
+			"Failed to restore ingress filtering on port %d: %pe\n",
+			port, ERR_PTR(rollback_ret));
 
 	return ret;
 }
@@ -2808,6 +2966,49 @@ static int rtl8365mb_port_pre_bridge_flags(struct dsa_switch *ds, int port,
 static int rtl8365mb_port_set_efid(struct realtek_priv *priv, int port,
 				   u32 efid)
 {
+	/* Family D has no EFID (0x0A32 is RTL8365MB_D_LUT_CFG2_REG). Instead,
+	 * assign port-based FID 1 to offloaded VLAN-unaware bridge ports
+	 * (efid != 0 and !vlan_filtering) so their SVL entries do not collide
+	 * with standalone ports in FID 0.
+	 */
+	if (rtl8365mb_is_d(priv)) {
+		struct dsa_port *dp = dsa_to_port(&priv->ds, port);
+		struct net_device *br = dsa_port_bridge_dev_get(dp);
+		/* On bridge join DSA has not yet synced the bridge's VLAN
+		 * filtering state to dp->vlan_filtering (a standalone port
+		 * has it false), so ask the bridge itself. Otherwise a
+		 * VLAN-aware bridge would briefly get PBFID 1 and learn in
+		 * SVL FID 1 until port_vlan_filtering() runs.
+		 */
+		bool br_filtering = br ? br_vlan_enabled(br) :
+					 dsa_port_is_vlan_filtering(dp);
+		bool enable;
+		int rollback_ret;
+		int ret;
+		u8 fid;
+
+		/* Only bridge number 1 (the only number max_num_bridges
+		 * lets this switch allocate) can use FID 1. Bridge numbers
+		 * are unique system-wide, so at most one bridge is offloaded.
+		 */
+		if (efid > 1)
+			return -EOPNOTSUPP;
+
+		enable = efid && !br_filtering;
+		fid = enable ? RTL8365MB_D_UNAWARE_BRIDGE_FID : 0;
+
+		ret = rtl8365mb_d_pbfid_set(priv, port, enable, fid);
+		if (ret) {
+			rollback_ret = rtl8365mb_d_pbfid_set(priv, port, false, 0);
+			if (rollback_ret)
+				dev_err(priv->dev,
+					"Failed to restore standalone PBFID on port %d: %pe\n",
+					port, ERR_PTR(rollback_ret));
+		}
+
+		return ret;
+	}
+
 	return regmap_update_bits(priv->map, RTL8365MB_PORT_EFID_REG(port),
 				  RTL8365MB_PORT_EFID_MASK(port),
 				  efid << RTL8365MB_PORT_EFID_OFFSET(port));
@@ -2831,18 +3032,39 @@ static int rtl8365mb_port_set_isolation(struct realtek_priv *priv, int port,
 			    mask);
 }
 
+static int rtl8365mb_port_update_isolation(struct realtek_priv *priv, int port,
+					   u32 mask, u32 val)
+{
+	u32 value;
+	int ret;
+
+	ret = regmap_update_bits(priv->map, RTL8365MB_PORT_ISOLATION_REG(port),
+				 mask, val);
+	if (!ret)
+		return 0;
+
+	/* A failed bus transaction may still have reached the chip. Confirm the
+	 * requested state before retrying the idempotent update.
+	 */
+	if (!regmap_read(priv->map, RTL8365MB_PORT_ISOLATION_REG(port), &value) &&
+	    (value & mask) == val)
+		return 0;
+
+	return regmap_update_bits(priv->map,
+				  RTL8365MB_PORT_ISOLATION_REG(port),
+				  mask, val);
+}
+
 static int rtl8365mb_port_add_isolation(struct realtek_priv *priv, int port,
 					u32 mask)
 {
-	return regmap_update_bits(priv->map, RTL8365MB_PORT_ISOLATION_REG(port),
-				  mask, mask);
+	return rtl8365mb_port_update_isolation(priv, port, mask, mask);
 }
 
 static int rtl8365mb_port_remove_isolation(struct realtek_priv *priv, int port,
 					   u32 mask)
 {
-	return regmap_update_bits(priv->map, RTL8365MB_PORT_ISOLATION_REG(port),
-				  mask, 0);
+	return rtl8365mb_port_update_isolation(priv, port, mask, 0);
 }
 
 static int rtl8365mb_mib_counter_read(struct realtek_priv *priv, int port,
@@ -3544,6 +3766,36 @@ static int rtl8365mb_change_tag_protocol(struct dsa_switch *ds,
 	return rtl8365mb_cpu_config(priv);
 }
 
+static int rtl8365mb_d_lut_init(struct realtek_priv *priv)
+{
+	int ret;
+
+	/* Ensure port-based FID is disabled on all ports at startup */
+	ret = regmap_write(priv->map, RTL8365MB_D_PORT_PBFIDEN_REG, 0);
+	if (ret)
+		return ret;
+
+	/* Flood according to the ingress isolation mask when a LUT hit
+	 * resolves to a port outside that mask, rather than dropping.
+	 */
+	ret = regmap_update_bits(priv->map,
+				 RTL8365MB_D_LUT_LOOKUP_HIT_ISO_ACT_REG,
+				 RTL8365MB_D_LUT_LOOKUP_HIT_ISO_ACT,
+				 RTL8365MB_D_LUT_LOOKUP_HIT_ISO_ACT);
+	if (ret)
+		return ret;
+
+	/* Look up multicast by MAC (not DIP) and keep the CAM enabled */
+	ret = regmap_update_bits(priv->map, RTL8365MB_D_LUT_CFG_REG,
+				 RTL8365MB_D_LUT_CFG_IPMC_HASH_MASK |
+				 RTL8365MB_D_LUT_CFG_BCAM_DISABLE_MASK, 0);
+	if (ret)
+		return ret;
+
+	return regmap_write(priv->map, RTL8365MB_D_LUT_CFG2_REG,
+			    RTL8365MB_D_LUT_AGING_DEFAULT);
+}
+
 static int rtl8365mb_switch_init(struct realtek_priv *priv)
 {
 	struct rtl8365mb *mb = priv->chip_data;
@@ -3625,6 +3877,15 @@ static int rtl8365mb_setup(struct dsa_switch *ds)
 		goto out_error;
 	}
 
+	if (rtl8365mb_is_d(priv)) {
+		ret = rtl8365mb_d_lut_init(priv);
+		if (ret) {
+			dev_err(priv->dev, "failed to init LUT: %pe\n",
+				ERR_PTR(ret));
+			goto out_error;
+		}
+	}
+
 	if (mb->sds_supported) {
 		ret = rtl8365mb_sds_raise_rate_limits(priv);
 		if (ret) {
@@ -3728,12 +3989,21 @@ static int rtl8365mb_setup(struct dsa_switch *ds)
 
 	/* Configure user ports */
 	dsa_switch_for_each_port(dp, ds) {
+		u32 iso_mask = upports_mask;
+
 		if (!dsa_port_is_user(dp))
 			continue;
 
-		/* Forward only to the CPU */
-		ret = rtl8365mb_port_set_isolation(priv, dp->index,
-						   upports_mask);
+		if (rtl8365mb_is_d(priv))
+			iso_mask |= BIT(dp->index);
+
+		/* Forward only to the CPU. Family D also sets the port's own
+		 * bit: with the lookup-hit isolation fallback enabled, a LUT
+		 * hit on a port outside the mask is flooded instead of dropped
+		 * (the self bit does not hairpin: a frame is never sent back
+		 * out of its ingress port).
+		 */
+		ret = rtl8365mb_port_set_isolation(priv, dp->index, iso_mask);
 		if (ret)
 			goto out_teardown_irq;
 
@@ -3748,13 +4018,19 @@ static int rtl8365mb_setup(struct dsa_switch *ds)
 	 * DSA ports.
 	 */
 	dsa_switch_for_each_cpu_port(dp, ds) {
+		u32 iso_mask = downports_mask;
+
 		/* Use the first CPU port as trap_port */
 		if (cpu->trap_port == RTL8365MB_MAX_NUM_PORTS)
 			cpu->trap_port = dp->index;
 
-		/* Forward to all user ports */
-		ret = rtl8365mb_port_set_isolation(priv, dp->index,
-						   downports_mask);
+		if (rtl8365mb_is_d(priv))
+			iso_mask |= BIT(dp->index);
+
+		/* Forward to all user ports (and, on family D, to the CPU port
+		 * itself, see the comment for the user ports above).
+		 */
+		ret = rtl8365mb_port_set_isolation(priv, dp->index, iso_mask);
 		if (ret)
 			goto out_teardown_irq;
 	}
@@ -3777,9 +4053,21 @@ static int rtl8365mb_setup(struct dsa_switch *ds)
 		goto out_teardown_irq;
 
 	ds->assisted_learning_on_cpu_port = true;
-	ds->fdb_isolation = true;
-	/* The EFID is 3 bits, but EFID 0 is reserved for standalone ports */
-	ds->max_num_bridges = FIELD_MAX(RTL8365MB_EFID_MASK);
+	if (!rtl8365mb_is_d(priv)) {
+		ds->fdb_isolation = true;
+		/* The EFID is 3 bits, but EFID 0 is reserved for standalone */
+		ds->max_num_bridges = FIELD_MAX(RTL8365MB_EFID_MASK);
+	} else {
+		/* No EFID; FID 0 is used by standalone ports and FID 1 by the
+		 * offloaded VLAN-unaware bridge via port-based FID, so allow
+		 * at most one offloaded bridge. The bridge number it gets is
+		 * what rtl8365mb_port_set_efid() takes as "offloaded" to
+		 * enable port-based FID, so max_num_bridges must not be 0.
+		 * A bridge with another number is rejected in
+		 * rtl8365mb_port_set_efid() and stays software-forwarded.
+		 */
+		ds->max_num_bridges = 1;
+	}
 
 	ds->configure_vlan_while_not_filtering = true;
 
diff --git a/drivers/net/dsa/realtek/rtl8365mb_table.c b/drivers/net/dsa/realtek/rtl8365mb_table.c
index b2b7762..171ec65 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_table.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_table.c
@@ -5,6 +5,7 @@
  */
 
 #include "rtl8365mb_table.h"
+#include "rtl8365mb.h"
 #include <linux/regmap.h>
 
 /* Table access control register */
@@ -16,10 +17,13 @@
 /* Should be one of rtl8365mb_table_l2_method enum members */
 #define   RTL8365MB_TABLE_CTRL_METHOD_MASK	GENMASK(6, 4)
 #define   RTL8365MB_C_TABLE_CTRL_PORT_MASK	GENMASK(11, 8)
+/* Family D: SPA is 3 bits */
+#define   RTL8365MB_D_TABLE_CTRL_PORT_MASK	GENMASK(10, 8)
 
 /* Table access address register */
 #define RTL8365MB_TABLE_ACCESS_ADDR_REG		0x0501
 #define   RTL8365MB_C_TABLE_ADDR_MASK		GENMASK(12, 0)
+#define   RTL8365MB_D_TABLE_ADDR_MASK		GENMASK(11, 0)
 
 /* Table status register */
 #define RTL8365MB_TABLE_STATUS_REG			0x0502
@@ -29,6 +33,8 @@
 #define   RTL8365MB_TABLE_STATUS_HIT_STATUS_MASK	GENMASK(12, 12)
 #define   RTL8365MB_TABLE_STATUS_BUSY_FLAG_MASK		GENMASK(13, 13)
 #define   RTL8365MB_TABLE_STATUS_ADDRESS_EXT_MASK	GENMASK(14, 14)
+/* Family D: the address is bits [11:0], there is no EXT bit */
+#define   RTL8365MB_D_TABLE_STATUS_ADDRESS_MASK		GENMASK(11, 0)
 
 /* Table read/write registers */
 #define RTL8365MB_TABLE_WRITE_BASE			0x0510
@@ -57,6 +63,7 @@ int rtl8365mb_table_query(struct realtek_priv *priv,
 			  enum rtl8365mb_table_l2_method method,
 			  u16 port, u16 *data, size_t size)
 {
+	bool is_d = rtl8365mb_is_d(priv);
 	bool addr_as_input = true;
 	bool write_data = false;
 	int ret = 0;
@@ -91,7 +98,13 @@ int rtl8365mb_table_query(struct realtek_priv *priv,
 		case RTL8365MB_TABLE_L2_METHOD_ADDR_NEXT_MC:
 			break;
 		case RTL8365MB_TABLE_L2_METHOD_ADDR_NEXT_UC_PORT:
-			cmd |= FIELD_PREP(RTL8365MB_C_TABLE_CTRL_PORT_MASK, port);
+			if (is_d) {
+				cmd |= FIELD_PREP(RTL8365MB_D_TABLE_CTRL_PORT_MASK,
+						  port);
+			} else {
+				cmd |= FIELD_PREP(RTL8365MB_C_TABLE_CTRL_PORT_MASK,
+						  port);
+			}
 			break;
 		default:
 			return -EINVAL;
@@ -146,8 +159,9 @@ int rtl8365mb_table_query(struct realtek_priv *priv,
 	if (addr_as_input) {
 		ret = regmap_write(priv->map_nolock,
 				   RTL8365MB_TABLE_ACCESS_ADDR_REG,
-				   FIELD_PREP(RTL8365MB_C_TABLE_ADDR_MASK,
-					      *addr));
+				   is_d ?
+				   FIELD_PREP(RTL8365MB_D_TABLE_ADDR_MASK, *addr) :
+				   FIELD_PREP(RTL8365MB_C_TABLE_ADDR_MASK, *addr));
 		if (ret)
 			goto out;
 	}
@@ -177,13 +191,23 @@ int rtl8365mb_table_query(struct realtek_priv *priv,
 		}
 
 		/* If so, extract the address */
-		*addr = 0;
-		*addr |= FIELD_GET(RTL8365MB_TABLE_STATUS_ADDRESS_MASK, val);
-		*addr |= FIELD_GET(RTL8365MB_TABLE_STATUS_ADDRESS_EXT_MASK, val)
-			 << 11;
-		/* only set if it is a L3 address */
-		*addr |= FIELD_GET(RTL8365MB_TABLE_STATUS_ADDR_TYPE_MASK, val)
-			 << 12;
+		if (is_d) {
+			/* Bit 11 is "TYPE" in the register map, but the entry
+			 * index (2048 hash + 64 CAM) needs 12 bits; the vendor
+			 * code reads [11:0] as well.
+			 */
+			*addr = FIELD_GET(RTL8365MB_D_TABLE_STATUS_ADDRESS_MASK,
+					  val);
+		} else {
+			*addr = 0;
+			*addr |= FIELD_GET(RTL8365MB_TABLE_STATUS_ADDRESS_MASK,
+					   val);
+			*addr |= FIELD_GET(RTL8365MB_TABLE_STATUS_ADDRESS_EXT_MASK,
+					   val) << 11;
+			/* only set if it is a L3 address */
+			*addr |= FIELD_GET(RTL8365MB_TABLE_STATUS_ADDR_TYPE_MASK,
+					   val) << 12;
+		}
 	}
 
 	/* Finally, get the table entry if we were reading */
diff --git a/drivers/net/dsa/realtek/rtl83xx.c b/drivers/net/dsa/realtek/rtl83xx.c
index c9ffcfc..3f303ec 100644
--- a/drivers/net/dsa/realtek/rtl83xx.c
+++ b/drivers/net/dsa/realtek/rtl83xx.c
@@ -379,7 +379,8 @@ void rtl83xx_reset_deassert(struct realtek_priv *priv)
  * @extack: netlink extended ack for reporting errors
  *
  * This function handles joining a port to a bridge. It updates the port
- * isolation masks and EFID.
+ * isolation masks and EFID. Chips without an EFID (RTL8367S-VB) use the
+ * port_set_efid() hook to set up port-based FID instead.
  *
  * Context: Can sleep.
  * Return: 0 on success, negative value for failure.
@@ -392,6 +393,7 @@ int rtl83xx_port_bridge_join(struct dsa_switch *ds, int port,
 	struct realtek_priv *priv = ds->priv;
 	struct dsa_port *dp;
 	u32 mask = 0;
+	int rollback_ret;
 	int ret;
 
 	if (!priv->ops->port_add_isolation)
@@ -411,11 +413,13 @@ int rtl83xx_port_bridge_join(struct dsa_switch *ds, int port,
 		if (!dsa_port_offloads_bridge(dp, &bridge))
 			continue;
 
+		/* Track the current port before writing because an error does not
+		 * guarantee that the update did not reach the chip.
+		 */
+		mask |= BIT(dp->index);
 		ret = priv->ops->port_add_isolation(priv, dp->index, BIT(port));
 		if (ret)
 			goto undo_isolation;
-
-		mask |= BIT(dp->index);
 	}
 
 	/* If we support cascade switches, it should also include the
@@ -425,35 +429,63 @@ int rtl83xx_port_bridge_join(struct dsa_switch *ds, int port,
 	/* Add those ports to the isolation group of this port */
 	ret = priv->ops->port_add_isolation(priv, port, mask);
 	if (ret)
-		goto undo_isolation;
+		goto undo_self_isolation;
 
-	/* Use the bridge number as the EFID for this port */
+	/* Use the bridge number as the EFID for this port. Chips without an
+	 * EFID (RTL8367S-VB) set up port-based FID in this hook instead and
+	 * reject bridge numbers other than 1 with -EOPNOTSUPP.
+	 */
 	if (priv->ops->port_set_efid) {
 		ret = priv->ops->port_set_efid(priv, port, bridge.num);
-		if (ret)
+		/* -EOPNOTSUPP rejects the bridge before anything is written */
+		if (ret == -EOPNOTSUPP)
 			goto undo_self_isolation;
+		if (ret)
+			goto undo_efid;
 	}
 
 	if (priv->ops->port_set_learning) {
 		ret = priv->ops->port_set_learning(priv, port, true);
 		if (ret)
-			goto undo_efid;
+			goto undo_learning;
 	}
 
 	return 0;
 
+undo_learning:
+	rollback_ret = priv->ops->port_set_learning(priv, port, false);
+	if (rollback_ret)
+		dev_err(priv->dev,
+			"failed to restore learning on port %d: %pe\n",
+			port, ERR_PTR(rollback_ret));
+
 undo_efid:
-	if (priv->ops->port_set_efid)
-		priv->ops->port_set_efid(priv, port, 0);
+	if (priv->ops->port_set_efid) {
+		rollback_ret = priv->ops->port_set_efid(priv, port, 0);
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"failed to restore FID on port %d: %pe\n",
+				port, ERR_PTR(rollback_ret));
+	}
 
 undo_self_isolation:
-	priv->ops->port_remove_isolation(priv, port, mask);
+	rollback_ret = priv->ops->port_remove_isolation(priv, port, mask);
+	if (rollback_ret)
+		dev_err(priv->dev,
+			"failed to restore isolation on port %d: %pe\n",
+			port, ERR_PTR(rollback_ret));
 
 undo_isolation:
 	dsa_switch_for_each_port(dp, ds) {
-		if (mask & BIT(dp->index))
-			priv->ops->port_remove_isolation(priv, dp->index,
-							 BIT(port));
+		if (!(mask & BIT(dp->index)))
+			continue;
+
+		rollback_ret = priv->ops->port_remove_isolation(priv, dp->index,
+									 BIT(port));
+		if (rollback_ret)
+			dev_err(priv->dev,
+				"failed to restore isolation on port %d: %pe\n",
+				dp->index, ERR_PTR(rollback_ret));
 	}
 
 	return ret;
@@ -467,7 +499,8 @@ EXPORT_SYMBOL_NS_GPL(rtl83xx_port_bridge_join, "REALTEK_DSA");
  * @bridge: bridge being left
  *
  * This function handles removing a port from a bridge. It updates the port
- * isolation masks and EFID.
+ * isolation masks and EFID. Chips without an EFID (RTL8367S-VB) clear
+ * the port-based FID through the port_set_efid() hook instead.
  *
  * Context: Can sleep.
  * Return: nothing
@@ -526,7 +559,9 @@ void rtl83xx_port_bridge_leave(struct dsa_switch *ds, int port,
 			"failed to remove isolation mask from port %d: %pe\n",
 			port, ERR_PTR(ret));
 
-	/* Revert to the default EFID 0 for standalone mode */
+	/* Revert to the default EFID 0 for standalone mode. Chips without an
+	 * EFID (RTL8367S-VB) clear the port-based FID instead.
+	 */
 	if (priv->ops->port_set_efid) {
 		ret = priv->ops->port_set_efid(priv, port, 0);
 		if (ret)
@@ -627,7 +662,8 @@ int rtl83xx_port_fdb_add(struct dsa_switch *ds, int port,
 
 	/* Bridge ports use bridge.num as EFID, while standalone ports use
 	 * EFID 0. FDB entries for the CPU port follow the bridge EFID due
-	 * to assisted learning.
+	 * to assisted learning. Chips without an EFID in their L2 table
+	 * (RTL8367S-VB) ignore it in l2_add_uc().
 	 */
 	efid = db.type == DSA_DB_BRIDGE ? db.bridge.num : 0;
 
@@ -679,6 +715,8 @@ int rtl83xx_port_fdb_del(struct dsa_switch *ds, int port,
 	/*
 	 * DSA_DB_BRIDGE ports use bridge number [1..N] as EFID, while
 	 * DSA_DB_PORT use the default EFID (0), not used by any bridge.
+	 * Chips without an EFID in their L2 table (RTL8367S-VB) ignore it in
+	 * l2_del_uc().
 	 */
 	efid = db.type == DSA_DB_BRIDGE ? db.bridge.num : 0;
 
--
2.53.0

