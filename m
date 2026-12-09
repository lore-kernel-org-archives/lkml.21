Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849016;
	b=Euhh/4e6v/L+0Illimn+eckxeoQVDI3ixqzRF/ozAqYia9reBwj9TZyH+Zz141Ck+Kat
	 TgUc5714axVUEdZkREiLIukVZAfv/61r335T9OktNWbgr0veaX9u8es9kJJk6hq0jhA3W
	 XJiFDt+NsgquzuPtyfse949Gf33UlmxYhCSwTLIfVoVC/HS71aQHvX+/+hiJcjhn8JE3d
	 txokZzkCN0AC2EYBmZLgzZpCh7oXq1TuZmys7A5+r9TTRuhqjk0B7ZJSY37W/B7YV85a7
	 e8RiU/orLiwNu69d1qhv42tE7j2LyEIkw4RJXHVlsdrdiUCyggvhfVzJlcStQ+ZC72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
	b=RHS5HiXzpKkBKWdS0ceMGnX3SHb3F//U6VltcOnE+CxIIu/dhripJ857YdujRo1oj26T
	 HGs0RGAnOYEl+C9X3inUD20bh6XbzIhPOHIqGAEIfQChExtRAT29hx0sf8qTl2nNxR4WC
	 HU1xy+VQRDV1/kNvs/fYO01AgwtEX5fawA9o1j080dPILBanCiPT2E5LPPZ0vVZRohZ5J
	 u705R4wHQM3xRewGvICiU8xF3qYDjyuLIA4Lj+y619hyJk8wCIGou1WyYcVevwnQsU6VA
	 LCLpR1B2Hvp9pSGldC7hpxy1cKsyJMtSYuuA+q5OoXaLXYza7iJnXqr0hZ07Dc90GSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3zhtyf;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90E7606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90E7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3zhtyf
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b503e2a87bso15071707b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849015; x=1797453815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
        b=Yk3zhtyfVez3uOuG7lhkaNG8p4EYIRnKvh+vAe/y47z+m+1fi4A95VnYnPxqrJvnXi
         OStZwoANmwNk0gas6WW/GnIIOqUYz1mF96PSIiVtG0+O30gYa0WI4JIGHZHzTSA1WnjY
         1lpwUCusX/ZAN8CN2oA+VetBsX+qpxUdEUewAyBNYwa8AESxWqetL/zQ8CQupJxg6f8O
         2CAN+uKnlKz7vwzGuvvC/vA+A1D5YnxlA2ptD5O4gSSejCbayItbHypOLyKpEH6qvTTJ
         fgiZNND1ieHkKKq8Ro2tmX8AUYZGnYuS0H+/yrLqD/AI9CRsJ+HzBB2o+2sJciJsHXz8
         yb0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849015; x=1797453815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqYO50q/lIHBrZPnbwopnOIJwUq0HA5DlwvW/A2LXDw=;
        b=InvWwRo8u1lcDeb16qkDdotA1cuG76cc5Z+MpB5++zyM5WyS66cuhSgiT+DPL+USBU
         ZJSTBzSbW5fj3wgSNfBW29fdvdyKGBImvv0rntCMLca7/MGpAAAp+teV7xqyeHlzVowm
         hO6L6Ee0IQPZJ93mGdcT4+J97/v8JriARYB2MSRTAnWOn91TO9CxQzmxj3ENddjsPRST
         b6hW2B0/Kzq+xYPJjZ95ufQbsX6gV9R+Rb6fm0ONbciWoDkZllrqgo26FuZiMFc/+GAq
         NZAT9qLuwWffI1nWTRcp5ln+hbw78/oZFs5Rl+yLZL7Kn4cTErZO4mg/YbWrkXnGfP3P
         3j+g==
X-Gm-Message-State: APuU4Z979KJYV1Tqo+H8bIuQ1uW3yDQPTmu3rqWcujeNNZPF8fdJMPQ5
	nKZhwxk1GAQAeM6c3HTgftvOjIgnawCivfu0VJl3b4vjxdgvdV5MM7Q0
X-Gm-Gg: AZFdTZefSJJl+/o4/VWzJ0Sg820F0QA3z97ZERN1HkRG7s+1eltfGLGa4lh1NEsUctU
	FqUQZKmHQCMcQNeN1X5XRwS+y8zG5AptwOuKrWniwSPx+VmZv8d7kTTlMv+maSUIMtDFtQFtRzV
	sy1Pk+ubLDNNra/H2ivT0IMrUR5SX2IXJJusGSX8yZnGC1BBuzDGzmbDmJW6x98ipV1ZotAFYCf
	dq8+2y82hGca3WF3GMW+9meowHUwCRiB4YmXtb9xfw8uHPGb5373gVFOsKxUurET3kzQsFuLU/w
	jvDL3bB839JkLbJZYlOKjjmnKtbNJDMWCWDhLLHR94fwjT5TGj5qfI8cMyPV2CosA2J1kHMfW5j
	N/0RtH2SSubRTx04nTo+IelnZ4g+J7KAbrcoIW470Nmv7ZCSjze/yQ42gAwbY9RRLbiPPiHEXax
	t0iWD76FTlBfN9TOAgA2vA9+/Gsmykqjr6kz1pqajgSfykmXg+X97vzSNRTimvRnxgKTb0vLuzb
	ufV4kfd31C9FMZ5JPR1FfNAUPnmB+QKkIN7MHiMiuMNq6A1Fy3dQzFXOpqJ983i0yqFGjcxHHoN
	tvh1UIlu7lE0OivLXOBJQluBCg==
X-Received: by 2002:a05:690c:28b:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b735ba75acmr21126037b3.55.1796849014969;
        Wed, 09 Dec 2026 12:43:34 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:4::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366d97efsm14974917b3.35.2026.12.09.12.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:34 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Wed, 09 Dec 2026 12:43:21 -0800
Subject: [PATCH net-next 4/4] eth: mpnic: support configuring the RSS hash
 fields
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
Message-Id: <20261209-mpnic-rss-v1-4-76f5baa71327@gmail.com>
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
index 40b071ccb259..b28855077f89 100644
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

