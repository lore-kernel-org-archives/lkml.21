Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348481;
	b=3gIL876IZuKqgVWizQr60dDd/VGlNTD9KbDVKHfUV4yHeTNb5Bow2/tixpruPVl+oEUr
	 RqUomyli7plWyW9YW55OM8aVnA00kUDu04O0f3jv556jsnrbhBGJDSCWlwP719Dxtp3rC
	 IRBjIbvaXv5BOpfJtkjrL2hcOa0DBweujIFUwBRoYZsklMwFlfNjXTFY3w4aTAAYIhrxw
	 nzDHDHHzP/E2mLmsNkbIeJ/tKGp6WVKPawUUBhkg5yLMZjxFSz/fs7to6OTDhcKrnJtl8
	 AgBM6ehZP4ZOayKjdeb1pLZRXKKFt+WAcIlrkKJhebpmzqp2tP04p83F1bWZSSN1N8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zj0WVzyJ6tLyVAeKfTvoiVTSuDM+UvWId0eJnWUlO5M=;
	b=xw3lxxHzpkr/VbK+UVi+LtvLr/kJY1jBlCd8LRoQ36lSweiCUnyyWn/cv6/KpNvBIAW/
	 EE6jEQ2qsz1S4ik/t1KwPeL56rXkQO0tIFgUD5E9ruGTe5ztxDH+5018Zuh5299KNKAXX
	 fX5kJyn/8QMVSxcH5RO/sCNezQmAPe58eJZ8FiI/7ajXhAuMR5Y1HMlLYQsP+UwLurbJd
	 dcWg7iJTCfNNRBcaXKg17Ef/Ba30lJ2FkNFt1tLikEBkyq4F3KGzsQt4hPfdgrYt5GT7H
	 MNoPCi354E1DnbTaz/wXjQnVJHhuhM1lxh5XB/fmTea3u0sNdUg+qZ33r9NmIEXH42g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbzvZwVA;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DF0A606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DF0A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RbzvZwVA
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f01f296937so6872165ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797348480; x=1797953280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zj0WVzyJ6tLyVAeKfTvoiVTSuDM+UvWId0eJnWUlO5M=;
        b=RbzvZwVAigVpdZANlCKch6Wrcogkprfo7p0Cv277UBXzekJVa7UdXuuybdXGHJzxSA
         XzyWFFzvWIxRXg+SEz9An1e1M/8tG+RY25tBcCTpMOQSxAFE6YUs3I9A0ftWwtizIJcS
         ODpU8iFryzhbtBK28TOkVbAgmeNTBM3nuB/F8lC6VdN0MF9Fl58FoofLNNZ4EvJAPeA4
         C+swpscWcPZavN9TYZmQLmOLLqnfvC6gtsLwW9qlHGnBi8eiptL2b+Pu497w0Cgr16jX
         gO+GwXrqkiF3/qLjFJDgCx7yGx6yp4z5a3c6wk29+qPgvczNgIIChj1TXBBtWXMHP7y2
         Ve3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348480; x=1797953280;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zj0WVzyJ6tLyVAeKfTvoiVTSuDM+UvWId0eJnWUlO5M=;
        b=R5YATsP7qp5DksHsKVCg3HJt9QWxnc4RDviLXCflBC05R25XQLqkGoOknomNEXcI5q
         M578Tgs6/iVFRxV11BdffIK3zl30dfj0zZRVRGp+TYnqqw91qZosQNUuH5sW/hMW3RoK
         aV2Si4uGqsRLlDeTpsbSx7nGtn6OxLK9hSFqgxehaZhLEikuDImr0LnQG5PLjDEhHRr8
         b3fslhQ7zBpWrRz5ghLcs8Cqur5kRRiOTUiWj15bDgXG2zYQ+qEW2DqNHcSspezFmb0i
         +FvEx7aAdLeVXPSx95qxGpPulJ4x37vyIM/XvqokV0wiA6mlthnuK3ExO/yM17JuxLaV
         ZXNQ==
X-Forwarded-Encrypted: i=1; AL+hErG7BqqP5hP334LF+gbsY1Oc0QY1aMFDOEBRYrNN2mqpsOJ/aPS6rHMcL+FacW4pjktKTWPOMI60L5a8J9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbSqLdJ/az1/cJe3xs+uv6vpaS68ypHwz3h/eSfvQV3GvLl1ha
	aaE4V26PuHsKP7Vo4yLThNQLU+FUY78Hq2cMpLGYxn6n4PIZHHdETxOw
X-Gm-Gg: AZFdTZcfLADtxFclFlllu+/ZFLuirlO0g+AYi+MhFbX3MIKXlqM6PisiYUygYtzkPLb
	y+RjqOf5171SPa4tKbeXcK3eu5QNilSMJW+GhFrVSmaNVLXt7izyCoCDWMMfwZqQqdCjyKRG7BA
	IvMZ+MQJday/XlsWGm3Bo2PCVeQ1cSlmIbjpY2BR4noaaGzeDk/3ONJv6Z+iH5tCZDgbVcTh8sn
	W+Q27ijvzUSL/Dh2ICAPHvnidduVNaikwwi5jBjwnVZWYLQR/eBEC3gmLkVa8gbsh0D2jdVcKw7
	WEvfi1uJlh2q1yvZHR3aCvgynrwljzvBevg1YB6bzMBvN9xiJnUDOCNvigG55tndrwMoRioIwlE
	6wix4yPMCne/IqUP7AcgvAMXW1eSbo3qpwy0ZR3GjfRpaUekXWA4duqikTefEL8nsD8wzbfGMYx
	BrX3IW1cCVj4LU6mgz4zMg8wAd0tcZeRcEadKsUsIcnkMdkVEd30WAxCQFYTe8KZEp3+cStUnHb
	z66XoJesYYhNsnEhZxjl2hEyHHFGZSS76fCRAwoAx0ZTYzkcapML2OsZcK0tYBlGnLmU9fWq6Xi
	fyqnx5RZuEP8i30VCQiNQf0xGLrsNpe9g3nVsyNTIEk4QjZJqz7t2E1hwR832xsXwI/nViCkAA+
	0L5NyXmlhybajLhmrWiPdXwib6YubqUfd+WJQm81noV5BkaCOTIzdve2jA/ATobKtkVSH1f1lx1
	UXlRYWUg==
X-Received: by 2002:a17:902:e951:b0:2f0:56b8:e75f with SMTP id d9443c01a7336-2f504802ca4mr27387225ad.29.1797348479668;
        Tue, 15 Dec 2026 07:27:59 -0800 (PST)
Received: from manbing-B360-AORUS-GAMING-3-WIFI.dynamic.kbronet.com.tw (180-177-201-98.dynamic.kbronet.com.tw. [180.177.201.98])
        by smtp.googlemail.com with ESMTPSA id d9443c01a7336-2f509a28e39sm22429005ad.23.2026.12.15.07.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:27:59 -0800 (PST)
From: Eren <manbing3@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>
Cc: Simon Horman <horms@kernel.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Matan Barak <matanb@mellanox.com>,
	Doug Ledford <dledford@redhat.com>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Eren <manbing3@gmail.com>,
	syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Subject: [PATCH net] net: annotate data-races around dev->flags
Date: Tue, 15 Dec 2026 23:27:34 +0800
Message-Id: <20261215152734.1478335-1-manbing3@gmail.com>
X-Mailer: git-send-email 2.25.1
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

syzbot/KCSAN reported a data-race between __dev_open() and
is_eth_port_of_netdev_filter():

  BUG: KCSAN: data-race in __dev_open / is_eth_port_of_netdev_filter

  read-write to 0xffff8881178020b0 of 4 bytes by task 3644 on cpu 0:
   __dev_open+0x354/0x550
   __dev_change_flags+0x1c8/0x490
   rtnl_configure_link+0x171/0x2a0
   rtnl_newlink_create+0x219/0x4a0
   rtnl_newlink+0x1255/0x1510
   ...

  read to 0xffff8881178020b0 of 4 bytes by task 12 on cpu 1:
   is_eth_port_of_netdev_filter+0x8c/0x1b0
   ib_enum_roce_netdev+0x117/0x1d0
   ib_enum_all_roce_netdevs+0x89/0x100
   netdevice_event_work_handler+0x253/0x3d0
   ...

  value changed: 0x00001002 -> 0x00001103

All writers of dev->flags are serialized by RTNL, but some readers do
not hold it. For example, the RoCE GID code reads dev->flags through
netif_is_bond_master() from a workqueue under rcu_read_lock() only.

__dev_set_promiscuity() and __dev_set_allmulti() already update
dev->flags with WRITE_ONCE(). Do the same for the remaining plain
stores in netif_set_up() and __dev_change_flags(), and use READ_ONCE()
in netif_is_bond_master().

Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
Reported-by: syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d74535df2e7569594384
Signed-off-by: Eren <manbing3@gmail.com>
---

Notes:
    Compile-tested only; not yet verified against the syzbot reproducer.

 include/linux/netdevice.h |  3 ++-
 net/core/dev.c            | 11 ++++++-----
 net/core/dev.h            |  4 ++--
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 3cff2174dc03..c3940b969526 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -5589,7 +5589,8 @@ static inline bool netif_is_macvlan_port(const struct net_device *dev)
 
 static inline bool netif_is_bond_master(const struct net_device *dev)
 {
-	return dev->flags & IFF_MASTER && dev->priv_flags & IFF_BONDING;
+	return READ_ONCE(dev->flags) & IFF_MASTER &&
+	       dev->priv_flags & IFF_BONDING;
 }
 
 static inline bool netif_is_bond_slave(const struct net_device *dev)
diff --git a/net/core/dev.c b/net/core/dev.c
index 18dc88990510..c9f24803d942 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -9826,11 +9826,12 @@ int __dev_change_flags(struct net_device *dev, unsigned int flags,
 	 *	Set the flags on our device.
 	 */
 
-	dev->flags = (flags & (IFF_DEBUG | IFF_NOTRAILERS | IFF_NOARP |
-			       IFF_DYNAMIC | IFF_MULTICAST | IFF_PORTSEL |
-			       IFF_AUTOMEDIA)) |
-		     (dev->flags & (IFF_UP | IFF_VOLATILE | IFF_PROMISC |
-				    IFF_ALLMULTI));
+	WRITE_ONCE(dev->flags,
+		   (flags & (IFF_DEBUG | IFF_NOTRAILERS | IFF_NOARP |
+			     IFF_DYNAMIC | IFF_MULTICAST | IFF_PORTSEL |
+			     IFF_AUTOMEDIA)) |
+		   (dev->flags & (IFF_UP | IFF_VOLATILE | IFF_PROMISC |
+				  IFF_ALLMULTI)));
 
 	/*
 	 *	Load in the correct multicast list now the flags have changed.
diff --git a/net/core/dev.h b/net/core/dev.h
index 04fb0e9a571e..cc7837bd93ef 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -191,9 +191,9 @@ void unregister_netdevice_many_notify(struct list_head *head,
 static inline void netif_set_up(struct net_device *dev, bool value)
 {
 	if (value)
-		dev->flags |= IFF_UP;
+		WRITE_ONCE(dev->flags, dev->flags | IFF_UP);
 	else
-		dev->flags &= ~IFF_UP;
+		WRITE_ONCE(dev->flags, dev->flags & ~IFF_UP);
 
 	if (!netdev_need_ops_lock(dev))
 		netdev_lock(dev);
-- 
2.25.1

