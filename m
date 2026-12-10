Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796889084;
	b=HNBfMivVH2DU4yswL+/j5Ae9Bb7xC1DCyOI7aGInRiLMEk4H7Lrllen1ZZGixFfd8Qaa
	 v3/7X8YhX/OZi5fNwJ8P5avp924hH+FLyy6W0eM4FSfbKiYh87E3TYWU0xkPzUnV7D+Dq
	 Kgf4dtqLyItIqwBRqDaVOKRFwPk3Y33fG8YHRPSEe7U530wQKZ7hGenkqh4ABJADFljOM
	 nErSL8/NrV0dIN9D1UZGowYzg7i0hrz8nUpf76SzqOcln/7fdtsGVVDAVePwcI4RSGP7n
	 wHojJQCw0bh4uMI2keXoYZA3Ti62NcgXbzva5r8fp2dOot3q0iUAekeBt/sFpPM11jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796889084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
	b=QBFE9X0QJQRwLO6NN5VMJyjaexi9V3cWr31p4/HcX9ZUjWmMRZ/ULIpTGlgNAg28eC7Z
	 pgQmrZio+H+xSl/hZVCiBtS/a/DcLX52jewsduoY1q1WoKihxoILsAOr2tkJLLT0dUmLH
	 v2np/5gs0bPkDrt7GRImdd6Qp2Mfah4WGKQIKOa4BuWACGfQ6P8X8XDEDqaShI0JgtMDf
	 iCdjrQGCC/CHu55OUZ2t2O4QYl73ehUXF7JWNWMZ9GUJG9U2ifX6WQ3FPqnoY90fQ+dvp
	 jbUM/zo1uCKPcv3uenIyLqyozDcZltdm1oD8lmIV8FcUlLFD9W5LQXRQ5dYwt+3iRAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QH6nVsJ9;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03A4D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03A4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=QH6nVsJ9
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f1a4443407so9703795ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796889082; x=1797493882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
        b=QH6nVsJ9rD+31LB2HRkeHal3nA/j47WKohpUfWh/dDmDZVDiJrK/LFDm9BlqzSEv2d
         9ZeOC+51h0nNJtsAyUt5sWTgQQb4idpuJkoPrpQwmdikvITetZ0Skxp14vN8CxKlLxux
         B/ux9S858yOM+FP+33NASGJuHE1sQxKDITRHY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796889082; x=1797493882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qo5fUpus7qS0Pn6xQ1ll5l5POOQwmIhQ5CYw9HnwjLc=;
        b=AB6tcKu2jniNgiEmOB2N4aevcI5Gmd7YRlCQg95dXiXmxR/SFhlfd8Bl7Xpsnit4KB
         X32o0RfI4kp8NyPSqb8Uc045g09z36IAJF7D5/uoi3X/msgrVi7mSI8A31GM69B0tdT2
         tPifxWhRaZ5FLqLyRyxfg/sh+WwNAEoRy4EAmBlppMAFpgucmLBI8o94hzEf0Qd081Oe
         dXA3g1IA4igWV0EwYzIYqf0TksRKRdj6Ddw7VcstwsVk7SvaLV6bM0kaJmYyrw/d0LBu
         Zi/h6GQvSYz/rzC/Oti7bRZGJ2MzWiDG9AOkPLqCaPtyVedP/sMuOie3jof8Ics/P5gf
         9HUA==
X-Forwarded-Encrypted: i=1; AL+hErH6MdS+xoK4ej+TPAi0pa760efhttOdW5rFI0ELGZRd3i/SX0ZQmKIOid0rvmodM5KPNMhrzkf8lsSjzNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSRi3EgOInoLtmxN4NYCf20J58E3KphBx4XMrEHA5d00xvBNk5
	q7GZ6w1XZWMe7/rEVJ5kg6compemVd0+A+dJlsmprd3l/gDXyys0JVEAyQ7Fh2UEPno=
X-Gm-Gg: AZFdTZfvk03JTGr1D2sDdLuTPcY7UEpm4TRcHAJFozh0Ca2NFq3YfSVrULgVqlAXUo5
	M4qFNT1nVLyjBypVW9evcC1XWiV3cFj+56kLoBLLmiAcULpIIELXguqddHVITyx4avpmbEf4T0+
	MFe0yJ746CeghTgp93vmETIW1qSt2fLL5nAUlynGx6IjTjnylctldoy++zynjyti1NLfJ3MmQkr
	VH3LZhWAk3+z2p7QZvbjxc5Fbocqlwa4Ijmp0yvXxPrpDN9X8vp+z07GoScEj7eVB2JFuM4nOOb
	Xq/PNZd3Za+w3AhKi+XISEpTEZ6BpKy9mIHbyVQVHibanYqlaR3XTD7wUAe7eIz8yIuJ5nhcOJo
	zqJK9UnEqWN2gMO+b+XzGFYQByRjv8B1anOcKHon6ZXS3/eiM6lsRHcBzh1IGCREWnwBrhAwzkb
	LnGFy/o3cB6mME5HOfPer3EbtSBSR+DAVOfc9JKAFVbictUMiDDrS7+Aq+gB4Zre7jt2cD8Druv
	lXb0sZG/YXyelNIEe7xIlPVKMg/98zEMojXrMtSLFOCWa6GTAaszuEUFR7fromNZYepAu/n5824
	wPQmqj5wILX5z5xKumwwCQHLHftbrSk9puxLrt/94AyPfmgr/1+hwn89PEHL80D0Lv+nBeASt9E
	eWi48zYCjhicwm15vvsd/9yxrD3P9U04+q4AsBvr4UixwvU/e98HxQ0wHKMnMQ7pZ
X-Received: by 2002:a17:902:fd8b:b0:2f0:59dd:4d07 with SMTP id d9443c01a7336-2f42c58cbb4mr50722895ad.38.1796889082425;
        Wed, 09 Dec 2026 23:51:22 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f0edasm33710915ad.55.2026.12.09.23.51.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:51:20 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Cc: Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Christian Hopps <chopps@labn.net>
Subject: [PATCH ipsec] xfrm: iptfs: fix KASAN slab-out-of-bounds write of the mac header
Date: Thu, 10 Dec 2026 13:21:14 +0530
Message-Id: <20261210075114.2258219-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

When __input_process_payload() puts an inner packet into a new skb, it
copies the outer mac header in front of it:

	skb_set_mac_header(skb, -first_skb->mac_len);
	memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);

The new skb comes from iptfs_alloc_skb() with only
XFRM_IPTFS_MIN_L2HEADROOM bytes of headroom, 80 on x86-64.  Nothing
checks that the mac header fits, and it can be longer.  For example,
when the ESP packet arrives through a pim6reg device, the mac header
covers the outer IPv6 header, its extension headers and the PIM header.

skb->mac_header is a u16 offset from skb->head.  If mac_len is larger
than the headroom, the offset wraps, and the memcpy() writes mac_len
bytes about 64 KB past skb->head:

  BUG: KASAN: slab-out-of-bounds in __input_process_payload+0x4d0/0x13a0
  Write of size 248 at addr ffff888048ff4f58 by task poc/9634
   __input_process_payload (net/xfrm/xfrm_iptfs.c:1151)
   iptfs_input_ordered (net/xfrm/xfrm_iptfs.c:1296)
   iptfs_input (net/xfrm/xfrm_iptfs.c:1733)
   xfrm_input (net/xfrm/xfrm_input.c:705)
   xfrm6_esp_rcv (net/ipv6/xfrm6_protocol.c:119)
   ip6_mc_input (net/ipv6/ip6_input.c:640)

A user in a user namespace can trigger this.  We did it with a pim6reg
device and a hop-by-hop header in the outer packet.  The bytes written
come from that packet.  In one run they landed in a live struct file.

Make room with skb_cow_head() before building the mac header.  If that
fails, drop the inner packet and count an input buffer error.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 6c82d2433671 ("xfrm: iptfs: add basic receive packet (tunnel egress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on d70570cf8003 with KASAN.  Our fuzzer's program sends ESP in
GRE in GUE, with 40 bytes of IPv4 options, to gre0 as root (mac_len 84).
KASAN reported in 15 of 23 runs before the fix and in none of 30 after.
Through pim6reg, as uid 65534 in a new user and network namespace,
mac_len 96 and 248 gave reports before the fix and none after.  With
mac_len 96 the inner packets are still delivered.  Ping through an
IPTFS tunnel over veth behaves the same on both kernels.
Reproducer available on request.

 net/xfrm/xfrm_iptfs.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index 76272b0a1829..deffdc00c1e4 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1155,6 +1155,13 @@ static bool __input_process_payload(struct xfrm_state *x, u32 data,
 			skb->protocol = protocol;
 			if (old_mac) {
 				/* rebuild the mac header */
+				if (skb_cow_head(skb, first_skb->mac_len)) {
+					XFRM_INC_STATS(net,
+						       LINUX_MIB_XFRMINBUFFERERROR);
+					kfree_skb(skb);
+					data += capturelen;
+					continue;
+				}
 				skb_set_mac_header(skb, -first_skb->mac_len);
 				memcpy(skb_mac_header(skb), old_mac, first_skb->mac_len);
 				eth_hdr(skb)->h_proto = skb->protocol;
-- 
2.34.1

