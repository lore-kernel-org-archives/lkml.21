Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291311;
	b=m/ciVqssqCz2uJSDY+9lHe5BDjbxqw08P/Q8C5kOKWj9wIF0KbbjIdoSdvoryt84jFL6
	 j1t6z7fTZ62w0mVDaEFKbX0FyC91DTEKtf/Gwa0vBIxdcWMxp3RFcfIK4XMm5ifMqBLt9
	 k+28R2Bw0UXxvrY4H2LohC4WlszdWREaMgpunqvLPWg2aIWy/c5a/bRazFeF6eVmULExm
	 j3cKKKTWnbSrL7NjvPHCmND3NUNKwM+fGwxY5CGnluXMG+KXmRRESzqdqnCvv7gihUZ4F
	 VPqyS62KsAYCyGuPCQYjSoSXDKwd/UeB7wo7K25Vm85mEkiZG12hsL0lw7WzCrOnBsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
	b=aXNLGpryuNpCn3G+j7s1k1XSijDWHJ3rNGzdIEwGREERywyU4+yWVCms7aHno+l0c9Ft
	 0GrsSye6NwPIrQw6jSysDhA7u+oxJh2D7i/Cqa88iDjpnO06u6vUQ3H4iTZv+Cfprv382
	 TkIxwc9YonqldVF9Ra4cMGOuI4YwlK9yUqvuQ3fOWxZ+NUYkTTUAR1affZKGnejN04GgC
	 V8qBDvpEc91++JtUZYdbICnwnOK4ad1U0sw0TexezRE/MUFyf3EyclPCIZNOe4899Hfzj
	 jUCT3EuTjXBUoXtnzTJdCA6WSaELqMIz0Udoq1sBP642wwlHT/ENvQ+7bsU7yU+zsOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=K407V2vP;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B4860A2621
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B4860A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=K407V2vP
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a2a394335so114444eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1797291310; x=1797896110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
        b=K407V2vPx+lk2nJsfnwQQBAn/AavXl4etqmeKpAgrSqUUYcdnP9pgdhG7KcHOvPZu5
         Y1XCtcQ5PAi4dwIiOvHueja5+pRmvDHV03Zrxg3WL9ZOtdbajtk2fEU3KS2CdbJTCvoR
         b1b91K/HNgxyWlZpwrYyRqhlIBMmtDEFkfbV/MWRfjrppRh/RWAMU3xicKsbWfhBwrIZ
         ZhGB3/1egN0L0JJDOJ0ChvReW+J/5qcOzzbRhfXqFH6cwiBQIf0FQrOL98M8hRIylCUL
         U//yv5STzceIbxxybPpSP6xsj0r5CzBJVpeqZC/gZfUpXa7gQms4VAPXgtTVPSDFJNHr
         z6dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291310; x=1797896110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q97vt7ynthASAiyr5IS/mg58e1rUaxfAwnk1tds0g4I=;
        b=Ntt34tTmpzIovWKhb+W4An2KnjXxpRr7NuZiEklApgVXQ5oEtdh1CzRfuSCFAmWbD/
         JF5BMnlenpT2fOMXUGAfPq/n6sYVGIVmw7yS3wY8mEvmZl7vbHQzXtB7Lhc25NK1c9CQ
         HMCIhgr0a8atUMocWDo7QhgUPGPnV1E0qVeNkFiXA1gLsv0p1N6QECQEeMT0SOURHkza
         mINGKOaGNrGFfg84b3IWua3GWnmrXdxn+dUSVrq6YnIHSsCukfzDZBldLvt24vcGhKwY
         Pk5rwwYGxyK+7sQ/FesjEHnu78+InY378GP1RLLJUAcBcRZDUTeC1oIE/i0FmGjiYFLM
         Ad/w==
X-Forwarded-Encrypted: i=1; AL+hErFj+qfSCqGsnbbxScpBLIc3zLcKMYxzugkU/OyV7q9RZItxoNOwcPgRPINhwUz5sT6s3Sdqoq+gpOxxVuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8CDkV0BfpSQfAUbAX5D8edIc4VR+/bCMFFRenCqnFcLHdTplA
	T928hk/JG9MkQJwlbCIaN45LAgFbc1C3yxqFu6oa7ANjZiPk8WT0485zYG+HWxfZelQ=
X-Gm-Gg: AZFdTZfkZamODoJIGES9W6b4Z0Sa5mhbRwOy7XU2s6OtPrUBUNW/7M5dZcAiyaX6ed/
	Q5uqPw2qcPD3K3c+3rhmRKLGn+c+EUuHDiJMg/nNXwJudQ6F0Z/jDsteyZbSL5hc2ceA88RAzmg
	mWCEhJVUTEWprfcxfAmaJ9Tgwdzmrd53OKEhCyxz/9MoqPCIQs4NxVE2C/ppfgbBg6tfOkdBWXU
	CkiLPQewEr+ZO4x5L7P3rPA2yLtJaY0BzQv2LfhQc70NXraSzhSLG9fZ5uYo1fZLUGpgTuZ28Fr
	Bvre9gCxmf6p5vqI53mVuVZbz3aqP1doorunxLOFrubV/71GM9debITXmAMXk7qEQQZnYO+f8Wn
	CLuN0rcSphisD7jqqM5dpgKa+n91SasMOA8FCfdfmmV+cpH2B61xurrSOst3KBsF4oAsjH/ILsz
	Iaomj3CgcWm61cjh8s87rtl9IA4SECuWvGSkeISXjU8EIh5xdCMgNStLyhw2eOhHysfBo3swqFP
	DJgnA2w1vGTrkIZVVz5EaTwYf5iaBvDG15F/LWFR7INKSTka9NKWACOt6Gr74x5ElsgIBh/raWG
	dXJ7DeAo77HF56cCV5JyCtvtV1cBebqvhz4bT2USb1T81Sbvd8TkomsOgIKjhfPqbEhL+an1nOg
	vOkQ0o9M1RqUF7iXQf8jglqvMZZk=
X-Received: by 2002:a05:693c:69c5:b0:38a:3d57:ad7 with SMTP id 5a478bee46e88-38a3d571388mr679785eec.0.1797291309926;
        Mon, 14 Dec 2026 15:35:09 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm250035eec.19.2026.12.14.15.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:35:09 -0800 (PST)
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
Subject: [PATCH net-next v7 06/12] amt: size the encapsulation headroom by the outer IP version
Date: Mon, 14 Dec 2026 23:34:48 +0000
Message-ID: <20261214233455.666983-7-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214233455.666983-1-omar@blockcast.net>
References: <20261214233455.666983-1-omar@blockcast.net>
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
index 87d89420f..aeb768ce0 100644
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
@@ -3993,10 +4000,10 @@ static int amt_newlink(struct net_device *dev,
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
@@ -4019,10 +4026,10 @@ static int amt_newlink(struct net_device *dev,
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
 
@@ -4143,11 +4150,7 @@ static int amt_device_event(struct notifier_block *unused,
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
