Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333678;
	b=PG9JHufyNbD4wAJh66VLoTYP9Qs8SntyuxAyzK5HZAEt0FHvD9q2matdC/Qu1R6yUXnD
	 S5Uk6zBNdkkfqRQTaIKBRR2JJSGcdOhXJW6jsE5RIH56mT9tHxo87pXPtqVrrI3YkLLJT
	 m5zd77qNdYLvwAy93rOGgXAAtRN7FVrbJDxHey3qlcZ6YmZOQulRZCx8h5qSY26ycS6gc
	 f32GXQIpR+e6Ti9lszRFXdPhBnSr2J98cK3ZIO4xT+NK/2zPHWQpLC+cQwo3EH7FpTSLo
	 yv1IBah40ShpBwYQCZI+myK1HZKZIAjTFCPRA1efA8VioZt1+ZlDqrezH2zKEgmHkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=IC8u0seUfyB70oLrUu3WHh+YXS033OLpuQJVj4NPjUc=;
	b=Bu1O0jUNGkJWPiPhPdW2dqaTDXuTXmf5KAaI6HUiZ0fCpc7eoRB6sJo4tnWOZDeNDl4Y
	 RZLaJ03hhHyQUvsE0GNrbCIj/xtRvKc0FJENHKWSmRfH1t/GKBxEJJ779vW+xwi89SrOM
	 qQgbRLyna0veKXzepFtTCfdAqtMlxgGOyWIhlvf+TS4WYz6wbdo4/AIs8sowSmZ8PMwVI
	 0ZeQ9UKu6xLLZ1ony/I9JHRLNWbMQkUumQdAo0MEjsuFuebty+HbCP2s9TbVXG+4Vvvgj
	 E35Pgiu+a0vDTlcu0AkHK2CJAxm04SCGZ14fLKX/b1ZFSSqWHqAhuYWO7b6SHQ+NaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbOpGL7C;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0026B606A6BF
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0026B606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbOpGL7C
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923f5ac8741so5936956d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:21:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333676; x=1797938476; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IC8u0seUfyB70oLrUu3WHh+YXS033OLpuQJVj4NPjUc=;
        b=FbOpGL7CQ7Y02OKeSYvYDRm++3v8HDRBJvmlaaC8qzYyd1abetlUZk80uQOR7C2LC0
         XNM3vFGk/L0OpNMpOyCrvGwabq4vp88tFVITw6ifQ0/Vtsaur6yrTHFYraXisPrfuujR
         DXFKObvMYXbPIVml1dabXfByCOJAtafSCY+O5sTOdLnoBpahs8t3mfT7tu6pPwNt94L0
         d7vPtpkmr/NG1GGpuInrE/nEWOIC0pa36EOfoICXi3fuERzshiEF3qG+KDLx5oFZN9Lu
         eoyJ6SjJntaQzPOu9caGYM1L4KNK78/I+AfR1wlDawWFarB+LhtGltXIqNuWATwRXyhD
         1mGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333676; x=1797938476;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IC8u0seUfyB70oLrUu3WHh+YXS033OLpuQJVj4NPjUc=;
        b=urHsC6tKoMfLm/AOVe5j+5wFG07FmVURxCSvV8O1Z6Lj9tf7n3XghUts3MSBgZQYJc
         wtLpFRLZY0E02iCuxXwyT/7skyXUsnz9HHzng/DE2c1anZLlYDJAmHLlPW9cY39Ms3ws
         xhE1gTLJedb2BU89NFjav+kwNiAooZNIUWN6Mvc2p9MVJIW5n6554qLFVD+vtZmG0Wox
         kLNv/bUOGfUEJG3OjgM+PGkR9sEyIdniPs0XAgzy9cPeN2tYf/HvNELOVxxbF6QrUwon
         aTUdDXhyWfXmfbAPsT0S2n59ahZtjeY6Mfxf3Cse7wP0NgmgwqWb9I43Ch6yC60w9Crx
         7+6g==
X-Gm-Message-State: AB4q+uFZ/QAn0V1oy0bBmqlcREO+24YVpPIY6SsatIrn+bMDeJaSFWZa
	62K2QHnsc/8bWyJexcATnERHS/99eQIKc41a15COkoVtNfGNYUOkfn6sH/q2kWwj
X-Gm-Gg: AZFdTZfMm3wciS/jktwQNMI+/8+XVfyvCiLhDvtndt8l/w2KX+Dep6eRY4zuUIZXkS+
	cs0pJjqq2uktprnWMnVxIs21POX+OBiiC9lEe7JDfJ+7plIZdO1SCSkbEIuFNZSjUbZ/GWDeD3X
	w4vCN93TsC7h5I5u/C8dPp3Y08YtRcG9Y594MhnZesADr5qphtE/hDLO4fEfGi1+sfI+/JdaNEJ
	fkFjlwfIFv+RHx6yknHlHNMa5bh6fGtP4qz6TrnPULNoNhkMqAIjLT5sSa0p/lBYu4ri6fsIF3M
	RzGUYfrDb+mFVpkrzHerv6vZLGdjsWHux0z9YB+oR5ZwlTlEMcIcEz7ae0Iw3MAYg/MPxd+ITgX
	qgzF/XU+KTnnmTcyAV/F0dMhL9kf01B4P0w+4Rjm9GVAE/NarKYnpkxVYxmNB/DLINkn60XZhlK
	SRB7lJIPMbP0ux0rrr3CIzIioUOCid4uJdCjtQ16y0s2pJW6M2cF/tFcjQx+QK3PH+/a1tneg6C
	P1Ihrx+BHfkRUrb9k0S/9mpqU5uBg3pyvHeauaKiwnWrUlNXhez5Iq1PYHvGToaV6plxj8TF/uH
	LtCdxa6HJLaVrVdV+c6suagy8XHKeG9KYJfXcBftOPjJqEs=
X-Received: by 2002:a05:620a:19aa:b0:942:a42a:78a2 with SMTP id af79cd13be357-94caea41c9amr332369685a.31.1797333675752;
        Tue, 15 Dec 2026 03:21:15 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:2::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ee068bsm93153085a.13.2026.12.15.03.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:15 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Tue, 15 Dec 2026 03:21:03 -0800
Subject: [PATCH net-next v2 4/4] eth: mpnic: support configuring the RSS
 hash fields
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
Message-Id: <20261215-mpnic-rss-v2-4-3cf8fa0481f4@gmail.com>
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

Let the user pick which header fields feed the RSS hash per flow type
with ethtool -N rx-flow-hash. TCP and UDP over IPv4 and IPv6 each have
their own field set; every other IP protocol shares the IPv4 or IPv6
set, and non-IP frames can only be hashed on the destination MAC.

The device has separate enables for the flow label of an outer and an
inner IPv6 header. Both are set when the user asks for the flow label,
meaning the lone flow label is used for IPv6 and two flow labels are
used for IPv6-in-IPv6.

Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/mpnic_csr.h     |  2 +
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 84 +++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     |  2 +
 3 files changed, 88 insertions(+)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
index d7e874e07c46..0f6172cea1cf 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_csr.h
@@ -384,6 +384,8 @@ enum {
 #define MPNIC_RSS_ENA_L4_SRC			CSR_BIT(2)
 #define MPNIC_RSS_ENA_L4_DST			CSR_BIT(3)
 #define MPNIC_RSS_ENA_L2_DA			CSR_BIT(4)
+#define MPNIC_RSS_ENA_IV6_FL_LBL		CSR_BIT(6)
+#define MPNIC_RSS_ENA_OV6_FL_LBL		CSR_BIT(7)
 #define MPNIC_ACT_STG_EN_PKT		0x7800c0		/* 0x1e00300 */
 #define MPNIC_ACT_STG_EN_RSS_FIELD_SEL		CSR_BIT(23)
 #define MPNIC_RPC_MEM_INIT_REQ		0x780440		/* 0x1e01100 */
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
index a299dd785f12..a4ea32c8b492 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
@@ -69,12 +69,96 @@ static int mpnic_set_rxfh(struct net_device *netdev,
 	return 0;
 }
 
+static int mpnic_rss_hash_opt(u32 flow_type)
+{
+	switch (flow_type) {
+	case TCP_V4_FLOW:
+		return MPNIC_TCP4_HASH_OPT;
+	case TCP_V6_FLOW:
+		return MPNIC_TCP6_HASH_OPT;
+	case UDP_V4_FLOW:
+		return MPNIC_UDP4_HASH_OPT;
+	case UDP_V6_FLOW:
+		return MPNIC_UDP6_HASH_OPT;
+	case AH_V4_FLOW:
+	case ESP_V4_FLOW:
+	case AH_ESP_V4_FLOW:
+	case SCTP_V4_FLOW:
+	case IPV4_FLOW:
+		return MPNIC_IPV4_HASH_OPT;
+	case AH_V6_FLOW:
+	case ESP_V6_FLOW:
+	case AH_ESP_V6_FLOW:
+	case SCTP_V6_FLOW:
+	case IPV6_FLOW:
+		return MPNIC_IPV6_HASH_OPT;
+	case ETHER_FLOW:
+		return MPNIC_ETHER_HASH_OPT;
+	}
+
+	return -1;
+}
+
+static u32 mpnic_rss_hash_opt_fields(int opt)
+{
+	u32 fields = RXH_L2DA;
+
+	if (opt == MPNIC_ETHER_HASH_OPT)
+		return fields;
+
+	fields |= RXH_IP_SRC | RXH_IP_DST | RXH_IP6_FL;
+	if (opt >= MPNIC_TCP4_HASH_OPT)
+		fields |= RXH_L4_B_0_1 | RXH_L4_B_2_3;
+
+	return fields;
+}
+
+static int mpnic_get_rxfh_fields(struct net_device *netdev,
+				 struct ethtool_rxfh_fields *cmd)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	int opt = mpnic_rss_hash_opt(cmd->flow_type);
+
+	if (opt < 0)
+		return -EOPNOTSUPP;
+
+	cmd->data = mpn->rss_flow_hash[opt];
+
+	return 0;
+}
+
+static int mpnic_set_rxfh_fields(struct net_device *netdev,
+				 const struct ethtool_rxfh_fields *cmd,
+				 struct netlink_ext_ack *extack)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	int opt = mpnic_rss_hash_opt(cmd->flow_type);
+
+	if (opt < 0) {
+		NL_SET_ERR_MSG_MOD(extack, "Unsupported flow type");
+		return -EOPNOTSUPP;
+	}
+	if (!cmd->data || cmd->data & ~mpnic_rss_hash_opt_fields(opt)) {
+		NL_SET_ERR_MSG_MOD(extack, "Unsupported hash fields for flow type");
+		return -EINVAL;
+	}
+
+	mpn->rss_flow_hash[opt] = cmd->data;
+
+	if (netif_running(netdev))
+		mpnic_rss_write(mpn);
+
+	return 0;
+}
+
 static const struct ethtool_ops mpnic_ethtool_ops = {
 	.get_rx_ring_count	= mpnic_get_rx_ring_count,
 	.get_rxfh_key_size	= mpnic_get_rxfh_key_size,
 	.get_rxfh_indir_size	= mpnic_get_rxfh_indir_size,
 	.get_rxfh		= mpnic_get_rxfh,
 	.set_rxfh		= mpnic_set_rxfh,
+	.get_rxfh_fields	= mpnic_get_rxfh_fields,
+	.set_rxfh_fields	= mpnic_set_rxfh_fields,
 };
 
 void mpnic_set_ethtool_ops(struct net_device *dev)
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 97e9ec8cf55d..3b437121f262 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -172,6 +172,8 @@ static u64 mpnic_flow_hash_to_rss_en(u32 flow_hash)
 		en |= MPNIC_RSS_ENA_L4_SRC;
 	if (flow_hash & RXH_L4_B_2_3)
 		en |= MPNIC_RSS_ENA_L4_DST;
+	if (flow_hash & RXH_IP6_FL)
+		en |= MPNIC_RSS_ENA_IV6_FL_LBL | MPNIC_RSS_ENA_OV6_FL_LBL;
 
 	return en;
 }

-- 
2.52.1

