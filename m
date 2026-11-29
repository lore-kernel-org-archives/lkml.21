Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795924026;
	b=tV8W8s0kSvk4epHcjRoEzjW23IRSrO8c/LS7PqQs+JDFN7TSxTjlS4cEhT2PnmtkUm7I
	 kDGpfazCc88bNpVE/Ke2+vkk/XYMxPNklOkVXyYjRY5rPuqII0Vd7e2yJMjOEalS1liew
	 n+kCm6ywBrSWkKbHvnFZoqeM9Vidnip6tpkV+9gl962gNbvPqINNar8UFOIJ8Fpk7SFW6
	 9PcUaVgn/G3Y5k0Qmo/3beBjsTKzcYKbcE40vLZ35VHoRGRtGSkc2S1F40yJg18hBTeWi
	 eIrcMsfeR1RYRxYEV63g0wwJEJO2HM+bEGihFHzcJia/2zhQQiX6ALeQ0VMz79HLiZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795924026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r8I3+P6IB+ETym06zgD6Wh9lNWe44DvYMUoQANjviqs=;
	b=DYn2gj7uKab3rOwWQMVlI+I7VesRRUvQjEIKh0u7ANHOQic+Sd+5XhrTJakE/oFh5g/Q
	 Q9DiySBZ1wlXZ0PAtZw+IKsLCRrCOSdSj+dss9wKTJd/dsimte7kgdgobg4xq1C0ElqO7
	 hpRYCsov/LOHEvAKCQ3bBalwVdSCEXeLTEzFhNa3u382XOpBt5MHcUmnZTVQ4x6Q2T9Q1
	 nKEV3ATU2MYfXbgwzMjbCVmZy5qIZQ6S+UQyldYKBUng2rCbz2JlEbUDqSUQW/seYfBtt
	 Q+y8CDHlsIE7AxGR65cEiPSlh5efc8Fjup2rfVsXQN6CgAy43MGe+GaYpbX4JYVyEfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ItyXyO4G;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D013A606A69E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 03:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D013A606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=ItyXyO4G
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5485620c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:47:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1795924025; x=1796528825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r8I3+P6IB+ETym06zgD6Wh9lNWe44DvYMUoQANjviqs=;
        b=ItyXyO4Gah03Fw02+rYMwEUDVNIBI8J/2QTfWwh2TQWFSERVjW4hFUuO7rP0evYBbX
         Z8MLliL+Anss/C9UdZZmRVPuhq0ioJgX2BsCSQbEruHraz1ymCC2o/CJJis5t/dERGSm
         sUKeww/64gdE6cxuU8kX3ge3wXatM93uJ6z+fUNwS33KIitHUNWqLUXNdSsASueKd1VP
         9eAN2lGLnyXSeHkTU7FPIRB9s6IBwhkwNxP6y7vMw6LiMoImE2UlD48WVQA/6MavyVyY
         NVmaJofUlaWGcRE0n4w/6lhEm/liJMI2BUTHZa4a+rfZM14xIItIuEv2L2aQ7Pzws22v
         8KuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795924025; x=1796528825;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r8I3+P6IB+ETym06zgD6Wh9lNWe44DvYMUoQANjviqs=;
        b=oHkggjRqAIjHcrraAvcV7rlBVK1kV+8YD73Eqj4Ts+essjcnunwd2hORgfjp8pxupS
         19GX2eyrCJ5uop1bXeIBf7fCG50MSsgs/eqfAl4Zc1zpWM2ihJACcRz9xBm3Gq0SwGgr
         bXaERjj4Rmw8mJf3HcvxVtxSzXWaVowJsCjUidzm5NIzg4xvccv3AueHx/UJIMS9z4NF
         mgwpNaZUZwuZ9BdWayBUqoe9BXzKamUycvQmmcCHAPVFeFpx0O+++Kq0oUKap10jg+N/
         55t1HHQEyuQean4Itx6vGiYuD54MvaByk4zeQSLH/4qHU9Fk+Ur5cy2SwwbpJWWn60HH
         jhCA==
X-Forwarded-Encrypted: i=1; AL+hErFCmdv0lRT9v7HVfMdAOHvo4z7ZZdRlZroW3WEpUPTRN0IF+u9udzcr2bvoTkLJzYZR+W8Lw5cCPZ91x0Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T3kUr3XAem+I6kHzhRN+PXO87S4+F+cwI1x/Nu/70B3987k72
	S6dHp5LpcQCY5523d4ZYOGeWdvrF/oBf9I/wWFYCe3bQluSyyx2cKOdpLABXW+0Zvq4=
X-Gm-Gg: AZFdTZdwRA1AOpgGYpG6NMXLPW69FnN2JqU+9mFazChKOopYO9scWMisMoQn/N32urB
	1DnSKIRUGWj77TAol9m7v8T7kqN7QZi0sCyb9aeW/Y2V4vbkboJV9p2NpJCIVzZQXJVWVV2IbtG
	JExIJsjkGSTnRfGFPwrzDxYpGmo9ASosj1vGnLLNPSi+V9SUlDxLO1Rp34pkzAF9R8PhnPSFnNP
	c0PKBSHixMoMZJWhHyOZ0tTrLtz3+5LECpeziCLy3FvdCbYKO6CQtapNour8bs6Ykk2rvxW4HlN
	QufZ+5vpla5f9z/wfBwmb61GZZHBEchAi3ZporhgLS7DQxF2I8uu37V/6mBa24ARxyja86sPLmU
	238E5H6S8KEA/gZp2iB0TOq2gRSeo4TmWlmwsG5aux9l71HAg5kZ1UNdemrEs0sJXt1gIeSh7u+
	bL2ncZGldOfTHXSOPmB9sslqJHkjYtmDWOrfDa81xsTHf4fN41DZr4ey6pl9CVchB2ArWsPbC+N
	7t42MH62oGS+TrWZROTUgcV2oE6IDqUsB6VGsXHvrc9eFreI+qv2y/Qfn3fiQFmsYpzIZW4GUbD
	fTxhvp61vZoHmOZlLFRSuxUmL37DNEbRmPbzBQ0wYlo55JlyeHoY042f18QL8/H4QPUps8T+nHX
	M4dy7esfwxTIagKRpbs2DxQTgv4I=
X-Received: by 2002:a05:701b:2706:b0:192:a481:361 with SMTP id a92af1059eb24-1b5568c12e0mr27529449c88.7.1795924025013;
        Sat, 28 Nov 2026 19:47:05 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm61119077c88.4.2026.11.28.19.47.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 19:47:04 -0800 (PST)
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
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH net-next v4 06/12] amt: size the encapsulation headroom by the outer IP version
Date: Sun, 29 Nov 2026 03:46:46 +0000
Message-ID: <20261129034652.1853485-7-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129034652.1853485-1-omar@blockcast.net>
References: <20261129034652.1853485-1-omar@blockcast.net>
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

The amt device reserves AMT_RELAY_HLEN or AMT_GW_HLEN of headroom and
subtracts the same amount from the stream device's MTU. Both assume a
20-byte IPv4 outer header, which is 20 bytes short of an IPv6 one. A
relay's multicast payload close to the device MTU would then be larger
than the tunnel MTU that amt_send_multicast_data() computes from the
route, and be dropped there: an IPv6 payload with a Packet Too Big, an
IPv4 payload without notice, as icmp_send() does not answer multicast.
Sizing the device for the IPv6 headers makes the stack refuse such a
payload first.

Add AMT_RELAY_HLEN6 and AMT_GW_HLEN6, pick between the IPv4 and IPv6
sizes in amt_hlen(), and use amt_hlen() wherever the device sizes its
headroom and MTU: at newlink and on NETDEV_CHANGEMTU of the stream
device.

amt_v6() is still false for every device, so there is no functional
change.

Assisted-by: LLM
Signed-off-by: Omar Ramadan <omar@blockcast.net>
---
 drivers/net/amt.c | 26 +++++++++++++++-----------
 include/net/amt.h |  7 +++++++
 2 files changed, 22 insertions(+), 11 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index bcd88203e..a74036d33 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -104,6 +104,14 @@ static unsigned int amt_ip_hlen(const struct amt_dev *amt)
 	return amt_v6(amt) ? sizeof(struct ipv6hdr) : sizeof(struct iphdr);
 }
 
+/* Headroom the device reserves for its outer encapsulation. */
+static unsigned int amt_hlen(const struct amt_dev *amt)
+{
+	if (amt->mode == AMT_MODE_RELAY)
+		return amt_v6(amt) ? AMT_RELAY_HLEN6 : AMT_RELAY_HLEN;
+	return amt_v6(amt) ? AMT_GW_HLEN6 : AMT_GW_HLEN;
+}
+
 /* Snapshot the outer source address of a received AMT message. */
 static void amt_outer_saddr(const struct amt_dev *amt,
 			    const struct sk_buff *skb, union amt_addr *addr)
@@ -3941,10 +3949,10 @@ static int amt_newlink(struct net_device *dev,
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
@@ -3967,10 +3975,10 @@ static int amt_newlink(struct net_device *dev,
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
 
@@ -4091,11 +4099,7 @@ static int amt_device_event(struct notifier_block *unused,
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
index 117515f67..1a8f0dbb4 100644
--- a/include/net/amt.h
+++ b/include/net/amt.h
@@ -434,9 +434,16 @@ struct amt_dev {
 #define AMT_GW_HLEN (sizeof(struct iphdr) + \
 		     sizeof(struct udphdr) + \
 		     sizeof(struct amt_gw_headers))
+/* IPv6-outer gateway headroom: the outer header is a struct ipv6hdr. */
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
