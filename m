Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834483;
	b=bAdMk7rgHK3pLAGLk4mKIEezMAQ0OCQHAXYcjvPtkul9KpgzHj02M9iyCKsmB7LYzerH
	 3CTbfOVMGEuhDkQaisSsyiW8n9GY52ThcLylK9AUG0n3ZgOWZxb5FqQGljzz/5t6e3tI8
	 pcEASqfjhZ0MhdFA5sO4NKhZHj7D8cKXuM0HnpvgkuuChj/QVAnaK6sxX04Hb2Na6VZeZ
	 mkXmY5gQRDyXrsgt11txtCLC+8aFuoW0b2znywf/jriA9QqCkz65R4zrzeElJwPP2maY5
	 XpohK+R1U6NNH/wGspyTJFTro+IpygQ9Wr3OFynMRgq0xBlSCCJX2JyhNm4LbaA5HLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834483;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=4FSMK8Vgq/Eqwv5xpGgoT2fXcm/huAJ7qXeqmgwF2pQ=;
	b=t9jx0o9ZYRO7SD2Ye7n+g0rSb38uWoOrHnu2HL9McLd51Ob1kFyNoZdtJB+fu802ouzC
	 PMx2usQynGCHrFxWWclYkeSGlCzWGUTEbqGH4GuIaV0n2l4SO3PoGnxH1uD8D743mWwq2
	 o5Tah23zw00O9Zy7nEggC/OZeZA40yvljK9tLAvDC8dT3s/aPKkyEJLnTHUyvD+J+aNK7
	 Y7735pMNuW6ceA+cAP6LZGTV56oJMeHste21CkAfKM7DxPuqmk2SBcU+mMkr1CqaJIW3C
	 FPfCp/x/hq0rqiM1M3Ulq2qlRsFjQ/MgxyOuPJGvtMRnSMkhCytW0EIZJ+fQocsKUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+dtfwIc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCFF60A2604
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCFF60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G+dtfwIc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834483;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4FSMK8Vgq/Eqwv5xpGgoT2fXcm/huAJ7qXeqmgwF2pQ=;
	b=G+dtfwIcTV0ySrsJT/loSpVnIA/WpZxtRSb5wmU7hKrYbDTNQxZOJrXQLGspswdNk4qRiM
	4Kd0UfPXZtC7CSdg6J2Q7qBcL0KdjmvAQR7ExtN63jZDfwlgyARNzvJH4H4t+ocrnZGqzT
	nM7TcgA1k1ZvHuqzIPcSCZgP+tpb9xU=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-633-Jf2HvaxQOnCdklhwIyEJbw-1; Wed,
 9 Dec 2026 16:41:17 +0000
X-MC-Unique: Jf2HvaxQOnCdklhwIyEJbw-1
X-Mimecast-MFC-AGG-ID: Jf2HvaxQOnCdklhwIyEJbw_1796834475
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B506A1977033;
	Wed,  9 Dec 2026 16:41:15 +0000 (UTC)
Received: from eperezma-thinkpadp1gen7.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B769F1803AC5;
	Wed,  9 Dec 2026 16:41:12 +0000 (UTC)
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
Subject: [RFC 2/4] net: protect DIM profiles with the netdev ops lock
Date: Wed,  9 Dec 2026 17:41:02 +0100
Message-ID: <20261209164104.205631-3-eperezma@redhat.com>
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

The DIM moderation profiles in dev->irq_moder are replaced by
ethnl_update_profile() and freed by net_dim_free_irq_moder(), both
expecting rtnl_lock to be held. Ethtool skips rtnl_lock for SET
commands on ops locked devices unless the driver opts back in, so an
ops locked driver using DIM profiles would have to keep rtnl_lock for
every ETHTOOL_MSG_COALESCE_SET just because of the profiles.

Use netdev_ops_lock_dereference() instead, which checks for the
instance lock on ops locked devices and for rtnl_lock otherwise.
Readers keep using RCU.

No functional change: the only user of net_dim_init_irq_moder(),
virtio_net, is not ops locked, so rtnl_lock is still the lock being
checked.

Signed-off-by: Eugenio Pérez <eperezma@redhat.com>
---
 lib/dim/net_dim.c      | 8 ++++----
 net/ethtool/coalesce.c | 3 ++-
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/lib/dim/net_dim.c b/lib/dim/net_dim.c
index d8d4f6553559..c92cfb40730c 100644
--- a/lib/dim/net_dim.c
+++ b/lib/dim/net_dim.c
@@ -4,7 +4,7 @@
  */
 
 #include <linux/dim.h>
-#include <linux/rtnetlink.h>
+#include <net/netdev_lock.h>
 
 /*
  * Net DIM profiles:
@@ -145,7 +145,7 @@ int net_dim_init_irq_moder(struct net_device *dev, u8 profile_flags,
 }
 EXPORT_SYMBOL(net_dim_init_irq_moder);
 
-/* RTNL lock is held. */
+/* RTNL lock, or the instance lock for ops locked devices, is held. */
 void net_dim_free_irq_moder(struct net_device *dev)
 {
 	struct dim_cq_moder *rxp, *txp;
@@ -153,8 +153,8 @@ void net_dim_free_irq_moder(struct net_device *dev)
 	if (!dev->irq_moder)
 		return;
 
-	rxp = rtnl_dereference(dev->irq_moder->rx_profile);
-	txp = rtnl_dereference(dev->irq_moder->tx_profile);
+	rxp = netdev_ops_lock_dereference(dev->irq_moder->rx_profile, dev);
+	txp = netdev_ops_lock_dereference(dev->irq_moder->tx_profile, dev);
 
 	rcu_assign_pointer(dev->irq_moder->rx_profile, NULL);
 	rcu_assign_pointer(dev->irq_moder->tx_profile, NULL);
diff --git a/net/ethtool/coalesce.c b/net/ethtool/coalesce.c
index e73fc3e5a02b..27764eea0f8c 100644
--- a/net/ethtool/coalesce.c
+++ b/net/ethtool/coalesce.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 
 #include <linux/dim.h>
+#include <net/netdev_lock.h>
 
 #include "common.h"
 #include "netlink.h"
@@ -464,7 +465,7 @@ static int ethnl_update_profile(struct net_device *dev,
 	if (!*dst)
 		return -EOPNOTSUPP;
 
-	old_profile = rtnl_dereference(*dst);
+	old_profile = netdev_ops_lock_dereference(*dst, dev);
 	len = NET_DIM_PARAMS_NUM_PROFILES * sizeof(*old_profile);
 	new_profile = kmemdup(old_profile, len, GFP_KERNEL);
 	if (!new_profile)
-- 
2.56.1

