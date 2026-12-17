Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.61.82.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478940;
	b=ZlTxz5oy1EHP1Qt682/bAnokpXDGN3/9NgLgHx+AfPmyMuNuSpw+C0xiCRKNTposgHVU
	 Uthq92kOQlzd+OYVfz1RrdIIr2AyIEJPSd3FWvU4fZAYFLrB3dNSeC32eSKm0MyOhRd0u
	 Ma6R6MJ9Crwr4HBVIqdpNANYOgM+KFKS/H4x5/QRKSIvtN+Lza6+TLcLYVH5Ule1hIZEy
	 rykPb1oj9tnL5djZCBKInkQBs+oXJmcaIKYoIIrUrKf7oNU+mEIrD0fb5glQiKJa5SsfR
	 z2Zr2ukRIiqOcwwmGBDGBzifYajijNz6BrmN6CKkgX+DJs3iydevuvyfpFZhtHQ3SOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478940;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-P-RULE:X-CID-O-INFO:
	 X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-MTK;
	bh=FU1cMyppcBoBc9KJcB9HSk5ooo5MegcVEKKfd927Z5Q=;
	b=sTnfgu1GNF6c9yAc/ZAZqlFMFOV2h1zaiQ8bWSMS5gugODmnux8i27P03E0RNyz//YAF
	 sVMhN9ubbXln0KQZ1OzvmvbFmPvCLz+Ad9E8sEBY5Aeg/+TeYH9ohl6iGC3NcZsDzK9P3
	 cNIi2zsN/2bo05iK4HL1tG3cYo1Is0hRPIhF/vdQZfzUD4N2nx191WM1E7xekWfklc8f6
	 61ZVhO930m//3TOLq6n3iBrpUIHHZGda2hfQCOyffbnwAKgY2qtSmPCFBT4eAdqPU/Zso
	 R9UYvZWE+Zssmr7TwZ2V4FpgVMLKR8BhSxBsGdCzyYkgAcJdGXG6/ZJHWnIaP0RU0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=rQw45wai;
	arc=none smtp.remote-ip=210.61.82.184
Received: from mailgw02.mediatek.com (unknown [210.61.82.184])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 753D6606A31D;
	Thu, 17 Dec 2026 03:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 753D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=rQw45wai
X-UUID: d7c871daf9cb11f1a7aecdb2598be72c-20261217
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:Date:Subject:CC:To:From; bh=FU1cMyppcBoBc9KJcB9HSk5ooo5MegcVEKKfd927Z5Q=;
	b=rQw45waiA6CxxjR6f/N/XQEqfZEfw+c+dLTJvvRzDeSST6h+4r/jkQAGbCzSR5l8Y20WcGyVQehX5E8ObbRtDDn+yyBBVBmhl8CaQ4UgNhqTpYmjj/o9ZMhMMyDo4Dp/r3LemekY9Nuf7q+O00gyya2ybiEXNaPdunH7BK5c4Ro=;
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:9ef7f81a-9a20-4329-aaa6-1b96f809cad1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:a1d8aa4a-84be-47d5-8163-313ba852bcee,B
	ulkID:nil,BulkQuantity:0,SF:102|160|836|865|888|898,TC:-5,Content:0|15|50|
	99,EDM:-3,IP:nil,URL:99|1,File:130|132|133,RT:0,Bulk:nil,QS:nil,BEC:nil,CO
	L:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULS
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: d7c871daf9cb11f1a7aecdb2598be72c-20261217
Received: from mtkmbs14n2.mediatek.inc [(172.21.101.76)] by mailgw02.mediatek.com
	(envelope-from <qian.hu@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 1490840304; Thu, 17 Dec 2026 11:42:11 +0800
Received: from mtkmbs11n1.mediatek.inc (172.21.101.185) by
 mtkmbs11n2.mediatek.inc (172.21.101.187) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 11:42:10 +0800
Received: from gcnsap22.gcn.mediatek.inc (10.17.81.23) by
 mtkmbs11n1.mediatek.inc (172.21.101.73) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 17 Dec 2026 11:42:10 +0800
From: Qian Hu <qian.hu@mediatek.com>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
	<willemb@google.com>, Simon Horman <horms@kernel.org>
CC: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<srv_heupstream@mediatek.com>, <chuanbing.xiang@mediatek.com>
Subject: [PATCH net v2] ipv4: protect skb->dev access in ip_mc_output()
Date: Thu, 17 Dec 2026 11:42:06 +0800
Message-ID: <179747892670.67561.5549392180937640002@mediatek.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-MTK: N

In ip_mc_output(), skb->dev is assigned directly from rt->dst.dev without
holding an RCU read lock. During concurrent device unregistration, the
route's device pointer can be replaced with blackhole_netdev and its
reference to the old net_device dropped while ip_mc_output() is still
using skb->dev.

In the multicast and broadcast loopback paths, ip_mc_finish_output()
replaces the cloned skb's dst with a loopback route while keeping the
original skb->dev, and passes the skb to dev_loopback_xmit() -> netif_rx().
With RPS enabled, get_rps_cpu() then accesses dev->_rx on the stale or
freed net_device, leading to a kernel panic.

The following NULL pointer dereference at offset 0x48 was observed on a
6.1 kernel during concurrent UDP broadcast transmission and AP interface
unregistration:

  Call trace:
   get_rps_cpu+0x48/0x244
   netif_rx_internal+0x13c/0x174
   netif_rx+0x4c/0x14c
   dev_loopback_xmit+0x110/0x128
   ip_mc_finish_output+0x80/0x138
   ip_mc_output+0x170/0x308
   ip_send_skb+0x68/0x100
   udp_send_skb+0x1c4/0x384
   udp_sendmsg+0x7c0/0x8a8
   udpv6_sendmsg+0x1e8/0xb74
   inet6_sendmsg+0x5c/0x7c
   __sys_sendto+0x178/0x1e8
   __arm64_sys_sendto+0x28/0x3c

Use skb_dst_dev_rcu() under an RCU read lock covering the synchronous
loopback and output paths (including the ttl == 0 early return), matching
the read-side protection added to ip_output() in commit 1dbf1d590d10
("net: Add locking to protect skb->dev access in ip_output"), and already
present for IPv6 multicast loopback via ip6_output().

Fixes: 4a6ce2b6f2ec ("net: introduce a new function dst_dev_put()")
Signed-off-by: Qian Hu <qian.hu@mediatek.com>
---
v2:
 - Add Fixes: tag (Willem de Bruijn).

v1: https://lore.kernel.org/r/179739371847.2042252.6746823699297904987@mediatek.com

 net/ipv4/ip_output.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index 94a40e7ed..5c60c1b49 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -367,12 +367,13 @@ static int ip_mc_finish_output(struct net *net, struct sock *sk,
 int ip_mc_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 {
 	struct rtable *rt = skb_rtable(skb);
-	struct net_device *dev = rt->dst.dev;
+	int ret;
 
 	/*
 	 *	If the indicated interface is up and running, send the packet.
 	 */
-	skb->dev = dev;
+	rcu_read_lock();
+	skb->dev = skb_dst_dev_rcu(skb);
 	skb->protocol = htons(ETH_P_IP);
 
 	/*
@@ -406,7 +407,8 @@ int ip_mc_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 		if (ip_hdr(skb)->ttl == 0) {
 			kfree_skb(skb);
-			return 0;
+			ret = 0;
+			goto out_unlock;
 		}
 	}
 
@@ -418,10 +420,13 @@ int ip_mc_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 				ip_mc_finish_output);
 	}
 
-	return NF_HOOK_COND(NFPROTO_IPV4, NF_INET_POST_ROUTING,
-			    net, sk, skb, NULL, skb->dev,
-			    ip_finish_output,
-			    !(IPCB(skb)->flags & IPSKB_REROUTED));
+	ret = NF_HOOK_COND(NFPROTO_IPV4, NF_INET_POST_ROUTING,
+			   net, sk, skb, NULL, skb->dev,
+			   ip_finish_output,
+			   !(IPCB(skb)->flags & IPSKB_REROUTED));
+out_unlock:
+	rcu_read_unlock();
+	return ret;
 }
 
 int ip_output(struct net *net, struct sock *sk, struct sk_buff *skb)

base-commit: 11c49aab69561fecbf7640c5e0bd6c5d74f5fa84
