Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592884;
	b=mgJ0buusqmZcSkhiioW35VMN11PwZemfwXHHXBN9xPLRtjKacO88Qkv7p+F07N4S3G68
	 YltX1BtS+/DXssOJtosOW+CFC/3ou1Hpf2XK5zERP3MJvVt4uw19wtBB0KijxzD+99bLM
	 u3Ydm/Ox2Rqk1N0fsodLHpCOQe46ZDfCS9hwaOog02NiH9ksqtvg+wpAVqaVdpY2eWJ6R
	 bmxKAr06AbTvF9DmRn36nmaeR7KtnGa2UnHc1LUDjuAi5tY8vjOqd/tcmYdr48PXRHeEc
	 n9CPzAK8QWyq+ztmCVbsr2SEqsuCOIcBdXG3K2WiryfPOVW0vHARuAi3zDZm+Na+7qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
	b=uD1fbgg/ZK4kCRHLvwRv/MdDM/WF5IU+QZXyqC/PC7CdaAG9LSMeJxDnMP0Bk1SBl9kR
	 olstwTlKQsEeteYZLkSqxLJPKgSjIFd9PT6pfsxPnA7PQXiLD5NL9I95apIPfC6uB+n8o
	 5xaGTms+Nr2aPljr1rTTUzaXS0SR0Qq+v71+Bay5+XD/vg6GIjbO3Fs8J+vaCM+UACEds
	 485eyFosL6S5nsbMHfhTDVIIM77CybAD1gec0Yr9cqBkS3RlPwZdeW4DyPBtx0cBjf9RG
	 iVmVmGMWBdCvYOZYXInGNAGQBMan9sdDjkro3s/62lw4yRpfwzTq5AfZocuV8a1H/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ebxz0evw;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FE3A606A6A0
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FE3A606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ebxz0evw
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3390594a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592883; x=1797197683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
        b=ebxz0evwww4ej6iMA43aRKc0gBFMFrilljwiKqa+2kGrCd/kiqSaGIY0YaorRnyApT
         toPWkyTpcTT1vCS819jwZcCceTibfBVdgfzjzpfPVnG0mgBwuMtKn3ksf5NKO35e5Ax+
         IoUN+/JwEA61xbPJiZIPUsEtZYhQCdov+SZMnw2qbs4QrKegpPh6Ge2NEVYaVR4QzsM/
         cbWbgO/wQ1jsHftq27k/bIC4geNffaI9DPQ3yE217cxGmjG0Q29gg+yqwhahT0up8d9U
         SZqT8p1PNFilRhKIaiqScuWl/cuCCn6N5lmk0Qdf8102SCRMKRg8SDCLd+VEyiVcDKna
         iTCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592883; x=1797197683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pw86/vdno8z3VQMSnW/wrEiLMl2o6hJO//CsuKIuRW8=;
        b=jkcKB0YQoMEVGSwFQXEQrILRMqFUhmcUdEEhIiATM1vGD8niqpZOqBS5uEiHs+1mIf
         DYof0TzerOshBvgqbZgc+ZMGVoLD76qCelvLAqpzlH5oAqxUKs0I19yl6ZmXHrUeYMFf
         nwWLWq+Ief9iTnK1T39An4IkgyOU39NRYKv6LDEfWOEUJARLxrWfdNI04S+CGetZzj2R
         tXenZ1Lrh5kHPgIUy7sQQshULPv+4dh9oF81ZzNSmWhdJAmQ7GHAbGbl0W0SLRxRoLNd
         G4yH8vb/2lfXV0iZkZhFVWwPAJMpNBhrvAeTc95WWX6wJu4zGjbMMotAhI+Z1Li487Fm
         BzuQ==
X-Forwarded-Encrypted: i=1; AL+hErEGDBxWkZGURAoNyTWbgnCBguY4SnSngzKy+4hjkwAhzegsM2olPGIKBjDy/fmQbhho4rCqVwgG7KbosXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDrd5SkUSR2UiObqZuclmHzxt/hMxmOJJKYHqfh5tYJ9Yz9ejJ
	CCGwZlmmmRlpKBdrsmUSME46QEVq5wGMb+36VwISJ8kvYoYdHwMaJkDogZt8qNavsQ==
X-Gm-Gg: AZFdTZfE2xNhbHkkmyJMcSf/QArs+hgH1MlwCjVPGKwgJGT7aFhHYTX6fOK7z8lKcIR
	MFudd8WVJt9e7IYhxolTmt1M7uiJvr6JJTQpo0v9ZLuR2n8g0OqDhkba+9LWENJVihRvo/QUVNM
	KFjsZNPQd/VT29sPJLtN4OArv4i4Chbmetk75MTOigWLtDbk/Vl1FMGEC4XSIF56icFEPYY7Q0W
	IYSzpLexMf0Nlc66iEQCN/1YOcv37A1u4047UxW7PQI/jnIhDUuEHfaxaHy25N7BN3l0tBM3ixM
	cwyqt1tSY6Ceaza+P3uGmP5NobFC8lManjxMnpzZkuxBQ81jy9X9SCmdBBtwLNwE8Whqa8gA82c
	oJ6sSkzGEdA9aQIwK0opbfiuCVDzXtV1oYg1eVqQ7JenylrDuPBG2g+OAM+xYJsQ12IgNcbhfk9
	60ydlnRCHX7oQfHEvJr8HdBmsIK2ZcY1znmQPpYyQKXVkwKJ5i28QF3PLMVwdq/MOBPvEAqleZq
	aRxUvITImOPEWY0Igh0oildX6iG3UL7celGhhYlI3HUuXvnMbZJlddraNK5qLUX0FcFaT3i3hxJ
	0+vbt7JSjcratPs0HuHB7rSGDr7HEiHoIJFyl7lVLq6Jc9XUkSj8HQmPF3e1TBIHB37tX+iNpWx
	BthGsVfHe/eS6C8DEpBU4cDs+EDACCeRrwZwFhmTvVpxCgCtQp4WRWLETjzAbFI6B5SIGLYNbGM
	vDJvIkr85RVuXU7ck1gC3iYz6FmcWcS+yB68ar7Aag2X18hYUGCkbV1/Xu8Yauu2FB3GTkkfqmm
	BJtnYqlUN79zmBQcwDjFjnHrwQ73j2TlqfV21AZxln892sqFW+xHZEugMTL/OECQV3jG2SQXyUE
	YX9WHY7Z7PC5BOm6UVVeRzxrgUP2MTeI+Dy6inPcWY9Z
X-Received: by 2002:a05:6402:1d4d:b0:6bb:7b26:d01a with SMTP id 4fb4d7f45d1cf-6bcc0c58c2emr4498484a12.11.1796592882793;
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:42 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 6/8] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Sun,  6 Dec 2026 22:34:31 +0100
Message-ID: <20261206213433.2093409-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206213433.2093409-1-julius@bairaktaris.de>
References: <20261206213433.2093409-1-julius@bairaktaris.de>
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

__ieee80211_rx_handle_8023() clears struct ieee80211_rx_data and never
sets seqno_idx, so ieee80211_rx_8023() counts every frame received with
RX_FLAG_8023 in rx_stats.msdu[0], whatever its TID. The native path
takes the TID from the QoS header, which an 802.3 frame no longer has.

Add a tid field to struct ieee80211_rx_status for the driver to fill,
and use it as seqno_idx on the 802.3 path. A driver that does not set it
leaves it 0, which counts the frame on TID 0 as before.

Fixes: 80a915ec4427 ("mac80211: add rx decapsulation offload support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- No change.

v2:
- No change.

 include/net/mac80211.h | 4 ++++
 net/mac80211/rx.c      | 3 +++
 2 files changed, 7 insertions(+)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index 32c1e68e33d7d..969d96d0bbef9 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1770,6 +1770,9 @@ enum mac80211_rx_encoding {
  * @ampdu_reference: A-MPDU reference number, must be a different value for
  *	each A-MPDU but the same for each subframe within one A-MPDU
  * @zero_length_psdu_type: radiotap type of the 0-length PSDU
+ * @tid: the TID of a frame received in 802.3 format (%RX_FLAG_8023), or
+ *	%IEEE80211_NUM_TIDS if it has none; counts the frame in the per-TID
+ *	statistics of its station. Not read for other frames.
  * @link_id: id of the link used to receive the packet. Set and used by
  *	mac80211 internally, it uses @freq set by the driver to identify the
  *	correct link per vif. Set to %IEEE80211_LINK_UNSPECIFIED for non-MLD
@@ -1813,6 +1816,7 @@ struct ieee80211_rx_status {
 	u8 chains;
 	s8 chain_signal[IEEE80211_MAX_CHAINS];
 	u8 zero_length_psdu_type;
+	u8 tid;
 	u8 link_id:4;
 };
 
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index a2356cd176914..9fabc9b5a9769 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5303,6 +5303,7 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 				       struct sk_buff *skb,
 				       struct list_head *list)
 {
+	struct ieee80211_rx_status *status = IEEE80211_SKB_RXCB(skb);
 	struct ieee80211_local *local = hw_to_local(hw);
 	struct ieee80211_fast_rx *fast_rx;
 	struct ieee80211_rx_data rx;
@@ -5313,6 +5314,8 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/* the MSDU count of the station is kept per TID */
+	rx.seqno_idx = min_t(u8, status->tid, IEEE80211_NUM_TIDS);
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0

