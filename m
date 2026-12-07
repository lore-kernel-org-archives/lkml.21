Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635452;
	b=ZL5z9pGUsS4Sg0XZhYqWbLY6AN99RQvE3XqiNKCUD2fiClsaL0pYAsevs52PWhx/lSJj
	 8BKxBJDl+t9KeQF2fTVXUKUFAKd94j03FxsaPtdm5Ye4ibllK8/BmdBxtWmYXLz1fos2+
	 rj0EbKpdAoFMbkwtm3FSzGI1WrGcdG9HopZr2mdPznfOoq6PRDVYqB2nos5eODAv1If8R
	 iI+O8FVutsB1WWbHBEFhMP0QCmMxoPwPbiktgrt7ETV150eS2cEXpNhhMHO/ZLbrg99An
	 eWjK7BQCrT94XL8FFeBRGvBC8wRj/JxKsOT0DLgx0JpAkqzX1khrngTvl1YOQK3Wyfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=;
	b=MeLrq6CjDGXKtMA4GXlQqeeDP+KyhBEzCPI8GZRwkZUJCus0FZmhQUJqFmC44+gV4B0B
	 pvbrHWmgsHqHMXD+Ux5HCu78bLHG1nh9tfFSlgoa0pDBEQY5mvrwpbgc846hMYVVUlRTW
	 wYlRBb+pymwjpTLT9HRSUAn5f2HX2vwbITSXkHmnsUT6isgkINgbQdygVKVIcdLCy8I/J
	 txk+ktG9x0nUFxKj0ALZu9uZaOgcYHwUfJQFbnlJnl3sZThbr+ySjgcMB+C7qpl67yi5Z
	 aqoUcmZiGs6AwKV8Uo4CHWkKehZNMlyE5BFcqq80azWj5FoQRIAGIFq59wE1PFwPlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oQWu0DUf;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617D8606A692
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 617D8606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oQWu0DUf
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so3774249a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796635450; x=1797240250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=;
        b=oQWu0DUfaTveEN+TycGcOvHH9oI4CudXGtmo3fdB6/bv10Q+9jJMIOovPy36SHWpYE
         cfUBv828tYTZQe5CNdYo9wrLIayiYJqfDzXBHY0ToLDX27Dk0qCMBreI108GyShbbhhj
         VpW9Rn+84tJOUE6p/FvsnPcE2+Nke7o5GeH/U+yC4tci8w/JXjYTzb2Ph72s7fQh9vyo
         Bs5iN55UmnisKbAaBQVzNJtH2Pu+r1/zvrau+eITbOHrQnaNFHPk7sWFl3/mBR9f1ubK
         iKAF0uCCJD9TIh6Z9vUINiIhft2UmgBuhs8tWdl6N4Nk2JEb1o7f6I/4JRLEmM51cNY+
         yztA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635450; x=1797240250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YhskE5jHl+W6UPsL6lJ+t/qY2W46jBkeUQM/h9nbHw8=;
        b=LJJ+GGOuGu1GMyfI2XVoenbNc7ESjYM5eqgCwrQOo4Y9AAl+7zLy8yYRQV9Uvxj9tj
         Fa3b/ME6ErBfqviTQELLsAZMOMTrcUhmFYD3bPC3BakhMk7eIGgwAEhzkAiqCDV8P4Bs
         Ln7oiYObutqPzBFTdJE66N0USioBArg+hNC33o6ukjEFW/bXj2izKpjPTKG/BEhJmHVc
         8BnPUG9UAJWsJbF0eS4gCMo52S85zXp0F3ACdPc6YwCUW01nzcQe8M913lZ8afW32KxL
         1vpj+WA+uFdaue8QNIyUIW07YOeqk6zbdrSqnr9uOFjKev9ajxHnF5IOMmgrj6WDe1do
         +2MA==
X-Forwarded-Encrypted: i=1; AL+hErG4az7Y/7f6mBKpIhxlg775bT0FBN2l/DObLHO+84i5VbPbCXWP8PYoGjmLTqezlRgJh3cYDx9otaQX2cQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbd/Uyk/+Wf8xVe4AdG2n+5amwru6AzuJtUO95i6MEmUIGBsdf
	iQh5PFeoDDpIVMx032yaI+wURCbIh2I9P2SsZc5ntnUvWnJi2p6kqevgpPDQj3shXw==
X-Gm-Gg: AZFdTZf32mNMS+igQQDEnxMfkqnRiE5SG61tKrSj5BIFpwAx1pKBayLhawYQJprHe6F
	/2xOa4pgqqx6Pq09IW3zy+rXIydQNHc+1VUctxTpsMpxdAqo0VYzfZDhh6JvXmeLcfALJms+x0k
	w0ArvyCWx/Vb0qWEfg/TDC9YFyP35JHM8PjpsDb0c0rj2XSTGqRVA8a9gl5WGPa9UpcXulXLm86
	gErA3yUalFBWn5ZyOG+4BvensJquLqnh7AYePDiJPa8NqloMWlyCrm45xTHe/JpOjH2mGffccKm
	ugcL/qofEgR0J2wowxp9dHX7oitephCRSuNpu2pEcwlUGGiumt3rcvKb0/3RO8hYjLdOfnkZMr3
	VqOgNatFnQgX2c/RD1PT050WX1B1tA2Y+NyK+yiE5Y5DXX8YOCCEZC5Is3DPhqdxiESgaPXB2Wm
	DkG08Ndx2O4atxbAURkn/5GdFJSxwi5kL+4CaCHN/YTK/CFAlJtjOR6VfER0fUkLZp2bs6Pnd9z
	/gR1+1fap3GZDW5/WkPvLcSDCej4tVn0vYbsmeIpr7Thz2sucfXIkNqDxLK8s1u4ZYvCwOsOkMm
	ShCS+8OMCL3migiVJDNLtG5w5t0YiDrV2uuWf1/ETQc+EzOP+smeZqt4Zu1JdQ9n9lt59QD3MVW
	eU8jbDGXDnslOhoGb28ySxu9dzlLQHpSRPRqo3Do8rqpXStdCDWHN1F4CkeUVZnSHjl+oBNCQ//
	S6R70x10t7kvUIu/+QnXonmFIYResatWEaohotDmbhjlLTCGCIfcbLlwQuufcAufYpDDBAL7gFS
	TREb8B9//vM6SgVMX6EAZCZQnR9cMgNWvq0f8gwQ2T8ygnTUb5UjIXwFLo6vL/WoyQ+vJi56Fqr
	XxfTt833lFw=
X-Received: by 2002:a05:6402:24a2:b0:6b4:2960:d38e with SMTP id 4fb4d7f45d1cf-6bcc213ef31mr5241067a12.26.1796635449788;
        Mon, 07 Dec 2026 01:24:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm2949125a12.15.2026.12.07.01.24.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Lee Jones <lee@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next v2 2/3] wifi: mac80211: tell a driver the netdev a station's 802.3 frames reach
Date: Mon,  7 Dec 2026 10:24:03 +0100
Message-ID: <20261207092404.3302929-3-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207092404.3302929-1-julius@bairaktaris.de>
References: <20261207092404.3302929-1-julius@bairaktaris.de>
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

A driver that merges the received frames of a station as GRO on the
netdev would has to know that netdev: whether GRO is on there, whether
it builds frame lists, and which host sockets it looks up. The netdev
is not the vif's for a station on an AP_VLAN interface, and only
mac80211 knows which one the frames reach: the device of the station's
fast_rx, which __ieee80211_rx_handle_8023() delivers them to and drops
them without.

Add ieee80211_sta_rx_netdev(), which returns that device under RCU, or
NULL while the station has no fast_rx.

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change since the RFC.

 include/net/mac80211.h | 17 +++++++++++++++++
 net/mac80211/rx.c      |  9 +++++++++
 2 files changed, 26 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index f768ef9184eba..ee13014adf7c9 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -5484,6 +5484,23 @@ void ieee80211_rx_napi(struct ieee80211_hw *hw,
 		       struct ieee80211_link_sta *link_sta,
 		       struct sk_buff *skb, struct napi_struct *napi);
 
+/**
+ * ieee80211_sta_rx_netdev - the netdev the 802.3 frames of a station reach
+ * @sta: the station
+ *
+ * A frame the driver hands over with %RX_FLAG_8023 for @sta enters the stack
+ * on this netdev: the station's AP_VLAN interface if it is on one, else the
+ * interface of its vif. A driver that prepares such frames for the receive
+ * path of the netdev, as merging them the way its GRO would, reads the
+ * netdev's settings from it.
+ *
+ * Must be called under RCU; the netdev may be used until the read side
+ * critical section ends.
+ *
+ * Return: the netdev, or %NULL while frames of @sta take no 802.3 path.
+ */
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *sta);
+
 /**
  * ieee80211_rx - receive frame
  *
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index 69e7114517825..223ab77d4607f 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5345,6 +5345,15 @@ static bool ieee80211_prepare_and_rx_handle(struct ieee80211_rx_data *rx,
 	return true;
 }
 
+struct net_device *ieee80211_sta_rx_netdev(struct ieee80211_sta *pubsta)
+{
+	struct sta_info *sta = container_of(pubsta, struct sta_info, sta);
+	struct ieee80211_fast_rx *fast_rx = rcu_dereference(sta->fast_rx);
+
+	return fast_rx ? fast_rx->dev : NULL;
+}
+EXPORT_SYMBOL(ieee80211_sta_rx_netdev);
+
 static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct ieee80211_link_sta *link_pubsta,
 				       struct sk_buff *skb,
-- 
2.53.0

