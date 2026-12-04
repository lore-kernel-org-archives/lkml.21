Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.38.203.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398184;
	b=2DQEta68vTlQcDcwiNpxKZvZ2xLmHknk4Cp/r6XRLI/bC4YBM6fX4HU9p+okP5jUkx5X
	 9tE6+qYsrOFvy6sMr1TKVMr1oaJzBL2Cww6qtPIqYh9aq55rL7I5YDJaiWrNx/xJyHJT4
	 9W/EAGGk4xFhYutRSEdehrmxn4OkQBbABh3PnH48QvPCqBJR8QkXeiog22oYUCUKtXZgC
	 UtPY0lssOcd94LyI7KCR9MYeV5bXBq9m5eSxsbBUeF0yR4l6DkyIEBWcQDWm/6J9WRx1p
	 xHDlpnJx+WBDPys+Tcu6aQkF2RxoAEg2xyjSOCMg5cV1vbuwjr8gjZtowFORw8diCCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398184;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Outbound-Client-TLS:
	 X-Outbound-SMTP-Client:X-Outbound-Node;
	bh=s+DycJuZVUunC8tcA7LJsae2ic8utOxmAFFWnkiV5e0=;
	b=1M/WdW6tB8WRIuDxrkO+aC6IHT1/oIF1dTquIdWr8wPmyinbsk8JcedR8805x/gVXnfq
	 2twbZaxjDEWJ+4tQYw+QWBagWssfvLGdXOrgvVLWUpwwE1YbtJkgOfepwTjEdlZTy68gL
	 PLboPuglDp7xvK6Y1gCKd/EPq+hPG1myT/426nWVY6U82jZ9uJXSVNt6UTxFSMZbSg9FD
	 G+C9aHQfYTGO2H4c93Fo5xh/HHHDekbAn1RsCpGFM3uaF7ZDZplcSzXgq0f3YsIedxfDT
	 bCm2GcJRPoXbbRfE/mna6TRnAJgFXmM5epd9cTESZtIjcaww2eRUS6YHlAznhm2fr1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b="BEX4vbU/";
	arc=none smtp.remote-ip=173.38.203.51
Received: from aer-iport-1.cisco.com (aer-iport-1.cisco.com [173.38.203.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E365606A330;
	Fri,  4 Dec 2026 15:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E365606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=BEX4vbU/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2729; q=dns/txt;
  s=iport01; t=1796398183; x=1797607783;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=s+DycJuZVUunC8tcA7LJsae2ic8utOxmAFFWnkiV5e0=;
  b=BEX4vbU/PbhY7vCRFRy26bspnhXN9vBsrmn2YIt+YDRiafz90XW6aEN8
   othOYBEyUqGmfhxSfyRxDr5Wc+pvSJFzlLQPM3rglGsTl08V4LPPipjeY
   BPtjKnm4iDhLIe3jJnWXRnSjJ+k/q63sKDB+Q4f0TjOfiffHThvcdccTd
   zW4xt2jq1b9VxwXRTUP1CK9nuw+c5dbouv91v6Vtz1ZkFn1JxwhT8F5Ec
   GYbqlnYDsxVTDMx1dnNRLU9TLu6tosP2goVQO3dxHpher7Huzohmz1bst
   RvaLEDO2tX3jjUiDA0k5zAsZkosfwmLRWvhWRbT0fIgiHD20CXrlT/Edj
   g==;
X-CSE-ConnectionGUID: YmLVWzTOT4OGpY7+QV7FAA==
X-CSE-MsgGUID: d309rVUSQK21UQULHBioYQ==
X-IPAS-Result: =?us-ascii?q?A0BGAgA52xJr/85K/pBaHgEBCxIMggULghg/gVVDSYRZj?=
 =?us-ascii?q?1OCIZhLhWIUgWoPAQEBD1EEAQGFBQKOJAImNAkOAQIEAwIDAQEBAQEBAQEBA?=
 =?us-ascii?q?QEBCgEBBQEBAQIBBwWBDhOGXJATAgEDI1YQJQImAgJGEAYBEoMCgnUDuQZ6g?=
 =?us-ascii?q?TKBAYR+2UuBaAELFAGBCi6FdIJuAYFyhAo7hEMnG4FJRIEVg2qEKoN1gmoEg?=
 =?us-ascii?q?xwSglaXLgk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUHRIPBBYyHXAMJ?=
 =?us-ascii?q?xIpFy9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBk6BKAIGgkuCAAIBRkEOB0VTC?=
 =?us-ascii?q?SVDEkckIggSCQETGiwKgRo1PAkmPxUMZwgDGgVAAh8IAg0McjkQMBwkLwUXJ?=
 =?us-ascii?q?jwbB4EMJx0bFw4CKAYVIQuBCxoFBzQYDUgRLDcGDxkEPQFuB5R6gi1gAhCBD?=
 =?us-ascii?q?yVagRRVk0KDEUmNXWuhEYQtgWmgETOEBJNmkwkuh2aQdCOCNqEtWYRrgWg8g?=
 =?us-ascii?q?VkzGggbFTuCZ1MZD44uFoEUAQGSBwG8BCcyPgEHAgcPAoFzkgABAQ?=
IronPort-Data: A9a23:hPFyk6j5ugA49dANXkhs3v0nX161nBEKZh0ujC45NGQN5FlHY01je
 htvDzyPMviKazf1Ko0gb9618EMEsZ+Bm9A2HVBq/nszFC5jpJueD7x1DKtf0wB+jyHnZBg6h
 ynLQoCYdKjYdleF+FHwdOCn/SMhvU2xbuKUIPbePSxsThNTRi4kiBZy88Y0mYcAbeKRW2thg
 vus5ZeOULOZ82QsaDxNsfrf8EoHUMna4Vv0gHRvPZing3eG/5UlJMp3Db28KXL+Xr5VEoaSL
 87fzKu093/u5BwkDNWoiN7TKiXmlZaLYGBiIlIPM0STqkAqSh4ai87XB9JAAatjsAhlqvgqo
 Dl7WTNcfi9yVkHEsLx1vxC1iEiSN4UekFPMCSDXXcB+UyQqflO0q8iCAn3aMqUp/8JJPnNy0
 sBEDx8VX0/Avtzp7puSH7wEasQLdKEHPasWt2slyXTSCuwrBMieBa7L/tRfmjw3g6iiH96HO
 5ZfM2czKkucJUcXZD/7C7pm9AusrmL2bzxDqFGVjaE2+GPUigd21dABNfKLJoLQH5sKxC50o
 ErKpDyoGC8nD+W8k2O4y0+IpsXOmhLCDdd6+LqQs6QCbEeo7mAaFhATfVeyv/S8jkmwR5RZJ
 lB80jEio4A880mqRdnwQVu9rRasoR8YX9dVGcU17waCzqeS6AGcbkAJQiNEYc4rqOc1SCYs2
 1vPmMnmbRRvt6eQUlqe+62SoDf0PjIaRUcBeCUNZQgI+d/upMc0lB2nZt9lHLS4kZ7zFC38z
 i6iqDU4gfMYjaYjz6yx8FbGqyihqpjAUkg+4QC/dmak6B5pIY2ofYql7XDF4vtaaoWUVF+Mu
 D4Dgcf2xOYDEZ2AigSTT+gXWrKk/fCINHvbm1EHInU63z2g4TunOItX+jw7fBovOccfcjiva
 0jW0e9M2KJu0LKRRfcfS+qM5w4ClMAMyfyNuijoU+dz
IronPort-HdrOrdr: A9a23:0JH+oq3gMM02hzRbAvjUAAqjBEQkLtp133Aq2lEZdPWaSL39qy
 nIppUmPH7P5gr5N0tMpTntAsO9qDbnhPxICOoqUotKIjOHhILAFugLhrcKgQeQeBEWndQw6U
 4PSdkaNPTASXV3ksr+5hC1CJIDzMnvytHQuc7ui1pgUg1ubbht9ENCCgidGlBrXwUuP+teKH
 Pl3LshmxOQPVIKc8+8Gn4JG8LHp9HNidbaRCRuPW9e1OFL5gnYkoIT1HOjr2wjbw8=
X-Talos-CUID: 9a23:rp2rnGB+7LiwZMX6Exhi0HArCPwCTiH642/hfAyBNzlHYZTAHA==
X-Talos-MUID: 9a23:65ZHCwbDU087neBTu2S01StcCfxRwP73NXkwtbUsus61DHkl
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,78,1794873600"; 
   d="scan'208";a="64622672"
Received: from aer-l-core-05.cisco.com ([144.254.74.206])
  by aer-iport-1.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 04 Dec 2026 15:29:34 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by aer-l-core-05.cisco.com (Postfix) with ESMTPS id 56A651800021A;
	Fri,  4 Dec 2026 15:29:31 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Fri, 04 Dec 2026 07:29:21 -0800
Subject: [PATCH net-next v6 1/7] net: add netif_rx_mode_schedule_update()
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
Message-Id: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-1-ca38950bbe07@cisco.com>
References: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
In-Reply-To: <20261204-b4-enic-sriov-v2-vf-receive-control-v6-0-ca38950bbe07@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398167; l=2735;
 i=satishkh@cisco.com; h=from:subject:message-id;
 bh=3hp087119rC1AoUkbBuJ4Jk6AKQ4M0BTwLSbRu1plIM=;
 b=Jwkh0sC173/MHpY/O89JiAjc8sVkjABzxLxBEbrE4z1jC04QqfyWIWFVwSSHF7FFWyPD/OmR0
 qBGtbEAk0fpAbLx6Yx7iV6s3xrmDUSqKACjQzwcX+c2JAR38Q10Ixv7
X-Developer-Key: i=satishkh@cisco.com; a=ed25519;
 pk=4BxbLoCGvHeIMH/PbpiNVx8/2IcTjFvqcr0AD8K6WLY=
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: aer-l-core-05.cisco.com

Add a receive-mode scheduling helper for callers which start a new update
after a state transition. Cancel a pending retry and reset its backoff
before queueing the immediate update so the preceding operation's retry
state cannot shorten the new operation's bounded retry sequence.

The helper preserves address-list synchronization state. Callers which
need to replay configuration lost by the device must unsynchronize the
affected address lists before scheduling the update.

The first callers are added by the enic V2 VF patches later in this
series: the administrative-MAC notification, the V2 VF set-MAC path, and
the _enic_change_mtu(), soft-reset and hang-reset reopen paths.

Signed-off-by: Satish Kharat <satishkh@cisco.com>
---
 include/linux/netdevice.h |  1 +
 net/core/dev_addr_lists.c | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 694b6d29f680..b5427b953229 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5233,6 +5233,7 @@ static inline void __dev_mc_unsync(struct net_device *dev,
 
 /* Functions used for secondary unicast and multicast support */
 void dev_set_rx_mode(struct net_device *dev);
+void netif_rx_mode_schedule_update(struct net_device *dev);
 void netif_rx_mode_schedule_retry(struct net_device *dev);
 int netif_set_promiscuity(struct net_device *dev, int inc);
 int dev_set_promiscuity(struct net_device *dev, int inc);
diff --git a/net/core/dev_addr_lists.c b/net/core/dev_addr_lists.c
index b6f25e487984..89ae77360a0b 100644
--- a/net/core/dev_addr_lists.c
+++ b/net/core/dev_addr_lists.c
@@ -1568,6 +1568,27 @@ static void netif_rx_mode_queue(struct net_device *dev)
 	__netdev_work_core_sched(dev, NETDEV_WORK_RX_MODE);
 }
 
+/**
+ * netif_rx_mode_schedule_update() - schedule a new receive-mode update
+ * @dev: network device
+ *
+ * Cancel any pending retry and reset its backoff before scheduling an
+ * immediate receive-mode update. This does not reset address-list
+ * synchronization state. Callers which need to replay lost device state must
+ * unsynchronize the affected address lists before scheduling the update.
+ *
+ * Context: sleepable. The caller must hold the device operations lock, or
+ * RTNL for a device which still uses RTNL-compatible operations.
+ */
+void netif_rx_mode_schedule_update(struct net_device *dev)
+{
+	might_sleep();
+	netdev_assert_locked_ops_compat(dev);
+	netif_rx_mode_cancel_retry(dev);
+	netif_rx_mode_queue(dev);
+}
+EXPORT_SYMBOL_GPL(netif_rx_mode_schedule_update);
+
 static void netif_rx_mode_retry(struct timer_list *t)
 {
 	struct net_device *dev =

-- 
2.43.0

