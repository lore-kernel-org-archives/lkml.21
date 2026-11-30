Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029711;
	b=u7MRuInp41ap6mIfsrCe5u0GdkHP4NCi7BLC00TFWaMUFgMmvY67vQGmppFZGE90u9l5
	 h+4xlYHpRdqt4VvvExWVgT+e0dTCVwnfsFO6jJPTjHsQFJADFAAhtXcu+J3XsIiX+/CK7
	 53pmjGdAwcxwRDCjpKUFUKpzA65Ide9LpPDMRYoNZdUn5vi84HE7/YjwkX4fLjAjEV9/n
	 TTAG6Aekrw6JcdZ3yTlhiaTPgbAySL5JMRb0lj+dtDmNSRLQGYpO2Kx0kB2rfp3mx7Fq1
	 oAsCqIMXcCM7zN/63eM5eKPkbOQdESGe/00dgJT6IsmVpeUMKnDRophljOjQle79pcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029711;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QYbLnlsAfXhJkeoEDQonOa8gnZhTwmxm+4ZIV5+m4/Y=;
	b=i0yvsbtTM4cXCYs/P4uUrHrLmEWe+TSPro9YO8Troryra2YgCmQQk0MHKxAg+hE2nIDg
	 3aYRkgb+Gsy+/iSGsgvAnhbchco8HPkilbuDEQOUL6/Lv8x40xeTKdJ56X1w9poq6Mdld
	 NyznFKNN4p9XYay1LxbOTJPrmOlYDnJL+bCDSkHASkxSU6RNc1pBFQ0aJpsspcRklQ0CX
	 nYp7HrVz6yq2r7v7uyD06CkZlG9PUMxuR+cT9jzXrPqUBHuDWvIErzTS3KkGHYDZguTn0
	 LxR2rs+x0pbTpEL3GGJKCg30lYRJ2FwpdWC8JAUbu/w7Icn0UZbdkluu+oV8Q08mG6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X5FXpHEa;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E21606A331;
	Mon, 30 Nov 2026 09:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E21606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X5FXpHEa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=QY
	bLnlsAfXhJkeoEDQonOa8gnZhTwmxm+4ZIV5+m4/Y=; b=X5FXpHEa4axP0/e7D1
	Pps/jPdvNI8pUUq9MaaGQnR4tS39Hsh82Wr4KPM+uSiEhwV+U4c/LrQcd8ncIMP+
	ctXtI6AoyrcGKeMvPqflQqnZbMARhu1Vru+j2Y3U1XwD77tTurFoJXOTyfhmLfwZ
	HHnDPTibC3LKO9dxb5s2WdGMQ=
Received: from colol4bi5.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD379ngPA1r5zRMKg--.26408S2;
	Mon, 30 Nov 2026 17:07:45 +0800 (CST)
From: Binbin Deng <18983559317@163.com>
To: subash.a.kasiviswanathan@oss.qualcomm.com,
	sean.tranchetti@oss.qualcomm.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Binbin Deng <18983559317@163.com>
Subject: [PATCH v1] net: qualcomm: rmnet: set ep->mux_id before relinking the endpoint
Date: Mon, 30 Nov 2026 17:07:42 +0800
Message-ID: <20261130090742.154894-1-18983559317@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD379ngPA1r5zRMKg--.26408S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tw1kAryfWF15tw48Ar1kKrg_yoW5Jr1kpr
	Z8Jr9ruFsFyF1Yvan7JFykWrW5Aa1kJFZrWr1UC345Zw4rAa4FkF1kKF1UWryUCFZ2yF4a
	vrs7A34Ykr1DZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piG2NtUUUUU=
X-CM-SenderInfo: jprymmytvvmjmrxbiqqrwthudrp/xtbC+wFlSWsNPOFywAAA3f

rmnet_changelink() moves the logical endpoint to its new mux bucket
with hlist_del_init_rcu() / hlist_add_head_rcu() and only afterwards
stores ep->mux_id = mux_id.

rmnet_get_endpoint() scans the target bucket with
hlist_for_each_entry_rcu() and filters on ep->mux_id == mux_id from the
receive path (rmnet_rx_handler -> __rmnet_map_ingress_handler) without
rtnl. During the window it observes the endpoint in the new bucket with
the stale id and returns NULL: frames for both the old and the new
mux_id are dropped until the store completes, and the plain 1-byte
store races the lockless load.

BUG: KCSAN: data-race in rmnet_changelink / rmnet_get_endpoint
read to 0xffff88810287c180 of 1 bytes by interrupt on cpu 0:
 rmnet_get_endpoint+0x3e/0x80
 __rmnet_map_ingress_handler+0x74/0x370
 rmnet_rx_handler+0x159/0x200
 __netif_receive_skb_core+0x2cc/0x1680
 __netif_receive_skb+0x19/0xa0
write to 0xffff88810287c180 of 1 bytes by task 81 on cpu 3:
 rmnet_changelink+0x312/0x3e0
 rtnl_newlink+0xe27/0x15c0
 rtnetlink_rcv_msg+0x504/0x630 ...

Trigger environment: x86_64 QEMU/KVM guest, -smp 4, kernel built with
CONFIG_KCSAN=y. rmnet0 over a veth uplink configured with mux_id 1, an
AF_PACKET sender flooding raw MAP frames that alternate mux_id 1/2,
and a second CPU flipping `ip link set rmnet0 type rmnet mux_id N`
between 1 and 2 in a loop.

Fix by assigning ep->mux_id before the RCU-visible relink, so the
endpoint is only ever visible in the new bucket with the matching id.

Fixes: 23790ef12082 ("net: qualcomm: rmnet: Allow to configure flags for existing devices")
Signed-off-by: Binbin Deng <18983559317@163.com>
---
 drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
index bed6f63facf2..0cecc2a80e8a 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
@@ -330,11 +330,11 @@ static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
 				return -EINVAL;
 			}
 
+			ep->mux_id = mux_id;
 			hlist_del_init_rcu(&ep->hlnode);
 			hlist_add_head_rcu(&ep->hlnode,
 					   &port->muxed_ep[mux_id]);
 
-			ep->mux_id = mux_id;
 			priv->mux_id = mux_id;
 		}
 	}
-- 
2.43.0

