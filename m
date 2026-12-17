Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.190.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524725;
	b=crAEN/j78k3DXTTZLSKxPZl280u6w2jLoS57UuJrNwQO3Pg2E89A9ytJIiRAmERDKo5N
	 YjG49N/fZ9fDqF1P9XI2z1FuJO/f8/9u9eo1BTHYw3VBUQzxhfTPv502x7g6oJQ3IeLxC
	 23vf+oCWYMt7E0VnnPvdA1WGbFvADWNSNpIZCkte4DzxTSS5of2BA7RuuUmFeaAH46Up2
	 k9T6ALkqwyONjAZo04J8xcj7zoQiAP+t5/ySJp7eYGP32+17akcbCqEFrZEJXzyjqZIWn
	 SgzwJMV8ISzqsprP7NGI2ciPWJEhg4FvGcASE3RrNpC64IrFK6qgAEk6paSCgkPvu0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524725;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=0EVVSXqQPL7lNxZq5Boagc+ko4UdDeDY9Wcz5k1lDD8=;
	b=K2r8/RkzXENbgmMQzeZO4sj4SVGpmti9CWUEgqQ0hHj3prTdcPMLSJ5yY+QJLWv2dh7K
	 JTlxR6T6KsauzdBtOpWWrwiwjBoJCfTSpV73+jHQrpG87wv5j2wekA7spPEBZ6yYWoAWA
	 c/hkvLogBm6suNubYv8mPTPY/odc7x2Tm/HUAblZZFH5i8Irylz4KQ6PtiyiYYIHeQkTl
	 UZNtUSWtQCWGWAsts7NstUlc1DdiyX1i06yQjJKs9bSMXS7Qo1uMEvQB4Iu46fqQgou23
	 geirEPyWz+7khWd2mNASOa524NrMjs/T5nkXh8FVUPHtPYFQYC5Ya9mQfGV1ZsoyRCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="QigBxF/9";
	arc=none smtp.remote-ip=66.163.190.32
Received: from sonic307-9.consmr.mail.ne1.yahoo.com (sonic307-9.consmr.mail.ne1.yahoo.com [66.163.190.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C31606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C31606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=QigBxF/9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797524723; bh=0EVVSXqQPL7lNxZq5Boagc+ko4UdDeDY9Wcz5k1lDD8=;
 h=Date:Subject:To:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=QigBxF/9rEC8MFDbq/BA+scsrDlq4u5ytTZrGycga4qvcl1J6gn0AKbRsz60spKZsimZ7mDfiYg
 Y8mDDthhPoav7IBLTACknQxnBjQBdF1djuQ9pbyw/BH+XglExEypxnkdlRXQDRb/xz8zkkGX6wy0H
 Kr0xXbtYpzKiBTb6+0BhYUVj2UmdMhF/6sc+yEJDmgZhLpcoVL0txJrZKmc0h4BnWlluSalG6Ovyd
 iHYtEpiICctuf/JKoFdhc5SJ1BdLNuDATZrclY61PerOPKQeuOfMChO3zaqqnbVoLb9OSR/lya4iP
 KNyHT6a1X2VfyE+ZUpCs+QxfGUWWkckd0jbQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797524723; bh=ib4ljL7vyNye1tYnaQoZlUtC4dD0VTAs+6aTulrvmjF=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=BO2cBINyCOXwmTapgzoQ7Gt8+E9
 CPAgw8jUqfO4ETMJpQH6SYXrNNNetc0yQ8JhMdIE5LGvfDyZhVCHDcpP+ak5ZABtMSubCju+JK8ad
 2tP8Q5O8vw24imJ7u0rbCxuBrNuz4wS0kk/xiHaehSzrf7ZiIgY6wsyj4ygv+EYDf4mj2qlTkRtkW
 PR5XVyVnwyIycRybDEFX+Jw/b3CezVBGjY7w+NwXOfQsbmoJ5XV228yUgDpqoZApEzq/Ig2R7Y8mp
 Orfm6nH4XqkbXO0aLCdXttrFLitEtgtlPHP70VFbhjy6J0bc4t7AfT3wG3/EEMvUuNQ68MU8akCBB
 7XIhczA==
X-YMail-OSG: RdbRZEwVM1kaHbAKqlC.f1o.kTMk_P0iXHNsUIb9m5SyeO4q60KE9pfqpXVvZAf
 WJ0sjH8dPZgI9FSuI7SiwuSqEmcmajSsaL7k5QeGLgxo6bDUUhb0i3ph3F9.HbXn_5Cw.kT8Y04Q
 VTcM2P0ORqis.oQf3roevuROJfZla7UflT1k1IIeGf_e_y1koJ8yprYHjFUeoareIC7vVPGNal_4
 z6IHmPSfXMBHO85VuG.HHWuoy768_AFH7ieCPdg9HYHbkYzW3gfPuwVz5EJYO.kNpmKiLJWrHc.I
 L0I1s3IthIf22uAbqwVDfJYLSaDM4Wm_k8CsXZBMOExGrOnrZSj_qszMQ15MIbxJJ82ZEYFaidV7
 EH2AEtfgQqOEKlf1dyQiU4LZDr.jkPcg0QQ8mBCmYfd.7c71YnK35CQqoFq4v3nSOJhF2tDupOvu
 EYvCwWNuMcxYYyo01ifqxLEylDzVj7ay0x1JcheEhM94nDGTt0CCmBMZb98OL5sTdtJVaz3bHhTV
 IcaKdaTgRoG3tSVNLib9MwBZUM2NMOsFyuDSx_Va1P_LbtPLx3FAh2BGxLWh0lUGuiWCJW.K6rDE
 fO5.3l8P_xq52jxms2pWKKGzUBoywXL_ga8e7t2tfY8Qrhmpf_Goi6bbXFPiMnOpvl6u8aKuS9aW
 WpRFx9BowAroqKh4HydhddRxZGvC5q9YU..QpoqLw4F7Zu3K011rnZgXGHlE6WetHcT8WtiXVTpU
 sGOgjSwD3J0a9oRX952BNEby0J3T9VcxCX37izNRDKWjLAvsMQ3BHkrvY43bv8WcND.m9oTtCgfU
 IckiJAXvlgNWMZNbEKLhDE3C6Vbpt.xGwyD5UnLy0NS7z_FynvKiA5o0FEKF7e7FAjIgsn8fv.Vz
 Noz0UIT7CW1HZqYJf.cBEDpLeP.maojDB7sw_3ssXrAeaPNbvlsVQTh.1rpzP2bh6BU5hTGzmwvN
 p4fh4olWRS11Un9IltIF.H2MA2.GaK6CiZtLKjSHlGTz4r0JaC7Sr2mIHBXEwxITJMaILwFJJRBu
 hw1SrLAr6X8OIqRxtoQtUxJLMoOU8amZkxyAG5Nokzhe5Tpqk1oVR9o6UtL8LCnUtGEihLIHVWaD
 KSRIX8VN5H8lR8_LFiQq7kealBNRRhS6R4RdNBj7fAIVzVn1zUBzMXfYmC6ZnFrG8ykVURIXEpaj
 ebs4KIiMsMI8cJrjOcnlRE0gKzMdRbKvT4wMbWXTe9qDaxG2MpN54b2Mgv2.fsTqL08iJHY8u9dU
 LfC7LsTrxs6gYAnTr7WkszD9E9RS0Vw5YNdJVKcS9Z73HHw4LQgxwt2W9qAB94IH_FwnLzNxRLBR
 hPU8HsZsVcPfXSFgrehly3AB5btvHnng9VU0IAswIA1Kg8XA15yA1.blH__8aQ7Hvp4trRf8GT1j
 79.kP1DWmjYExecRgubgJ2GOArKRaJ9Mtm.MhJ8g3CwYHwsiFRrMexkKIFv1zIOlSwRCTAFn6hKw
 ZUd8QI6IZWEl4xOaOFTExNek2JqWRUfzmWDJSdv5NKo_5IHLylysxvi6dsT4p1XtHtgNe6IWRB.N
 EOeOvqm27uVlyPWwnQqVr86e1CVnFY28NLn8JoUmO11K49bfDkFCqS11oC6fRvEVQhAj_tKrKTuO
 .dMoDiT09ECkZ.nKAvzUnqh0jx8qlTOJ5Q4fNNqTBVXGF.7FtuTmesOVDFhLcHaTGAPkREqvwo6Q
 2f7xlnF4JtSpVFbXpB0NoIu1CoOwrpZXXy1wYev.8_AMICBmC.PdGZPszddj5r9JpR5IYwKnnPlO
 kG5bCQ7JBWroF4CI_kr1_1yklu99E3UXR1VqHNKak0EhXeJWoomGbmM.Oxno27jVC4LN8VOpMDLU
 8oZGoUXxakBtXOfFXH_HxIUze93AmmxqYEMh3quIavy0Jm978hsUisYyu2za4d89AESmyspGkb60
 nWpcjXK3ASrzEEVfEfZf8iYwcKEnHAOKetcYjtXZZmR_Q2Uk2Hx_nWntQvzb6X_csIK64L1QvdF0
 NoBZ1sRSnTZltbZR8OMc7cLLDOa4KTmiwFHYqzIek4F1j9If8Y4IoadCLHr5.vG_NpAnwIZzUQgX
 DMLhrDxCSPbEPRF8pIjmhdKfjE04fTbu1ehCj.qijc6k.YMVUqNx02gNwuoL7AM5byCNCm4Tz12z
 QxGWT0Yr62r376giTbUswcUUlg3t76B9sE63.CjmEFnCcYD0Iy5UI__wOfMf1neTZDJgjScy5bXZ
 Y0dBNV7f7roW0VICr416rRD9zltIHXbhfeW_jdpd7HlHxokk1Ov5_87hGzhuH8mfjSFggTC0TJer
 eigKouJMuaX2h_jHXa.6sFixr.cL6KbnCgH0-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 60fb8523-8df0-4a4c-8eab-8e5979f71d5c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic307.consmr.mail.ne1.yahoo.com with HTTP; Thu, 17 Dec 2026 16:25:23 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 2de3cb0a638b6d65160d1f4fdd9fc192;
          Thu, 17 Dec 2026 16:25:17 +0000 (UTC)
Message-ID: <388b8c0d-8ae4-47fa-badc-6dabff2048d3@yahoo.com>
Date: Thu, 17 Dec 2026 17:25:13 +0100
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
Subject: Re: [PATCH net-next v25 00/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
To: Paolo Abeni <pabeni@redhat.com>, linusw@kernel.org, andrew@lunn.ch,
 olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net,
 edumazet@google.com, linux@armlinux.org.uk, luizluca@gmail.com,
 maxime.chevallier@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com,
 kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com,
 contact@c127.dev, o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53.ref@yahoo.com>
 <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
 <b2e1c364-c5a5-4bc5-aa2f-21b223b5d9fa@redhat.com>
Content-Language: pl
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
In-Reply-To: <b2e1c364-c5a5-4bc5-aa2f-21b223b5d9fa@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/14/2026 12:46 PM, Paolo Abeni wrote:
> On 12/13/26 17:21, Mieczyslaw Nalewaj wrote:
>> This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
>> rtl8365mb driver. The chip belongs to a new "family D" that differs from
>> the existing family C in its VLAN and L2 table layouts, speed/RGMII
>> configuration, SerDes (SDS13) and untagged PCP handling.
[...]

> This grossly violates the netdev policies:
> 
> https://elixir.bootlin.com/linux/v7.4-rc4/source/Documentation/process/maintainer-netdev.rst#L15
> 
> Additionally this series is threaded to some lore-unknown message. That in
> turn has a good chance of breaking the nipa tools.
> 
> I'm setting this series to 'changes requested'. Do not repost before upcoming
> merge window completes.
> 
> Paolo
> 
> 
Hi Paolo,

Even though net-next is not closed yet, I understand that I should wait until the upcoming merge window completes and net-next reopens before posting v26. Please correct me if I am wrong.

For now, I am only sharing the diff of the changes planned for v26 below:

diff -ruN v25/0000-net-dsa-realtek-rtl8365mb-add-support-for-RTL8367S-VB.patch v26/0000-net-dsa-realtek-rtl8365mb-add-support-for-RTL8367S-VB.patch
--- v25/0000-net-dsa-realtek-rtl8365mb-add-support-for-RTL8367S-VB.patch	2026-12-13 17:17:19.252759900 +0100
+++ v26/0000-net-dsa-realtek-rtl8365mb-add-support-for-RTL8367S-VB.patch	2026-12-17 16:25:29.943347000 +0100
@@ -21,16 +21,16 @@
 but do not document its electrical meaning.
 Patch 6 moves the VLAN 4k table accessors behind the family info (no
 functional change).
-Patch 7 adds the VLAN 4k table access and tracks the last successfully
-programmed switch-wide IVL learning mode for family D. It makes L2 flush
-failures visible, rolls the VLAN table back after a failed transition and
-invalidates the cache so the next operation retries both the scan and the
-flush. Ordinary VLAN membership writes also restore the complete old entry
-if a reported write error may have reached the chip. If the IVL refresh
-fails, the previous VLAN egress mode is restored before unwinding the
-frame-filter and transparent-VLAN changes.
-Patch 8 refactors the PVID handling behind the family info (no functional
-change).
+Patch 7 adds the VLAN 4k table access and tracks the last reliably
+programmed switch-wide IVL learning mode separately from a pending L2
+flush. It makes L2 flush failures visible and rolls the VLAN table back
+after a failed transition. A successful rollback keeps the cached table
+state valid and leaves only the L2 flush pending; a rollback read or
+write failure invalidates the cache so a later operation rescans the
+table. Ordinary VLAN membership writes also restore the complete old
+entry if a reported write error may have reached the chip. If the IVL
+refresh fails, the previous VLAN egress mode is restored before
+unwinding the frame-filter and transparent-VLAN changes.
 Patch 9 adds the raw-VID PVID handling for family D, skips redundant
 PVID clears and uses a shared, vlan_lock-protected VLAN helper to verify
 membership before restoring the PVID after a failed deletion. It keeps
@@ -74,10 +74,11 @@
 no intermediate commit exposes a family D chip with incomplete
 handling and the series stays bisectable.
 
-Family C's functional behaviour is unchanged. The L2 table access and
-FDB/MDB code is shared; the family D handling is selected at runtime
-through the family info and rtl8365mb_is_d() (patch 12), and the QoS
-handling through family info hooks only (patches 13 and 14). The
+Family C's successful-path behaviour is unchanged; shared code gains
+improved error recovery and serialized SDS_INDACS access. The L2 table
+access and FDB/MDB code is shared; the family D handling is selected at
+runtime through the family info and rtl8365mb_is_d() (patch 12), and the
+QoS handling through family info hooks only (patches 13 and 14). The
 RTL8367S-VB exposes seven ports, numbered 0-4, 6 and 7, as described by
 port_mask in its chip info (patch 15). On family D, FDB/MDB offload is
 available, but there is no per-bridge EFID.
@@ -173,7 +174,21 @@
 
 Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
 ---
-v25:
+v26:
+  - 7/15: track a pending dynamic L2 flush separately from the validity
+    of the cached IVL_EN table state; keep the table state valid after a
+    successful rollback and invalidate it only if a rollback read or
+    write fails; retry a pending L2 flush without rewriting IVL_EN
+    (Sashiko)
+  - 9/15: reuse rtl8365mb_d_vlan_port_get_pvid() in the family D PVID
+    set and clear paths, and keep the retrieved PVID values as u16;
+    clarify that family D keeps the family C frame-filter sequencing but
+    implements more complete best-effort rollback, and remove the
+    inaccurate kernel-doc comparison (Sashiko)
+  - 14/15: make the shared apptrust diagnostic capability-neutral so it
+    does not imply PCP support on every chip family (Sashiko)
+
+v25: https://lore.kernel.org/netdev/9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com/
   - Resend with a fixed cover letter subject line prefix (PATCH instead
     of [PATCH) so automated review and CI bots (Patchwork/Sashiko) properly
     pick up the series. No code changes since v24.
diff -ruN v25/0007-net-dsa-realtek-rtl8365mb-add-VLAN-4k-IVL-for-family-D.patch v26/0007-net-dsa-realtek-rtl8365mb-add-VLAN-4k-IVL-for-family-D.patch
--- v25/0007-net-dsa-realtek-rtl8365mb-add-VLAN-4k-IVL-for-family-D.patch	2026-12-13 17:18:14.818414800 +0100
+++ v26/0007-net-dsa-realtek-rtl8365mb-add-VLAN-4k-IVL-for-family-D.patch	2026-12-17 16:24:42.613324400 +0100
@@ -13,20 +13,20 @@
 IVL_EN (bit 3, versus bit 14 on family C) follows vlan4k->ivl_en. On
 family D, vlan_4k_ivl records the last successfully programmed
 switch-wide state, and rtl8365mb_vlan_4k_port_set() uses that state for
-new entries. vlan_4k_ivl_valid records whether it is reliable. Family C
-keeps IVL always enabled, as before.
+new entries. vlan_4k_ivl_valid records whether it is reliable, while
+vlan_4k_ivl_flush_pending records that dynamic L2 entries may still use
+the temporary learning key. Family C keeps IVL always enabled, as before.
 
 When a vlan_filtering change flips this switch-wide state,
 rtl8365mb_d_vlan_4k_refresh_ivl() updates IVL_EN across the active 4K
 entries, so existing VLANs, including those programmed before filtering
 was enabled, switch between SVL and IVL immediately. A reliable cached
-state avoids scans that would not change it. Invalidate the state after
-any failed transition, even if the table rollback succeeds, so DSA's error
-restore or the next filtering operation rescans all used VIDs and retries
-the L2 flush. This also removes dynamic entries that may have been learned
-with the temporary IVL/SVL key. If the family D IVL refresh fails, restore
-the previous VLAN egress mode before unwinding the frame-filter and
-transparent-VLAN changes.
+state avoids scans that would not change it. If a failed transition rolls
+the table back successfully, keep the cached table state valid and record
+the L2 flush separately, so a retry can flush dynamic entries without
+rewriting IVL_EN. Invalidate the table state only if a rollback read or
+write fails. If the family D IVL refresh fails, restore the previous VLAN
+egress mode before unwinding the frame-filter and transparent-VLAN changes.
 
 After a successful switch-wide IVL_EN change, flush the dynamically
 learned L2 entries on every user port, so that none learned with the
@@ -123,9 +123,11 @@
 +	 */
 +	DECLARE_BITMAP(vlan_4k_used, VLAN_N_VID);
 +	/* Last switch-wide IVL_EN state programmed successfully on family D,
-+	 * and whether that state is reliable. Protected by vlan_lock.
++	 * whether that table state is reliable and whether dynamic L2 entries
++	 * still need flushing. Protected by vlan_lock.
 +	 */
 +	bool			vlan_4k_ivl_valid;
++	bool			vlan_4k_ivl_flush_pending;
 +	bool			vlan_4k_ivl;
  	/* l2_lock is used to prevent concurrent modifications of L2 table
  	 * entries while another function is reading it. l2_(add,del)_mc
@@ -178,6 +180,7 @@
 +		bitmap_zero(priv->vlan_4k_used, VLAN_N_VID);
 +		priv->vlan_4k_ivl = false;
 +		priv->vlan_4k_ivl_valid = true;
++		priv->vlan_4k_ivl_flush_pending = false;
 +		mutex_unlock(&priv->vlan_lock);
 +	}
 +
@@ -326,6 +329,27 @@
 +	return false;
 +}
 +
++static int rtl8365mb_d_vlan_4k_flush_l2(struct dsa_switch *ds)
++{
++	struct realtek_priv *priv = ds->priv;
++	struct dsa_port *dp;
++	int ret;
++
++	lockdep_assert_held(&priv->vlan_lock);
++
++	dsa_switch_for_each_user_port(dp, ds) {
++		ret = rtl83xx_port_fast_age_checked(ds, dp->index);
++		if (ret) {
++			dev_err(priv->dev,
++				"failed to fast age port %d after IVL_EN update: %pe\n",
++				dp->index, ERR_PTR(ret));
++			return ret;
++		}
++	}
++
++	return 0;
++}
++
 +/* Set IVL_EN of every 4K entry in use to @want_ivl. If the current state is
 + * known, a failed update is rolled back to it. If it is unknown after an
 + * earlier rollback failure, leave it invalid on error so a later call retries
@@ -336,8 +360,8 @@
 +	const struct rtl8365mb_family_info *fi;
 +	struct realtek_priv *priv = ds->priv;
 +	struct rtl8365mb_vlan4k vlan4k;
++	bool rollback_ok = true;
 +	bool can_rollback;
-+	struct dsa_port *dp;
 +	unsigned int failed;
 +	unsigned int vid;
 +	int ret;
@@ -366,34 +390,28 @@
 +		}
 +	}
 +
-+	/* Dynamic entries were learned with the previous IVL/SVL key and must
-+	 * be discarded. Static entries are intentionally kept: their key is
-+	 * derived from the VID, so VID 0 stays in SVL/FID 1 and a non-zero VID
-+	 * stays in IVL.
++	/* Dynamic entries learned with the previous IVL/SVL key must be
++	 * discarded. Static entries are intentionally kept.
 +	 */
-+	dsa_switch_for_each_user_port(dp, ds) {
-+		ret = rtl83xx_port_fast_age_checked(ds, dp->index);
-+		if (ret) {
-+			dev_err(priv->dev,
-+				"failed to fast age port %d after IVL_EN update: %pe\n",
-+				dp->index, ERR_PTR(ret));
-+			failed = VLAN_N_VID;
-+			goto rollback;
-+		}
++	ret = rtl8365mb_d_vlan_4k_flush_l2(ds);
++	if (ret) {
++		failed = VLAN_N_VID;
++		goto rollback;
 +	}
 +
 +	return 0;
 +
 +rollback:
-+	/* Even a successful table rollback cannot rule out dynamic entries
-+	 * learned with the temporary IVL/SVL key. Force the next filtering
-+	 * operation (including DSA's error restore) to rescan the table and
-+	 * retry the L2 flush instead of accepting the cached state.
++	/* A temporary learning key may have been visible even if the table is
++	 * restored successfully. Remember that L2 still needs flushing without
++	 * invalidating an otherwise reliable table state.
 +	 */
-+	priv->vlan_4k_ivl_valid = false;
++	priv->vlan_4k_ivl_flush_pending = true;
 +
-+	if (!can_rollback)
++	if (!can_rollback) {
++		priv->vlan_4k_ivl_valid = false;
 +		return ret;
++	}
 +
 +	/* Best effort: restore IVL_EN on the entries rewritten so far (without
 +	 * flushing L2 entries). IVL_EN is switch-wide, so before the scan
@@ -410,6 +428,7 @@
 +		if (fi->vlan_4k_read(priv, vid, &vlan4k)) {
 +			dev_warn(priv->dev, "VID %u: IVL_EN rollback read failed\n",
 +				 vid);
++			rollback_ok = false;
 +			continue;
 +		}
 +		if (!vlan4k.member || vlan4k.ivl_en != want_ivl)
@@ -418,8 +437,10 @@
 +		if (fi->vlan_4k_write(priv, &vlan4k)) {
 +			dev_warn(priv->dev, "VID %u: IVL_EN rollback failed\n",
 +				 vid);
++			rollback_ok = false;
 +		}
 +	}
++	priv->vlan_4k_ivl_valid = rollback_ok;
 +	return ret;
 +}
 +
@@ -431,14 +452,24 @@
 +	bool want_ivl = rtl8365mb_d_want_ivl(ds, port, filtering);
 +	int ret;
 +
-+	/* Avoid a full scan only when the cached hardware state is reliable. */
-+	if (priv->vlan_4k_ivl_valid && want_ivl == priv->vlan_4k_ivl)
-+		return 0;
++	/* If the table is already in the requested mode, retry only a pending
++	 * dynamic L2 flush. Do not rewrite or roll back IVL_EN in this case.
++	 */
++	if (priv->vlan_4k_ivl_valid && want_ivl == priv->vlan_4k_ivl) {
++		if (!priv->vlan_4k_ivl_flush_pending)
++			return 0;
++
++		ret = rtl8365mb_d_vlan_4k_flush_l2(ds);
++		if (!ret)
++			priv->vlan_4k_ivl_flush_pending = false;
++		return ret;
++	}
 +
 +	ret = rtl8365mb_d_vlan_4k_set_ivl(ds, want_ivl);
 +	if (!ret) {
 +		priv->vlan_4k_ivl = want_ivl;
 +		priv->vlan_4k_ivl_valid = true;
++		priv->vlan_4k_ivl_flush_pending = false;
 +	}
 +
 +	return ret;
diff -ruN v25/0009-net-dsa-realtek-rtl8365mb-use-raw-VID-for-PVID-on-family-D.patch v26/0009-net-dsa-realtek-rtl8365mb-use-raw-VID-for-PVID-on-family-D.patch
--- v25/0009-net-dsa-realtek-rtl8365mb-use-raw-VID-for-PVID-on-family-D.patch	2026-12-13 17:18:14.870869200 +0100
+++ v26/0009-net-dsa-realtek-rtl8365mb-use-raw-VID-for-PVID-on-family-D.patch	2026-12-17 16:24:42.661265000 +0100
@@ -17,10 +17,11 @@
 rtl8365mb_d_vlan_port_get_pvid(), rtl8365mb_d_vlan_port_reset_pvid(),
 rtl8365mb_d_vlan_pvid_port_set() and
 rtl8365mb_d_vlan_pvid_port_clear(), which skip the MC table. They keep the
-family C frame filter handling and rollback on error. The shared code
-reaches them through the vlan_port_get_pvid, vlan_port_reset_pvid,
-vlan_pvid_port_set and vlan_pvid_port_clear pointers in struct
-rtl8365mb_family_info, so it needs no is_d() check.
+family C frame-filter sequencing, while adding more complete best-effort
+rollback on errors. The shared code reaches them through the
+vlan_port_get_pvid, vlan_port_reset_pvid, vlan_pvid_port_set and
+vlan_pvid_port_clear pointers in struct rtl8365mb_family_info, so it needs
+no is_d() check.
 
 Because a transport error may be reported after the new PVID has reached
 the chip, also make a best-effort attempt to restore the previous PVID
@@ -61,7 +62,9 @@
 Use one family D raw-PVID write helper for setup, normal updates and
 rollback, so every path applies the same register mask. Also report a
 rollback failure if port_vlan_add() cannot restore the previous PVID
-after the VLAN 4K membership write fails.
+after the VLAN 4K membership write fails. Reuse the family D PVID getter
+in the set and clear paths instead of open-coding the register read and
+masking, and keep the retrieved PVID values typed as u16.
 
 Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
 Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
 ---
@@ -330,8 +333,7 @@
 + * @extack: netlink extended ACK for error reporting
 + *
 + * Reads back the previous PVID and frame filter first so both can be
-+ * restored if enabling the new PVID fails partway through, matching the
-+ * rollback behavior of the family C implementation.
++ * restored if enabling the new PVID fails partway through.
 + *
 + * Context: Can sleep. Must be called with &priv->vlan_lock held.
 + * Takes and releases &priv->map_lock.
@@ -342,19 +344,17 @@
 +{
 +	enum rtl8365mb_frame_ingress prev_accepted_frame;
 +	struct realtek_priv *priv = ds->priv;
-+	u32 prev_pvid;
++	u16 prev_pvid;
 +	int rollback_ret;
 +	int ret;
 +
 +	lockdep_assert_held(&priv->vlan_lock);
 +
-+	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
-+			  &prev_pvid);
++	ret = rtl8365mb_d_vlan_port_get_pvid(priv, port, &prev_pvid);
 +	if (ret) {
 +		dev_err(priv->dev, "Failed to read current PVID\n");
 +		return ret;
 +	}
-+	prev_pvid &= RTL8365MB_D_VLAN_PVID_CTRL_MASK;
 +
 +	ret = rtl8365mb_vlan_port_get_framefilter(priv, port,
 +						  &prev_accepted_frame);
@@ -423,19 +423,17 @@
 +		RTL8365MB_FRAME_TYPE_ANY_FRAME;
 +	struct realtek_priv *priv = ds->priv;
 +	bool filtering;
-+	u32 cur_pvid;
++	u16 cur_pvid;
 +	int rollback_ret;
 +	int ret;
 +
 +	lockdep_assert_held(&priv->vlan_lock);
 +
-+	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
-+			  &cur_pvid);
++	ret = rtl8365mb_d_vlan_port_get_pvid(priv, port, &cur_pvid);
 +	if (ret) {
 +		dev_err(priv->dev, "Failed to read current PVID\n");
 +		return ret;
 +	}
-+	cur_pvid &= RTL8365MB_D_VLAN_PVID_CTRL_MASK;
 +
 +	/* Port is not using this VID as PVID. Nothing to remove. */
 +	if (cur_pvid != vid)
diff -ruN v25/0014-net-dsa-realtek-rtl8365mb-use-PCP-numbering-on-family-D.patch v26/0014-net-dsa-realtek-rtl8365mb-use-PCP-numbering-on-family-D.patch
--- v25/0014-net-dsa-realtek-rtl8365mb-use-PCP-numbering-on-family-D.patch	2026-12-13 17:18:15.003056000 +0100
+++ v26/0014-net-dsa-realtek-rtl8365mb-use-PCP-numbering-on-family-D.patch	2026-12-17 16:24:42.797931800 +0100
@@ -38,11 +38,9 @@
 up by the patch that adds the first family D chip, so this patch changes
 no behaviour yet.
 
-Also reword the apptrust error message in rtl83xx-qos.c to
-"unsupported apptrust selector or order; dscp must precede pcp": the
-error is also returned for a selector other than dscp or pcp and for a
-repeated one, not only for a wrong order. This changes only the message
-text.
+Also reword the apptrust error message in rtl83xx-qos.c to keep the
+shared diagnostic independent of the capabilities of a particular
+chip family. This changes only the message text.
 
 Gustavo Foletto Mora, who reported the issue, confirmed on a TP-Link
 EX511 v2 with the baseline QoS configuration (no CONFIG_DCB) that
@@ -257,7 +255,7 @@
  		if (slot < 0 || slot <= prev) {
  			dev_err(priv->dev,
 -				"unsupported apptrust order; supported: dscp, pcp, dscp pcp\n");
-+				"unsupported apptrust selector or order; dscp must precede pcp\n");
++				"unsupported apptrust selector list or ordering\n");
  			return -EOPNOTSUPP;
  		}
  

