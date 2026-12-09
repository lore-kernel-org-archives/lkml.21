Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834479;
	b=DyzKmuc6MrIu0LrkkJutAjxpUMsfTQy4REr49uKPZzXIDR91GsomP8HL4zmQC4vWjJ/K
	 KKrmXOUpDR5UjfC5dnTiZDME9aqoHAjizIyBkx3OMoXSnA4w5Bs3sMF6zd9eMCHaTuEyQ
	 MojdRLSjHoUspm2uISYqNOWC6bbPTC+LzLEdB3tHG8d5Kdu1pXxidJRRqKNrD45QPq95Y
	 ZBouHXayDx/tR5je81ZWgE5WKBM7bg/fbF3pUKdgejv96anDAtZwvQFTaoEU/TRalVpwK
	 MADVSuEu9Hx7tN7ZxwCCmcPk7I+x84pnosyegWICnRZaLVI7NvAaQjXVYjM6YeswQDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834479;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=C5WMlRGxf4Wkfpuld0dF6gm5pOy0ALtdosgbPFh1oqo=;
	b=q1n+Hz2ZWxBcaqHuJbRfQZVE/omYeF566crnIbFd9wzByDtvO3egq924akGjI5Zsg9ka
	 AkXF0EbIBtvDPAgVK3yjSqiUmSrYk51I+TdsyHb4g160/gKjVBrRk/n94doUIX6pSKq5a
	 5ZB7texXb2vBQAocBLcOAS0aOg84Znnp7LgTK4vWphL63M8HIanmIaB//f/eTmHcBc+Dr
	 GUWOi2l/mV5TFXeNvLx2EOLY3iHgVdFO95FRU+Ni2LNiLEs8mAc+ZrNk3y9h5pYhjFmUA
	 IPWYp1NazYlfLVOXz1aNH9u6kb6N0X9Osihxl8uEKMmoA5r33iETF09mcB1WI5mE5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="TfsE2/DT";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F5B606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57F5B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TfsE2/DT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834478;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C5WMlRGxf4Wkfpuld0dF6gm5pOy0ALtdosgbPFh1oqo=;
	b=TfsE2/DTMQ7h3twBeYM7pho3W/kwTpDP7jnaGqsWkbzd3GT65fi1jOXMHca/VREQ6bwqAi
	pK16Vb30WZt711d1sPM52OHYeBsujj2lY1I3JIAE103L0DukLeJV9DdHvHtlnCAyQEzKXA
	kpu6pXjZZZkSOMnLE2LZCh4Os2Dp3Dg=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-149-5Qf_JM6iN92leo6vmbVKpg-1; Wed,
 9 Dec 2026 16:41:13 +0000
X-MC-Unique: 5Qf_JM6iN92leo6vmbVKpg-1
X-Mimecast-MFC-AGG-ID: 5Qf_JM6iN92leo6vmbVKpg_1796834472
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 55667184B80B;
	Wed,  9 Dec 2026 16:41:12 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9568D1803AC6;
	Wed,  9 Dec 2026 16:41:09 +0000 (UTC)
From: =?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
To: mst@redhat.com
Cc: Dragos Tatulea DE <dtatulea@nvidia.com>,
	linux-kernel@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Yongji Xie <xieyongji@bytedance.com>,
	netdev <netdev@vger.kernel.org>,
	virtualization@lists.linux.dev,
	Jason Wang <jasowangio@gmail.com>,
	Maxime Coquelin <mcoqueli@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Subject: [RFC 1/4] virtio_net: convert to ndo_set_rx_mode_async
Date: Wed,  9 Dec 2026 17:41:01 +0100
Message-ID: <20261209164104.205631-2-eperezma@redhat.com>
In-Reply-To: <20261209164104.205631-1-eperezma@redhat.com>
References: <20261209164104.205631-1-eperezma@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

Ops locked drivers must implement ndo_set_rx_mode_async instead of
ndo_set_rx_mode, or register_netdevice() fails. Convert virtio_net so
it can be opted into the netdev instance lock.

Follow the IPoIB conversion in commit cfd08f09723c ("IB/IPoIB:
ndo_set_rx_mode_async conversion"): virtio_net already defers the rx
mode update to rx_mode_work, so the callback only schedules it and
ignores the address list snapshots provided by the core.

That is safe because rx_mode_work reads the address lists itself,
under the same netif_addr_lock_bh the core takes for the snapshots,
so it always sends the latest state. The core only writes back the
changes a driver makes to the snapshots, and an untouched snapshot
leaves the address lists unchanged. rx_mode_work is not modified, and
returning 0 keeps the current behaviour of not retrying.

Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 drivers/net/virtio_net.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index dd2c41ef6fbe..cbf88284a116 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -3940,11 +3940,14 @@ static void virtnet_rx_mode_work(struct work_struct *work)
 	kfree(buf);
 }
 
-static void virtnet_set_rx_mode(struct net_device *dev)
+static int virtnet_set_rx_mode(struct net_device *dev,
+			       struct netdev_hw_addr_list *uc,
+			       struct netdev_hw_addr_list *mc)
 {
 	struct virtnet_info *vi = netdev_priv(dev);
 
 	schedule_work(&vi->rx_mode_work);
+	return 0;
 }
 
 static int virtnet_vlan_rx_add_vid(struct net_device *dev,
@@ -6290,7 +6293,7 @@ static const struct net_device_ops virtnet_netdev = {
 	.ndo_start_xmit      = start_xmit,
 	.ndo_validate_addr   = eth_validate_addr,
 	.ndo_set_mac_address = virtnet_set_mac_address,
-	.ndo_set_rx_mode     = virtnet_set_rx_mode,
+	.ndo_set_rx_mode_async = virtnet_set_rx_mode,
 	.ndo_get_stats64     = virtnet_stats,
 	.ndo_vlan_rx_add_vid = virtnet_vlan_rx_add_vid,
 	.ndo_vlan_rx_kill_vid = virtnet_vlan_rx_kill_vid,
-- 
2.56.1

