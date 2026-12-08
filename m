Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765844;
	b=fUZRNVXy75jsa6XG/wHDQdhBTwf1p6bpGyM9qm+/9SUnUEScBLCuN/QfXyss7aek6sud
	 h63Fv8sopmSkthYGgdrnM6fBcond3uHyg8L87ZMG6c+xNhdgQsD+CpwyeRfppgf77mv9a
	 WanOBvECSdsOXWaPmLWNmvP+yPubOrTSaRg1KlCct2KfyJlFfrsylbPRZ7RUGRXOuTZj8
	 3YfL5xajnDOLZWpzuiEYkhe/rvmyMxz/T2Z/5R3eEwUicY0ZlXqckQgHbTXenm1wSGPRF
	 rKDr/TyZhg59+Ep0lUxmko9fWZHYg+h1yF4jWpPY2wJEh5H6A/0KYGkU5Qfmx5oOggA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765844;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=jn/sQIGFK8u6hydSek4LIZVKL22BQldAloH6ojWtC8U=;
	b=AmxKyMufMnS09/NI9yQhsFg4RCirUW1NPH0d50rjBmMiUzKQy2zfi4YyPHuoaxqfHzBP
	 DgTZQh4uHE+I4HZR0gJBJoLyZ6IvxyzR31nXwVdAz7RTqGWKsgb7rf4ztPGiu2lFn/q1/
	 f3IAH/U5ghmm5JHkmRVE6XJ3IoZ86C/oOEibWBM7im8eirLm9CVuKUpkilqapBUyKMmpN
	 WKaZT4wxR08vRd4RN5RohyvHI/M3+ICj53xyuMHMacdn/+t0rB8e0CqBq7J8JTqV03+40
	 cplDUtesSHYYePCwMOjynbAjT7x6yjX5vhjASDhWnUmDAi/t9SjM6xJKaV1+N08qivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MTaVU6Br;
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DBA606A338
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15DBA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=MTaVU6Br
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso18903a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:37:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765843; x=1797370643;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jn/sQIGFK8u6hydSek4LIZVKL22BQldAloH6ojWtC8U=;
        b=vvRwtvKqeQcJWgtB1e74V/ROPJp7NM8Sq6SkxIwlNTZYhcvgetlOoK4JXTImIJUTAR
         zSrgM94Q0bHIwLeFu8NJxq/UnnC1gfk5pu153q0MIXy5Ys8krivO8rknvHt9DR6l9kN3
         44x/8FloF/7U/IIOQ8QBb5gFc3TW4FMZhZQ1v0TR7rNTcmnGq8ilqxdZK/WvQC1bwt9B
         d7zyIWX1CfbgWLWomzduJMC/gQ4aNiSHep9fcL++BRFlsnIQBGwvm5p2B3PLdmhAH8E4
         7Ut0+qWn4Ifegm8iDfGmX2OL3w8B5BWQGwhzjMD0NGh5dCDD2T7smVDaKom6S3BYm+d8
         MEtw==
X-Forwarded-Encrypted: i=1; AL+hErHps5SQ1bpHzFlYUv0L96BGV84gg0kCmfUq0P6s/0Ua1Jne2VxqTgB3AtCEfFTNqObWkxOx9p73Gb9wBkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFyTDH/LoeT3yM8Wzw5y7QqoRznoLYlUuzRffElWz3whBtsLg2
	BC3IaQjs+zO2NZ808/0u3VxxUsgbFY3FN+uQnPUJiUKz4ntvnRQOwhVOArXzadseD7RC8ljlXui
	YCkuJJhQy0dM6M7wRRQQV0GQ6iaBewnkAWl3ksuGdU0nPaLILKAe9+3pP4nxyF0WMNoNds3x0lx
	9l74dE6gpltIGXXvItagEokLRPTmxAyP2AmWYPicW9jLAelTQINdaPop+eldSVkt1OWIQDT49xW
	eu7kPO/oBECcxhn7DZx1xq4
X-Gm-Gg: AZFdTZfj4O72ElzyWgN9pf2gHkt5zV/o49IvseV1hte+F7GoGvF8zMfY5lnzOwT3m2/
	xUaVxyHDg0lMB2Jmf2LiPzGiQ6ehgFniloFQf+oeY0AM/5t8chDUPW5HTXEZo7M4arUaCCMbW21
	4+cn0jpl/LGGWFh4lV9dAG+oMNGZxnO1DGqm894oD2F5qHyFC4Qg/Q+bRcoV6sYckmHba5m56Nv
	BIGdhsmMH0WDEQwldD465yIhGhki7w5ShHtHZ5x4Fu3YUsJ4qGTDuN/PzIdLIxB0Q0dwzB5KWF+
	jP8Qr740ZxzmqTxPAAya/CgDjJPZdVY8EOgIt6D2LKxIQbKwoY/txP2C71ugNBye05b1VVgBZJY
	FeOk0LfqopVqT/Meq3Jb9LELR5jUog3DjvNt/WXVSMHz6zYciAwJYIc3HixHfcyHU3DFDASZ3HW
	Uj+w1sTSXPZGb2V/JPloKDK1/d4n3BX5btTAw2MeiS
X-Received: by 2002:a17:90b:1c02:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3b86f757bcfmr858289a91.59.1796765843261;
        Tue, 08 Dec 2026 13:37:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-28.dlp.protect.broadcom.com. [144.49.247.28])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b84bddd45asm2266687a91.8.2026.12.08.13.37.22
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:37:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-139b62317d0so592186c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796765842; x=1797370642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jn/sQIGFK8u6hydSek4LIZVKL22BQldAloH6ojWtC8U=;
        b=MTaVU6BrLHwKa2N0Kq2W5ODKikHZPlho34y7dQRZ/sqEW4JTN2fPyRVwTtFGhXrcXB
         ssRX2N+/w8ePVvyaHBb8vYBeZPpyhEjx8NHE45pjhT7pmXbEzwYnR4F9mz8lSvTjpjSX
         G29q6qE/v9/0H84niK5VenOgm6SXW5ss27p6k=
X-Forwarded-Encrypted: i=1; AL+hErFCkNiSioCRTsey5/lgWZuHcvkbFIhTe2M1Gv+uXuz7WgBII6CxjFlmEtNtBcTJaORiFHZ1G9bVQgHH604=@vger.kernel.org
X-Received: by 2002:a05:701a:c9cb:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5fe81fe27mr353842c88.6.1796765841264;
        Tue, 08 Dec 2026 13:37:21 -0800 (PST)
X-Received: by 2002:a05:701a:c9cb:10b0:1b5:a9e0:7f with SMTP id a92af1059eb24-1b5fe81fe27mr353800c88.6.1796765840060;
        Tue, 08 Dec 2026 13:37:20 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm1135430c88.13.2026.12.08.13.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:37:19 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Angus Peng <angus.peng@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	linux-kernel@vger.kernel.org (open list),
	linux-kselftest@vger.kernel.org (open list:KERNEL SELFTEST FRAMEWORK),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH net-next v2 1/2] net: ipv6: add strict RFC 4861 6.3.6 default router selection
Date: Tue,  8 Dec 2026 13:36:59 -0800
Message-ID: <4025f41d449c78f793a4c8b9e6d59b7de142414f.1796431651.git.florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796431651.git.florian.fainelli@broadcom.com>
References: <cover.1796431651.git.florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Angus Peng <angus.peng@broadcom.com>

A CPE learns default routers from Router Advertisements on its WAN
and must apply RFC 4861 section 6.3.6 default router selection there.
Upstream does not, for three independent reasons:
 - ip6_pol_route() only sets RT6_LOOKUP_F_REACHABLE when forwarding is
   disabled, so neighbor reachability is never consulted on a router;
 - with CONFIG_IPV6_ROUTER_PREF enabled, a missing or unresolved
   neighbor entry is scored as reachable, so every candidate ties and
   the round-robin required by 6.3.6 rule 2 never triggers;
 - RT6_NUD_SUCCEED adds nothing to the route score. On the forwarding
   path ip6_pol_route_input() passes flowi6_iif into the parameter
   rt6_score_route() knows as oif, so it never matches the nexthop
   device and the device score is zero. With no preference bonus
   either (CONFIG_IPV6_ROUTER_PREF=n), a reachable nexthop ties with
   an unreachable one and FIB leaf order decides.

Add net.ipv6.route.strict_router_selection, default 0, which leaves
the upstream paths bit-for-bit unchanged. When enabled,
reachability-based selection also applies with forwarding on, and
rt6_score_route() ranks candidates by neighbor state above the device
and preference scores, so the RFC 4191 router preference only breaks
ties between routers of equal reachability. The sysctl is sampled once
per lookup in ip6_pol_route() and handed down as
RT6_LOOKUP_F_STRICT_RTR, so all candidates of a lookup are scored on the
same scale.

This is RFC 4861 host behavior with the RFC 4191 reachability
assumptions turned off, and differs from the RFCs in a few places:
 - RFC 4191 has a host without information about a router's
   reachability assume it reachable, which 3630d40067a2 relies on. In
   strict mode a router without a neighbor entry ranks below any
   reachable one, whatever its preference.
 - RFC 4861 6.3.6 rule 1 puts routers being resolved (INCOMPLETE) in the
   same class as routers without a neighbor entry. They get a rank of
   their own above it, so that a router is not rotated away while its
   solicitations are in flight. Lookups racing with the creation of the
   neighbor entry can still rotate, which is harmless since the first
   router to become valid wins.
 - RFC 4191 section 3.5 probing is suppressed: soliciting a router
   that was not selected is indistinguishable from address resolution,
   and a CONFIG_IPV6_ROUTER_PREF=n kernel does not probe at all.
   Round-robin and traffic-driven resolution recover unreachable
   routers while no router is reachable. A router that is unreachable
   while another one is valid carries no traffic and is not solicited,
   it is used again once it sends a Router Advertisement with a Source
   Link-Layer Address option or a Neighbor Solicitation.

The ranking is not limited to default routes: it applies to every route
with a gateway in the netns, including the siblings of legacy multipath
routes, where fib6_select_path() skips a sibling whose score is
negative, i.e. one that is unresolved or failed. Otherwise the flow
hash decides among siblings, so neither the ranking of a router being
resolved below a valid one nor the router preference applies to them.
Routes without a gateway are not ranked and so rank below any gateway that is reachable
or being resolved. This is documented in ip-sysctl.rst, the mode being
meant for CPEs whose routers are learned from Router Advertisements.

rt6_check_neigh() is left untouched: strict mode bypasses it and
derives both the verdict and the score from a single neighbor lookup,
so the semantics do not depend on CONFIG_IPV6_ROUTER_PREF.

Signed-off-by: Angus Peng <angus.peng@broadcom.com>
[florian: commit message, comments, forward porting]
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Change-Id: Iebfa11626f30ab6ccec5310cb5986a3588a0d750
---
 Documentation/networking/ip-sysctl.rst |  46 ++++++++++
 include/net/ip6_route.h                |   2 +
 include/net/netns/ipv6.h               |   1 +
 net/ipv6/route.c                       | 120 ++++++++++++++++++++++++-
 4 files changed, 166 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 671011c74e14..9312ca7fab95 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -2586,6 +2586,52 @@ skip_notify_on_dev_down - BOOLEAN
 
 	Default: 0 (disabled)
 
+route/strict_router_selection - BOOLEAN
+	Apply strict default router selection as described in RFC 4861
+	section 6.3.6.
+
+	When disabled, neighbour reachability is only taken into account
+	when IPv6 forwarding is disabled, and a router with no neighbour
+	entry is considered reachable when CONFIG_IPV6_ROUTER_PREF is
+	enabled, as RFC 4191 says.
+
+	When enabled, reachability is also considered when forwarding is
+	enabled, for example on a CPE that learns its default routers from
+	Router Advertisements on the WAN. This applies to every route with
+	a gateway in the network namespace, not only to default routes,
+	including the siblings of multipath routes. Siblings are picked
+	by flow hash, so among them only the ones whose neighbour entry
+	is missing or failed are skipped: the ranking by neighbour state
+	and by router preference described below does not apply to them.
+
+	Candidate routers are ranked by neighbour state first: routers
+	with a valid neighbour entry come first, then routers whose
+	address resolution is in progress, which stay selected until
+	resolution completes or fails. This departs from RFC 4861 section
+	6.3.6 rule 1, which does not distinguish them from routers without
+	a neighbour entry. The device match and the RFC 4191 router
+	preference (CONFIG_IPV6_ROUTER_PREF) only break ties between
+	routers of equal reachability, so a router that is not known to be
+	reachable loses against a reachable one whatever its preference
+	(RFC 4191 would assume it reachable), and routes without a gateway
+	rank below any route whose gateway is reachable or being resolved.
+	If no router is known to be reachable and none is being resolved,
+	routers are selected in round-robin.
+
+	RFC 4191 section 3.5 router reachability probing is not
+	performed when enabled. A router which is not reachable while
+	another one is carries no traffic and is not solicited, it is
+	used again once it sends a Router Advertisement with a Source
+	Link-Layer Address option or a Neighbor Solicitation.
+
+	Possible values:
+
+	- 0 (disabled) - reachability is only considered when forwarding
+	  is disabled
+	- 1 (enabled)  - strict RFC 4861 section 6.3.6 selection
+
+	Default: 0 (disabled)
+
 nexthop_compat_mode - BOOLEAN
 	New nexthop API provides a means for managing nexthops independent of
 	prefixes. Backwards compatibility with old route format is enabled by
diff --git a/include/net/ip6_route.h b/include/net/ip6_route.h
index 95f936be32c6..f6e2f6820465 100644
--- a/include/net/ip6_route.h
+++ b/include/net/ip6_route.h
@@ -37,6 +37,8 @@ struct route_info {
 #define RT6_LOOKUP_F_SRCPREF_COA	0x00000020
 #define RT6_LOOKUP_F_IGNORE_LINKSTATE	0x00000040
 #define RT6_LOOKUP_F_DST_NOREF		0x00000080
+/* net.ipv6.route.strict_router_selection was set when the lookup started */
+#define RT6_LOOKUP_F_STRICT_RTR		0x00000100
 
 /* We do not (yet ?) support IPv6 jumbograms (RFC 2675)
  * Unlike IPv4, hdr->seg_len doesn't include the IPv6 header
diff --git a/include/net/netns/ipv6.h b/include/net/netns/ipv6.h
index aefce37c04a4..e34b3f846288 100644
--- a/include/net/netns/ipv6.h
+++ b/include/net/netns/ipv6.h
@@ -27,6 +27,7 @@ struct netns_sysctl_ipv6 {
 	int ip6_rt_gc_interval;
 	int ip6_rt_mtu_expires;
 	int ip6_rt_min_advmss;
+	u8 ip6_rt_strict_router_select;
 	u32 multipath_hash_fields;
 	u8 multipath_hash_policy;
 	u8 ip6_rt_gc_elasticity;
diff --git a/net/ipv6/route.c b/net/ipv6/route.c
index d3c77941d2cf..5c35917d88d9 100644
--- a/net/ipv6/route.c
+++ b/net/ipv6/route.c
@@ -653,6 +653,79 @@ static void rt6_device_match(struct net *net, struct fib6_result *res,
 	res->nh = nh;
 }
 
+/* Strict RFC 4861 6.3.6 default router selection, runtime-controlled
+ * via net.ipv6.route.strict_router_selection.  With the sysctl at 0,
+ * neighbour reachability is only considered when forwarding is disabled
+ * and, with CONFIG_IPV6_ROUTER_PREF, a router without a neighbour entry
+ * is assumed reachable, as RFC 4191 says (see 3630d40067a2).  When enabled, the
+ * behaviour is that of an RFC 4861 host with the RFC 4191 reachability
+ * assumption turned off:
+ *  - reachability-based selection also applies with forwarding on (a CPE
+ *    learns default routers from RAs on its WAN and must behave like a
+ *    host there): see ip6_pol_route().  It applies to every route with a
+ *    gateway in the netns, not only to default routes,
+ *  - candidate routers are ranked strictly by neighbour state in
+ *    rt6_strict_reach_rank(), replacing the rt6_check_neigh() verdict
+ *    entirely; the rank sits above the device score (bit 1) and the
+ *    RFC 4191 preference score (bits 2+), so preference only breaks
+ *    ties between routers of equal reachability.  A router about which
+ *    nothing is known therefore loses against a reachable one whatever
+ *    its preference, which differs from RFC 4191, and routes without a
+ *    gateway are not ranked and so lose against reachable gateways.  The
+ *    reachability ordering itself does not depend on
+ *    CONFIG_IPV6_ROUTER_PREF:
+ *      NUD_VALID       known/probably reachable  -> highest rank
+ *      NUD_INCOMPLETE  resolution in progress    -> middle rank; as
+ *                      long as such a router exists it is selected
+ *                      rather than rotating on to the next one, which
+ *                      limits how many routers are solicited at once.
+ *                      Lookups racing with the creation of the
+ *                      neighbour entry can still rotate before it
+ *                      turns INCOMPLETE; this is harmless since the
+ *                      first router to become VALID wins
+ *      anything else   not reachable             -> RT6_NUD_FAIL_DO_RR
+ *                      round-robin per 6.3.6 rule 2, which only takes
+ *                      effect when no candidate is VALID or INCOMPLETE
+ *  - RFC 4191 3.5 router probing is suppressed (see find_match()),
+ *    since soliciting a router that was not selected is treated as
+ *    address resolution.  A router that is not reachable while another
+ *    one is therefore carries no traffic and is not solicited; it
+ *    becomes eligible again once it sends a Router Advertisement with
+ *    a Source Link-Layer Address option or a Neighbor Solicitation.
+ *
+ * The sysctl is sampled once per lookup in ip6_pol_route() and handed
+ * down as RT6_LOOKUP_F_STRICT_RTR, so that all candidates of a lookup are
+ * scored on the same scale.
+ */
+static bool rt6_strict_router_select(struct net *net)
+{
+	return READ_ONCE(net->ipv6.sysctl.ip6_rt_strict_router_select);
+}
+
+#define RT6_STRICT_RANK_VALID		0x200
+#define RT6_STRICT_RANK_PROBING		0x100
+#define RT6_STRICT_RANK_UNREACH		0x000
+
+static int rt6_strict_reach_rank(const struct fib6_nh *fib6_nh)
+{
+	struct neighbour *neigh;
+	int rank = RT6_STRICT_RANK_UNREACH;
+
+	rcu_read_lock();
+	neigh = __ipv6_neigh_lookup_noref(fib6_nh->fib_nh_dev,
+					  &fib6_nh->fib_nh_gw6);
+	if (neigh) {
+		u8 nud_state = READ_ONCE(neigh->nud_state);
+
+		if (nud_state & NUD_VALID)
+			rank = RT6_STRICT_RANK_VALID;
+		else if (nud_state & NUD_INCOMPLETE)
+			rank = RT6_STRICT_RANK_PROBING;
+	}
+	rcu_read_unlock();
+	return rank;
+}
+
 #ifdef CONFIG_IPV6_ROUTER_PREF
 struct __rt6_probe_work {
 	struct work_struct work;
@@ -786,7 +859,27 @@ static int rt6_score_route(const struct fib6_nh *nh, u32 fib6_flags, int oif,
 #endif
 	if ((strict & RT6_LOOKUP_F_REACHABLE) &&
 	    !(fib6_flags & RTF_NONEXTHOP) && nh->fib_nh_gw_family) {
-		int n = rt6_check_neigh(nh);
+		int n;
+
+		/* Strict mode replaces the rt6_check_neigh() verdict with a
+		 * reachability rank ORed above the device and preference
+		 * scores (single neighbour lookup, no state races between
+		 * two reads).  Rank 0 means not reachable: hand back
+		 * FAIL_DO_RR so find_match() scores the candidate 0 and
+		 * round-robin applies (RFC 4861 6.3.6 rule 2).  A non-zero
+		 * rank (VALID or INCOMPLETE) outranks every DO_RR candidate.
+		 * fib6_select_path() also treats a negative score as an
+		 * unusable ECMP sibling.
+		 */
+		if (strict & RT6_LOOKUP_F_STRICT_RTR) {
+			int rank = rt6_strict_reach_rank(nh);
+
+			if (!rank)
+				return RT6_NUD_FAIL_DO_RR;
+			return m | rank;
+		}
+
+		n = rt6_check_neigh(nh);
 		if (n < 0)
 			return n;
 	}
@@ -816,7 +909,11 @@ static bool find_match(struct fib6_nh *nh, u32 fib6_flags,
 		goto out;
 	}
 
-	if (strict & RT6_LOOKUP_F_REACHABLE)
+	/* No RFC 4191 3.5 probing in strict RFC 4861 6.3.6 mode, see
+	 * rt6_strict_router_select().
+	 */
+	if ((strict & RT6_LOOKUP_F_REACHABLE) &&
+	    !(strict & RT6_LOOKUP_F_STRICT_RTR))
 		rt6_probe(nh);
 
 	/* note that m can be RT6_NUD_FAIL_PROBE at this point */
@@ -2283,7 +2380,13 @@ struct rt6_info *ip6_pol_route(struct net *net, struct fib6_table *table,
 
 	strict |= flags & RT6_LOOKUP_F_IFACE;
 	strict |= flags & RT6_LOOKUP_F_IGNORE_LINKSTATE;
-	if (READ_ONCE(net->ipv6.devconf_all->forwarding) == 0)
+	/* Strict mode applies reachability-based selection also with
+	 * forwarding enabled, see rt6_strict_router_select(). Sample the
+	 * sysctl once for the whole lookup.
+	 */
+	if (rt6_strict_router_select(net))
+		strict |= RT6_LOOKUP_F_REACHABLE | RT6_LOOKUP_F_STRICT_RTR;
+	else if (READ_ONCE(net->ipv6.devconf_all->forwarding) == 0)
 		strict |= RT6_LOOKUP_F_REACHABLE;
 
 	rcu_read_lock();
@@ -6699,6 +6802,15 @@ static const struct ctl_table ipv6_route_table_template[] = {
 		.extra1		=	SYSCTL_ZERO,
 		.extra2		=	SYSCTL_ONE,
 	},
+	{
+		.procname	=	"strict_router_selection",
+		.data		=	&init_net.ipv6.sysctl.ip6_rt_strict_router_select,
+		.maxlen		=	sizeof(u8),
+		.mode		=	0644,
+		.proc_handler	=	proc_dou8vec_minmax,
+		.extra1		=	SYSCTL_ZERO,
+		.extra2		=	SYSCTL_ONE,
+	},
 };
 
 struct ctl_table * __net_init ipv6_route_sysctl_init(struct net *net)
@@ -6722,6 +6834,7 @@ struct ctl_table * __net_init ipv6_route_sysctl_init(struct net *net)
 		table[8].data = &net->ipv6.sysctl.ip6_rt_min_advmss;
 		table[9].data = &net->ipv6.sysctl.ip6_rt_gc_min_interval;
 		table[10].data = &net->ipv6.sysctl.skip_notify_on_dev_down;
+		table[11].data = &net->ipv6.sysctl.ip6_rt_strict_router_select;
 	}
 
 	return table;
@@ -6798,6 +6911,7 @@ static int __net_init ip6_route_net_init(struct net *net)
 	net->ipv6.sysctl.ip6_rt_mtu_expires = 10*60*HZ;
 	net->ipv6.sysctl.ip6_rt_min_advmss = IPV6_MIN_MTU - 20 - 40;
 	net->ipv6.sysctl.skip_notify_on_dev_down = 0;
+	net->ipv6.sysctl.ip6_rt_strict_router_select = 0;
 
 	atomic_set(&net->ipv6.ip6_rt_gc_expire, 30*HZ);
 
-- 
2.56.1

