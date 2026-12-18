Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609023;
	b=cRmVShwXbuFrDcJUeT7W8pHE04FL9v1+4ZbKCeJqwfAqkpE1JtdRExR+UwNHKc2L+lOd
	 +qw3mXo03B9cE2qXSX3c5PRViCNFMV1FuJpTG8pDIgTFY9zHVK9s1N3k83S6CpVZmpXOC
	 xCwTHi/We7xtxWpkViTI3WYVgMbgewU1lDCROCoReHOSPcy2EPVuKQYjyq1tGGVzt7H9r
	 dUv2pbiy6kolxYrw60Hd5cnNc5WdtjXQGD8GFXhBhpSt0XnVtBD3fB+9qE/lIdJ/Qp2O3
	 TUVZzemBi3gfzbEuHOBQdk6T3N1R1vD+bcw/LK3Sb8THok3w35aB0uOzfg8Rgn+XTDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
	b=3YzKQdHjgY+o8AOx52d5fOrKU6fgfqzvutHdZnL5AMBUskRT4TckDETZCW/iVNf08+iC
	 dMoBdn+c4sSbAu18ERJNqrHe6y6T3S9PL9UPpCoRvLYpsS/9aQiY059QZaH+82ZCnSaUW
	 0uX6dVBjIbMYZHO3qZBhjexVwUz8kC5JQ61Wxr0dY1fhiNrqSO/fFGZp91h1feT6INbuw
	 RhnfyXddYuSx0FWjBfyISMF+50q6zQicAZL9mAAXlVk++XVJ/a/00FBH7NmuilHeZK77s
	 V+5W6zTZy0pGNP8EzqcUHpfzAF9aPYCV4FS81ld0J9bAX12xGpBuW/aGD2YHYvUv1Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o4fJUJGX;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E30B3606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E30B3606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o4fJUJGX
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso1188205a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797609021; x=1798213821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
        b=o4fJUJGXX7wGpr/ZJB55PrKvsJbiyyDubMm1aT0wN5ZC7BbWwJHo9QHm6XM8hraPNJ
         rqvlhfQUWBk1uEGgN4xoRrmabAzwTY5zqhVNmiEVZGdproZ5nl21Tv+v01EbAlFTPcM6
         6iQBx5O0RNuAm/1L4Yeb3xXgdJrWjQNN5FuvlSwAcJOCWkkJrRtOrv/r2D6unXAmQee+
         xyuh1B2vgs6zbbcc8T/ZCabzMdijRZbpNA59tUQGwRJGgQ6QTiSgn5Zi7W1rvf8yYOtn
         v3k5SB/gP4MKd/IbrSESHJLMD+PpyVtddQxd1l3U8AD43OliCktohLl7TrxOgFmAvrQF
         w7Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609021; x=1798213821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
        b=ZAs21N1lgcuRri8nU6ZBj1uDFz12OiZ3op/7tt+JwjN+fEYvvB9ogL0trerd5HcfFc
         6HSQ/CrzSt13QX5t51ESPHXq/EmMk/QctzoGSYvgTKro3qPFUVytUbi6RkVkBtFoxWkq
         igoRUiVp3YcmoCAZBiO6/9iLResaPhEF3MJ+NHjrs6MJBsDA713qD9MH4gM+LaQpiSWb
         KxmtSsXu8tqplPk5KD8x4pjUuP/VgCAQXT+yRaDF9TmbOAzODUonCcRBnx6jhv22oEVn
         HyZGJojtn+xYPFIu4fh6o9Iinnre9+sPKw2IU8uvElpidSidTaGGWBmibk1tcsXxaNq5
         Dqww==
X-Forwarded-Encrypted: i=1; AL+hErEIXZU+rpJtNGDdMJ7/2MWMwm6fkeDcut1nT3qzKlGVC4uN5CIRzsTZwQmjyObj77wVJQi2UPcqcwOI/1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uETPX4y+3FtuyKu2+mGnjmg5+DwA92oIFJhoRARe4cULWzIPLKV
	037O9YcL9CpRF8KzpiCqVZavUFva/MQZsoVd4ZJ2SJ5e76FNSHivQo0bxwSmY2iLjA==
X-Gm-Gg: AZFdTZfWhgxWbxgEz2QEj/TObGh72J2ZIlquETSTIw+gd9l7upbacS80I9z9gf4UiBY
	RCQ19Xl3z3fmE55U0raQcs52t6dhKogotlnNJ28ZykxwXn4qX8MnSkcS6SNkgykFC0BUbkEPw09
	ZqVNRi9lLUevYyw5rowRchxJxPwLDWCLLmppBjvb6iEiF7Nz3/3UmmsTmdmpb+e4sNYhBntNIPK
	h++/+kj1enA8VK8MImCP6PeTG+4vWQOv6E5fqo9hq3YBuyZ92N75zclaMo38yJhVXASjKq1QkBG
	2ky7KnYOA4nmrvfXvsdT1e8iv6XGM4/jPKaeeYh4ApSStnNpfynMM131DXbAhIU/dz5l0MolBsb
	n0sfPHBqQxozuQtVLhqSreU7HCJTuptBu7gMJXl/jnSvLwMHe/sLYEZNKrO7fvqYIQY77rbh/CZ
	XLYDhr80pINb3c+lBd+BiioWRv3dFGCBKUiwWI3uxtwwOcrVt4uFFEt/netmLiu1vNXoL/LO9z/
	eP0hLplBCAF/Az/QU3ly/bRbmMB2xms2Ur26IHC5JbEGTEdfPrXlpUIsfJtnkFpHa1bezhpjgWJ
	mdRTuEflmxEuVX6RU/UM/rYZem7l+smeGULVnkm/PG79LAs5yOzKyOQ95GzZjo8212ZL0wUOpk8
	Us6K/6jKeZn1Lg8eNa/+NTyDKbGYtU5G8rkg70nUNbm5G0mBJAoceaWOe4GKnXZpMKTmLdXotvB
	/Zz4h9QTx6tX6C42YLkcgqXi/gaKX1Z6hcpEICXGvUJvALQ2I9dPGIeFqngvHx+ZRsN+3AAxrvB
	CXjR5PMP2Rj5hWDMDgtZ+/xZwRaeNJJHk/RbtH+fsmEfoe6MsUADcVT7VdLbRowKUpCXk4YGjg1
	cD7jh2Etes26ibtu4jAiyYw/5j2XjtN35OTcbnHn8XU9OMnopFCkaG+p
X-Received: by 2002:a17:907:3c86:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c59914bd0demr24233966b.26.1797609021125;
        Fri, 18 Dec 2026 07:50:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe82325asm3317506a12.13.2026.12.18.07.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Fri, 18 Dec 2026 16:50:17 +0100
Message-ID: <20261218155018.993217-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218155018.993217-1-julius@bairaktaris.de>
References: <20261218155018.993217-1-julius@bairaktaris.de>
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

rndis_filter_device_add() adds a NAPI for every channel it asks the host
for and fills the RSS indirection table for that count. The count is
lowered afterwards in three places, and none of them deletes the NAPIs
above the new count:

- rndis_set_subchannel() takes the number of sub channels the host
  granted, which can be lower than the number requested;
- netvsc_detach() sets it to 1 when it cancels a pending subchan_work;
- the fallback in netvsc_attach() sets it to 1.

netvsc_device_remove() deletes only num_chn NAPIs, so the others stay on
the napi_list of the net_device after the netvsc_device that holds them
is freed. The next netif_napi_add() for the device walks that list.

When the host grants fewer sub channels, the indirection table also keeps
entries for queues that do not exist, and rndis_set_subchannel() sends it
to the host.

Add netvsc_drop_channels(), which lowers num_chn and deletes the NAPIs
above the new count, and use it wherever num_chn is lowered, so that
num_chn is the number of NAPIs added on every path. Fill the indirection
table in rndis_set_subchannel() once the count is final; until then it
is all zeros, which points every entry at the primary channel.

Fixes: 8195b1396ec8 ("hv_netvsc: fix deadlock on hotplug")
Fixes: 3ffe64f1a641 ("hv_netvsc: split sub-channel setup into async and sync")
Fixes: 7b2ee50c0cd5 ("hv_netvsc: common detach logic")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new (Sashiko on v1: NAPIs above the granted count never deleted).

 drivers/net/hyperv/hyperv_net.h   |  1 +
 drivers/net/hyperv/netvsc.c       | 26 +++++++++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   |  4 ++--
 drivers/net/hyperv/rndis_filter.c | 19 ++++++++++---------
 4 files changed, 34 insertions(+), 16 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fdab2f..c6033c4a8fb64 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -226,6 +226,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 					const struct netvsc_device_info *info);
 int netvsc_alloc_recv_comp_ring(struct netvsc_device *net_device, u32 q_idx);
 void netvsc_device_remove(struct hv_device *device);
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn);
 int netvsc_send(struct net_device *net,
 		struct hv_netvsc_packet *packet,
 		struct rndis_message *rndis_msg,
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index fc6548b16c91e..a9d7afce4a753 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -93,6 +93,25 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 	return 0;
 }
 
+/**
+ * netvsc_drop_channels - lower the channel count of a netvsc device
+ * @nvdev: the netvsc device
+ * @num_chn: the new channel count, at most @nvdev->num_chn
+ *
+ * rndis_filter_device_add() added a NAPI for every channel it asked the host
+ * for, and netvsc_device_remove() deletes only num_chn of them, so delete the
+ * NAPIs of the channels dropped here. They must not be enabled.
+ */
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
+{
+	u32 i;
+
+	for (i = num_chn; i < nvdev->num_chn; i++)
+		netif_napi_del(&nvdev->chan_table[i].napi);
+
+	nvdev->num_chn = num_chn;
+}
+
 /* Worker to setup sub channels on initial setup
  * Initial hotplug event occurs in softirq context
  * and can't wait for channels.
@@ -102,7 +121,7 @@ static void netvsc_subchan_work(struct work_struct *w)
 	struct netvsc_device *nvdev =
 		container_of(w, struct netvsc_device, subchan_work);
 	struct rndis_device *rdev;
-	int i, ret;
+	int ret;
 
 	/* Avoid deadlock with device removal already under RTNL */
 	if (!rtnl_trylock()) {
@@ -117,11 +136,8 @@ static void netvsc_subchan_work(struct work_struct *w)
 			netif_device_attach(rdev->ndev);
 		} else {
 			/* fallback to only primary channel */
-			for (i = 1; i < nvdev->num_chn; i++)
-				netif_napi_del(&nvdev->chan_table[i].napi);
-
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 1d43c73fd73f1..beaa67c0c9194 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -985,7 +985,7 @@ static int netvsc_detach(struct net_device *ndev,
 
 	/* Don't try continuing to try and setup sub channels */
 	if (cancel_work_sync(&nvdev->subchan_work))
-		nvdev->num_chn = 1;
+		netvsc_drop_channels(nvdev, 1);
 
 	netvsc_xdp_set(ndev, NULL, NULL, nvdev);
 
@@ -1034,8 +1034,8 @@ static int netvsc_attach(struct net_device *ndev,
 
 		/* if unavailable, just proceed with one queue */
 		if (ret) {
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..b42eaf44188c8 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1290,6 +1290,7 @@ int rndis_set_subchannel(struct net_device *ndev,
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hv_dev = ndev_ctx->device_ctx;
 	struct rndis_device *rdev = nvdev->extension;
+	u32 num_subchn;
 	int i, ret;
 
 	ASSERT_RTNL();
@@ -1318,12 +1319,12 @@ int rndis_set_subchannel(struct net_device *ndev,
 	}
 
 	/* Check that number of allocated sub channel is within the expected range */
-	if (init_packet->msg.v5_msg.subchn_comp.num_subchannels > nvdev->num_chn - 1) {
+	num_subchn = init_packet->msg.v5_msg.subchn_comp.num_subchannels;
+	if (num_subchn > nvdev->num_chn - 1) {
 		netdev_err(ndev, "invalid number of allocated sub channel\n");
 		return -EINVAL;
 	}
-	nvdev->num_chn = 1 +
-		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
+	netvsc_drop_channels(nvdev, 1 + num_subchn);
 
 	/* wait for all sub channels to open */
 	wait_event(nvdev->subchan_open,
@@ -1332,6 +1333,12 @@ int rndis_set_subchannel(struct net_device *ndev,
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
+	if (!netif_is_rxfh_configured(ndev)) {
+		for (i = 0; i < ndev_ctx->rx_table_sz; i++)
+			ndev_ctx->rx_table[i] =
+				ethtool_rxfh_indir_default(i, nvdev->num_chn);
+	}
+
 	/* ignore failures from setting rss parameters, still have channels */
 	if (dev_info)
 		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
@@ -1570,12 +1577,6 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	/* We will use the given number of channels if available. */
 	net_device->num_chn = min(net_device->max_chn, device_info->num_chn);
 
-	if (!netif_is_rxfh_configured(net)) {
-		for (i = 0; i < ndc->rx_table_sz; i++)
-			ndc->rx_table[i] = ethtool_rxfh_indir_default(
-						i, net_device->num_chn);
-	}
-
 	atomic_set(&net_device->open_chn, 1);
 	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
 
-- 
2.53.0

