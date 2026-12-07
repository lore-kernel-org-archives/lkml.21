Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645439;
	b=wpvfzDAQ9cZKal/FGxbReEZDz+F9k9a3X8gLEGKlVo8OQd+7lbFkAapkri5P+OEVJwGG
	 zwHtVD3QH4XpETGz5zQj8zUVku7p9ULTzroDsJMMvrMsLbXic1B1l8fGdYNnbZWOr6sGd
	 qyxkUQaDvn3UY4Zd0pPXzOM3FU4EJjJhDVCX5+cOPSaR9Kg9Y/Wo/HKez7SyCrNz3Tg89
	 2Jc74n/vHYKwsz2kmCgZvsRBSCrdtASj94/i2PbAFCfB0bvkqXftfKsZZNtqGF+8ArYCd
	 A1uFcMoEc80CPkpPlB6JHxiX/FPqeDRhffTawmjzL0Bo16kG5rrnqm3cPYMdsgcrm5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GJsH3Loxqqo9k+DjZ8yzgJqIPH1Gc/CBmsx+KMbY/z4=;
	b=2qfqo1WJF/pxBeFGpAHytXTI4uzrJTAbG2LjY8xWpf4GK47KRXUrn37xMzXyzc/BXawB
	 cLBBG2YnmTFZ+yug9PSMuKaeFivfjh8hHsbdZ3PADyV+QRQzpV2y3epi97K2eiOFxlC2q
	 R6UA86OHOI3pVFOKDqlSKNPNNX6EQ4bPyVBSHsQw3hltMRkEFxgN594zDmL6SOJvWh195
	 cie/OHathsdyqgX8Xi77gurUfNHrFY48NOOCDmmNBpbvXqZhCTXq/AQZdFdgwY95IkAUP
	 ssKjUaK78q4C3PSAbyoPfc04PHVelboBUpgAx6axfDhtVZA8nupVLYBPpstZtOznQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zakLuSqz;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBFD606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zakLuSqz
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386c336eab8so5112153eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645438; x=1797250238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GJsH3Loxqqo9k+DjZ8yzgJqIPH1Gc/CBmsx+KMbY/z4=;
        b=zakLuSqzOzHkfHMvycoFVZaKqV2rn42I7hbbFh9zvtY9Ig1IrX1updECQhUCpnwUfb
         ziuGqra2TrAB9fuWXCeVmMZYRcOwstr4fyZtAxEnaEZ2IwTWoVRSXE47mpExJ7QSxmvQ
         8k6fYs0xgiouZ6aABwx9kRL9jg3+0VWpXr9yP7GEGxvgcuf+ewl/9xcUesBVcdhzxCq9
         gQb+u1z6KJXggTfoRwa+8d6wigk8bubjJC4K9BUknqLvpZnTaRhuK78jDTsV0WAjlyK2
         VyCKZp3B6/Ja7XQJFdyZn+6F5x0Nka1rEXnU3d5SGvI9Dtd+liSIfQon6lg7Q3ZY6ft1
         OeDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645438; x=1797250238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GJsH3Loxqqo9k+DjZ8yzgJqIPH1Gc/CBmsx+KMbY/z4=;
        b=nx6uXNY4+9XYK7wJ3t47hbPd7VfRzbA5bKdt3iRDXEVexWAip2CjHT2a4CxyNqwwnT
         2IqpqqEmVg6y8B+t+NxWTmuBMDo9ckxUw4epwqZfE8ULvC3G6Io0JTgem0Hz3RoPhGej
         oj/af7s5NHXrtOy6opWqr4KomGreMnyNMvsvSFHa24RrGjhGmI4Dfts+kuZlitWLbStH
         NT+HdbBb7VeNKtOAq8oEFnBPqndHYP76rPuiZ4AIqfpL5rmVId6nait+/8IXXaDPFYwF
         4t8roZdkdAeF4Rj6vgyhlKNbYrkgCewi12IwpZwkATnWSRg76IqgfzRBWnOM5JUpcBrV
         T8Fw==
X-Forwarded-Encrypted: i=1; AL+hErEU618Snl3kirXIbMsFg9qv6bw0tA5r26tKcclUV/lGhJ0yOY+3luZqK/y2R6sCnjwF9l4aW55XWeG9KC0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQr+xARSsHeDuZFmyJVSeP7bi/U16eKN5C1+VSyPjmyYoYIrlz
	q2kMYozeOYsiv7LzXnq9OzHPBk4xSO3x7g+oXaDrdTzj70lqfV7dGcTm
X-Gm-Gg: AZFdTZcZywjolAbj7U1R7Fm3uWNakC5JFtPVHDFlc3vPqvQ+dzMiKfDppWaih3eUhk5
	/mr70p44Eu27t15QHhcShNVDE0OMWO6/ihbhuPMcSqNB/0TaGrlh7mX5E2vJNAMsmdLvlunvAYk
	s9LTWfVHls/C3hYwhh+uEQR8Nr5rTMXkQBFCS43LcFOkrIQIKS0hPr1Zv83msRs6P35bgmcgK3P
	09EyGuswxgHNIwjEtu5uwqGEnBcaFAK5KMuPXjFWEyuswH1ZRf6jr5SMDF2L8nWbrIySdPHvHcR
	mdgq0QMoM6mgnfP3D+As7wesUocDBYmI2LRH1OuZyN3yUi82O3jPpdc6T0N8VYf79h986v0Czur
	aVKCiKp+gwSv4yrDutzoOfFVK9tTGGD1cO5/DE4snL2udjpq4W4hsNm5LzcGTd9548wFwNLBZFZ
	wgoTHl/0IEqldYLFdJ1TNCUf7QID6HFW8+OZ+749RYFN5TTDcnOez3Lsj4MqsEvGOmdBsRFGeRg
	ZeAdpw0QXC8gKcf8+UYB4AOvtj380vq9c/DYCLn+iO8ukbAo6tnLh7K1UhvSngswKJI1YaB5AMj
	EU9M36GyXoeX
X-Received: by 2002:a05:7300:8812:b0:385:5ea7:73f with SMTP id 5a478bee46e88-387520dc6demr11169169eec.7.1796645437841;
        Mon, 07 Dec 2026 04:10:37 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:37 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for mailbox messages
Date: Mon,  7 Dec 2026 22:09:55 +1000
Message-ID: <20261207120955.88611-4-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Daniel Pawlik <pawlik.dan@gmail.com>

airoha_npu_send_msg() maps the caller's kzalloc() buffer with
DMA_BIDIRECTIONAL. These buffers are small and not cacheline aligned,
so on arm64 the mapping bounces through swiotlb. On a 2 GiB EN7581
board the default swiotlb pool sits above 0xc0000000 (0xff6cf000 on
W1700K), outside the 0x80000000-0xbfffffff window the NPU can address;
higher addresses alias the lower 1 GiB. On W1700K + MT7996 this makes
WLAN_FUNC_GET_WAIT_NPU_VERSION read back 0.0 and mt76 does not bind
NPU offload.

Allocate one coherent buffer per NPU core at probe and reuse it under
the per-core mailbox lock. With the previous patch it comes from the
NPU DMA pool, inside the window. airoha_npu_send_msg() is also called
from PPE foe_commit under spin_lock_bh(), which rules out a per-message
GFP_ATOMIC coherent allocation.

Add __airoha_npu_send_msg() with an optional reply buffer so only
callers that consume the NPU response copy it back: GET callers copy
the trailing response payload and airoha_npu_ppe_stats_setup() the
whole message. SET-only callers, including the PPE foe_commit hot
path, skip the copy.

The original version of this patch was written with Cursor (composer-2);
it was rebased onto net-next and its commit message rewritten with
Claude (Anthropic).

Link: https://lore.kernel.org/r/20260809152813.585797-1-pawlik.dan@gmail.com
Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
[chris: airoha_npu_send_msg() no longer copies the reply back;
 airoha_npu_ppe_stats_setup() asks for it explicitly]
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c  | 70 +++++++++++++++++------
 include/linux/soc/airoha/airoha_offload.h |  3 +
 2 files changed, 54 insertions(+), 19 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 00f4e30550..93bd223775 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -24,6 +24,12 @@
 #define NPU_EN7581_FIRMWARE_RV32_MAX_SIZE	0x200000
 #define NPU_EN7581_FIRMWARE_DATA_MAX_SIZE	0x10000
 #define NPU_DUMP_SIZE				512
+/*
+ * Mailbox DMA payload size. Covers sizeof(struct ppe_mbox_data) (28) and
+ * WLAN TLV messages (header + payload); largest in-tree WLAN payload today
+ * is 16 bytes (INODE_TXRX_REG_ADDR). Keep headroom for future commands.
+ */
+#define AIROHA_NPU_MBOX_SIZE			256
 
 #define REG_NPU_LOCAL_SRAM		0x0
 
@@ -161,23 +167,32 @@ struct wlan_mbox_data {
 	DECLARE_FLEX_ARRAY(u8, d);
 };
 
-static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
-			       void *p, int size)
+static int __airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
+				 const void *data, int len, void *reply,
+				 u16 reply_len)
 {
-	u16 core = 0; /* FIXME */
-	u32 val, offset = core << 4;
-	dma_addr_t dma_addr;
+	struct airoha_npu_core *core = &npu->cores[0]; /* FIXME: core */
+	u32 val, offset = 0;
 	int ret;
 
-	dma_addr = dma_map_single(npu->dev, p, size, DMA_BIDIRECTIONAL);
-	ret = dma_mapping_error(npu->dev, dma_addr);
-	if (ret)
-		return ret;
+	if (len > AIROHA_NPU_MBOX_SIZE)
+		return -EINVAL;
 
-	spin_lock_bh(&npu->cores[core].lock);
+	if (reply && reply_len > len)
+		return -EINVAL;
+
+	/*
+	 * The NPU only reaches DRAM at 0x80000000-0xbfffffff; a streaming
+	 * mapping of the caller buffer may bounce through swiotlb outside
+	 * that window. Use the probe-time coherent buffer, which comes from
+	 * the NPU DMA pool when one is declared.
+	 */
+	spin_lock_bh(&core->lock);
 
-	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, dma_addr);
-	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, size);
+	memcpy(core->buf, data, len);
+
+	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(0) + offset, core->addr);
+	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(1) + offset, len);
 	regmap_read(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, &val);
 	regmap_write(npu->regmap, REG_CR_MBQ0_CTRL(2) + offset, val + 1);
 	val = FIELD_PREP(MBOX_MSG_FUNC_ID, func_id) | MBOX_MSG_WAIT_RSP;
@@ -190,13 +205,21 @@ static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
 	if (!ret && FIELD_GET(MBOX_MSG_STATUS, val) != NPU_MBOX_SUCCESS)
 		ret = -EINVAL;
 
-	spin_unlock_bh(&npu->cores[core].lock);
+	/* Copy the trailing reply_len bytes of the response. */
+	if (!ret && reply)
+		memcpy(reply, core->buf + len - reply_len, reply_len);
 
-	dma_unmap_single(npu->dev, dma_addr, size, DMA_BIDIRECTIONAL);
+	spin_unlock_bh(&core->lock);
 
 	return ret;
 }
 
+static int airoha_npu_send_msg(struct airoha_npu *npu, int func_id,
+			       void *data, int len)
+{
+	return __airoha_npu_send_msg(npu, func_id, data, len, NULL, 0);
+}
+
 static int airoha_npu_load_firmware(struct device *dev, void __iomem *addr,
 				    const char *fw_name, int fw_max_size)
 {
@@ -445,8 +468,9 @@ static int airoha_npu_ppe_stats_setup(struct airoha_npu *npu,
 	ppe_data->func_id = PPE_FUNC_SET_WAIT_FLOW_STATS_SETUP;
 	ppe_data->stats_info.foe_stats_addr = foe_stats_addr;
 
-	err = airoha_npu_send_msg(npu, NPU_FUNC_PPE, ppe_data,
-				  sizeof(*ppe_data));
+	err = __airoha_npu_send_msg(npu, NPU_FUNC_PPE, ppe_data,
+				    sizeof(*ppe_data), ppe_data,
+				    sizeof(*ppe_data));
 	if (err)
 		goto out;
 
@@ -500,9 +524,8 @@ static int airoha_npu_wlan_msg_get(struct airoha_npu *npu, int ifindex,
 	wlan_data->func_type = NPU_OP_GET;
 	wlan_data->func_id = func_id;
 
-	err = airoha_npu_send_msg(npu, NPU_FUNC_WIFI, wlan_data, len);
-	if (!err)
-		memcpy(data, wlan_data->d, data_len);
+	err = __airoha_npu_send_msg(npu, NPU_FUNC_WIFI, wlan_data, len,
+				    data, data_len);
 	kfree(wlan_data);
 
 	return err;
@@ -801,6 +824,15 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	if (err)
 		return err;
 
+	for (i = 0; i < ARRAY_SIZE(npu->cores); i++) {
+		struct airoha_npu_core *core = &npu->cores[i];
+
+		core->buf = dmam_alloc_coherent(dev, AIROHA_NPU_MBOX_SIZE,
+						&core->addr, GFP_KERNEL);
+		if (!core->buf)
+			return -ENOMEM;
+	}
+
 	err = airoha_npu_run_firmware(dev, base, &res);
 	if (err)
 		return err;
diff --git a/include/linux/soc/airoha/airoha_offload.h b/include/linux/soc/airoha/airoha_offload.h
index 7589fccfee..16a988ad74 100644
--- a/include/linux/soc/airoha/airoha_offload.h
+++ b/include/linux/soc/airoha/airoha_offload.h
@@ -173,6 +173,9 @@ struct airoha_npu {
 		/* protect concurrent npu memory accesses */
 		spinlock_t lock;
 		struct work_struct wdt_work;
+		/* Coherent bounce buffer for mailbox cmd/rsp */
+		void *buf;
+		dma_addr_t addr;
 	} cores[NPU_NUM_CORES];
 
 	int irqs[NPU_NUM_IRQ];
-- 
2.53.0

