Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797639565;
	b=sGD0nb5kKHcRVXqh0RmUIqKLSc8t4OlYqrriyhqj+01ooFENYBVGdXtyj3UYooUZy3Cf
	 gAMsPQSFTF6AwKr3Nu1KRClgLf8O6AoJuoKeroXYUFJ+DK44UN9f1pBIyAC588gxkvwNn
	 QfnWMAQQeqEZwmBm6nWbL3/AbzaGonUEuDmB0RFpxl16EGDq6i64ahx+8hsmnhLtVyBoR
	 G7fT+kmG4+bR3YdKQxIu+ovJQgKDqAtICtASCk7wqZ2XrHe8X05z/xBZnXKgtKJt1BYuW
	 5yyu1zW1k3V3uMcCw+orl6h0Z3rpG+G/mmG0soXRZRy2eD36ImrYzuzRnfPa4uRNa/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797639565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=;
	b=s/QNRZDbV5Eyf5ttqbbQyo6UEXhnednjzxliWPcg97M3RegKSFf9OjP9sIJfNVwIue3v
	 tufwYIaI+5R5aNsBWR44E9G6NnHcRLGBwmL/mTDN18RIbU+KrzCa68gFsbLO0O7WsiFOF
	 Ws3SN+kMP19YT/jfThDvL2LdoVANICB73slNbd5WU22tczHXjHF9+3LTjbPHKEZHlQ0TW
	 vYduliuEY6z3pV2eHFVXPWAmAHT4zopIuSSthfKociZEo0EukJXYSdeK9ehHnOyC/tGeZ
	 jqePWu8ggNrAqqQyJI5YWmLrXL38glVm0oK5+XfbylvPYG1XVJquwGQuxGVVY3Otg5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U10pWttN;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABA6C606A33E
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABA6C606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=U10pWttN
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56c8410f28so207528966b.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797639563; x=1798244363; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=;
        b=U10pWttNS3NDogRvKqQYr2GxfZ/KQzTvpxvquKJnqfK0ilJC4+mlcpcoOMEbYS/1ez
         J4zHMNG6SZuulBPrrzMGQ7zr+0uFu8nFaDpa00Arer+rm1IACuWY67Ug7+v3CV5WoHw8
         mDDJuPHmIX/AgNLCgxEGxfmrrAWxsB4+sEE8JoUzlFSPK8BhL2zK34D94j4fcsrNbbml
         K5TftlC1ripUaIbEN5Nno3x29kM0811UBLyIxwhOGEAboG55ZJHvUYmwcwhuJJdNOxcK
         0ApIPLqdwAhug0iMs8tzfzMmhOXuczLNNfALqjWfM1sxPg/zz7eQIsPfak+S7a/nAH/u
         vmng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639563; x=1798244363;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ymlOUftuehsyfyMbyhRRmIIohNVY6hgToJ9cv1iyAVE=;
        b=m83HLltHOOCZaLzow77TWE0Qpf5TEcqOvF5vN9RzQYtA4dB2LSHRbFy4+3cMy1u5Ne
         jhv1wqcHWNWY2EAX7ngDD3XZaulKrCiBZeH/nVniTP1DutongjohLB8LUh+shoVQ+jK/
         iJo1p3OIh7wP9uEtB1rbCXQvLtVqyefU3D0IFkUys6ZKyL2F+wgw5BDHj4c+f1q2/CFs
         1j1ZDXkzXDqXH72Nh81L+v+r+19bKvuIHKAmYj0fxDrdtr7IS3lpRzmmH7wvRzk19jYy
         vsSqc8qDm9bblXOIQ6q3hm82Km6SpV2DQK8TEaRr2dY8iVf69PLX23sxpKc2yUaFkzsR
         W0Pg==
X-Forwarded-Encrypted: i=1; AL+hErFJFpKFcR2hDRcYoeVMZzoz7zpK5b15n4qR7lz7OION/Ty+4GZp4IyAVVWbvF509EV+8viAfJ3ebWxjO+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGziDxi8CRHU7Dvwg0LSym0FmCmSSkTwdGJT9tWr/zcJ+fAbI2J
	6eIKyEbYoeq96/ugDprc6Bu0kLSZn2K2rd+d7t3rItCMDd83UzWz4zAptLM7G2BJsw==
X-Gm-Gg: AZFdTZddvh0IBY8a9zfFHxntwiZ1QyZqkG1ZreOwYUn4/FisZxrQArwpcKFXa5hULH5
	K7Ss0DQ4PzKhIn6ByiFs4OoH6LCqk4HdZ6sAtBknIh0QfcrMGysR1Bl/TS2ey3Elf0A51R7c0iE
	Yg2yrO+pqz+liefPngXq07OrqrVWDPzFkES+xJI0sopbYkOLCX4R2/ng2ekN1CGhyESfIlTC8XS
	8JX34q3ZrqFn9onlQuEKc5r81sAUgHBOaxw3dXnowhH0zqqHYxVk7lUDwj41yiw0gadWoBmHorv
	45UzxKKib2FQry9p4bZeAQ7F4/UZJ9Mw/EHxLTi1zTe+9dci24koq4LK05/eozAx2jmWRDQx+MH
	/Y46QqMC57+oMCt02jO968wncP8Bl4feRf10kLrAZblagMkoyjp63FnFX6qiEkGlGKIl3xQvt4A
	D6kLpZIdw/q6QlsoMOpTrLjwWH1MfPR32abt4RG9XkRa7wzybpo/IS/8WzMaOtV7QJdoNeJjzdA
	Io8aIk0JCttqSafT+aid19cFd5dMpzLxZzzp1a+vrqgg67zG5zZg3hX2hjUGXsKApql7Bfe81lD
	IanLgCM2NTzx3FxzTh94RFzx19jsFhn5VbvOx2y9QJ+szKIxOYVhp/7cTRNLzZtxFzGJ9H7Q8cb
	/jdS/UEa/N8CLP6N0RJvtMOBynjcFiM82mpmR5maQvS1+DjRDpTxTExqJUtZCkey6qxaSQNXHzd
	cl9FK+9L0ANsetz2jiGnovNTbDsdIWex0XZ8aXvZ9u5C8VgAJmJXSLr6tTesFuog4lOSOQV9RXf
	xm9q/hNmi03hEReWub0HWdBdB1Td6N+ClB4InHgcTwl0GyXOkJURS7nSrvm/xOr7cEHoFEQD1Oy
	kEADxxjiraA7+6zYuCtSAagt7K/FgCxl5Q==
X-Received: by 2002:a17:907:3e0b:b0:c56:79cf:1b11 with SMTP id a640c23a62f3a-c59913be7abmr105446566b.9.1797639562746;
        Fri, 18 Dec 2026 16:19:22 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce41c21a26sm36730a12.4.2026.12.18.16.19.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:21 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v4 6/8] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Sat, 19 Dec 2026 01:19:09 +0100
Message-ID: <20261219001911.4120896-7-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219001911.4120896-1-julius@bairaktaris.de>
References: <20261219001911.4120896-1-julius@bairaktaris.de>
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

ieee80211_parse_qos() also puts the TID into skb->priority (0 for a TID
above 7), and mt76_rx_convert() already sets skb->priority from the QoS
control of every frame it passes up, 802.3 ones included. Take
seqno_idx from skb->priority on the 802.3 path, so a driver passes the
TID in the field the native path fills, and document that for
RX_FLAG_8023. A value above 7 counts on TID 0. ath11k and ath12k, the
other drivers that set RX_FLAG_8023, leave skb->priority at the 0 of a
new skb until the next two patches, which counts their frames on TID 0
as before.

skb->priority does not tell a non-QoS frame from one of TID 0, so on
this path a non-QoS Data frame counts on TID 0, where the native path
counts it in msdu[IEEE80211_NUM_TIDS].

Fixes: 80a915ec4427 ("mac80211: add rx decapsulation offload support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v4:
- Take the TID from skb->priority instead of a new field in struct
  ieee80211_rx_status: ieee80211_parse_qos() fills skb->priority on the
  native path, and mt76 already sets it for 802.3 frames. A non-QoS
  Data frame now counts on TID 0.

v3:
- No change.

v2:
- No change.

 include/net/mac80211.h | 4 +++-
 net/mac80211/rx.c      | 5 +++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index b4af72708ef0a..5d50c396bb7ed 100644
--- a/include/net/mac80211.h
+++ b/include/net/mac80211.h
@@ -1645,7 +1645,9 @@ ieee80211_tx_info_clear_status(struct ieee80211_tx_info *info)
  *	in &struct ieee80211_rx_status.  Note that if this value isn't
  *	known the frame shouldn't be reported.
  * @RX_FLAG_8023: the frame has an 802.3 header (decap offload performed by
- *	hardware or driver)
+ *	hardware or driver). The driver sets skb->priority to the TID of a QoS
+ *	Data frame (0 to 7) and to 0 otherwise; mac80211 counts the frame on
+ *	that TID in the station statistics, and on TID 0 for any other value.
  * @RX_FLAG_RADIOTAP_VHT: VHT radiotap data is present
  */
 enum mac80211_rx_flags {
diff --git a/net/mac80211/rx.c b/net/mac80211/rx.c
index fb65a87b63cdb..f639b4b7159ee 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5314,6 +5314,11 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/*
+	 * The driver puts the TID into skb->priority, as ieee80211_parse_qos()
+	 * does on the native path; the MSDU count of the station is per TID.
+	 */
+	rx.seqno_idx = skb->priority < IEEE80211_NUM_UPS ? skb->priority : 0;
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0

