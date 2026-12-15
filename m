Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333675;
	b=rbEXybe8hhlYkI2HsE/iTrZXbF5mYF1jAlHace4djwb+RZTp+tZvA928aMI/czquUVuy
	 DEJCDW7OcSq/Q9oxp/giCnxTTXzuF/9J8nLFurYLpnfBNEwIPz8uPz6zJzAQf1VRZbxEk
	 YtHQu6Tj33gOqXNil/rldKiVDYh1AAQXUBEk6PRtShobTYRSmCunlbkQyJwfcr/wjQqNc
	 uZGn83fswiEqbkYV9MByGTke8G8m1i1X8h+T5LHR3Z4BbJhoTGvG2byXLtRUZkbmynyy6
	 iuwuCo2gauS+h9H6fzqaCl2k/A+TiK0c9eYgw6YZrZ6yIMNkPSVAfDZiNT910Bbz16A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=sBFhu2ho0tnNl3XDyl98PKLbvN3mhrYYXpWFCpa+8dw=;
	b=cayO/LC1mjHbdBn7r8CguRVzbUxGWtgyPKWBfssHv3HTL3xHA9pASww74w/PEbN95zb8
	 oEIH33Xw+0u+gOKD0QDybMpkB2/gKcPMaVtSjSjW1fwYctfyRwTCAmNEyQKlcqqLhLqjH
	 L2Pf69Bp3Lp3txTJw/pgV7iywZzkDbeS9W91cApsJ7czQyktNmAYAbwArrvyU4hQA5mg3
	 WscWLZFOtn4DHjZe/VvlbF72AduE9crKk0VgX0JjP356xfPdtXkc5aZvtnf4t2SOCI5Gk
	 F2nPGfivjTZnHrcD1JtcKdN23Z6iAE2AA6c2qYFqI8KPrtkVZ41M0yUbdKtmJMm8x9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzkITDge;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD8BE606A690
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD8BE606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzkITDge
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-9495c633eb5so37549085a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333674; x=1797938474; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBFhu2ho0tnNl3XDyl98PKLbvN3mhrYYXpWFCpa+8dw=;
        b=UzkITDge556ugH4X4+Ens/XiC18jXEmFjqQDI7AG+TcNNlemsLc141IEgU/TDxALqd
         b/CAbm2sOtbQSQt1Bu4+Q0fBqZmRB0BAEZ14LuTn0qNdRlxk1U8fgyc8gZkboBCuyHF2
         xTZOshWPwNb/GrM5+MVZ8pyFVdAkSJow8bQhJcnaAuC9xMzj5gVIAiDVjrQ1j0S6j9wx
         7y7txL+205g4Ihvbv13Kq+ucAqx1matuJlw/MbL4uyYB2R3Y+b/0yWw9GKiCX8Lxi5ej
         59fRjoL9CMik1HTQJ8VZMmO9g5C+Usz8Coayh74xwFIw0PowHy49FbllJ6Xak5qOFxD0
         2hUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333674; x=1797938474;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBFhu2ho0tnNl3XDyl98PKLbvN3mhrYYXpWFCpa+8dw=;
        b=kM+3SBLP+TnkHi9sIVjc4MZegIJoDlAAReiPXTGCHgrAgsg/mVjaDxx7GmOFGd4EAO
         0wUwp0ihprFxchx5HDxyJTD2sX+8U9wHvX5BO7TlYzS1PY5cCd8wTDE3pQ3T4Ez7PaWC
         ZNeoqOEr/wClc9p8fu+qexfzRCqi65yh4FfDTXi/S0YN65I7TNZ7EuTyVXV5PTrBCwd5
         HA6m+RGeLHCF8PL0kWeHYWU70ffvvMMUWzfRknYYg9HKT8t46XYIPICUO0o9yGuCW2RF
         BP7n7F84d5D8XtB1qb0qK4L8KzALeSHhoTBRg/OG0iEuU4dCLIPZtD1jznBlQ/gJuysI
         xGNA==
X-Gm-Message-State: AB4q+uHi60AdL1QzuqdG2BBij7L5/FFk1fTxv03PiIS08zOqUTnESbry
	ghoFZFayhVqlN0ggAe+NxmvvIMwA/DYKnM/N2smRYQBUSXq/24lk5fus
X-Gm-Gg: AZFdTZeppP0irn9DPedC81tFXZDutF6Rue+hQFtwBdeU+ilyXzpB+qOme0hL3RyABMJ
	2rismABqSAQF1YhLR62ZbPHj8QHLRkOEPPtbHv0nnf3F7JpwDzjGW9GRJKM1+8OjlEzn1i6l4Sn
	hImM4cpurm9ARIr0qMTJIhMA4J773rke7uWwJuYScBcZvJG8Cd6VznxsQA7GPvcsQUyw5T2JycB
	uxDXPpHTiseY7qaWIDk9SK7/DvZfV+7Rj0wRKdUYlQxwTrxEfj9M2yZHqHaa7Y1A2f9gbUOVGpI
	YS86ctApRXsYkZz+0XEnQytNoFC8RPhoTYSHW/yEkTJ/hqRWgphmrBnk1X0KJCgFB9deFXb0+RP
	vA6BD/69+OqHwUOGhlNquFKGEZ7XUO3wSfxsv5UxO2f+hFbHhuaGhl3pAA1jCtkPmLOTE0ucQGX
	Tkgwann4vSub4EOKvMcOyUyJtVlKaxVVlnp1tLh1SxxptXkdhTFN6Q1D9GwwvlUt2JtpXUXn7Y/
	NfKcgOgMYJ8LIevW67Kj8k8fVcBangRH5RFwbVYAqZp2I+hMAOMeuOBfbRAfnpfLLwmHYicTrhJ
	KxyNfRMI4wsTJZ239Lvyd+FDTN4=
X-Received: by 2002:a05:620a:1a10:b0:94c:981a:7441 with SMTP id af79cd13be357-94c981a7697mr1012650185a.64.1797333673733;
        Tue, 15 Dec 2026 03:21:13 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:75::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ee08e2sm92321985a.8.2026.12.15.03.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:21:13 -0800 (PST)
From: Daniel Zahka <daniel.zahka@gmail.com>
Date: Tue, 15 Dec 2026 03:21:02 -0800
Subject: [PATCH net-next v2 3/4] eth: mpnic: support configuring the RSS
 key and indirection table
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
Message-Id: <20261215-mpnic-rss-v2-3-3cf8fa0481f4@gmail.com>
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
index ddc8b4f7c3a6..97e9ec8cf55d 100644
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

