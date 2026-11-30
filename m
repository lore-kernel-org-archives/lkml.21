Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069852;
	b=OYdBza/zHdOSHF7LmxzF9dUt3Ol5vEfHtJUU1ajlYYdEOiNMSWsZROdpyyo1JaBIyyOp
	 IchFaE0/k1eLyqdnjp5mMElRcWquHXo8vgYh+Wld6zChA9vDjracUc/77SzXN5PWEu97G
	 d18JTRWSraFRZcVqL9AToGuTvH7vHA40jbvY2pVA87imFCv/CskzuDoH97I9xJKRG82u/
	 /TsiJ9bA62T2/Rr0WxOl4vX/9eWFemV94ITb5znvyhHkfOyUQ49gRq7SRR/OjimuRAZIN
	 nlmJMYIbnc+d0OZT7y3f+afDks4WMNqi7z0n2LYlPWMJV8tTc1f6D+3eCN4OZ44Dgiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069852;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ra81MRJZXKAesUSKbbAuVuGzJDftK1H2ZVWlWejo3HI=;
	b=Jv+keRMy7cTHgq7sPLzz6s9+jZfGUHoZqrjwWUki0WeF2PofGMAgnHDPrWYEcw+Q4BQA
	 VxAAmWMAkFGzxIpsYEcsIxsxSMB9YtgurWpN+SiKHLjmO96RiKFVSwLBrA6IP6n33HTz5
	 3iwBLnMJyJFg7catNYZ52PTuUATUAGMu5dK/x6qEHCWjMdJhg7CJIvWAhdkNeBrFqRVPo
	 lqmoUSa/lnfWfL16q0FTTb7H/CJ8yotyKpuzOydEnWIrESEEVrCL6HHHat+Nw84+3zQhQ
	 2zstp+/EYpmeoOOwhdnWchhIl/3xSQi59UjF3B0Xhwfw5QrjD0r6DlkllNwqWKDYnYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=f3soYcju;
	arc=none smtp.remote-ip=66.163.186.205
Received: from sonic310-24.consmr.mail.ne1.yahoo.com (sonic310-24.consmr.mail.ne1.yahoo.com [66.163.186.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23B67606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23B67606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=f3soYcju
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069851; bh=ra81MRJZXKAesUSKbbAuVuGzJDftK1H2ZVWlWejo3HI=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=f3soYcju2jxNCs5sxlPb5ahs4GI0XN5oTLU+kOzGCHm/QyiJ+cPCj03Jwr7jRoSoCafkcjP6VG4/2he4DylxStTdveEvjou0hxNjW3MX5kfub2RwlYjaf2E1Wur6wlB1cGmwtfXF8HxUQseYTKCDeF20HFkrZaXD/KzWrjoxjtUC8DIkigIFDUg8TrnDID9O6l85du70BEJpxTgwrbsA3yRJdgje9R0x4eF8kRgZqct86izfqGIaGHYfhMeWbUlMyYoQRYyDc2dvQfTE027X8cgJ21NaFAv5H+McTGdTamgNQrwIk/ujjENq+HrRInqf2q/wSi+kNdfdcX1NQQk8IQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069851; bh=RNnznFJwJrPUjN46qyhRIegnT4MBBLvAjalNzpbmj21=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=m5vHCr8PdNHWylHJA0f4ytKsauNp/KJzDFn+otFuYydws+K/t1/z9r6TDgP2uhdcoknbvvJrzmH1duqi2A4QkbVbp9dwE1sgRxIlWcRQ0O5PdyB4pUAYK40Kw6E3/yTLwxzdXX0DHqJXq5+GGzbQ1jY9LEzBxqmKrNebGeOD2hYAADJlitaKatmf6GdabT3QtPxKRSO3tD5VSeX+YwbtlXEDkM2dV1STzAsSbKBQO+goILc6Kdh5ZopjzJCM3RegmY1jd0HBycF4I2TgIIq8GELTPoRb4MrXuZlWndXCs0eXITtLfn9w+ssxeTJlyYLqv3shWdGheGJNYQsM1FT9AA==
X-YMail-OSG: QQkrL5MVM1nYHvqrpIJp1X9fnOeDblTSUyxKEysGE5gizfCQnOtqM0UjopS3rnX
 IOsMHjuQILrGiHyHDxi8uX.OseiW9u6GjOtnenBRzCfcdaHlmKiCuUg9sc1YICwt59aKOmKvTlO4
 PpGFq7JfR6GdiHTrkO6APw0qTCKqdpHeZekG6dpzW6n_BOCnmMMF4BwQcb79mvGt7kHya7NE8Asj
 WwOyQBlrY22sVPiakSWN3ws2VLOghEjXB5SmwZJiAIVngKkBqTxxiqQYbLXp8IDQ6Andm3YOIXPB
 USR..OzsVmargQwIWviE7HdTdNDNmN2RKlYqhW95cUnyjoVMmcQIfni1brixfqeQsagBi.8AFL_p
 hL90o4ZRJbJ18eM7J8RB3p1n8p0RMJh7NlFmvJcg.KTTfgOb.thjUH55QzeQP_QkEAA.8eLZurWH
 4lYKW0_CshDDz4qqHV6PTXSLEvnsdJvAHLFH0.RkBIdrBt8UT_U7dSl9jsBZ2L3mhpqT5.bLE6K8
 6IviF0lkevaljBPYVsIp5fLnC688LHMuu6OJIcWNedqSNE.EY2WNp4rHvC5LBENboZV1NVNVbwOB
 r_LEbZyphsReEmSeUx.a7zeMmDtbzH_8iKVgQuC4ISak7Bs49W27vGQZsgluDwEpc69BRIPKfOwV
 YnmOWNhgdWwg3jHBiUTt6l_Pe568x4Rxoxrr6dV9adbCGO.fvK1pT.lkxn1d8XfHsEqoVbKf9pXF
 kJ9bzhzDfUCYZksSqM5P3Ce2rJusODqUUXXehg06WOyTPCxW6XvyK62g__xMQ7j5F9DucyN.P78E
 MduspZ7rI9kvkQh2xrH9NFOijivrl66OVfq6xZhgquCwUdi1dnqQzmBIfxJEFJvYNe0qOC.Ja7WX
 nldMFluMg8_QF9xC_t8m6KbuYMQ2JuYECuWgXBkLE4V8HXu_hrNAb3oGBEcdkB5ckg0J_g9jpkB3
 srqhK4WGX90X1VhKOsD769_eSJeRggli9NMtdtOG2x3RiIlidZrIV5WHvP8G3tvMfZnoyAH1Gigh
 YEUH6hj0wOoULtP0fITcI7CjwvfTBNBoRW4SnDeZcFrSfTz.Jj2kVdbAWX9d0Tb8YAvmvCUQ_0UZ
 Cj.XMYBfrE4c_G_Jk7qMsqADR3jUD9yar9NfQqNDc.2pzCQtU2VPaXWJiaZlkf.Hm305nDocJiIN
 6WaHk0gIekw.WKZ5wOeNhOkc2btEQwG8pe528ZHC6Tq.iPKNmDD8nM8i1uxsoxQACCJgLK7aa0J.
 bI1bt6seXF51zwufQmDeuUzP2.X_49Unr3Yw4AXhc2IWVY43zJOodnoh.KRs8ArE.55tt4R5VY2T
 DnCuMP3Yg7z47N6adY5uofqEO2Jb8zWP61CL17DkLCxgAXZ.Rqrv2ZIuudICyR5hOdPUaazWwop_
 MkO9UZY70NbgQ0I_dIgKeB3AWI0hjX9k3pC41ehnnU0TBb2r9csXarKDJpvHdGZkVsBjiPMQptUl
 fM6GmlcdG7lebNQFO5IMxxWhCQY1tH8LfiZl2W2GwjJ0AZVNh_82tXKMN.gVeLPAWywls2_11hSX
 oOWHUSj2hgd7oYfT6iX48qOe6mwGgvCpwl.h.jLI.eo9fXYpUGyYhWnEtUMCqyw8phf_uf6FNIzW
 jW9aFP5j8A8AB4c8gNXaV257CFHtTyPtKutm0pg3eIYU8u1pxcSR5w2Wq3QXY2HwN6nkv7AxLncr
 1YpoXwMcnTXjgN7iNjCsWhBohYusP4.hBiyLDc8RX04CL9pP0fHk6v6UDY2Qb3MylIAeNo5e9rZ8
 7V57s1lPANFMZlRNvylS5RdsZP6klqPH51M8gsWvdmaP3p7hmZ2xkGGgqjHVNnKJsEHW7L55iCkw
 GiCwvjFFJKe65c3gU.wGSzyO1tKhNMEIdKi9sqo34NNT1mbl7BtyVWR8C.bVI8vJ_60VmSGh6xC.
 kocPo3pR9b9cMSafPLZYBY6KuxEnja5K2CVE9qtNPgWXoaXJ1Byic3Dvr69Fwb1TI_Ie7IV9yOij
 ZU.uERE1nfhI71D39tZc6384i9yizWTEWwftS3DQKKgStYGJXws_ePAmZN30QXB56AVLGkUfna.r
 B8pjAaulequhtpQJWur5IWiW6MS5oRPNNMp2zc93IHgzmWBs1Ch1O3QZWMREsbTRx_3L8TYLY5IN
 ggva0l160om_pPBMkzAdS0BOAjbOT7q0cO18i_awdShLsz4l20XVUlLyAAbDBoNNIsod9yKJg1j4
 0OpqFISiL1M.NZN.smFF71EDWZzmWs1hC0lE5c3FxMZ3ohBq3cZ65_0qEIWn.PSathTvvN0bYI08
 67c22YeuPlXKR6x28oRXmmHOuOfpXmHItw11ajYC6iDp42gMb
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 976dacfb-5ef6-4e00-89ea-5d912aa9dc25
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 20:17:31 +0000
Received: by hermes--production-ir2-7c4859dc89-526xz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 9cb93e42965d4dceca899cf80f6b916d;
          Mon, 30 Nov 2026 20:17:25 +0000 (UTC)
Message-ID: <cbfb54f9-9874-4280-a79b-34c3cab4da46@yahoo.com>
Date: Mon, 30 Nov 2026 21:17:22 +0100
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
Subject: [PATCH net-next v17 14/15] net: dsa: realtek: rtl8365mb: use PCP
 numbering on family D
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

Family C has separate per-port registers for the 802.1p PCP given to
untagged frames (0x0851-0x0852) and for the port's default internal
priority (0x0877-0x0878). The shared QoS layer hands the backend internal
priorities that are 802.1Q traffic types (Best Effort is 1, Background is
0) and writes the untagged PCP separately.

Family D has no 0x0851-0x0852 registers: its per-port PVID register at
0x0700 + port holds only the 12-bit VID, and
dal_rtl8367d_vlan_portPvid_set() rejects any priority != 0. On an
RTL8367S-VB the PCP of a newly inserted 802.1Q tag follows the frame's
internal priority, so writing the traffic type as is made untagged
frames leave an egress-tagged port with PCP 1 (Background) instead of
PCP 0 (Best Effort).

The vendor API numbers family D internal priorities like PCP values:
dal_rtl8367d_qos_init() maps each PCP to the same internal priority, sets
the port priority to 0 and leaves 1p remarking disabled at reset. Do the
same for the PCP mapping and port priority, relying on the hardware
default for remarking. On family D, convert between traffic types and the
chip's numbering at the register boundary: for the port priority, the
PCP-to-priority and DSCP-to-priority tables, and the priority-to-queue
table. The PCP of a newly inserted tag then matches the traffic type
whichever source classified the frame, and each traffic type still lands
in the same queue as before.

Add the family D implementations of the qos_iprio_to_hw and
qos_hw_to_iprio hooks introduced by the previous patch. Make the
qos_set_untag_pcp hook optional and leave it unset on family D, which
cannot assign a configurable PCP to untagged ingress frames. Use the
absence of that capability to reject PCP trust, while keeping port-based
default priority and DSCP trust supported. The family D hooks are wired
up by the patch that adds the first family D chip, so this patch changes
no behaviour yet.

Gustavo Foletto Mora, who reported the issue, confirmed on a TP-Link
EX511 v2 with the baseline QoS configuration (no CONFIG_DCB) that
untagged frames leave tagged with PCP 0, tagged frames keep their PCP,
and the QoS registers read back in PCP numbering. Neither the rejection
of PCP trust nor DSCP trust was exercised on hardware, as both need
CONFIG_DCB.

Reported-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Closes: https://github.com/openwrt/openwrt/pull/19644#issuecomment-7067296792
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/realtek.h       |  7 ++--
 drivers/net/dsa/realtek/rtl8365mb.h     |  3 ++
 drivers/net/dsa/realtek/rtl8365mb_qos.c | 56 +++++++++++++++++++------
 drivers/net/dsa/realtek/rtl8365mb_qos.h |  2 +
 drivers/net/dsa/realtek/rtl83xx-qos.c   |  2 +-
 5 files changed, 53 insertions(+), 17 deletions(-)

diff --git a/drivers/net/dsa/realtek/realtek.h b/drivers/net/dsa/realtek/realtek.h
index cee8e65..3dadc47 100644
--- a/drivers/net/dsa/realtek/realtek.h
+++ b/drivers/net/dsa/realtek/realtek.h
@@ -185,9 +185,10 @@ struct realtek_ops {
 	 * priority. A *_prio getter returns an iprio or a negative errno.
 	 */
 	int	(*qos_get_port_prio)(struct realtek_priv *priv, int port);
-	/* Set the priority of @port to @iprio, and make @untag_pcp the PCP
-	 * given to untagged frames on @port. @untag_pcp is an 802.1p
-	 * priority, not an iprio.
+	/* Set the priority of @port to @iprio. Where supported, also make
+	 * @untag_pcp the PCP given to untagged frames on @port. Hardware without
+	 * a separately configurable untagged PCP must reject PCP trust.
+	 * @untag_pcp is an 802.1p priority, not an iprio.
 	 */
 	int	(*qos_set_port_prio)(struct realtek_priv *priv, int port,
 				     u8 iprio, u8 untag_pcp);
diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 7fb1a46..4ebc46d 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -61,6 +61,9 @@ struct rtl8365mb_family_info {
 	void (*l2_mc_to_data)(const struct rtl8365mb_l2_mc *mc, u16 *data);
 	int (*qos_iprio_to_hw)(u8 iprio);
 	int (*qos_hw_to_iprio)(u8 hw);
+	/* Optional. A NULL callback means that the family cannot assign a
+	 * configurable PCP to untagged ingress frames.
+	 */
 	int (*qos_set_untag_pcp)(struct realtek_priv *priv, int port,
 				 u8 untag_pcp);
 };
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.c b/drivers/net/dsa/realtek/rtl8365mb_qos.c
index d422955..a525fab 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.c
@@ -22,8 +22,11 @@
 #include "rtl8365mb_qos.h"
 
 /* The shared rtl83xx-qos.c layer hands this backend internal priorities
- * that are 802.1Q traffic types. The chip's own priority is derived from
- * them through the qos_* hooks of struct rtl8365mb_family_info.
+ * that are 802.1Q traffic types, one per traffic type. Family C stores them
+ * as they are. Family D numbers its internal priorities like PCP values, as
+ * its vendor API does, and takes the PCP of a newly inserted 802.1Q tag from
+ * the internal priority, so it converts them at the register boundary
+ * through the qos_* hooks of struct rtl8365mb_family_info.
  */
 static_assert(RTL8365MB_NUM_INTERNAL_PRIOS == IEEE8021Q_TT_MAX);
 
@@ -63,11 +66,11 @@ static_assert(RTL8365MB_QOS_PORT_QMAP_SEL_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 
 static_assert(RTL8365MB_QOS_QMAP_DEFAULT < RTL8365MB_QOS_NUM_QMAPS);
 
-/* 802.1p (PCP) -> internal priority remap */
+/* 802.1p (PCP) -> hardware priority remap */
 #define RTL8365MB_QOS_1Q_REMAP_REG(_pcp) \
 	(0x0865 + (_pcp) / RTL8365MB_QOS_SELS_PER_REG)
 
-/* PCP given to untagged frames, one 3-bit field per port */
+/* PCP given to untagged frames, one 3-bit field per port (family C only) */
 #define RTL8365MB_QOS_PORT_UNTAG_PCP_REG(_p) \
 	(0x0851 + (_p) / RTL8365MB_QOS_SELS_PER_REG)
 
@@ -83,7 +86,7 @@ static_assert(RTL8365MB_QOS_PORT_UNTAG_PCP_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 static_assert(RTL8365MB_QOS_PORT_PRI_REG(RTL8365MB_QOS_MAX_PORTS - 1) <=
 	      0x0878);
 
-/* DSCP -> internal priority, one table for the whole chip */
+/* DSCP -> hardware priority, one table for the whole chip */
 #define RTL8365MB_QOS_DSCP_PRI_REG(_d) \
 	(0x0867 + (_d) / RTL8365MB_QOS_SELS_PER_REG)
 
@@ -152,8 +155,9 @@ static const u8 rtl8365mb_qos_apptrust_src[] = {
 	[RTL83XX_APPTRUST_PCP]	= RTL8365MB_QOS_PRIDEC_1Q,
 };
 
-/* The 1Q source also classifies untagged frames, by the PCP given to untagged
- * frames. Ranked above DSCP, it would hide DSCP from untagged IP frames.
+/* On family C the 1Q source also classifies untagged frames by their configured
+ * PCP. Ranked above DSCP, it would hide DSCP from untagged IP frames. Family D
+ * has no configurable untagged PCP and rejects PCP trust.
  */
 static_assert(RTL83XX_APPTRUST_DSCP < RTL83XX_APPTRUST_PCP);
 
@@ -240,6 +244,17 @@ int rtl8365mb_c_qos_set_untag_pcp(struct realtek_priv *priv, int port,
 						 untag_pcp);
 }
 
+/* Family D numbers its internal priorities like PCP values */
+int rtl8365mb_d_qos_iprio_to_hw(u8 iprio)
+{
+	return ieee8021q_tt_to_pcp(iprio);
+}
+
+int rtl8365mb_d_qos_hw_to_iprio(u8 hw)
+{
+	return ieee8021q_pcp_to_tt(hw);
+}
+
 /* Convert an internal priority (an 802.1Q traffic type) to the value the
  * chip uses. Return the value or a negative errno.
  */
@@ -270,10 +285,13 @@ int rtl8365mb_qos_get_port_prio(struct realtek_priv *priv, int port)
 int rtl8365mb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 				u8 untag_pcp)
 {
+	const struct rtl8365mb_family_info *fi;
 	u32 reg = RTL8365MB_QOS_PORT_PRI_REG(port);
 	u32 mask = rtl8365mb_qos_sel_mask(port);
 	int hw, ret;
 
+	fi = rtl8365mb_get_family_info(priv);
+
 	ret = rtl8365mb_qos_check_port(priv, port);
 	if (ret)
 		return ret;
@@ -282,10 +300,11 @@ int rtl8365mb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 	if (hw < 0)
 		return hw;
 
-	ret = rtl8365mb_get_family_info(priv)->qos_set_untag_pcp(priv, port,
-								 untag_pcp);
-	if (ret)
-		return ret;
+	if (fi->qos_set_untag_pcp) {
+		ret = fi->qos_set_untag_pcp(priv, port, untag_pcp);
+		if (ret)
+			return ret;
+	}
 
 	return rtl8365mb_qos_regmap_update_field(priv, reg, mask, hw);
 }
@@ -369,8 +388,8 @@ int rtl8365mb_qos_qmap_init(struct realtek_priv *priv)
 	struct dsa_port *dp;
 	int hw_prio, ret;
 
-	/* The table is indexed by the chip's priority, not by the traffic
-	 * type.
+	/* The table is indexed by the chip's priority, which is the traffic
+	 * type on family C and the PCP on family D.
 	 */
 	for (hw_prio = 0; hw_prio < RTL8365MB_NUM_INTERNAL_PRIOS; hw_prio++) {
 		int tt = rtl8365mb_qos_hw_to_iprio(priv, hw_prio);
@@ -523,6 +542,7 @@ static int rtl8365mb_qos_apptrust_check_shared(struct realtek_priv *priv,
 int rtl8365mb_qos_set_apptrust(struct realtek_priv *priv, int port,
 			       const bool *trust, unsigned int n)
 {
+	const struct rtl8365mb_family_info *fi;
 	u32 reg = RTL8365MB_QOS_APPTRUST_REG(rtl8365mb_qos_apptrust_src[0]);
 	u32 mask = 0, val = 0;
 	bool any = false;
@@ -531,10 +551,20 @@ int rtl8365mb_qos_set_apptrust(struct realtek_priv *priv, int port,
 	if (n != ARRAY_SIZE(rtl8365mb_qos_apptrust_src))
 		return -EINVAL;
 
+	fi = rtl8365mb_get_family_info(priv);
+
 	ret = rtl8365mb_qos_check_port(priv, port);
 	if (ret)
 		return ret;
 
+	/* Without a configurable PCP for untagged frames, the switch cannot
+	 * assign the requested PCP before 802.1Q priority classification.
+	 */
+	if (!fi->qos_set_untag_pcp && trust[RTL83XX_APPTRUST_PCP]) {
+		dev_err(priv->dev, "PCP apptrust is not supported on this chip\n");
+		return -EOPNOTSUPP;
+	}
+
 	for (i = 0; i < n; i++)
 		any |= trust[i];
 
diff --git a/drivers/net/dsa/realtek/rtl8365mb_qos.h b/drivers/net/dsa/realtek/rtl8365mb_qos.h
index 70c50ab..70608fa 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_qos.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_qos.h
@@ -35,5 +35,7 @@ int rtl8365mb_c_qos_iprio_to_hw(u8 iprio);
 int rtl8365mb_c_qos_hw_to_iprio(u8 hw);
 int rtl8365mb_c_qos_set_untag_pcp(struct realtek_priv *priv, int port,
 				  u8 untag_pcp);
+int rtl8365mb_d_qos_iprio_to_hw(u8 iprio);
+int rtl8365mb_d_qos_hw_to_iprio(u8 hw);
 
 #endif /* _REALTEK_RTL8365MB_QOS_H */
diff --git a/drivers/net/dsa/realtek/rtl83xx-qos.c b/drivers/net/dsa/realtek/rtl83xx-qos.c
index f294222..9454a5d 100644
--- a/drivers/net/dsa/realtek/rtl83xx-qos.c
+++ b/drivers/net/dsa/realtek/rtl83xx-qos.c
@@ -196,7 +196,7 @@ int rtl83xx_port_set_apptrust(struct dsa_switch *ds, int port, const u8 *sel,
 
 		if (slot < 0 || slot <= prev) {
 			dev_err(priv->dev,
-				"unsupported apptrust order; supported: dscp, pcp, dscp pcp\n");
+				"unsupported apptrust order; dscp must precede pcp\n");
 			return -EOPNOTSUPP;
 		}
 
--
2.53.0

