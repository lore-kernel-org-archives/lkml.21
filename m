Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974858;
	b=e0h1KZ7KCWsfHTJixfezi5SV9sEvabNjdnGA9sQlgmZayAbAiR78TSGKMeTpA/Ydi7z6
	 r8/sMj1eyeTU5aAwe+W+Z7/MAja3+UCpOyHq0youatw3lcFkgzRPjT2su4KNVLQ33x8FD
	 7zKLnYwopnnQsOo0BMDlUQx3CZDzxqXSvcCK1n6XWx4hI/Nj6kw42HJimVgE50bMv3/ah
	 jCM17tGGqm6a6B7wKA2CraeXOTIyCIn24MkLFaPflA1OXB/mlbIC1y1Iq+jQDFVyYlG5g
	 lhOpQDyrNXNjF7CNP7OB3Q0sZmWzhlcWbnYy8Lg2lSR9PQ5mkfOtpK4gxJt7Yukg9Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4/TWFBwde96/qrfSG9Ush2t6WNHxSoPuuVbTLITKNPg=;
	b=3cAgdB2Onaw0KPqbQ8YWPfceRTAFRynCaDmRqJL4fJgb7CCKY8DVOcWNJOAoZQPdPrTl
	 nPOgIzEwc/P5g2Q4GmCWxrw8A6kO1wKFo7fOO3zyEveSNUpfktvihV+/DR/VkLK8WNHhk
	 Bs3ObdURbvX1vIZE5LLwH24HT+LXoPtrF6JmPOR8XtBgNxhrMCbG5uBC2lfE4Pl44oFA6
	 omip/4uTKOQAC7J8I2MycMGbUMh0pq1xSML3/Xj6jDdjKkXG7OS3Jh6mnHTzRvZbVJhir
	 ogzHpKKzUSf6l1zAbwGG/UCsoDSk0wUbyp+YtDTnusVd+SbbqUfPZGuZqmpbjP1kgsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyFqe+1N;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD5E606A69B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:40:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DD5E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyFqe+1N
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso357732f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:40:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796974856; x=1797579656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4/TWFBwde96/qrfSG9Ush2t6WNHxSoPuuVbTLITKNPg=;
        b=kyFqe+1N24GwjsrxakM2WyJvAKbvtD5H5dRbpdza7DS+/4kva7EAheD6If0ZX/LN7/
         j0vc2XVkelnaugOPFU6deM47lIaJXUfU4ersJgDb1sPO2HeVYmsi+DPDnJf2bssnZIVo
         uGaqUhpRsc8w6HTE6m9nF3AvTer7J9FBfN7V7vnf+gpTmxIurmbA7UMEfMcLXqcCzR7R
         cc07yGBDzvEbi99notIOdtsKUdNWtfX6NpnbrDjHozcrDbqjN+JRH7PiP9FsZMUOgX14
         pEwNVGzEXqfR93yVFixDkFHastrNGiRMaZXZYFqPpLpDsRqVvdBBIOuVAAxr92Ci87sd
         bKbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974856; x=1797579656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4/TWFBwde96/qrfSG9Ush2t6WNHxSoPuuVbTLITKNPg=;
        b=Y468stxHqGW7oyjehOMPPcL3KCi8i7e8EeEZoPVNSGdiqDCu4AEOk97UsVau4rKczP
         YteDdpbn+8gKmlAxg5DfPg9mHGZRWQHw4GWUEDJKdO9EmlUtfA3JMRsusT9/Sko2F+gV
         g5+6upaCY3bRhu7/0BX1gbidvNNqlvkqcAypZf5S2vFTS4gdGZZ4C36BA4b0DyF4DSjY
         5f4Ghj9iVaM1d7ZDcrQIJYqXGIX7xNGDAVcyhZCcGmEd4UUIWufgl4BaOF273EFXB5aS
         VujV1aWgncZ+GYPhF2G1vcpsmlHFs06AwB8I43e2yVFLgCzIsX6CSuXT5mioOc6tBa9P
         rKjw==
X-Forwarded-Encrypted: i=1; AL+hErF2yddaHDh1Mot5LQ5NZlx9E8qxhnXln8urWq1kYy1TNzH6+1NEJuXHPrGkLOoIjPUPzxPVatf2mNKc5Cc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFyAFuPsKczf3+ZhVrlTmLieDgwiD+jO9lQOmglDVjiPkxYDPxi
	x/uJ6Ki6aX8SbzHne9IziPAsyJOJ6/4BoUDF/0sd0NeONGWjuqBCdwB3
X-Gm-Gg: AZFdTZczbS3hO+Tb2f4GWFXmiQlSRHUDi6mAVF/oUbTe9jmK6dKBtM9nErwv9LPkoZU
	21+rhoH8Gi453kssEJnAhYmuCC0cp0/L7ApN2fdXhlFwfIkmajDO14M7/aXtonqKVjDs3kn9wrH
	xNFfxbe1KPeFjUJNus/tUMVFrOFWsAoxSjgDBEneLr7aN8k027EaQAxm40fSzCjKyEEgjywtE2z
	VaRawoJfVQ/e314/3HFHlSgG9s2VgtZ+weuwNnaEhAsHmLC4MK79Py6xmvi1IxebKyOiddpc3Ku
	TiZBdEXU6P5xck6kDXEdtyJlIzvg3lur+MGgBl9Bvc7H/TisBBH7ujcmrUUF0DNUWzs3zwGR3/f
	kDlVfW1Ojz1c9pEVmu3RpDoN0DR00Ta7KuDPEuN+z3uXC4Ty/TeujMq3BMvr6edPHQSoU6REZGn
	gFf8UbAe/XjdBFv0oEd30niUC826asHx61pJGNB0d1W6+YTaUikJlvsSyXGXKh4HUXyKKT7KQpQ
	QMqNBj6Y4ZwJ2wt6jDt1tp9EgXdNS9eJPqy9OJBtQMasuDNYLrLiFrZ2BO9KabnM6N7g6iL6y4u
	a+d3yHCjQW9xUIM3G8MshLzYG1MboeAu3vrzcFhjn8wQuwfEVGRCxynbIYc=
X-Received: by 2002:a05:6000:4518:b0:4a7:790c:4a56 with SMTP id ffacd0b85a97d-4e33f6ef4d3mr1486030f8f.33.1796974856296;
        Thu, 10 Dec 2026 23:40:56 -0800 (PST)
Received: from PWS-DIONISIO-SW.powersoft.it ([151.40.37.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1d99sm3678172f8f.11.2026.12.10.23.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:40:55 -0800 (PST)
From: Michele Dionisio <michele.dionisio@gmail.com>
To: netdev@vger.kernel.org
Cc: Sowmini Varadhan <sowmini.varadhan@oracle.com>,
	Michele Dionisio <michele.dionisio@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC net-next 2/4] net: arp: add sysctl to broadcast replies for link-local addresses
Date: Fri, 11 Dec 2026 08:40:44 +0100
Message-ID: <20261211074049.10123-3-michele.dionisio@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211074049.10123-1-michele.dionisio@gmail.com>
References: <20261211074049.10123-1-michele.dionisio@gmail.com>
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

RFC 3927 section 2.5 requires that all ARP packets, replies as well as
requests, that carry a link-local sender IP address are sent using
link-layer broadcast instead of link-layer unicast.  This lets every
host on the link see the claim on the address, which is needed to detect
conflicts after a partition of the link has healed.

Linux broadcasts the ARP requests it sends to resolve a neighbour, but
it always sends the ARP reply for one of its own addresses unicast to
the requester.  (The unicast probes sent to revalidate an existing
neighbour entry are not changed by this patch either.)

Broadcasting every reply would generate unnecessary traffic on networks
that do not use IPv4LL, so add a new per-interface sysctl,
arp_link_answer_broadcast, default 0, to keep the existing behaviour
unless explicitly enabled.  When it is set (conf/all or conf/<iface>,
OR semantics like arp_filter), the reply to an ARP request is sent to
the link-layer broadcast address if the address being answered for is
configured on the receiving interface with scope link.  Addresses of
any other scope are not affected, so the additional traffic is limited
to the addresses that IPv4LL daemons (systemd-networkd, avahi-autoipd,
...) configure with scope link in 169.254.0.0/16.  Proxy ARP replies
are not affected.

The scope is used instead of the 169.254.0.0/16 prefix
(ipv4_is_linklocal_169()) because the prefix alone does not tell an
address claimed by IPv4LL from a static address that happens to be in
that range.  The scope is also what arp_ignore=3 already uses to decide
whether to answer, so no new per-address state is required and no
userspace tool needs to change.

Both the reply to a normal request and the reply to an RFC 5227 style
probe (sender IP 0) use the same helper.

Assisted-by: Claude:claude-sonnet-5-5
Signed-off-by: Michele Dionisio <michele.dionisio@gmail.com>
---
 Documentation/networking/ip-sysctl.rst | 20 ++++++++++
 include/linux/inetdevice.h             |  2 +
 include/uapi/linux/ip.h                |  1 +
 net/ipv4/arp.c                         | 53 +++++++++++++++++++++++---
 net/ipv4/devinet.c                     |  4 ++
 5 files changed, 74 insertions(+), 6 deletions(-)

diff --git a/Documentation/networking/ip-sysctl.rst b/Documentation/networking/ip-sysctl.rst
index 0c48c29fbeeb7..0518276972e53 100644
--- a/Documentation/networking/ip-sysctl.rst
+++ b/Documentation/networking/ip-sysctl.rst
@@ -2189,6 +2189,26 @@ arp_ignore - INTEGER
 	The max value from conf/{all,interface}/arp_ignore is used
 	when ARP request is received on the {interface}
 
+arp_link_answer_broadcast - BOOLEAN
+	RFC 3927 section 2.5 requires ARP packets carrying a link-local
+	(169.254.0.0/16) sender address to be sent as link-layer broadcast,
+	including ARP replies.  By default Linux answers ARP requests with a
+	unicast reply addressed to the requester.
+
+	 ==  ==========================================================
+	  0  (default): reply unicast to the requester
+	  1  Send the ARP reply as link-layer broadcast when the address
+	     being answered for is configured on the receiving interface
+	     with scope link (as set by IPv4LL daemons for
+	     169.254.0.0/16).  Replies for addresses with any other
+	     scope are not affected.
+	 ==  ==========================================================
+
+	Proxy ARP replies are not affected.
+
+	conf/{all,interface}/arp_link_answer_broadcast is used (logical OR)
+	when an ARP request is received on {interface}.
+
 arp_notify - BOOLEAN
 	Define mode for notification of address and device changes.
 
diff --git a/include/linux/inetdevice.h b/include/linux/inetdevice.h
index 6032eea2539a6..381ef174cc5de 100644
--- a/include/linux/inetdevice.h
+++ b/include/linux/inetdevice.h
@@ -139,6 +139,8 @@ static inline void ipv4_devconf_setall(struct in_device *in_dev)
 #define IN_DEV_ARP_NOTIFY(in_dev)	IN_DEV_MAXCONF((in_dev), ARP_NOTIFY)
 #define IN_DEV_ARP_EVICT_NOCARRIER(in_dev) IN_DEV_ANDCONF((in_dev), \
 							  ARP_EVICT_NOCARRIER)
+#define IN_DEV_ARP_LINK_ANSWER_BROADCAST(in_dev) \
+	IN_DEV_ORCONF((in_dev), ARP_LINK_ANSWER_BROADCAST)
 
 struct in_ifaddr {
 	struct hlist_node	addr_lst;
diff --git a/include/uapi/linux/ip.h b/include/uapi/linux/ip.h
index 5bd7ce934d746..4ca9878ca7eda 100644
--- a/include/uapi/linux/ip.h
+++ b/include/uapi/linux/ip.h
@@ -189,6 +189,7 @@ enum
 	IPV4_DEVCONF_DROP_GRATUITOUS_ARP,
 	IPV4_DEVCONF_BC_FORWARDING,
 	IPV4_DEVCONF_ARP_EVICT_NOCARRIER,
+	IPV4_DEVCONF_ARP_LINK_ANSWER_BROADCAST,
 	__IPV4_DEVCONF_MAX
 };
 
diff --git a/net/ipv4/arp.c b/net/ipv4/arp.c
index 26f6c2b3b7f3e..61f694a151dc4 100644
--- a/net/ipv4/arp.c
+++ b/net/ipv4/arp.c
@@ -714,6 +714,50 @@ static bool arp_bcast_reply_for_dev(const struct net_device *dev,
 	       !memcmp(tha, dev->dev_addr, dev->addr_len);
 }
 
+/*
+ * Whether the ARP reply for one of our own addresses must be sent as
+ * link-layer broadcast: arp_link_answer_broadcast is enabled and the
+ * address being answered for is configured on this device with scope
+ * link, which is how IPv4LL daemons configure 169.254/16.
+ */
+static bool arp_link_answer_broadcast(const struct net_device *dev,
+				      const struct in_device *in_dev,
+				      __be32 tip)
+{
+	const struct in_ifaddr *ifa;
+
+	if (!IN_DEV_ARP_LINK_ANSWER_BROADCAST(in_dev) ||
+	    !(dev->flags & IFF_BROADCAST))
+		return false;
+
+	in_dev_for_each_ifa_rcu(ifa, in_dev) {
+		if (ifa->ifa_local == tip)
+			return ifa->ifa_scope == RT_SCOPE_LINK;
+	}
+
+	return false;
+}
+
+/*
+ * Send the ARP reply for one of our own addresses.  RFC 3927 section 2.5
+ * requires ARP replies carrying a link-local sender address to be sent as
+ * link-layer broadcast.  Linux historically replies unicast to the
+ * requester; keep that unless arp_link_answer_broadcast() says otherwise.
+ */
+static void arp_send_reply(struct net_device *dev,
+			   const struct in_device *in_dev,
+			   __be32 sip, __be32 tip, const unsigned char *sha,
+			   struct dst_entry *reply_dst)
+{
+	const unsigned char *dest_hw = sha;
+
+	if (arp_link_answer_broadcast(dev, in_dev, tip))
+		dest_hw = dev->broadcast;
+
+	arp_send_dst(ARPOP_REPLY, ETH_P_ARP, sip, dev, tip, dest_hw,
+		     dev->dev_addr, sha, reply_dst);
+}
+
 /*
  *	Process an arp request.
  */
@@ -851,8 +895,7 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 		if (arp->ar_op == htons(ARPOP_REQUEST) &&
 		    inet_addr_type_dev_table(net, dev, tip) == RTN_LOCAL &&
 		    !arp_ignore(in_dev, sip, tip))
-			arp_send_dst(ARPOP_REPLY, ETH_P_ARP, sip, dev, tip,
-				     sha, dev->dev_addr, sha, reply_dst);
+			arp_send_reply(dev, in_dev, sip, tip, sha, reply_dst);
 		goto out_consume_skb;
 	}
 
@@ -871,10 +914,8 @@ static int arp_process(struct net *net, struct sock *sk, struct sk_buff *skb)
 			if (!dont_send) {
 				n = neigh_event_ns(tbl, sha, &sip, dev);
 				if (n) {
-					arp_send_dst(ARPOP_REPLY, ETH_P_ARP,
-						     sip, dev, tip, sha,
-						     dev->dev_addr, sha,
-						     reply_dst);
+					arp_send_reply(dev, in_dev, sip, tip,
+						       sha, reply_dst);
 					neigh_release(n);
 				}
 			}
diff --git a/net/ipv4/devinet.c b/net/ipv4/devinet.c
index 1e9d988849c9e..ebed0b5de8f8e 100644
--- a/net/ipv4/devinet.c
+++ b/net/ipv4/devinet.c
@@ -2089,6 +2089,8 @@ static const struct nla_policy inet_devconf_policy[IPV4_DEVCONF_MAX + 1] = {
 		NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_DROP_GRATUITOUS_ARP] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
 	[IPV4_DEVCONF_ARP_EVICT_NOCARRIER] = NLA_POLICY_RANGE(NLA_U32, 0, 1),
+	[IPV4_DEVCONF_ARP_LINK_ANSWER_BROADCAST] =
+		NLA_POLICY_RANGE(NLA_U32, 0, 1),
 };
 
 static int inet_validate_link_af(const struct net_device *dev,
@@ -2690,6 +2692,8 @@ static struct devinet_sysctl_table {
 		DEVINET_SYSCTL_RW_ENTRY(ARP_NOTIFY, "arp_notify"),
 		DEVINET_SYSCTL_RW_ENTRY(ARP_EVICT_NOCARRIER,
 					"arp_evict_nocarrier"),
+		DEVINET_SYSCTL_RW_ENTRY(ARP_LINK_ANSWER_BROADCAST,
+					"arp_link_answer_broadcast"),
 		DEVINET_SYSCTL_RW_ENTRY(PROXY_ARP_PVLAN, "proxy_arp_pvlan"),
 		DEVINET_SYSCTL_RW_ENTRY(FORCE_IGMP_VERSION,
 					"force_igmp_version"),
