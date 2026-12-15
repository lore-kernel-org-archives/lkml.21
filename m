Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333671;
	b=gxou/oBr54aoe9CTayr6LrtxKHXq55HPr9sA1EMTzYj5vmgsfPxSSV8ngeblN6TCCWXT
	 OaRAz6jGQpeeSF+t3hywVOtPQ5VQcyQtGN1xwSlt0r9F4x5XfVp6sPaUbZHl/DbURLJnW
	 BHnwpRvbeW34859urUSVopS+KWX0iecLk/3S3BAqZaDs64onmVI6/CulAF/LxvEBxv+u5
	 6O9pIoTQqn0oWBdo+zr/xmkVBNmzXbblWeAgRd82snrBoI5ez4gk7g1/53OS8sPQmhWGC
	 vkFMI/PCmoXEl9aJOjGwpd7bfYOnQy4rcZrKvjcXCqRCalIn/tLs0MtSj4wAj1aNTGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=7PqZROzowFJ4+jDzudLOvb1IeSxUNpUgBqGgUXHLxM0=;
	b=FEmiU9anTK/7VXqjF499LUgeLCl2Mttjs4nv6X2PcaICxCNcBHQFHR9OWpQVdYJ4tb/a
	 5Y1jHHdwBPmZVknyhzvAQEi4VL1vfE7QMZtVeu2RzJfjqf9mVOpIuRAr4QEaRtSMv8Pb2
	 R+2017X+fQE9OV+8RHu9/83n7izJbzDy0DRVOLCQDHhU0q0lTjCm6pqZMWRJ8Cec4c08V
	 j5M26uqebEFrQJduKNPSJiYyaIMw2wpXQp9P2bxdD7eHt1CQY6mpXzwWjiN+5D96FO1MZ
	 fK9jx0urBnQM7xa/MmGZnISEvECUStGpslb3yHbHbte/Vzp1tzYvUzHTChwaXU6jlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlAbk0JW;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D23606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D23606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IlAbk0JW
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-93f20b304c0so47860885a.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:21:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333669; x=1797938469; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7PqZROzowFJ4+jDzudLOvb1IeSxUNpUgBqGgUXHLxM0=;
        b=IlAbk0JWkLStme81AEvke9OrivCfvrD/CAwEKA0m6eVeSHnjVcYpm3ytM8ULttFtea
         Xc290PIte0WDn6WeMJZskROhMAJAmoE6uxOqirsbOZkgLveL+U3+Eg2MWG+BnffnU29L
         RFve3i/iHpzNm1WPL6I/6nA/aGuXdZszNKx6XXbVUlRJt5IM7EORtjiLzwAlp5pz4Z3A
         fDeqKIvDl+J+4NM25o32fK6hci/n3N2pxFCNBRNVuzu/+tMsrN/liu+sOnD2XJTbFgbo
         nfBhfuW0YW7DtlYCBhWPyOL2S33N9iv9unibZQY6Qb7meokR00a0WDFEqQn09KF7Vjcl
         bzoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333669; x=1797938469;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7PqZROzowFJ4+jDzudLOvb1IeSxUNpUgBqGgUXHLxM0=;
        b=VWl0lyZdBlLUOSHAPA9LTMDKc69sa8UDFnawJjzcQX2EWiZfTz37YXb/4uXyU9PI9j
         kqbXkQtjaVMrfXSoSD3N22slBoJI5TB2v2sd6u3E84wwT07cGXEjG3r1wvB9p0c6MVPK
         lpi47agso5DX3UPG9/c85vC/3B+2sU4L0L1F65Co1Msl1QliYCFHXre2f1tIDMwtGhS1
         wetFmDU+LSwnTYG4wiQLf0DRKNfBbtBSh7py12CEaAfWsih0+vbu6zrsS5qxLAgzuz4x
         jbMwulx+wLbkfVWeKhFNNknlBJmrJy5L8uywzf2wKR0clUGVIYwXXaea617oh+HJTgR4
         HaQQ==
X-Gm-Message-State: AB4q+uEwn8uzBC/L//kC3zgFMIKrfZp8wizVxvga4Mv5Z3TP38peOOFe
	xokYfjCHGF05HMNguQrJ51CCISRjKgH+AKgUtmWFTL4OGchf/1vFDbff
X-Gm-Gg: AZFdTZfZi+soWLvEizS86f+tsG1P9wR97qk9A8FsmrHZTlRbaDSqmyI6iee5ShTCgix
	KWrmyQj/pN4VIeHcmNWJOS82fgXNd1V7qHSufcYVYM1ztT2sN1B3AK+nyj7VQ4dqc+gBr38wU9r
	g8lIyzPsBimEdQPFpvZwv/KXyP8z7yOp19WFweNq/BKzMeL+/6yBKzrvpcjGDgaE1R6zfFwd7RQ
	mMrEh+4AT8FpjTTWo4Cb7TgtMNLc95SDFiYY/LyuRz9BV8N/EzzKuClKq/YujFS47F7dK/X9BEi
	tYneP/W0BTKctTpJEnulRYyqJAFNGgYnZA4RRbHzIWmGSOD0GM4zmVSrW+kLV4G0LM5RJ2ENy8n
	YKWm7orjZ6TmKw0geXBq/MGyjyxs1paOkKgnMayPYs46WRjyFQBpxvhQtpheJHdqxpSicVw/hQV
	TwYtcg74eALDxSarXbMUy3yZYPaCA+oFguyIiX+UQHKMl4WFgAC0oeHlKlzIr/DVymWoUpru5kR
	iMNu3IoEt+5GMbtNrqbQDzzc20hFUmQG3XWa8NQ/KqlawKQBtb1nhCfl9OjTTpBRKxoR1WBZ70K
	G5eyk26QebLRPi6zXR+NI6sR7do=
X-Received: by 2002:a05:620a:a7c9:10b0:94b:989:bde2 with SMTP id af79cd13be357-94caea37ce0mr227956485a.31.1797333669362;
        Tue, 15 Dec 2026 03:21:09 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:74::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ee0735sm93723285a.10.2026.12.15.03.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:08 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Tue, 15 Dec 2026 03:21:00 -0800
Subject: [PATCH net-next v2 1/4] eth: mpnic: hash received frames over the
 Rx queues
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-mpnic-rss-v2-1-3cf8fa0481f4@gmail.com>
References: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
In-Reply-To: <20261215-mpnic-rss-v2-0-3cf8fa0481f4@gmail.com>
To: Alexander Duyck <alexanderduyck@fb.com>, 
 Jakub Kicinski <kuba@kernel.org>, kernel-team@meta.com, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>, 
 Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>, 
 Mohsin Bashir <mohsin.bashr@gmail.com>, Eric Dumazet <edumazet@kernel.org>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>
X-Mailer: b4 0.13.0

From: Dimitri Daskalakis <daskald@meta.com>

Up to this point, all received frames were sent to queue 0. The device
supports hashing packets to queues with a hash key and indirection
table. For each packet, the key and indir table offset/length are
assigned by the Rx action metadata pipeline.

Use these per-packet actions to implement a default RSS context. The
setup is to assign the default key and indir table to all packets, and
then use the packet type action lookup table to select the fields to
hash on.

Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h    |  82 ++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_init.c   |   7 ++
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c |   4 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h |   7 ++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c    | 129 +++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h    |  15 +++
 6 files changed, 244 insertions(+)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
index 94733b40a96f..e71fea55d00a 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
@@ -332,8 +332,90 @@ enum {
 #define MPNIC_RXB_DMAC_TCAM_OP_TCAM_ENTRY	CSR_GENMASK(11, 2)
 
 /* NIC_CORE_RPC */
+/* Rx action pipeline. Every frame is assigned 16B of action metadata. The
+ * baseline set of actions applied to every frame is stored in
+ * MPNIC_ACT_DEFAULT, and can be overwritten by the following action stages:
+ *   - packet type
+ *   - IP destination
+ *   - PSP
+ *   - flow
+ *   - action TCAM
+ * A stage entry overwrites only the fields it enables, either in the entry
+ * or for the whole stage through MPNIC_ACT_STG_EN_*.
+ *
+ * The stages have a configurable priority stored in MPNIC_ACT_STG_PRIO,
+ * higher values taking precedence. The field encodings in the 16B action
+ * space are:
+ */
+/* qword 0 */
+#define MPNIC_ACT_RSS_TBL_OFFSET		CSR_GENMASK(13, 0)
+#define MPNIC_ACT_RSS_HASH_KEY_ID		CSR_GENMASK(19, 14)
+#define MPNIC_ACT_RSS_HASH_ENABLES_ID		CSR_GENMASK(25, 20)
+#define MPNIC_ACT_RSS_MASK_LEN			CSR_GENMASK(29, 26)
+
+#define MPNIC_ACT_STG_PRIO		0x780006		/* 0x1e00018 */
+#define MPNIC_ACT_STG_PRIO_ACTF			CSR_GENMASK(2, 0)
+#define MPNIC_ACT_STG_PRIO_FLOW			CSR_GENMASK(5, 3)
+#define MPNIC_ACT_STG_PRIO_PSP			CSR_GENMASK(8, 6)
+#define MPNIC_ACT_STG_PRIO_IP_DEST		CSR_GENMASK(11, 9)
+#define MPNIC_ACT_STG_PRIO_PKT			CSR_GENMASK(14, 12)
+#define MPNIC_RSS_HASH_ENABLES(i)	(0x780040 + 2 * (i))	/* 0x1e00100 */
+#define MPNIC_RSS_HASH_ENABLES_CNT	64
+#define MPNIC_RSS_ENA_IP_SRC			CSR_BIT(0)
+#define MPNIC_RSS_ENA_IP_DST			CSR_BIT(1)
+#define MPNIC_RSS_ENA_L4_SRC			CSR_BIT(2)
+#define MPNIC_RSS_ENA_L4_DST			CSR_BIT(3)
+#define MPNIC_RSS_ENA_L2_DA			CSR_BIT(4)
+#define MPNIC_ACT_STG_EN_PKT		0x7800c0		/* 0x1e00300 */
+#define MPNIC_ACT_STG_EN_RSS_FIELD_SEL		CSR_BIT(23)
 #define MPNIC_RPC_MEM_INIT_REQ		0x780440		/* 0x1e01100 */
 #define MPNIC_RPC_MEM_INIT_DONE		0x780442		/* 0x1e01108 */
+#define MPNIC_RSS_KEYS(i, j)		(0x7905bc + 16 * (i) + 2 * (j))
+								/* 0x1e416f0 */
+#define MPNIC_RSS_KEYS_CNT		64
+#define MPNIC_RSS_KEY_QWORDS		7
+#define MPNIC_RSS_KEY_BYTES		(MPNIC_RSS_KEY_QWORDS * 8)
+#define MPNIC_RSS_KEY_LAST_MASK		CSR_GENMASK(41, 0)
+#define MPNIC_ACT_STG_PKT(i, j)		(0x79afbc + 4 * (i) + 2 * (j))
+								/* 0x1e6bef0 */
+enum {
+	MPNIC_PKT_IDX_L3_OTH			= 0,
+	MPNIC_PKT_IDX_L3_V4_L4_OTH		= 1,
+	MPNIC_PKT_IDX_L3_V4_L4_OTH_PSP_TRAN	= 2,
+	MPNIC_PKT_IDX_L3_V4_L4_TCP		= 3,
+	MPNIC_PKT_IDX_L3_V4_L4_TCP_PSP_TRAN	= 4,
+	MPNIC_PKT_IDX_L3_V4_L4_UDP		= 5,
+	MPNIC_PKT_IDX_L3_V4_L4_UDP_PSP_TRAN	= 6,
+	MPNIC_PKT_IDX_L3_V6_L4_OTH		= 7,
+	MPNIC_PKT_IDX_L3_V6_L4_OTH_PSP_TRAN	= 8,
+	MPNIC_PKT_IDX_L3_V6_L4_TCP		= 9,
+	MPNIC_PKT_IDX_L3_V6_L4_TCP_PSP_TRAN	= 10,
+	MPNIC_PKT_IDX_L3_V6_L4_UDP		= 11,
+	MPNIC_PKT_IDX_L3_V6_L4_UDP_PSP_TRAN	= 12,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_OTH		= 13,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_OTH_PSP_TRAN	= 14,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_OTH_PSP_TUNL	= 15,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_TCP		= 16,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_TCP_PSP_TRAN	= 17,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_TCP_PSP_TUNL	= 18,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_UDP		= 19,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_UDP_PSP_TRAN	= 20,
+	MPNIC_PKT_IDX_L3_V6INV6_L4_UDP_PSP_TUNL	= 21,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_OTH		= 22,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_OTH_PSP_TRAN	= 23,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_OTH_PSP_TUNL	= 24,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_TCP		= 25,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_TCP_PSP_TRAN	= 26,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_TCP_PSP_TUNL	= 27,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_UDP		= 28,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_UDP_PSP_TRAN	= 29,
+	MPNIC_PKT_IDX_L3_V4INV6_L4_UDP_PSP_TUNL	= 30,
+	MPNIC_PKT_IDX_DEFAULT			= 31,
+};
+
+#define MPNIC_ACT_DEFAULT(i)		(0x79f094 + 2 * (i))	/* 0x1e7c250 */
+#define MPNIC_RSS_IND(i)		(0x7a1298 + 2 * (i))	/* 0x1e84a60 */
+#define MPNIC_RSS_IND_CNT		16384
 
 /* NIC_CORE_ROF */
 #define MPNIC_RSC_GLOBAL_CONF		0x7e2002		/* 0x1f88008 */
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_init.c b/drivers/net/ethernet/meta/mpnic/mpnic_init.c
index 0c2878c18c54..57f3b5850341 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_init.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_init.c
@@ -294,6 +294,13 @@ static void mpnic_rxglb_init(struct mpnic_dev *mpd)
 	mpnic_wr64(mpd, MPNIC_RSC_GLOBAL_CONF,
 		   MPNIC_RSC_GLOBAL_CONF_RSC_DISABLE);
 
+	mpnic_wr64(mpd, MPNIC_ACT_STG_PRIO,
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_PKT, 0) |
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_IP_DEST, 1) |
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_PSP, 2) |
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_FLOW, 3) |
+		   FIELD_PREP(MPNIC_ACT_STG_PRIO_ACTF, 4));
+
 	mpnic_wr64(mpd, MPNIC_BDQ_MEM_INIT_REQ, MPNIC_MEM_INIT_BDQ_VAL);
 	mpnic_wr64(mpd, MPNIC_RCM_MEM_INIT_REQ, MPNIC_MEM_INIT_RCM_VAL);
 	mpnic_wr64(mpd, MPNIC_RDE_MEM_INIT_REQ, MPNIC_MEM_INIT_RDE_VAL);
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
index fff35d150572..8e011db85b63 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
@@ -141,6 +141,8 @@ static int mpnic_open(struct net_device *netdev)
 	mpnic_enable(mpn);
 	mpnic_fill(mpn);
 
+	mpnic_rss_write(mpn);
+
 	netif_addr_lock_bh(netdev);
 	__mpnic_set_rx_mode(mpn->mpd, &netdev->uc, &netdev->mc);
 	netif_addr_unlock_bh(netdev);
@@ -438,6 +440,8 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd)
 	mpn->num_rx_queues = queues;
 	mpn->num_napi = queues;
 
+	mpnic_rss_init(mpn);
+
 	netdev->gso_partial_features =
 		NETIF_F_GSO_GRE |
 		NETIF_F_GSO_GRE_CSUM |
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
index 697b3ebb74b9..2423dc97edc7 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
@@ -11,6 +11,9 @@
 #include "mpnic.h"
 #include "mpnic_txrx.h"
 
+#define MPNIC_RSS_TBL_MIN	(MPNIC_RSS_IND_CNT / MPNIC_RSS_KEYS_CNT)
+#define MPNIC_RSS_TBL_MAX	(4 * MPNIC_MAX_RXQS)
+
 struct mpnic_base_stats {
 	struct {
 		u64 packets;
@@ -60,6 +63,10 @@ struct mpnic_net {
 		struct mpnic_base_stats __rcu *base;
 		struct mpnic_base_stats buf[2];
 	} stats;
+
+	u32 rss_indir[MPNIC_RSS_TBL_MAX];
+	u32 rss_flow_hash[MPNIC_NUM_HASH_OPT];
+	u8 rss_key[MPNIC_RSS_KEY_BYTES];
 };
 
 struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd);
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 509a63c271cd..8626df6bd4b0 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -3,8 +3,12 @@
 
 #include <linux/bitfield.h>
 #include <linux/etherdevice.h>
+#include <linux/ethtool.h>
+#include <linux/log2.h>
+#include <linux/unaligned.h>
 
 #include "mpnic.h"
+#include "mpnic_netdev.h"
 #include "mpnic_rpc.h"
 
 static bool mpnic_macda_free(struct mpnic_mac_addr *mac_addr)
@@ -127,3 +131,128 @@ void mpnic_write_macda(struct mpnic_dev *mpd)
 		mpnic_wr64(mpd, MPNIC_RXB_DMAC_TCAM_OP, tcam_op);
 	}
 }
+
+static u32 mpnic_rss_indir_size(unsigned int num_rx_queues)
+{
+	return max(MPNIC_RSS_TBL_MIN, roundup_pow_of_two(4 * num_rx_queues));
+}
+
+void mpnic_rss_init(struct mpnic_net *mpn)
+{
+	u32 l4 = RXH_IP_SRC | RXH_IP_DST | RXH_L4_B_0_1 | RXH_L4_B_2_3;
+	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
+	u32 l3 = RXH_IP_SRC | RXH_IP_DST;
+
+	netdev_rss_key_fill(mpn->rss_key, sizeof(mpn->rss_key));
+
+	mpn->rss_flow_hash[MPNIC_ETHER_HASH_OPT] = RXH_L2DA;
+	mpn->rss_flow_hash[MPNIC_IPV4_HASH_OPT] = l3;
+	mpn->rss_flow_hash[MPNIC_IPV6_HASH_OPT] = l3;
+	mpn->rss_flow_hash[MPNIC_TCP4_HASH_OPT] = l4;
+	mpn->rss_flow_hash[MPNIC_TCP6_HASH_OPT] = l4;
+	mpn->rss_flow_hash[MPNIC_UDP4_HASH_OPT] = l4;
+	mpn->rss_flow_hash[MPNIC_UDP6_HASH_OPT] = l4;
+
+	for (int i = 0; i < size; i++)
+		mpn->rss_indir[i] =
+			ethtool_rxfh_indir_default(i, mpn->num_rx_queues);
+}
+
+static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
+{
+	u64 en = 0;
+
+	if (flow_hash & RXH_L2DA)
+		en |= MPNIC_RSS_ENA_L2_DA;
+	if (flow_hash & RXH_IP_SRC)
+		en |= MPNIC_RSS_ENA_IP_SRC;
+	if (flow_hash & RXH_IP_DST)
+		en |= MPNIC_RSS_ENA_IP_DST;
+	if (flow_hash & RXH_L4_B_0_1)
+		en |= MPNIC_RSS_ENA_L4_SRC;
+	if (flow_hash & RXH_L4_B_2_3)
+		en |= MPNIC_RSS_ENA_L4_DST;
+
+	return en;
+}
+
+static const u8 mpnic_pkt_hash_opt[MPNIC_PKT_IDX_DEFAULT + 1] = {
+	[MPNIC_PKT_IDX_L3_OTH] = MPNIC_ETHER_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_OTH] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_OTH_PSP_TRAN] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_TCP] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_TCP_PSP_TRAN] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_UDP] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4_L4_UDP_PSP_TRAN] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_OTH] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_OTH_PSP_TRAN] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_TCP] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_TCP_PSP_TRAN] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_UDP] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6_L4_UDP_PSP_TRAN] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_OTH] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_OTH_PSP_TRAN] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_OTH_PSP_TUNL] = MPNIC_IPV6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_TCP] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_TCP_PSP_TRAN] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_TCP_PSP_TUNL] = MPNIC_TCP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_UDP] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_UDP_PSP_TRAN] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V6INV6_L4_UDP_PSP_TUNL] = MPNIC_UDP6_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_OTH] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_OTH_PSP_TRAN] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_OTH_PSP_TUNL] = MPNIC_IPV4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_TCP] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_TCP_PSP_TRAN] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_TCP_PSP_TUNL] = MPNIC_TCP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_UDP] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_UDP_PSP_TRAN] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_L3_V4INV6_L4_UDP_PSP_TUNL] = MPNIC_UDP4_HASH_OPT,
+	[MPNIC_PKT_IDX_DEFAULT] = MPNIC_ETHER_HASH_OPT,
+};
+
+void mpnic_rss_write(struct mpnic_net *mpn)
+{
+	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
+	struct mpnic_dev *mpd = mpn->mpd;
+	u64 key;
+
+	/* RSS parameters for each packet are set by the device's Rx action
+	 * metadata pipeline. To implement RSS, we set these actions for every
+	 * packet: the hash key id, the indirection table offset and size, and
+	 * the enabled hash fields. The key id and table offset/size are
+	 * selected by the default action set. The set of hash fields is
+	 * selected by the ACT_STG_PKT lookup table.
+	 */
+	for (int i = 0; i < MPNIC_NUM_HASH_OPT; i++) {
+		u32 flow_hash = mpn->rss_flow_hash[i];
+
+		mpnic_wr64(mpd, MPNIC_RSS_HASH_ENABLES(i),
+			   mpnic_flow_hash_to_rss_en(flow_hash));
+	}
+
+	for (int i = 0; i < ARRAY_SIZE(mpnic_pkt_hash_opt); i++) {
+		mpnic_wr64(mpd, MPNIC_ACT_STG_PKT(i, 0),
+			   FIELD_PREP(MPNIC_ACT_RSS_HASH_ENABLES_ID,
+				      mpnic_pkt_hash_opt[i]));
+		mpnic_wr64(mpd, MPNIC_ACT_STG_PKT(i, 1), 0);
+	}
+	mpnic_wr64(mpd, MPNIC_ACT_STG_EN_PKT, MPNIC_ACT_STG_EN_RSS_FIELD_SEL);
+
+	/* Use key id 0 and indir offset 0 for the default RSS context. */
+	mpnic_wr64(mpd, MPNIC_ACT_DEFAULT(0),
+		   FIELD_PREP(MPNIC_ACT_RSS_TBL_OFFSET, 0) |
+		   FIELD_PREP(MPNIC_ACT_RSS_HASH_KEY_ID, 0) |
+		   FIELD_PREP(MPNIC_ACT_RSS_MASK_LEN, ilog2(size)));
+	mpnic_wr64(mpd, MPNIC_ACT_DEFAULT(1), 0);
+
+	for (int i = 0; i < size; i++)
+		mpnic_wr64(mpd, MPNIC_RSS_IND(i), mpn->rss_indir[i]);
+
+	for (int i = 0; i < MPNIC_RSS_KEY_QWORDS; i++) {
+		key = get_unaligned_le64(&mpn->rss_key[i * 8]);
+		if (i == MPNIC_RSS_KEY_QWORDS - 1)
+			key &= MPNIC_RSS_KEY_LAST_MASK;
+		mpnic_wr64(mpd, MPNIC_RSS_KEYS(0, i), key);
+	}
+}
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
index 8ed507daaf6f..ab3de1139aec 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
@@ -10,6 +10,7 @@
 #include "mpnic_csr.h"
 
 struct mpnic_dev;
+struct mpnic_net;
 
 /*  The TCAM state definitions follow an expected ordering.
  *  They start out disabled, then move through the following states:
@@ -35,6 +36,17 @@ enum {
 #define MPNIC_TCAM_MACDA_HOST_ADDR_IDX	(MPNIC_RXB_DMAC_TCAM_CNT - 2)
 #define MPNIC_TCAM_MACDA_PROMISC_IDX	(MPNIC_RXB_DMAC_TCAM_CNT - 1)
 
+enum {
+	MPNIC_ETHER_HASH_OPT,
+	MPNIC_IPV4_HASH_OPT,
+	MPNIC_IPV6_HASH_OPT,
+	MPNIC_TCP4_HASH_OPT,
+	MPNIC_TCP6_HASH_OPT,
+	MPNIC_UDP4_HASH_OPT,
+	MPNIC_UDP6_HASH_OPT,
+	MPNIC_NUM_HASH_OPT,
+};
+
 struct mpnic_mac_addr {
 	u8 mask[ETH_ALEN];
 	u8 value[ETH_ALEN];
@@ -48,4 +60,7 @@ void mpnic_promisc_sync(struct mpnic_dev *mpd, bool uc_promisc,
 			bool mc_promisc);
 void mpnic_write_macda(struct mpnic_dev *mpd);
 
+void mpnic_rss_init(struct mpnic_net *mpn);
+void mpnic_rss_write(struct mpnic_net *mpn);
+
 #endif /* _MPNIC_RPC_H_ */

-- 
2.52.1

