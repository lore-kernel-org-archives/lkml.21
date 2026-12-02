Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185934;
	b=FfaliHHv4/K3gPbJIkNP979+UEooFS8fuNWELXZkrWerxPy4pHBemn3KlnmTj0axgVd/
	 C+x3vSvRpIRs10kL5lOX5dyCCXNmLDP1h2yTkW8W4J+5aFMV6cSpq+aue4Nu/pqywUQ/h
	 Y7VjTh5vKA5bQ3vPVVQPvxiJ/MnbjMcFigj7mFnzvjSu9Zqz86+KHC8eFXBFVFKO8LzMo
	 jWIim6XjjXtmriQGpNHbrY8Mb+e1z1uolNvTIXbGTwQsUS2piDn3TkPjagu7edchKIKQU
	 m+cdR8kEDB54QXV3uiI/3K4G8rgX5f23BTRPDStFg52+SBhsxMEfXhz6rqQNHaEQ+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j5i/BMxhlecA1VCT0bRYYgaPKFMuQB5ZNQQlGxm9at4=;
	b=Sl5ZdFxtLpHFixcxGUPP2/9n6IEAiHFeWTVvzn8DnARkjDe4EKTfNelGKq/LSfWSJ02U
	 z6xDMT0sgZ7VFDjBuHqS4OT9Mm0WRm3WZ1indYv2FW9ByD+46bMx1GBvV/zjjHWLW8yCQ
	 9Z8uxkuuR4NQymnWv9iJJM8crU8ERQ03xPDz+ZP3EEcOzgXvCpB0MgGxIyDR8bKcKXv6j
	 oZF0bSSWLg9oRL1wGtNPcvYHFkDsWgrn/+ft2igKFjKog32u5gus7gOwZ0pD7sapKvu6y
	 +WC9NnTcPB7VaCXgi2hfw33SW9FkZsuR95eZWchRDlTM9BIaWm1y7Zt9sq3K4o5dRXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b="XvCw/WQX";
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950BC606A6A5
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 950BC606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=XvCw/WQX
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b546061d58so4633426c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796185934; x=1796790734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5i/BMxhlecA1VCT0bRYYgaPKFMuQB5ZNQQlGxm9at4=;
        b=XvCw/WQXTTu/TFmMMyhyTgVkMgwp8EUtNY06n/peEmAreoP63vLGIXI4r6BENg/Ass
         RieNQJoFUEAyE3dJaKwQVDKcYEUy5kwzOpoqMws1Bw6KoYufwDTpH79Z8gpL1OH4P4jE
         xCtHiAL2ZLCvvzR6OZj2AOPfLmSzhYe8H1WBUOBnhOE18pTVrJLBmJftZBb40kLeqn+t
         +9AjrxdAuGqPltNjc7PxK1Xb8ruyzskyEpkzQVZNeFAs6qz+eHbXWHRoWsPP1d/3RJ6W
         fJf2RzjfW1BYtgc7KdCM6Ecny0JrGujW0eR7rYr7l9oWZXUeCzO1/XX3cuhd2UPb++LJ
         cabQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185934; x=1796790734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5i/BMxhlecA1VCT0bRYYgaPKFMuQB5ZNQQlGxm9at4=;
        b=bAsvg7OJkgIBN3oWKmza/3JwvNahwK6jd40karQyGRQsUXDc8Un+0kvILoQlmlkgra
         DclHawPWFJfAheBcbicJnwChkmUH9x+lExCeIANYpGQIvtK9rljwXg/DNtk0waiwTLlp
         rgw62Tk7RFr6WSQEBBG36TJsGfq6jJsZltfiFAB9FAfF0bNWwe4wcCGPil/xMkHoN6Me
         M6gnNh3zWlpj+sPljr0xq+dVgcGbThdpvLRbhISNWC17WeQjBKAg4Y8nlUXqCJlZtojN
         zxc2PwOf/NeyTyXwcTazMXZqp32ISwWazGeGG2iWXY1DF1W+PQXnAyyA0ereJawzgV+M
         sGrQ==
X-Forwarded-Encrypted: i=1; AL+hErEOg6jC1QfxgNItulKJ6Benc+gH2DVUXbOG/vfTcoXsI0SFfDadXbmJOKo7wEMGg1jJDr34p+KO0vnaG5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uIk71ynJGNZxOEFu9KnaUvrVoVPi5KTsHFpT0il7vPSLUKqAW
	PMy2cvsrQjWgMGXzVA8eD7bwrHgTeeFHZDRZH11UIB0Zpw/yp0nZYQa4Qq+FswsqVxw=
X-Gm-Gg: AZFdTZdTgehiTCgXQyxjauWCnh7aWuB1CE3A3w99k7bclZ6NY5QW7viSIaziWDBSwP/
	G7xoXoHl+oCUg0EGutU02TmjCnlR6yCtiE/Yhlqx1RBnIZLOThzmT1lgS6L3hhxG1zcoZMHfEOY
	Gu90DgKIdA9g2/rPhBGIN7fhY8PgWl299bTd0kR766zBuxde1hjfxfSjSbIT2toP7qi2MbnABHy
	5iowRIvTe2AEMADTi8VJ5HA2YTvh3/3RLAnskz6VP05pEx7I2+r0EBBvNT/8hTpJ4nr57bNpfGS
	cgSSkS+bQTHf+k9Q4CAg+NOVi1vm0tD9jf+GTEDF8GRGN9Q0iuZetguHKnVmkcUfUNGt0TPoYaG
	kE7MRgUyLNMmTLXrallfRKD4h0RB3FeE7STRDMWi6SbRIqz4PqzTxYmkNKmoY3RDw6ydh6saSRi
	ySUpZZSMnuDUhWAuBWHoowlppCp6Gq2TANpUauGNTgAjInPsbIxwovOhBbwmM3pXkHk7B9GRxF0
	RcBIf7fCRuhQtbIYOOi4kMZ8FYD0reqneOZZjDKMbNL1jZmx5NydWiL9Nz/QlnxMVdiLSvSUvYT
	BTahYvoCOKoLhXJiFJDdQukoTzi5rO6bBv8FuHDF6YErGBXI8LPQ+yffUl9nbEKFGdsF+w8pliq
	d6LS42OL3tDev85hTbncqbWNAxzo=
X-Received: by 2002:a05:7300:5994:b0:386:a915:8b97 with SMTP id 5a478bee46e88-386a9158dcamr38121567eec.27.1796185933672;
        Tue, 01 Dec 2026 20:32:13 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386d605c894sm54632028eec.2.2026.12.01.20.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 20:32:12 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: Taehee Yoo <ap420073@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Subject: [PATCH net-next v6 06/12] amt: size the encapsulation headroom by the outer IP version
Date: Wed,  2 Dec 2026 04:31:54 +0000
Message-ID: <20261202043200.286260-7-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202043200.286260-1-omar@blockcast.net>
References: <20261202043200.286260-1-omar@blockcast.net>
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

AMT_RELAY_HLEN and AMT_GW_HLEN, which size the device's headroom and its
MTU below the stream device's, assume a 20-byte IPv4 outer header, 20
bytes short of an IPv6 one. A payload near the device MTU would then
exceed the tunnel MTU that amt_send_multicast_data() computes from the
route and be dropped there.

Add AMT_RELAY_HLEN6 and AMT_GW_HLEN6, pick between them in amt_hlen(),
and use amt_hlen() at newlink and on NETDEV_CHANGEMTU of the stream
device, so that the stack refuses such a payload first.

amt_v6() is still false for every device, so there is no functional
change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 25 ++++++++++++++-----------
 include/net/amt.h |  6 ++++++
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index 1780d3dca..79702b002 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -101,6 +101,13 @@ static unsigned int amt_ip_hlen(const struct amt_dev *amt)
 	return amt_v6(amt) ? sizeof(struct ipv6hdr) : sizeof(struct iphdr);
 }
 
+static unsigned int amt_hlen(const struct amt_dev *amt)
+{
+	if (amt->mode == AMT_MODE_RELAY)
+		return amt_v6(amt) ? AMT_RELAY_HLEN6 : AMT_RELAY_HLEN;
+	return amt_v6(amt) ? AMT_GW_HLEN6 : AMT_GW_HLEN;
+}
+
 static void amt_outer_saddr(const struct amt_dev *amt,
 			    const struct sk_buff *skb, union amt_addr *addr)
 {
@@ -3904,10 +3911,10 @@ static int amt_newlink(struct net_device *dev,
 		amt->qrv = READ_ONCE(amt->net->ipv4.sysctl_igmp_qrv);
 		amt->qri = 10;
 		dev->needed_headroom = amt->stream_dev->needed_headroom +
-				       AMT_RELAY_HLEN;
-		dev->mtu = amt->stream_dev->mtu - AMT_RELAY_HLEN;
+				       amt_hlen(amt);
+		dev->mtu = amt->stream_dev->mtu - amt_hlen(amt);
 		dev->max_mtu = dev->mtu;
-		dev->min_mtu = ETH_MIN_MTU + AMT_RELAY_HLEN;
+		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
 	} else {
 		if (!data[IFLA_AMT_DISCOVERY_IP]) {
 			NL_SET_ERR_MSG_ATTR(extack, tb[IFLA_AMT_DISCOVERY_IP],
@@ -3930,10 +3937,10 @@ static int amt_newlink(struct net_device *dev,
 		}
 
 		dev->needed_headroom = amt->stream_dev->needed_headroom +
-				       AMT_GW_HLEN;
-		dev->mtu = amt->stream_dev->mtu - AMT_GW_HLEN;
+				       amt_hlen(amt);
+		dev->mtu = amt->stream_dev->mtu - amt_hlen(amt);
 		dev->max_mtu = dev->mtu;
-		dev->min_mtu = ETH_MIN_MTU + AMT_GW_HLEN;
+		dev->min_mtu = ETH_MIN_MTU + amt_hlen(amt);
 	}
 	amt->qi = AMT_INIT_QUERY_INTERVAL;
 
@@ -4054,11 +4061,7 @@ static int amt_device_event(struct notifier_block *unused,
 			amt_dellink(amt->dev, &list);
 			break;
 		case NETDEV_CHANGEMTU:
-			if (amt->mode == AMT_MODE_RELAY)
-				new_mtu = dev->mtu - AMT_RELAY_HLEN;
-			else
-				new_mtu = dev->mtu - AMT_GW_HLEN;
-
+			new_mtu = dev->mtu - amt_hlen(amt);
 			dev_set_mtu(amt->dev, new_mtu);
 			break;
 		}
diff --git a/include/net/amt.h b/include/net/amt.h
index 82ab63876..726026259 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -429,9 +429,15 @@ struct amt_dev {
 #define AMT_GW_HLEN (sizeof(struct iphdr) + \
 		     sizeof(struct udphdr) + \
 		     sizeof(struct amt_gw_headers))
+#define AMT_GW_HLEN6 (sizeof(struct ipv6hdr) + \
+		      sizeof(struct udphdr) + \
+		      sizeof(struct amt_gw_headers))
 #define AMT_RELAY_HLEN (sizeof(struct iphdr) + \
 		     sizeof(struct udphdr) + \
 		     sizeof(struct amt_relay_headers))
+#define AMT_RELAY_HLEN6 (sizeof(struct ipv6hdr) + \
+			 sizeof(struct udphdr) + \
+			 sizeof(struct amt_relay_headers))
 
 static inline bool netif_is_amt(const struct net_device *dev)
 {
