Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746325;
	b=xPEMXdOdEUBzavF8p9DSZP/AyVPeRqPiXhkum61drPM4xL6De/I4yyGM03quXo9K1tIg
	 XM8xTJmGFIjpyShMlWm7LDukcEOHFpfcrsjg5T/oWUHE916/tpB/qnK5d+0oWMZWh6XxJ
	 IcgBX0xTAO3hYEemNh9vvyIfpLFMiatBZ2WaBJ/VA0YsvygZ/PcGPTNi/3YpXKIfYr13b
	 DokQMe9GdE5X/1zoo1+QkOqak7tOUlrzN3FZ7BfbrwJUsQDLrsruBfUJj+Xvvu5UrFJH9
	 gI3Dm3V3OjSkYwA3jOr66Bp/MGg3s9osRAkrUolDUlCURoIbJA8qQtlvmBt374BSiWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746325;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=0UYYT7dJfxh8zxtgHs7aed+orfrLP2mNb7fi5mFQBWM=;
	b=FTN/T3PXNVvQfFJAkRS1K53lsGbhGM7l8q+/0Zyy/sZJ7YRCOpn6EUhcZ6Y6mWq+POmC
	 SukOMBHaWjgZXDNXV7xAn9o5b5WfrV2KZJL3mgydEI3bwT+fWwOms2BI8GudjlGYEdH6L
	 Di6SWVLQfn6iAWCwccHomAxqhrmLBxa0Ex8GyI0Hl2U50sBHu3BrXq9q+XvdwHFZ00m16
	 3o9HozHAkR3JkPQYhRKln/a4A33PW6cMgQlADPFdSCwDMNz+bAlEAbnZ9ur43Hx+qvFZW
	 fy63sjxPb3MMWGjN00deq0iW7HA9L2U8SuAM1odE7yBPO6vgltCBmWSYy3RC9Q3fwOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=aMPFuskI;
	arc=none smtp.remote-ip=195.10.208.51
Received: from mout-b-206.mailbox.org (mout-b-206.mailbox.org [195.10.208.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C336F606A33C;
	Tue,  8 Dec 2026 16:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C336F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=aMPFuskI
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-206.mailbox.org (Postfix) with ESMTPS id 4jkP9s4q3Hzbr;
	Tue, 08 Dec 2026 17:12:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796746321;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0UYYT7dJfxh8zxtgHs7aed+orfrLP2mNb7fi5mFQBWM=;
	b=aMPFuskIcv7FrUb34p5dvgU2nevIm4dYXhXzcIe4XBPjDlMYR8ALXD8jLdh9xGupkbbaPg
	kiziyyuVjCTWdBoGa6uz3daSPQ7FkDjf3zRYTApAE/fd7IVlGdRXJgJvbDMaCYS+AXQ9kl
	AUxkKK9+01/qyvcqs3vUx5H8X/XRbwkgiNw9V5Ylv+SNqpua6HiTyGYedOd3Ga7Xa/MQNK
	hKVpsLmlMbGZ/2wrAH7FBVaoE27Pn2vZpGDvga1r2LjAhR0lHm/P3SATZ9vqEADB3brQWT
	KDroS16in5f+6D8TkdCZlKVGGsT1l9iY9xdgV8asCbSR8rv4n5Rf2DC7KiKoxA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of ralf@mandelbit.com designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=ralf@mandelbit.com
From: Ralf Lici <ralf@mandelbit.com>
To: netdev@vger.kernel.org
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org,
	Antonio Quartulli <antonio@mandelbit.com>,
	David Ahern <dahern@nvidia.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: [PATCH net-next v2 3/4] ipv6: drop the per-CPU dst references of a nexthop after a grace period
Date: Tue,  8 Dec 2026 17:11:40 +0100
Message-ID: <148608961b8496c7aff84b873a3f6018b95d6d16.1796746099.git.ralf@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796746099.git.ralf@mandelbit.com>
References: <cover.1796746099.git.ralf@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jkP9s4q3Hzbr

fib6_nh_release_dsts takes the per-CPU dsts of a nexthop out of their
slots and drops the slots' references right away. A lookup with
RT6_LOOKUP_F_DST_NOREF may have taken one of them from its slot without
a reference, and when the only other reference is the child reference
of an xfrm bundle, dst_destroy releases it with dst_release_immediate
and frees the dst under that lookup. This can happen when a nexthop
group is replaced, which releases the dsts of its members while they
remain reachable.

Drop the slots' references after a grace period instead.

Signed-off-by: Ralf Lici <ralf@mandelbit.com>
---
New in v2.

 net/ipv6/route.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index 24271463a5aa..286b867f4055 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -3770,7 +3770,7 @@ void fib6_nh_release_dsts(struct fib6_nh *fib6_nh)
 		pcpu_rt = xchg(ppcpu_rt, NULL);
 		if (pcpu_rt) {
 			dst_dev_put(&pcpu_rt->dst);
-			dst_release(&pcpu_rt->dst);
+			rt6_dst_release_deferred(pcpu_rt);
 		}
 	}
 }
-- 
2.56.1

