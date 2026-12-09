Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849014;
	b=4Pmd8RvLeLy0QcHdMuQEt+93hO2+EPubRMMA7dxFJ7hU7vo3Qrc9oKYPcu+zC7x9KwQW
	 cIUrA1V/wnFOzV/gPUmPP+nw2mXuvPDJn1WQkRlrGPJDYe3eiIXt/Z+GfnwscoQwEF1oN
	 SXhrKK+ZOIDlTKpj1sZ1Bo0IammSZQKlA1VI41UvEyD2JsvFLuqEmX307DYeUmb8dtNuv
	 VqkmzGxoHDaWlTWGBhwmvJwulw7bvCZg6w0eXsinRsaAjXPVXmDrFUsnUml+NTmfnV5nz
	 dJ49BWWiEuXLjwt6cESO1+1bvfQzIg5PnGHhzFeBI8QynhJwJArS+BIsGFO+/s7vNkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
	b=kKDXzYCo5+aXv1gVQ9xkl9nQ4RNZmA9mA3nDzY+I7rNSn8/xxYvruv/mRDuuJb5NkULD
	 Mus8FXo0zaKNPPm3+IARw6vAiKMzp0S5AXWXkUHxpO/SGks6+18U36CX/gHf5zm0afkIV
	 hpbeBroZISsJhA2f/r633dfaVSm65H37cj1Pj8dMA1GseYK3i129W6ABfzhFTTc1GZMdl
	 KbV+K+yCUcq0GTPQNNJvzNJXWo6Qso7r3hB+/yt3zrPVGdMawOjQVV4aiFouGIV29qOQq
	 R3UxyZkkICYEhqyiP1FtYknN9R8Uxd5n20en+3FWHXKckjP5vh0y7oSSx5hVX33BQvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFHEeCvN;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92AC606A682
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D92AC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFHEeCvN
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4efdc8c20so10068727b3.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 12:43:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849013; x=1797453813; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
        b=eFHEeCvNyrt7tzZBDX4GWcW2+JCHv+3J2hKO7srz5ZE1uiiL4+mdbHk+jLdjqvueVu
         bxEK8SWEz8PyalOnm18FXwYyp9cpRBaaz2nA6Gzf36FN2OIIxrDQRuMj6zwAqzCroamr
         +MNjLl+FHHbf6CL0yxrVpB/+o4moi4koPcW1luyK6fK1YR0tpXnhQ8snIAYRTaZisgwP
         12ZEiyxhNb5cJoLhhSfFuNK6cYCMH1AkBw/kepOHedWkKVymzfppsN/VknC6/963W3tW
         4eKJBV7BvkVFxaQl1EQIc+whPjlQxfQYuNSuC5acGchRrdmUxS525SWo5if5a5a/WWFQ
         mzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849013; x=1797453813;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3PMyPRRHz3N+OVrwDKOXCl5jLd9RtZnBUoj7WIeRCdQ=;
        b=n93daCwpbxrzhviUYlScFF9d8dsWtYxVJfhTV9hF6hl2yrprZslraypsoyLEobu07h
         RYAyKkCZYftg0ydKPE0x3V2uO9Hag4ho1P3x+K5gbc4Y+RMDCXEv8FQ0mXJOf96cZhuc
         XKMq6TH/XrLtsCeFifhezw/95tw3e8IrbjW9ieISYBZuvW7CApDTGCncOmRO29H/WkU2
         iE4m67rch36qN0J4Bu0XuZYeiAU+KxbI7MnSJRSRx31+TnCHuLj9tmUqQf7UdCx+TeMz
         Y6SacaKnYgAiYGEfXRmL9mS/J0inmIf+ZvIx3ED35Y6K81mnXzgPd7jjwJb3z23Ku7xR
         t0Pg==
X-Gm-Message-State: APuU4Z9oyZrRyalP9ftH8CmMPsF5UjvIVRCSW1tKnCF63fXH9fqB5I8e
	6x4LqdN63HH1+PPOyzCkBf0+j4+NiK/TmWnaMvrmNIayhqu3hRVfiLcq
X-Gm-Gg: AZFdTZcZ0M2Hx8kmknilcF9ne18mpQXAX50Pkg7isE76Nyh56nazLZVLOGnkKvx9GaR
	T697ftIUE20WyIHFMepv7SXiNUWkf0IUK3bPDgrWB7mQ0At6H8DeGy5lQzmcpKB4CJNrYbpb5SO
	1O5F3DGIFkVUUytfXvCPKYcoEVBfDINRgWrzs+0Ga09KwapSAJIgzkpyoSKrHa3nrV5LNlB3Oad
	H6R7D3kebkyUDYsi+Qgrsd//dN+U6ajDee73LbldzSKa5wgAwpiORyEwpbM/F/x6/MXmMBRN5vW
	awShgEmqjbxfQpYLFo7FxsGUilcNGWsnsPJ+R1jn8V9QjccYekUp2xtQO//KPzuWLQ4sda+3qos
	8Ulf/sa0ohxng7ivVbFbz8Y74SnLP4Pd3rlcSLagLhViVUEcWUIu0aA8duyTdlaZO2ZAJqgQwqs
	p/1YgBylgJXPEcXIzrOUYpZDbscZ35fv24odG3gncp6SAVoJaXVl9CBNVHpR5BQ9XlzrCoYFztQ
	jh/7CDPUuQj0Ytu/674ZVx/CsGXlwV2zk2DWx+KUVaJ9HlvQrAFJx609iU2ZAlyuWTAUVzniAvd
	H7qlswIOC2n6z0vR4xQnFlZsuQ==
X-Received: by 2002:a05:690c:60c5:b0:8b5:6873:52c2 with SMTP id 00721157ae682-8b735789ca7mr22860247b3.0.1796849012866;
        Wed, 09 Dec 2026 12:43:32 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:3::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ea58asm14941617b3.37.2026.12.09.12.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:43:32 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Wed, 09 Dec 2026 12:43:20 -0800
Subject: [PATCH net-next 3/4] eth: mpnic: support configuring the RSS key
 and indirection table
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
Message-Id: <20261209-mpnic-rss-v1-3-76f5baa71327@gmail.com>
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
 bpf@vger.kernel.org
X-Mailer: b4 0.13.0

Let the user read and replace the RSS key and indirection table with
ethtool -x / -X. Only the Toeplitz hash function is supported.

Signed-off-by: Daniel Zahka <daniel.zahka@gmail.com>
---
 drivers/net/ethernet/meta/mpnic/Makefile        |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c | 83 +++++++++++++++++++++++++
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.c  |  1 +
 drivers/net/ethernet/meta/mpnic/mpnic_netdev.h  |  2 +
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.c     |  2 +-
 drivers/net/ethernet/meta/mpnic/mpnic_rpc.h     |  1 +
 6 files changed, 89 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/meta/mpnic/Makefile b/drivers/net/ethernet/meta/mpnic/Makefile
index 1910df806d77..d31969343d57 100644
--- a/drivers/net/ethernet/meta/mpnic/Makefile
+++ b/drivers/net/ethernet/meta/mpnic/Makefile
@@ -8,6 +8,7 @@
 obj-$(CONFIG_MPNIC) += mpnic.o
 
 mpnic-y := \
+	mpnic_ethtool.o \
 	mpnic_init.o \
 	mpnic_irq.o \
 	mpnic_netdev.o \
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
new file mode 100644
index 000000000000..a299dd785f12
--- /dev/null
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_ethtool.c
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) Meta Platforms, Inc. and affiliates. */
+
+#include <linux/ethtool.h>
+#include <linux/netdevice.h>
+
+#include "mpnic.h"
+#include "mpnic_netdev.h"
+
+static u32 mpnic_get_rx_ring_count(struct net_device *netdev)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	return mpn->num_rx_queues;
+}
+
+static u32 mpnic_get_rxfh_key_size(struct net_device *netdev)
+{
+	return MPNIC_RSS_KEY_BYTES;
+}
+
+static u32 mpnic_get_rxfh_indir_size(struct net_device *netdev)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	return mpnic_rss_indir_size(mpn->num_rx_queues);
+}
+
+static int mpnic_get_rxfh(struct net_device *netdev,
+			  struct ethtool_rxfh_param *rxfh)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+	u32 size = mpnic_rss_indir_size(mpn->num_rx_queues);
+
+	rxfh->hfunc = ETH_RSS_HASH_TOP;
+
+	if (rxfh->key)
+		memcpy(rxfh->key, mpn->rss_key, sizeof(mpn->rss_key));
+	if (rxfh->indir) {
+		for (int i = 0; i < size; i++)
+			rxfh->indir[i] = mpn->rss_indir[i];
+	}
+
+	return 0;
+}
+
+static int mpnic_set_rxfh(struct net_device *netdev,
+			  struct ethtool_rxfh_param *rxfh,
+			  struct netlink_ext_ack *extack)
+{
+	struct mpnic_net *mpn = netdev_priv(netdev);
+
+	if (rxfh->hfunc != ETH_RSS_HASH_NO_CHANGE &&
+	    rxfh->hfunc != ETH_RSS_HASH_TOP) {
+		NL_SET_ERR_MSG_MOD(extack, "Only Toeplitz hash is supported");
+		return -EOPNOTSUPP;
+	}
+
+	if (rxfh->key)
+		memcpy(mpn->rss_key, rxfh->key, sizeof(mpn->rss_key));
+	if (rxfh->indir) {
+		for (int i = 0; i < rxfh->indir_size; i++)
+			mpn->rss_indir[i] = rxfh->indir[i];
+	}
+
+	if (netif_running(netdev))
+		mpnic_rss_write(mpn);
+
+	return 0;
+}
+
+static const struct ethtool_ops mpnic_ethtool_ops = {
+	.get_rx_ring_count	= mpnic_get_rx_ring_count,
+	.get_rxfh_key_size	= mpnic_get_rxfh_key_size,
+	.get_rxfh_indir_size	= mpnic_get_rxfh_indir_size,
+	.get_rxfh		= mpnic_get_rxfh,
+	.set_rxfh		= mpnic_set_rxfh,
+};
+
+void mpnic_set_ethtool_ops(struct net_device *dev)
+{
+	dev->ethtool_ops = &mpnic_ethtool_ops;
+}
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
index 634d8c8006e1..28147870d3c5 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.c
@@ -417,6 +417,7 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd)
 	mpd->netdev = netdev;
 
 	netdev->netdev_ops = &mpnic_netdev_ops;
+	mpnic_set_ethtool_ops(netdev);
 	netdev->stat_ops = &mpnic_stat_ops;
 	netdev->request_ops_lock = true;
 	netdev->priv_flags |= IFF_UNICAST_FLT;
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
index cbc397dabfc1..26eb06c5dd15 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_netdev.h
@@ -74,4 +74,6 @@ struct net_device *mpnic_netdev_alloc(struct mpnic_dev *mpd);
 void mpnic_netdev_free(struct mpnic_dev *mpd);
 int mpnic_netdev_register(struct net_device *netdev);
 
+void mpnic_set_ethtool_ops(struct net_device *dev);
+
 #endif /* _MPNIC_NETDEV_H_ */
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
index 8f47188eff89..40b071ccb259 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.c
@@ -132,7 +132,7 @@ void mpnic_write_macda(struct mpnic_dev *mpd)
 	}
 }
 
-static u32 mpnic_rss_indir_size(unsigned int num_rx_queues)
+u32 mpnic_rss_indir_size(unsigned int num_rx_queues)
 {
 	return max(MPNIC_RSS_TBL_MIN, roundup_pow_of_two(4 * num_rx_queues));
 }
diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
index ab3de1139aec..0b051e4abc75 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_rpc.h
@@ -60,6 +60,7 @@ void mpnic_promisc_sync(struct mpnic_dev *mpd, bool uc_promisc,
 			bool mc_promisc);
 void mpnic_write_macda(struct mpnic_dev *mpd);
 
+u32 mpnic_rss_indir_size(unsigned int num_rx_queues);
 void mpnic_rss_init(struct mpnic_net *mpn);
 void mpnic_rss_write(struct mpnic_net *mpn);
 

-- 
2.52.1

