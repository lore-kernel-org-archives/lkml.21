Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843719;
	b=Q6IlPLQVq3Sn/dE0gVFMrZHksokYUbgf9T6Bk6F2HDMkXwiFMWWwdn0zZhfY3TimWJoi
	 TXfbWqebHNV37NHnGdjDq6In5yfQ2IhdFVgykoDz7AhITnSjAOQhrJBf/x7nehmGnq9+g
	 mZzXp0c8Z3+h03rBnPqXUXKV/8ouhu8q3rZyvbu3LbrLTSb1yEYnKnVVQGg7Eb299qckz
	 1ZZJ6a486wPbrtxO3RfywaFkg7tgr8VeQZZBiWrBpvHLAC0yQPa/boqkbh5KvrDIuNidc
	 n+s8qHffbHW7R9D1UY60ywkUIjoXtP+7kV1wS3p0KHShsiGww69KhkAwWpxu/52bOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843719;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
	b=a5DQlECYHlm0sBfAU6974oiptd/IzVgW+aY9FErhBLp/zd0hJN6iVGyiOkDeK6sUlXEF
	 kE6KlqefnWjHS7WzVCk4B8wMCgf9cIwZKkHxDJ7kCgGFR87302vtJlbBbv508XFCnxkGl
	 EXyeYoy6xX8kvas22L4r31ZEveu+fL+h6jZI0CMNViKy7VoLmSJApQcdy9GjW6NIK/0b8
	 LuyfoNXTbjDfZ45rl4zY1YZuuMg535WtNn8GcGY+DIc8M7IY/T2AoGH/6AiHpkiqldf66
	 oLEJ04KltRUOYRHim2GjRLpEEyTsK0JyZ/pvudG8BpSjiLxTgTKAYcwj4F21PXREZzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAtCkI5v;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6577A606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6577A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jAtCkI5v
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so1703126b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:01:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843718; x=1798448518; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
        b=jAtCkI5vP6N1ccIeMWy/m1iiND+r/CRXpBve7HVQsIc/yM3c4H14LskNYriP33sHSw
         8KpxMuszPIptMWeDK3emwc1yvpaBpkfJZklZWbT6dU3nzt93FLFmgXVdONLqcFyvNF1B
         uYzgq0jx/Pc9O/BvfV1ophjAtUE5hYG9M+JjsyZFiBm1aKnT+feCXp0mhHRTPMOvMj6v
         0vj76l9kkqnezJ+PKs9B4UGbVhVpLBOWYySqO3TBuUEVtMj8sXQPSxuVzKews9ojoaKU
         VwBg3gh+aQLSWR7WzfAHqIKNJ/IsubovVYrgbBlErTNwozF6z2n2h61hmV/369caLHYD
         Rwiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843718; x=1798448518;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :subject:from:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xjEDAjmJSnhrBIVTPa2380WTu1sFdHt2pKGz8zbxgfU=;
        b=t2/ZW8EZ+OaC1Xru9UiNb9iVcHn22x6B9VatogVxOX5h2PDoaZwW1dMJUvB/ZKkW1X
         IGpzicp3noFnWzM+9lyol5q4mszlkiuJDoylmwGGNYHAkgBqKpG3oPNmNnn2kqwC0y54
         hoBGShI1Zlrd2tQ8wdO41Y+gIpHMVnyI7kN2B8D0hEtnuJKaJefF19gbZwGjU3HAJKwP
         iMHtlTSybgK730u0Dg/VeoI6+ALiCMXzifbDmcMSYWpvjBS2m9Q6PDilkCt5co0GhIMH
         YV6k/JycA1dKk/5o9nuZgCh9gLEPM2bQ0QUUCyl+bXfEQj+3DXVGhyMYKVD3H+dDgtTV
         hSKA==
X-Forwarded-Encrypted: i=1; AL+hErEvx83EFxhdz3d1lgsHw4WfrF/IBMSIx2U61g5pgmUveCRjRoicblB6MuJSBvojxRKU4ZImNeg2F2ZFPlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFgYBQ83Fi8Mckd752rURU8Vzv02RbR4lXeqOkyGadJf6wykNt
	jezqPMsbu9qlvhHPyRYpVAGk+rFn4MMIl/2HdU4lPbIS9n2DP/FGjLqG
X-Gm-Gg: AZFdTZeY9nJKog+dDCij7mCJW5p3WHKxHuYvZkR3dUsRqwlArVEibeEebKzYyebnBxx
	Af5D2Gky0dc8d0NVDCvwXOe3agBYCflz+Au2FrYCKmIJl1FkRkM/CIplVHgfm+PvlHXn3mpkUNj
	l67K3o4kM2QXisIuuz3G7Gt3fZ/h+BC6vyN1f48ofsvz9MXT4AAtRSoxRObMHXPJsY43OxYNWcn
	znepKJeihbn5OKLDfRoX6FK/E3up4HesOX8hUckrKXKK2nVoC6bqaU49DVR+DzuKg/uLxRfiVx5
	tXFgIqMuFV4HryV0F1MLtaTIB6r673IYpD+ZAz7qojtSpnQRuP8YhA2nNNntI6kpS0+uHqv0i2I
	VC/ZQnLcAeiorDKfJmk1a6SvQXAaBFV+A2eEP8AjfL4vcZnIGiw9OoamWm7k6+w4fjOLvGnDkaS
	Fa4YD5qLfInjbDTPV1e2J7g0H71Gih3K7NnyA5yAgPkTIrGRPcTDuHg8enug9but/3e6t4VgkXo
	FvNldVZq0nrrYv8vKVcJNAHyhG0SrGUP1Ek78pNOf3W+uPYOrIJ6uUYOf4mkT+I+nk42f5tXdZL
	nVFftrSzq9u17g3xssT6WD24EqKDQY+vnMYruunTbgn5Dr07V3Y=
X-Received: by 2002:a05:6a00:2188:b0:8e0:8606:43d7 with SMTP id d2e1a72fcca58-8f2460df2b4mr4271114b3a.35.1797843717497;
        Mon, 21 Dec 2026 01:01:57 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm4959459b3a.18.2026.12.21.01.01.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:01:57 -0800 (PST)
Message-ID: <f2e3ecd4-9b66-40e1-8461-183371539804@gmail.com>
Date: Mon, 21 Dec 2026 18:01:50 +0900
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
Subject: [PATCH net v3 4/4] vxlan: vnifilter: reject IPv6 multicast groups
 without IPv6 support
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

Adding or updating a VNI with an IPv6 multicast group on an up external
vnifilter device without IPv6 support currently fails only inside
vxlan_igmp_join(), after vxlan_vni_add() and vxlan_vni_update_group()
have already installed the VNI node, updated the default FDB entry and
vninode->remote_ip, dropped any previous group, and emitted
RTM_NEWTUNNEL.

Reject IPv6 multicast groups upfront on RTM_NEWTUNNEL in
vxlan_process_vni_filter() with -EAFNOSUPPORT when IPv6 is disabled or
an up device has no vn6_sock, matching vxlan_config_validate().

Fixes: f9c4bb0b245c ("vxlan: vni filtering support on collect metadata device")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Luo <luowentao077@gmail.com>
---
 drivers/net/vxlan/vxlan_vnifilter.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/net/vxlan/vxlan_vnifilter.c b/drivers/net/vxlan/vxlan_vnifilter.c
index 7414947a641d..98d3e8a2ab69 100644
--- a/drivers/net/vxlan/vxlan_vnifilter.c
+++ b/drivers/net/vxlan/vxlan_vnifilter.c
@@ -10,6 +10,7 @@
 #include <linux/slab.h>
 #include <linux/etherdevice.h>
 #include <linux/rhashtable.h>
+#include <linux/ipv6.h>
 #include <net/rtnetlink.h>
 #include <net/net_namespace.h>
 #include <net/sock.h>
@@ -988,11 +989,23 @@ static int vxlan_process_vni_filter(struct vxlan_dev *vxlan,
 	}

 	cfg = rtnl_dereference(vxlan->cfg);
-	if (vxlan_addr_multicast(&group) && !cfg->remote_ifindex) {
-		NL_SET_ERR_MSG(extack,
-			       "Local interface required for multicast remote group");
-
-		return -EINVAL;
+	if (vxlan_addr_multicast(&group)) {
+		if (!cfg->remote_ifindex) {
+			NL_SET_ERR_MSG(extack,
+				       "Local interface required for multicast remote group");
+			return -EINVAL;
+		}
+#if IS_ENABLED(CONFIG_IPV6)
+		if (cmd == RTM_NEWTUNNEL && group.sa.sa_family == AF_INET6 &&
+		    (!ipv6_mod_enabled() ||
+		     ((vxlan->dev->flags & IFF_UP) &&
+		      !rtnl_dereference(vxlan->vn6_sock)))) {
+			NL_SET_ERR_MSG_ATTR(extack,
+					    vattrs[VXLAN_VNIFILTER_ENTRY_GROUP6],
+					    "IPv6 multicast group requires IPv6 support");
+			return -EAFNOSUPPORT;
+		}
+#endif
 	}

 	err = vxlan_vni_add_del(vxlan, vni_start, vni_end, &group, cmd,
