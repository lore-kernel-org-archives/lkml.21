Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849012;
	b=WFNfHdpl/I+pE5YIi65a6D/VN+uREHs/1ufJqZahV0i31b4U01OHWk/Nv5OrB/RayOgV
	 eQF5JerLbGOBaZVZMgZyAUgzmOxXR8T5zH3MS4NriQhLxLCWaiwZ2S4pZyYySQ4ssmCBm
	 HnEIN9WR1os9myxF2qbU5nV9suMLZZ/Pd4Nf2Ujt/3xkH7ihiJ1kEmloK9B3P02DUrI7v
	 GTLo045C6GtUkGTGoIC31pF68se36YgonBxpFJYJ0aAC3GHfzduUet0oZYHwawvBC0m2j
	 qrxRvrLFHI/Q5nQyJrmJsA4KAqNMhMJvAwCTYNCrOeQV61cEhLUXakw2kdC/XD0VNxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=iHFmdVruC1/qcYJJtKG2lJq4tgyLxHxwmUPzEvTN0zg=;
	b=SrZQNTbhx5U/C3QtqI+s8JERXc4a/tQjaXKuKJhbiusPvZ5yB1s9Y1w47ghFUZnWtFlZ
	 fx8OpOE+cT+54YTM8B2B2d1ufPmWAUa9W6qeRkH0U8hIB4VhuLVlajWbKi/fIqf9OBNYv
	 JSkyY2e5DIg3Dbwk/4YFxFfH0LKxDKz14eFdfiHa6Xk5aRjABLw25breV0bSRvmiK3Hwi
	 YgARCY85F0/Nl/odjb78Ub+5jq+IR+MDrRdeaA6o2Vd2vVOCIZG8w6Xw5Lz8C6P/l9nAM
	 2dGcktgS8yEgPxQLFNjyQ/wM1V0aa9OG04eFeTyzfLK2uLmzA7eWkhKq6iaTRbPSrKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AncaG+dJ;
	arc=none smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4581606A68A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4581606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AncaG+dJ
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67921b515a7so1364243d50.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849011; x=1797453811; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHFmdVruC1/qcYJJtKG2lJq4tgyLxHxwmUPzEvTN0zg=;
        b=AncaG+dJS760m0FD4NYpF7hDlV8O4vY+MhbPnmbYfEE5SSjG9ynj8uJZ0fuY+gHlGP
         faQ15RcnSQc4RFxmygH7qJ19wxhZoXLIi5wu8Gaq2J4sUb7EjAnIqHrbccmtgdjsXvN5
         gLB1URUzDFRlxMmZkVlFoHRvlV4ZiSyIDBSyeKx7Eb0ml7DP7B5G0415cVroL3lo49a7
         t21aeS3EDIq2xRi2eC1OcsY6Uw6CXx7AHwC2a4KXzE3MgTa2JyitelGgxc5brmvaaC5C
         FUil1cqSucSUh9cBng2c7FSMbl9XD8jKiI4l7yaAPzADJ0UjkSbQzoJbzj3DO/TT2VDQ
         0nIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849011; x=1797453811;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHFmdVruC1/qcYJJtKG2lJq4tgyLxHxwmUPzEvTN0zg=;
        b=u7YzxAoG3LU6QdliCgjZLCYIazf/MSjq5xsd9RMdH51wEIRlYq3PZ7HHS8MTCtDmDQ
         Om6cNUoK/XUQA3LjilmmeBXalpZbz65I8ixblPNmztsC/uiBKDizWN8dWRh87Q4nLIYt
         +R32AANTxmF0kXjbg6enY9MPu2TNGIgSgukWYRsJgnexBw8mZLGImQ7pLuSLuZMUKAmC
         ohRspxPDwx2mQDCKz0gMlsCBnpaJd12jFg1PF8IGoBHWjCwyc7tiFyRhg8YvDG6AJa2V
         o7ePjYPDFbaw0bUF740tCsfZ3yCxaXtzl0tmfxv7wRPTu/ww3OBoBj2d4/2R3IykOM0z
         6BCg==
X-Gm-Message-State: APuU4Z8NM2knTdOTnRdj/6s7KKZ+VWZiiAWuU61M0j9jbNGnzyJOT3F7
	bouVl4Y1v58XlU5j29brenx8cxroy5lK4pIap6gdycwocqekiVP3ldRh
X-Gm-Gg: AZFdTZdMG5yNXH19z4rojIQS+UQiHU8d6Q6U48A20DvM1UolbCCou0ResTOFwYd1Ylv
	uCp3R+du/8fAZU0W1QVhPmGqpHQCEqJH5kgLMgD9QQ8PO27GNWKOdKJ22YeQBVhcgmDk5apMk7d
	guaSCKWk63qfMSNPJ/exPtwkxf7jb0DPmirL0t5lVGXL5wf/UvCV068PjEM7E9LLxVFy7WdQ+Ov
	oU3Ev6ff4UqIWjWuNSbXETy/eknoAqegNRqc+cFVWKiHEIhL7g8y+Aymu4w7Q9hJ//oWl4FI/RB
	quC9CULN4csM5/BJXAkEoZH3iP3/7rBl51Kep7KhZIoOcQSXDfJzdjAHWwhAtx2xfX1tvv+dJk4
	eLI+EqAXCZFwSS7n7UfLVB6YAiwdqewN1RQ4MpHjMSj3vUM4DXPeCHKxG6KZLo5yBWNYM3xv3LF
	gyrlrjpNmFD0seI+YMUoK9IG/Jsm3B7urbHAE8dUEmLyn38tafGip4FUSONP1y7DXtKJDdEBxqn
	iA0bA5v/vqBQN9CiXn+cTvrjHufwh469XWHsG8z3NKMmmAJnqNquNue1pxiwMzpaU9R+deIA/zB
	LVDrXxYlI/u9Q+khLcHrydksqcc=
X-Received: by 2002:a53:d005:0:b0:67c:6a94:f104 with SMTP id 956f58d0204a3-6802db30935mr1461666d50.61.1796849010770;
        Wed, 09 Dec 2026 12:43:30 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:74::])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadd53esm1826316d50.13.2026.12.09.12.43.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:30 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Wed, 09 Dec 2026 12:43:19 -0800
Subject: [PATCH net-next 2/4] eth: mpnic: report per-skb Rx hashes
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
Message-Id: <20261209-mpnic-rss-v1-2-76f5baa71327@gmail.com>
References: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
In-Reply-To: <20261209-mpnic-rss-v1-0-76f5baa71327@gmail.com>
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
 bpf@vger.kernel.org, Dimitri Daskalakis <daskald@meta.com>, 
 Mohsin Bashir <hmohsin@meta.com>
X-Mailer: b4 0.13.0

From: Dimitri Daskalakis <daskald@meta.com>

Populate skb hash fields per NETIF_F_RXHASH. The device reports a 32b
RSS hash and 4b packet type for every frame.

To minimize the amount of logic needed to determine the type of the
hash, we keep a bitmap of packet types that use PKT_HASH_TYPE_L4. The
reason we can't check the packet type directly is because a future
change allows reconfiguring the hash fields used per flow type e.g, hash
TCP6 only on L3 addresses.

Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Co-developed-by: Mohsin Bashir <hmohsin@meta.com>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h    | 18 ++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c    | 16 ++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c   | 16 ++++++++++++++++
 5 files changed, 52 insertions(+)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
index e71fea55d00a..d7e874e07c46 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
@@ -80,7 +80,25 @@ enum {
 #define MPNIC_RCD_AL_PAGE_FIN		DESC_BIT(53)
 
 /* Metadata Completion Descriptors */
+#define MPNIC_RCD_META_RSS_HASH			DESC_GENMASK(31, 0)
 #define MPNIC_RCD_META_L2_CSUM			DESC_GENMASK(47, 32)
+#define MPNIC_RCD_META_PKT_TYPE			DESC_GENMASK(51, 48)
+enum {
+	MPNIC_RCD_META_PKT_TYPE_OTHER		= 0,
+	MPNIC_RCD_META_PKT_TYPE_IPV4		= 1,
+	MPNIC_RCD_META_PKT_TYPE_IPV6		= 2,
+	MPNIC_RCD_META_PKT_TYPE_V6V4		= 5,
+	MPNIC_RCD_META_PKT_TYPE_V6V6		= 6,
+	MPNIC_RCD_META_PKT_TYPE_IPV4_TCP	= 8,
+	MPNIC_RCD_META_PKT_TYPE_IPV4_UDP	= 9,
+	MPNIC_RCD_META_PKT_TYPE_IPV6_TCP	= 10,
+	MPNIC_RCD_META_PKT_TYPE_IPV6_UDP	= 11,
+	MPNIC_RCD_META_PKT_TYPE_V6V4_TCP	= 12,
+	MPNIC_RCD_META_PKT_TYPE_V6V4_UDP	= 13,
+	MPNIC_RCD_META_PKT_TYPE_V6V6_TCP	= 14,
+	MPNIC_RCD_META_PKT_TYPE_V6V6_UDP	= 15,
+};
+
 #define MPNIC_RCD_META_L4_CSUM_UNNECESSARY	DESC_BIT(52)
 #define MPNIC_RCD_META_ERR_MAC_EOP		DESC_BIT(53)
 #define MPNIC_RCD_META_ERR_TRUNCATED_FRAME	DESC_BIT(54)
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
index 8e011db85b63..634d8c8006e1 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
@@ -452,6 +452,7 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd)
 	netdev->features |=
 		netdev->gso_partial_features |
 		NETIF_F_GSO_IPXIP6 |
+		NETIF_F_RXHASH |
 		NETIF_F_SG |
 		NETIF_F_HW_CSUM |
 		NETIF_F_RXCSUM |
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
index 2423dc97edc7..cbc397dabfc1 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
@@ -66,6 +66,7 @@ struct mpnic_net {
 
 	u32 rss_indir[MPNIC_RSS_TBL_MAX];
 	u32 rss_flow_hash[MPNIC_NUM_HASH_OPT];
+	u32 rss_l4_hash_mask;
 	u8 rss_key[MPNIC_RSS_KEY_BYTES];
 };
 
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 8626df6bd4b0..8f47188eff89 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -211,10 +211,23 @@ static const u8 mpnic_pkt_hash_opt[MPNIC_PKT_IDX_DEFAULT + 1] = {
 	[MPNIC_PKT_IDX_DEFAULT] = MPNIC_ETHER_HASH_OPT,
 };
 
+static const u16 mpnic_l4_pkt_types[MPNIC_NUM_HASH_OPT] = {
+	[MPNIC_TCP4_HASH_OPT] = BIT(MPNIC_RCD_META_PKT_TYPE_IPV4_TCP) |
+				BIT(MPNIC_RCD_META_PKT_TYPE_V6V4_TCP),
+	[MPNIC_TCP6_HASH_OPT] = BIT(MPNIC_RCD_META_PKT_TYPE_IPV6_TCP) |
+				BIT(MPNIC_RCD_META_PKT_TYPE_V6V6_TCP),
+	[MPNIC_UDP4_HASH_OPT] = BIT(MPNIC_RCD_META_PKT_TYPE_IPV4_UDP) |
+				BIT(MPNIC_RCD_META_PKT_TYPE_V6V4_UDP),
+	[MPNIC_UDP6_HASH_OPT] = BIT(MPNIC_RCD_META_PKT_TYPE_IPV6_UDP) |
+				BIT(MPNIC_RCD_META_PKT_TYPE_V6V6_UDP),
+};
+
 void mpnic_rss_write(struct mpnic_net *mpn)
 {
+	u32 l4_fields = RXH_IP_SRC | RXH_IP_DST | RXH_L4_B_0_1 | RXH_L4_B_2_3;
 	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
 	struct mpnic_dev *mpd = mpn->mpd;
+	u32 l4_mask = 0;
 	u64 key;
 
 	/* RSS parameters for each packet are set by the device's Rx action
@@ -229,7 +242,10 @@ void mpnic_rss_write(struct mpnic_net *mpn)
 
 		mpnic_wr64(mpd, MPNIC_RSS_HASH_ENABLES(i),
 			   mpnic_flow_hash_to_rss_en(flow_hash));
+		if (flow_hash == l4_fields)
+			l4_mask |= mpnic_l4_pkt_types[i];
 	}
+	WRITE_ONCE(mpn->rss_l4_hash_mask, l4_mask);
 
 	for (int i = 0; i < ARRAY_SIZE(mpnic_pkt_hash_opt); i++) {
 		mpnic_wr64(mpd, MPNIC_ACT_STG_PKT(i, 0),
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
index 90bb37fab8ca..c5b606e39090 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
@@ -831,6 +831,21 @@ static void mpnic_rx_csum(u64 rcd, struct sk_buff *skb,
 	}
 }
 
+static void mpnic_rx_hash(u64 rcd, struct sk_buff *skb)
+{
+	unsigned int pkt_type = FIELD_GET(MPNIC_RCD_META_PKT_TYPE, rcd);
+	struct mpnic_net *mpn = netdev_priv(skb->dev);
+	enum pkt_hash_types type = PKT_HASH_TYPE_NONE;
+
+	if (unlikely(!(skb->dev->features & NETIF_F_RXHASH)))
+		return;
+
+	if (READ_ONCE(mpn->rss_l4_hash_mask) & BIT(pkt_type))
+		type = PKT_HASH_TYPE_L4;
+
+	skb_set_hash(skb, FIELD_GET(MPNIC_RCD_META_RSS_HASH, rcd), type);
+}
+
 static int mpnic_clean_rcq(struct mpnic_napi_vector *nv,
 			   struct mpnic_q_triad *qt, int budget)
 {
@@ -879,6 +894,7 @@ static int mpnic_clean_rcq(struct mpnic_napi_vector *nv,
 			if (likely(skb)) {
 				mpnic_rx_csum(rcd, skb, &csum_complete,
 					      &csum_unnecessary, &csum_none);
+				mpnic_rx_hash(rcd, skb);
 				napi_gro_receive(&nv->napi, skb);
 			} else {
 				mpnic_put_pkt_buff(&state->pkt, true);

-- 
2.52.1

