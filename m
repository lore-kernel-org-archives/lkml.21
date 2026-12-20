Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797782587;
	b=VZN5qeDE8Le0cXSX92bChI3DANgprESraK+rTcq2+6Tjd91mmozFdJToPtXWqpt5d3hu
	 B7botELrHsoN3ngi/q1Yo9tTNpQ3B8WerPFGT6eh1cgXY2mThYc48FuIqNAZ/Otr9JAQP
	 /ycKVZi+a91IjBU+KOGgjsklBaEymi4x++7nFfHb7n++5hYjAlH87jLd1bYFENUvitQ1j
	 Q5RvLaQG5IZ0ZynJmyZUcTKOVdNNbTAgSR/iYdobD2Z3XBSDev+hUThoCHUWrr/9252qK
	 NDuIyYQ1BshWv98phZxbmFKd24Mdl6sEyjGaVC1UdIiYe+Of5kzfMZSrpqW0VAOmoSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782587;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M5jGNXSK8g0mVFZfdaNEYphFgyfS9YKhXMG0arDKzNg=;
	b=Oeaq0m052PDnG3C3439lOTg0aIHDMW0EQIRGSUODjodHL4nzAKC7Z4TP2KEv64xpoeY9
	 fub6TgITSKvg7keDyICVJVQd5PVGJgUnVfMPHO474V5Os5xQ4cdg3OOzAhNV1YKkatd7p
	 Dv26LTNpI9NMnZQFx9eVxD2SyTnNfjwr0oUIPS9cmhQOe0sqZJGiNr1F0H9WyX+cPoxy2
	 +45Mrhw9nXtNPmjkMApUpE84FrEXa/ZkbfzLFKYnm6M0U3TZSc7VLLWShCiWna6fukO57
	 ci5iMgz44wmPMjzSFBSAbQoEqm9RPVYuP7iuRgxx+Lbt6mgFB8lI6uOFA/eG4NFq1Qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfUF8htF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE226606A338;
	Sun, 20 Dec 2026 16:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dfUF8htF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797782586;
	b=vWsTGalBlEW/fl0DbtykVw/adkCCEi+aPEGQ4s/Oa+g+z+YEVtTx8ZtdPgXNYTrKCq0v
	 EQ3XyrXUwFbRH81NBsNAwbPHX8B4FbT+HxB7wVlxOqEcoC8l+FuI0yRQPdkHEXyEuoIeO
	 YOJWhpprEoXWcuZYMG18WXORlwbZbrSfwGgpq5pBtpHQ58otzGxgNc01B9aMEijhK/kq+
	 jePwq2N5O2g+aAv+gOb7e7tU3y/TFkENULD3JwxFAtFdjeUSXtRyjUMiX1e9hi14yc/Lo
	 PQ3OBEmxo8kV94MdxwADF1nNOr4XsV3nahwEg5W2+KfcrZZEBbGJxGnQUNuCgOO0bog==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797782586;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=M5jGNXSK8g0mVFZfdaNEYphFgyfS9YKhXMG0arDKzNg=;
	b=x9auU2ukidVI+Bbr4N6wrd0YMYLzb5V6ylvHHGQRXCRKriVovRV5kTWu9aD0o1AXdzRo
	 AQbcvN459qHPf+lvI1CP4vm//5B3u+7GhxWDo3jytbxMYBNg4CfsL38fAm7Drx7mpFvfx
	 OI/gJOltToTQ9UtJXAiQCZoUdvyKSG0xHxhMZHyNj7GyWIsk6Oh6ykgsQjG7IRxoH2SJg
	 r32WeYfIRcYZRK05XP0spoD8rXUDrFFTiLx1bkBo+Y0m+voz5Lb+ry7Qf31K5mPuh4AhH
	 v6Ar2s1fPIvF6R81zqUnyWf3YxNO1hNhZOtKCIw3nB5el+wWY+1likgZfyTxyE4d0vA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0A0811F000DB;
	Sun, 20 Dec 2026 16:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782586;
	bh=M5jGNXSK8g0mVFZfdaNEYphFgyfS9YKhXMG0arDKzNg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dfUF8htFT8s2GwG/DwRqDcaualBa9ciZZGmlb3og/srY7xUaO4KoU5Xul4GhD6umO
	 pMT1XpQU2RsQDcbu5V7/Q7VRrxVGaNp1BCGA9t12DE8XEYSB/grL995kmjjEeoripw
	 GAJ8FUzX4WVqDlLfTuvprekz/alwJa+fST/vYmRh37LXMgFzelmSEE7Z/TE48CNJQo
	 NV1s0Lh/wncsuKqOcK9/Md+sAC5stsFMgiRDajefd2kutL7K/43mUnaHrow7USo0Xp
	 xS8zCSZsYgt56LTqQCkZOFgeJ5v/pHuYX0Xbt0kHCnWQqyNdN/s18RU/J393h5X5v4
	 oB6T+30Ldenow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8E8E855D4F;
	Sun, 20 Dec 2026 16:03:05 +0000 (UTC)
From: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 11:03:06 -0500
Subject: [PATCH net-next 2/2] net: ethernet: mtk_eth_soc: clear the PPE
 cache only while the PPE is idle
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261220-mtk-ppe-cache-flush-v1-2-a5451d7e5269@gmail.com>
References: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
In-Reply-To: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Brien Oberstein <coderbri@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797782584; l=8114;
 i=coderbri@gmail.com; h=from:subject:message-id;
 bh=BIoVqNg1EyQiqImPApnfWyiefFHzg8/oNqQrP8ATqQA=;
 b=fhdFTnkwtFYJAASG/vQrNgvaRtd6lOEyNn9phEeXk8Ez1UgT2A8JgkJz0SG9qHHkfIoifIGBQ
 gOHhJ6HDLLKCRTfQh+ap3wFKmas2qoSGHEoZf+bjPjveMC3BoJZfkfs
X-Developer-Key: i=coderbri@gmail.com; a=ed25519;
 pk=21O24+mkya41Nqc3fL/I1otkl/+rxkd8PN7Bikxqfh0=
X-Endpoint-Received: by B4 Relay for coderbri@gmail.com/default with
 auth_id=1844
X-Original-From: Brien Oberstein <coderbri@gmail.com>
Reply-To: coderbri@gmail.com
Content-Transfer-Encoding: 7bit

From: Brien Oberstein <coderbri@gmail.com>

mtk_ppe_cache_clear() pulses the cache's clear bit while the PPE goes
on looking up, learning and updating entries through the cache, and
leaves the cache's reserved line 0 unlocked.

MediaTek's own driver clears the cache this way: it stops the PPE
handling flows, waits until the cache reads idle three times running,
disables the cache and the table scan, clears, locks the cache's
reserved line 0 again, and restores the rest. It describes running
without each of these steps as hanging the PPE under frequent clears,
or "unexpected behavior" in stress tests; the reserved line, which
every clear releases, is one the PPE must not use.

Clear the cache the same way. While the PPE handles no flows, which
lasts about a hundred microseconds, the flows it would have forwarded
go to the CPU and take the software path. The reserved line's tag
follows MediaTek's driver: 0x7fff from netsys v2 on, 0x3fff before.

The lock may not complete while the PPE is disabled: after
mtk_ppe_stop(), with no reset in between, it times out, as
mtk_ppe_start() enables the cache, and so clears it, before it enables
the PPE. Enable the cache once the PPE and its default CPU port are
set, as MediaTek's driver does.

The difference was found by an AI coding assistant (Claude) comparing
this driver with MediaTek's SDK driver, while looking into the
relearns described in the previous patch.

Tested on MT7986 with OpenWrt's 6.12 kernel, with the previous patch
and other fixes to this driver. In the run described there, about 9,600
flow teardowns each cleared the cache, with no "PPE cache busy" message
and no line write timing out, and the flow under test stayed bound
throughout; which of the two patches ends its relearns was not
separated. After boot, both PPEs read CACHE_CTL 0x3003 (the cache on,
the line 0 write complete) and CACHE_DBG 0, and so did they after every
frame engine interface went down and up, a stop and start with no reset
between, where with the cache enabled before the PPE the line 0 write
timed out on each PPE. Untested on SoCs before netsys v2. Build-tested
on net-next (arm64, W=1, no new warnings). No kernel selftest covers
this hardware. The patch and this message were written with Claude.

Signed-off-by: Brien Oberstein <coderbri@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_ppe.c      | 81 +++++++++++++++++++++++++++-
 drivers/net/ethernet/mediatek/mtk_ppe_regs.h | 26 +++++++++
 2 files changed, 105 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe.c b/drivers/net/ethernet/mediatek/mtk_ppe.c
index 73dd42d47ebb..e5bb918c8493 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe.c
@@ -127,10 +127,84 @@ static int mtk_mib_entry_read(struct mtk_ppe *ppe, u16 index, u64 *bytes, u64 *p
 	return 0;
 }
 
+/* The cache is idle once it reads idle three times running; a single read
+ * can fall between two of its accesses.
+ */
+static int mtk_ppe_cache_wait_idle(struct mtk_ppe *ppe)
+{
+	int retry, i;
+
+	for (retry = 0; retry < 10; retry++) {
+		for (i = 0; i < 3; i++)
+			if (ppe_r32(ppe, MTK_PPE_CACHE_DBG) &
+			    MTK_PPE_CACHE_DBG_BUSY)
+				break;
+		if (i == 3)
+			return 0;
+		udelay(10);
+	}
+
+	return -ETIMEDOUT;
+}
+
+/* Line 0 of the cache is reserved and must not hold an entry: give it a tag
+ * no entry has, in the locked state. Clearing the cache releases it.
+ */
+static void mtk_ppe_cache_lock_reserved_line(struct mtk_ppe *ppe)
+{
+	u32 tag = mtk_is_netsys_v2_or_greater(ppe->eth) ? 0x7fff : 0x3fff;
+	u32 val;
+
+	ppe_m32(ppe, MTK_PPE_CACHE_LINE_RW,
+		MTK_PPE_CACHE_LINE_RW_LINE | MTK_PPE_CACHE_LINE_RW_OFFSET,
+		FIELD_PREP(MTK_PPE_CACHE_LINE_RW_LINE, 0) |
+		FIELD_PREP(MTK_PPE_CACHE_LINE_RW_OFFSET,
+			   MTK_PPE_CACHE_LINE_OFFSET_TAG));
+	ppe_clear(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_DATA_SEL);
+	ppe_w32(ppe, MTK_PPE_CACHE_WDATA,
+		FIELD_PREP(MTK_PPE_CACHE_WDATA_TAG, tag) |
+		FIELD_PREP(MTK_PPE_CACHE_WDATA_STATE, MTK_PPE_CACHE_STATE_LOCK));
+	ppe_m32(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_CMD,
+		FIELD_PREP(MTK_PPE_CACHE_CTL_CMD, MTK_PPE_CACHE_CMD_WRITE));
+	ppe_set(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_REQ);
+
+	if (readl_poll_timeout_atomic(ppe->base + MTK_PPE_CACHE_CTL, val,
+				      !(val & MTK_PPE_CACHE_CTL_REQ),
+				      10, MTK_PPE_WAIT_TIMEOUT_US))
+		dev_err(ppe->dev, "PPE cache line write timed out");
+}
+
+/* Drop every entry the PPE holds in its cache. The PPE must not be using the
+ * cache meanwhile: it stops handling flows, and the cache must go idle first.
+ */
 static void mtk_ppe_cache_clear(struct mtk_ppe *ppe)
 {
+	u32 flow_cfg, tb_cfg, cache_ctl;
+
+	flow_cfg = ppe_r32(ppe, MTK_PPE_FLOW_CFG);
+	ppe_w32(ppe, MTK_PPE_FLOW_CFG, flow_cfg & ~MTK_PPE_FLOW_CFG_TYPES);
+	udelay(100);
+
+	if (mtk_ppe_cache_wait_idle(ppe)) {
+		dev_err_ratelimited(ppe->dev, "PPE cache busy, not cleared");
+		goto out;
+	}
+
+	tb_cfg = ppe_r32(ppe, MTK_PPE_TB_CFG);
+	ppe_clear(ppe, MTK_PPE_TB_CFG, MTK_PPE_TB_CFG_SCAN_MODE);
+	cache_ctl = ppe_r32(ppe, MTK_PPE_CACHE_CTL);
+	ppe_clear(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_EN);
+
 	ppe_set(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_CLEAR);
 	ppe_clear(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_CLEAR);
+	mtk_ppe_cache_lock_reserved_line(ppe);
+
+	ppe_m32(ppe, MTK_PPE_CACHE_CTL, MTK_PPE_CACHE_CTL_EN,
+		cache_ctl & MTK_PPE_CACHE_CTL_EN);
+	ppe_m32(ppe, MTK_PPE_TB_CFG, MTK_PPE_TB_CFG_SCAN_MODE,
+		tb_cfg & MTK_PPE_TB_CFG_SCAN_MODE);
+out:
+	ppe_w32(ppe, MTK_PPE_FLOW_CFG, flow_cfg);
 }
 
 static void mtk_ppe_cache_enable(struct mtk_ppe *ppe, bool enable)
@@ -1038,8 +1112,6 @@ void mtk_ppe_start(struct mtk_ppe *ppe)
 	ppe_w32(ppe, MTK_PPE_IP_PROTO_CHK,
 		MTK_PPE_IP_PROTO_CHK_IPV4 | MTK_PPE_IP_PROTO_CHK_IPV6);
 
-	mtk_ppe_cache_enable(ppe, true);
-
 	val = MTK_PPE_FLOW_CFG_IP6_3T_ROUTE |
 	      MTK_PPE_FLOW_CFG_IP6_5T_ROUTE |
 	      MTK_PPE_FLOW_CFG_IP6_6RD |
@@ -1089,6 +1161,11 @@ void mtk_ppe_start(struct mtk_ppe *ppe)
 
 	ppe_w32(ppe, MTK_PPE_DEFAULT_CPU_PORT, 0);
 
+	/* the cache may not complete the lock of its reserved line until the
+	 * PPE is enabled
+	 */
+	mtk_ppe_cache_enable(ppe, true);
+
 	if (mtk_is_netsys_v2_or_greater(ppe->eth)) {
 		ppe_w32(ppe, MTK_PPE_DEFAULT_CPU_PORT1, 0xcb777);
 		ppe_w32(ppe, MTK_PPE_SBW_CTRL, 0x7f);
diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_regs.h b/drivers/net/ethernet/mediatek/mtk_ppe_regs.h
index 3ce088eef0ef..8665d91d4d24 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe_regs.h
+++ b/drivers/net/ethernet/mediatek/mtk_ppe_regs.h
@@ -38,6 +38,9 @@
 #define MTK_PPE_FLOW_CFG_IP4_HASH_FLOW_LABEL	BIT(18)
 #define MTK_PPE_FLOW_CFG_IP4_HASH_GRE_KEY	BIT(19)
 #define MTK_PPE_FLOW_CFG_IP6_HASH_GRE_KEY	BIT(20)
+/* the enables of every flow type the PPE handles */
+#define MTK_PPE_FLOW_CFG_TYPES			(GENMASK(15, 6) | \
+						 GENMASK(24, 21) | BIT(31))
 
 #define MTK_PPE_IP_PROTO_CHK			0x208
 #define MTK_PPE_IP_PROTO_CHK_IPV4		GENMASK(15, 0)
@@ -142,6 +145,26 @@ enum {
 #define MTK_PPE_CACHE_CTL_REQ			BIT(8)
 #define MTK_PPE_CACHE_CTL_CLEAR			BIT(9)
 #define MTK_PPE_CACHE_CTL_CMD			GENMASK(13, 12)
+#define MTK_PPE_CACHE_CTL_DATA_SEL		GENMASK(19, 18)
+
+#define MTK_PPE_CACHE_CMD_WRITE			3
+
+#define MTK_PPE_CACHE_LINE_RW			0x328
+#define MTK_PPE_CACHE_LINE_RW_LINE		GENMASK(15, 0)
+#define MTK_PPE_CACHE_LINE_RW_OFFSET		GENMASK(23, 16)
+
+#define MTK_PPE_CACHE_LINE_OFFSET_TAG		0x1f
+
+#define MTK_PPE_CACHE_WDATA			0x32c
+#define MTK_PPE_CACHE_WDATA_TAG			GENMASK(15, 0)
+#define MTK_PPE_CACHE_WDATA_STATE		GENMASK(17, 16)
+
+enum {
+	MTK_PPE_CACHE_STATE_INVALID,
+	MTK_PPE_CACHE_STATE_VALID,
+	MTK_PPE_CACHE_STATE_DIRTY,
+	MTK_PPE_CACHE_STATE_LOCK,
+};
 
 #define MTK_PPE_MIB_CFG				0x334
 #define MTK_PPE_MIB_CFG_EN			BIT(0)
@@ -171,4 +194,7 @@ enum {
 
 #define MTK_PPE_SBW_CTRL			0x374
 
+#define MTK_PPE_CACHE_DBG			0x390
+#define MTK_PPE_CACHE_DBG_BUSY			GENMASK(3, 0)
+
 #endif

-- 
2.53.0


