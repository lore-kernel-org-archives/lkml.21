Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843602;
	b=T9HgCanWCbjd+irdpHb5bkb8FL+dKFo7G9zfd2BouTs3dECk0LR9IJqEsQbsaDZl/rJo
	 yJhHGq00h4KvfmjLf5HtQRazeNuszkn+Ag4HqsPBQo7qVh751/F7NU0JwdKgavaTmCS9Q
	 rl2a0FMc3p7jKeld3iU8suyiF3SrN0/IFGcCma1Vun1xnyUikzNQLSZazRIRUD9JXupad
	 pA7p2WI4smDa27zB69nrC+9NXvS6BC4f/MZJxLnH34clhsKT9LG+49FI8/z4q2Mwb6hb3
	 jKQoUI9u1cEFgD9+mG6pD5Del69w5R3uAm3Xyz4fjsGe6Q4LMn5UbPJQc/rnhYKbTcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eclRS7Xiax0lStYTFhaLkcYTPPzuwKZVomtkObw3sa0=;
	b=2QbPiabu3HleAjNBro7Fl5GGVcrIt1aNlx4et8JX9uxvOhtNRnLlq4t95Dyt/KgkSVWs
	 c6/oRQAZ5ddGp8ZwzD3odBccxq2bY29NdHmOb720HmeWP2nXTFjACn02ghYJyLNgtnBAV
	 PVOJEbA1lDW25+UhcPYPbO7EN5RtX93SPmJd+Mwp2nX2J5JsdbcU8Kn/sQRELuwY9+sDC
	 z4yGwGeG8NNYPHmZmANXOFe2BoX1tloMZq1LtSFYjSDfxBdFg9RrLZMHD/nZBz+migTZT
	 HSKB8w6TiuOCYNj3MflbKaVY/lJxSnZOAA1Q5AT2oApQkNXMb/Z8VEuwO2ZNYOPXRZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXBAsjsq;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA836606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA836606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXBAsjsq
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1798906a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843601; x=1798448401; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eclRS7Xiax0lStYTFhaLkcYTPPzuwKZVomtkObw3sa0=;
        b=sXBAsjsqfa9bHRO5I8fbyUbN5AAtIA0c25dG3Ht/2H3Ob6zlU/serLLJVBsiGizZqq
         jtceAHSehE5j81rvfNI5uyNjrlZpaGtWLDHg+HKdRNroxwa8PpsJmZneC/l0DgJCmB1a
         4Ylb/CLRI0CXDPZYTKMAUU5+BjygTEN6A8417y5+79VGOmU03vu2aJ1VLQaCZ4XOqqes
         gBj/Cgcgz2IQWjKEysCY0/vsrGWeNWpBC1OwZYKseS0+q7/5TwyIpKjbKtY5H2G5V//T
         dLE+IaTGPMbQOwtrfXESDWBQd55S/j85PdSrcZFC4eiom/T26p9HWqbfU0TEwPeYs3Ur
         VCMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843601; x=1798448401;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eclRS7Xiax0lStYTFhaLkcYTPPzuwKZVomtkObw3sa0=;
        b=hIfOmSa7g2e+2zQ4NVGdYmq/HCx+PCc9VET37STHahBPUTmerMZKsczJK38RIGuZPU
         xKr5pY6YlzFZBxGQkWmvKTXuxuXByOARjfXSsC9LPJPuGWlNCONBIKAWz+pLJTMisq40
         xFY0I+sgelzO212r7yubwSPsLiy95Nywt1z7ZVHwa9N5tgcVxDCnij2+OTOwhqaQm4g+
         7LmkQUV8TpqzpdkRv1OBYK+NFpBaVobUZxI8wIzR1jYDPTGuD9/tlkTrN1jI3bdgrNU+
         eF+2Lck1Ue9bhGBFOSFYtKRzMijq3b2HTBo0y1S4qqZ1vz+FCqL6Y1B4ta+fQS2/OUoO
         ZinQ==
X-Forwarded-Encrypted: i=1; AL+hErGvvFcHMwdqrLPAxmNTqUARlESpIFT1RmCDceeL6yiB1uMmKpZdXZwLRBaeS63HR77ATAqTEO69c0vqh7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+xCMYkV51zJrgRkYhjMPmVfTI4vyS176YtlBr/AhzyAsYGhj9
	hLLvjvTd+ekPDfZUufOBNeJeCNXWA8Bgiz+oCGy9xpOCm32Cy0QGYRx2
X-Gm-Gg: AZFdTZcaiuFAKX4s/ooD+bFTbz8ohdHGIJuUMHzYOFvPPxTZd2SvjVeZu4XvLpXI/1y
	VxHXwdVnnJNo0pif+y4tC7W8DMglev0uKEYnhei4fU7JyP0NHUhrEiXLm/oB2+udA6N7oCDI5y8
	2lABX9vp6nKF+FvCqPnZGYyJrU/gXByxaZH9RGC/1k2voKCOuYgqmpsJWYB9Zc6J0+p93l0kdSF
	Kf6kiINKr9YmmcymzwhmaJL5fJJTdTVvdPeBCDq1htXRi2HT9bSny5p25AMZpI2HK0zujspuBKE
	V+96H79KMml97HYHW14mgqCOKR+v/cZwv0Sp5xxIQOx7p7OweWYg7pb8+AAYe5zvnqoS1D9Q7/Z
	gwOczLq7LjCQKptVi9vRmKd9lAfZ9joaTPhjov6bFGCPe+CQpEHCYxUQvuwgvoACvLR51bIYwej
	ZaGcvji0v5mXztzU8h3OuWsBUa4IV6cozMS5zt2Ce1x0fHWjNoFaZSAc+VS5YiqW1D4r1gyoD5m
	eCUyWXUSzEhb7s20FYyexCsm1o+eJI96/Ssj6y/BeG3s7zJW1DTycwXCrDl233XGVvSGpdbPivc
	PRH4JMUL7ozfO6EuiVcv79S/xzr59Q44NlLEsNM0RrJ7QQFeAe4=
X-Received: by 2002:a17:90b:3986:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b9b3889566mr5453197a91.8.1797843600856;
        Mon, 21 Dec 2026 01:00:00 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm7564254a91.4.2026.12.21.00.59.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:00:00 -0800 (PST)
Message-ID: <b4ed5625-4af6-429b-93bd-c8e81348b156@gmail.com>
Date: Mon, 21 Dec 2026 17:59:51 +0900
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 1/4] vxlan: fix multicast join rollback and group-used
 checks
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
In-Reply-To: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Per-VNI multicast group handling in vxlan_multicast.c has four bugs:

1. In vxlan_multicast_join_vnigrp(), when the first multicast VNI join
   fails, vgood stays NULL, so "if (v == vgood) break;" never triggers
   and the rollback loop calls vxlan_igmp_leave() on every multicast VNI
   in vni_list (except cfg->remote_ip), including unjoined entries.

2. The rollback loop calls vxlan_igmp_leave() without checking
   vxlan_group_used(). When two vnifilter devices share a vxlan_sock,
   a failed bring-up on one device drops active memberships held by the
   other.

3. In vxlan_multicast_join(), if vxlan_multicast_join_vnigrp() fails
   after joining cfg->remote_ip, the default group is never left. On a
   shared socket (or in vxlan_changelink()), the socket remains open and
   the membership leaks.

4. vxlan_group_used() checks dev_cfg->remote_ip.sa.sa_family instead of
   ip->sa.sa_family and does not return early when the family socket is
   NULL. Across join rollback, leave, update, and delete callers, a
   per-VNI group of a different family checks the wrong socket, and a
   NULL socket can match unrelated running devices with a NULL socket.

Use ip->sa.sa_family and return false on a NULL socket in
vxlan_group_used(), guard the rollback loop with vgood and
vxlan_group_used(), and leave cfg->remote_ip when
vxlan_multicast_join_vnigrp() fails and no other device uses it.

Fixes: f9c4bb0b245c ("vxlan: vni filtering support on collect metadata device")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_multicast.c | 46 ++++++++++++++++++-----------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_multicast.c b/drivers/net/vxlan/vxlan_multicast.c
index a5ef6f66f00d..fc43f14afd97 100644
--- a/drivers/net/vxlan/vxlan_multicast.c
+++ b/drivers/net/vxlan/vxlan_multicast.c
@@ -130,26 +130,29 @@ bool vxlan_group_used(struct vxlan_net *vn, struct vxlan_dev *dev,
 	const struct vxlan_config *dev_cfg = rtnl_dereference(dev->cfg);
 	const union vxlan_addr *ip = (rip ? : &dev_cfg->remote_ip);
 	int ifindex = (rifindex ? : dev_cfg->remote_ifindex);
-	struct vxlan_dev *vxlan;
-	struct vxlan_sock *sock4;
+	unsigned short family = ip->sa.sa_family;
+	struct vxlan_sock *sock4 = NULL;
 #if IS_ENABLED(CONFIG_IPV6)
-	struct vxlan_sock *sock6;
+	struct vxlan_sock *sock6 = NULL;
 #endif
-	unsigned short family = dev_cfg->remote_ip.sa.sa_family;
-
-	sock4 = rtnl_dereference(dev->vn4_sock);
+	struct vxlan_dev *vxlan;

 	/* The vxlan_sock is only used by dev, leaving group has
 	 * no effect on other vxlan devices.
 	 */
-	if (family == AF_INET && sock4 && refcount_read(&sock4->refcnt) == 1)
-		return false;
-
+	if (family == AF_INET) {
+		sock4 = rtnl_dereference(dev->vn4_sock);
+		if (!sock4 || refcount_read(&sock4->refcnt) == 1)
+			return false;
 #if IS_ENABLED(CONFIG_IPV6)
-	sock6 = rtnl_dereference(dev->vn6_sock);
-	if (family == AF_INET6 && sock6 && refcount_read(&sock6->refcnt) == 1)
-		return false;
+	} else if (family == AF_INET6) {
+		sock6 = rtnl_dereference(dev->vn6_sock);
+		if (!sock6 || refcount_read(&sock6->refcnt) == 1)
+			return false;
 #endif
+	} else {
+		return false;
+	}

 	list_for_each_entry(vxlan, &vn->vxlan_list, next) {
 		const struct vxlan_config *cfg;
@@ -186,6 +189,7 @@ bool vxlan_group_used(struct vxlan_net *vn, struct vxlan_dev *dev,
 static int vxlan_multicast_join_vnigrp(struct vxlan_dev *vxlan,
 				       const struct vxlan_config *cfg)
 {
+	struct vxlan_net *vn = net_generic(vxlan->net, vxlan_net_id);
 	struct vxlan_vni_group *vg = rtnl_dereference(vxlan->vnigrp);
 	struct vxlan_vni_node *v, *tmp, *vgood = NULL;
 	int ret = 0;
@@ -205,14 +209,16 @@ static int vxlan_multicast_join_vnigrp(struct vxlan_dev *vxlan,
 		vgood = v;
 	}
 out:
-	if (ret) {
+	if (ret && vgood) {
 		list_for_each_entry_safe(v, tmp, &vg->vni_list, vlist) {
 			if (!vxlan_addr_multicast(&v->remote_ip))
 				continue;
 			if (vxlan_addr_equal(&v->remote_ip,
 					     &cfg->remote_ip))
 				continue;
-			vxlan_igmp_leave(vxlan, &v->remote_ip, 0);
+			if (!vxlan_group_used(vn, vxlan, v->vni,
+					      &v->remote_ip, 0))
+				vxlan_igmp_leave(vxlan, &v->remote_ip, 0);
 			if (v == vgood)
 				break;
 		}
@@ -252,6 +258,7 @@ static int vxlan_multicast_leave_vnigrp(struct vxlan_dev *vxlan,
 int vxlan_multicast_join(struct vxlan_dev *vxlan)
 {
 	const struct vxlan_config *cfg = rtnl_dereference(vxlan->cfg);
+	struct vxlan_net *vn = net_generic(vxlan->net, vxlan_net_id);
 	int ret = 0;

 	if (vxlan_addr_multicast(&cfg->remote_ip)) {
@@ -263,10 +270,15 @@ int vxlan_multicast_join(struct vxlan_dev *vxlan)
 			return ret;
 	}

-	if (cfg->flags & VXLAN_F_VNIFILTER)
-		return vxlan_multicast_join_vnigrp(vxlan, cfg);
+	if (cfg->flags & VXLAN_F_VNIFILTER) {
+		ret = vxlan_multicast_join_vnigrp(vxlan, cfg);
+		if (ret && vxlan_addr_multicast(&cfg->remote_ip) &&
+		    !vxlan_group_used(vn, vxlan, 0, NULL, 0))
+			vxlan_igmp_leave(vxlan, &cfg->remote_ip,
+					 cfg->remote_ifindex);
+	}

-	return 0;
+	return ret;
 }

 int vxlan_multicast_leave(struct vxlan_dev *vxlan)
