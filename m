Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=173.37.86.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086683;
	b=AUJKsct6VJbhLnTJqsPmfjMWIp5+aYOmgYS7ipzWPIGqybp1CH/M8XPObmW4zR4j6lOA
	 RpKXlorHZojW4s2ZZj5fppyKIeNGyc3sWjYj2+jlfkNcjmvwzVOsejiuVXI2gZZbU1bcd
	 LBlh0rmeddnHrHzJJ2vwvX1m7QPLoSmZjGJ+M3yg9gII0iWjjKLBWqNavQD8viVvJLq4o
	 lKjXCZZjKvVg4FNBcJGw1xjFfrFXxZ+UtG1onDiw0YcosaV9OddZp2dzx33+3bs0SjXa+
	 BhcQXX/xo9Prx5Ijl03YFfaDTI2Uk7tHAnHfnFCVzoh7fGezWS8Zvqbb2z6G92bm3KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086683;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IPAS-Result:IronPort-Data:IronPort-HdrOrdr:X-Talos-CUID:
	 X-Talos-MUID:X-IronPort-Anti-Spam-Filtered:X-IronPort-AV:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Outbound-Client-TLS:X-Outbound-SMTP-Client:
	 X-Outbound-Node;
	bh=9ss0edCIKnU9zgS4Wbak/rgJrnTFVTwvAREDRMKwQQ0=;
	b=4fOP+5M5qGhVKuFDdgnFPb1CiF3vtynTGsA9kerfRdiDLNqphOv7BSLwd8g5zEh2ZkG7
	 mv4t4ooTFegcet5/7fIguzbfvjAj18SqvxNexLF75L6+yv5I0PvjG2pd9JEOUTzMDzIT2
	 J0PWeu/KMQGmBKbR/QmpayyAmxExpqWS5ITLtID1Jgb7iCkCetLN3/9gsYd7XkL1ptaST
	 U5C0lXzKsdLUt2pg66PF/WJPz49YIGWiHhKmO5u0+fSUcIek2COoiqtuWT5fq5E4RvvYd
	 7+h/quD8yT3+eanf6ME4nngJ9Pym20VTU4Cxqds1yY2kWu+PM+uXCEfYGliqyzn2CwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cisco.com;
	spf=pass smtp.mailfrom=cisco.com;
	dkim=pass header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=YP3x8OJ8;
	arc=none smtp.remote-ip=173.37.86.73
Received: from rcdn-iport-2.cisco.com (rcdn-iport-2.cisco.com [173.37.86.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FA5606A33F;
	Tue,  1 Dec 2026 00:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FA5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cisco.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cisco.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cisco.com header.i=@cisco.com header.a=rsa-sha256 header.s=iport01 header.b=YP3x8OJ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=cisco.com; i=@cisco.com; l=2729; q=dns/txt;
  s=iport01; t=1796086682; x=1797296282;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:references:in-reply-to:to:cc;
  bh=9ss0edCIKnU9zgS4Wbak/rgJrnTFVTwvAREDRMKwQQ0=;
  b=YP3x8OJ8J5A3L6G5L6bbZcNm0PmfbZDJOCr48yFK6kFYisgsjsnp+6td
   jA4hijxNjax3O6qDqX6RYSKBr1aSCzExG0K1aykJ3lUqbpj/fkWnieQvP
   NE3nlt3brAXTAar4+weE5bBVImwwhP1AXnQviVwr7XQBuyaSz/vjaNXlI
   Xr1X7izkGqnGugJWH5yPZl33vD5wf6/P+wST56qiaHhwOtTrZW2zf7VYN
   Sz5tTI9+sR2YhmNgCBw021YrOIBb0nfU87Tm+XsAIOwU1QEG4+fTfM8CI
   ePfpgB/YSVnFaD+DSTz46/NnsT/tUO5RMdVkjZGuhPoG70evChJydDULl
   g==;
X-CSE-ConnectionGUID: dvZfDOu+TmmBYHM2ClgEWw==
X-CSE-MsgGUID: e2NgDRhNTdy1n3ziwmqf3Q==
X-IPAS-Result: =?us-ascii?q?A0BGAgD2GQ5r/4//Ja1aHgEBCxIMggULghg/gVVDSYRXj?=
 =?us-ascii?q?1OCIZhKhWIUgWoPAQEBD1EEAQGFBQKOIwImNAkOAQIEAwIDAQEBAQEBAQEBA?=
 =?us-ascii?q?QEBCgEBBQEBAQIBBwWBDhOGXJATAgEDI1YQJQImAgJGEAYBEoMCgnUDuiF6g?=
 =?us-ascii?q?TKBAYR+2UuBaAELFAGBCi6FdIJuAYFxhAk7hEMnG4FJRIEVg2qEKoN1gmoEg?=
 =?us-ascii?q?xwSglaWUAk/gQIcA1ksAVUTDQoLBwVjUjMDIAoLEhIYFQIUHRIPBBYyHXAMJ?=
 =?us-ascii?q?xIpFy9YGwYFgRxzFAQTgRKBA1uBKyZdASGBBoF2AoJRggACAUZBDgdFUwklQ?=
 =?us-ascii?q?xJHJCIIEgkBExosCoEaNTwJJj8VDGcIAxoFQAIfCAINDHI5EDAcJC8FFyY8G?=
 =?us-ascii?q?weBDCcdGxcOAigGFSELbhgNSBEsNwYPGQQ9AW4HlDSCLGACEIEPJVqBFFWTQ?=
 =?us-ascii?q?oMRSY1da6ERhCuBaKAQM4QEk2aTCS6HZpB0I4I2oSpZhGqBaDyBWTMaCBsVO?=
 =?us-ascii?q?4JnUxkPji4WgRQBAZIHAb8dJjI+AQcCBw8CgXORfgEB?=
IronPort-Data: A9a23:+cG3taDJG6anNBVW//viw5YqxClBgxIJ4kV8jS/XYbTApG9w02YCx
 2BMXmrQb6qDYWDxeotza4ni9ksCuceAyNZgOVdlrnsFo1CmBibm6XV1Cm+qYkt+++WaFBoPA
 /02M4eGcYZsCC+G+39BC5C5xVFkz6aEW7HgP+DNPyF1VGdMRTwo4f5Zs7ZRbrVA357jXGthh
 fuo+5eBYQb+g2YuWo4pw/vrRC1H7ayaVAww5jTSVdgT1HfCmn8cCo4oJK3ZBxPQXolOE+emc
 P3Ixbe/83mx109F5gSNy+uTnuUiG9Y+DCDW4pZkc/HKbitq+kTe5p0G2M80Mi+7vdkmc+dZk
 72hvbToIesg0zaldO41C3G0GAkmVUFKFSOuzXWX6aSuI0P6n3TEz+tcAm0RIM4k/+NdMEFrr
 9ccJx0ycUXW7w626OrTpuhEnM8vKozveYgYoHwllW+fBvc9SpeFSKLPjTNa9G5v3YYVQrCEO
 pdfMGY0BPjDS0Un1lM/E5sinfyohXnXeDxDo1XTrq0yi4TW5FEqj+G9bYCLJrRmQ+1YxGCXi
 ljG2Vj1E0gcb86e1j+c/CmV07qncSTTHdh6+KeD3vJjnlCW7mAaFhATUVy1vb+/h1LWc99TN
 kkd6Ccyhas/7kqmSp/6RRLQiH6DpBsHc9ldCes37EeK0KW8ywWEDGEsTTNbbtEi8sgsSlQC3
 1mFhd72RjpirLGYV1qZ67GS6ziyUQANJGUPYy4sVwYJ49D/5oo0i3rnStdlDb7wjdDvHzz06
 y6FoTJ4hLgJi8MPkaKh8jjvhT+wqpXXZhA66x+RXW+/6A59Iom/aOSVBUPz9/1MKsOdC1KGp
 nVBw5bY5+EVBpbLnyuIKAkQIIyUCz++GGW0qTZS81MJrlxBJ1bLkVhs3QxD
IronPort-HdrOrdr: A9a23:xHCnLq08LNuvHLa5AEROYQqjBJQkLtp133Aq2lEZdPWaSL39qy
 nIppUmPH7P5gr5N0tMpTntAsO9qDbnhPxICOoqUotKIjOHhILAFugLhrcKgQeQeBEWndQw6U
 4PSdkaNDSJNykcse/KpC+lDt0n3N6LtIqshevY0jNRaDsCUdAH0++8YTzranGfg2J9dOMEKK
 Y=
X-Talos-CUID: 9a23:xanPem9Rbn8GeHX1eaaVv0IKKM4JVWCe8HLVCX6YLDxCTLK4dkDFrQ==
X-Talos-MUID: 9a23:09obMgWl3y3Kkynq/DK2oj5ODsdO36i/UUZWg5QZvtCKbhUlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,243,1787011200"; 
   d="scan'208";a="537185264"
Received: from rcdn-l-core-06.cisco.com ([173.37.255.143])
  by rcdn-iport-2.cisco.com with ESMTP/TLS/TLS_AES_256_GCM_SHA384; 01 Dec 2026 00:57:55 +0000
Received: from [127.0.0.1] (unknown [10.25.129.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by rcdn-l-core-06.cisco.com (Postfix) with ESMTPS id D33D0180004BB;
	Tue,  1 Dec 2026 00:57:54 +0000 (GMT)
From: Satish Kharat <satishkh@cisco.com>
Date: Mon, 30 Nov 2026 16:57:31 -0800
Subject: [PATCH net-next v5 1/6] net: add netif_rx_mode_schedule_update()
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
Message-Id: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-1-323229a0fd0b@cisco.com>
References: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-0-323229a0fd0b@cisco.com>
In-Reply-To: <20261130-b4-enic-sriov-v2-vf-receive-control-v5-0-323229a0fd0b@cisco.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Sesidhar Baddela <sebaddel@cisco.com>, 
 Aravind Dhanasekaran <aradhana@cisco.com>, 
 Reese Faucette <rfaucett@cisco.com>, Satish Kharat <satishkh@cisco.com>, 
 Hyong Youb Kim <hyonkim@cisco.com>
X-Mailer: b4 0.15.2
X-Outbound-Client-TLS: ANONYMOUS;unknown [10.25.129.52];TLSv1.3;TLS_AES_256_GCM_SHA384;256
X-Outbound-SMTP-Client: 10.25.129.52, [10.25.129.52]
X-Outbound-Node: rcdn-l-core-06.cisco.com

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
index 0325c6f2a7d1..4ff3523f9474 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5232,6 +5232,7 @@ static inline void __dev_mc_unsync(struct net_device *dev,
 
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

