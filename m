Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977744;
	b=yV4ZauzSRgJP07WZ+jouDdFkq1k5lparC64jcJQAhxeDaiDPruV5a1V3Ufo74++ylLvP
	 D2MROAUGwGZcFCFXXELgft17673M67Xr1FFe4WmxSMEKAxmf4qMQ8ZD/YvrT0Q4GAGU5+
	 vpqPc8RdHsKBVXPUBVn9iSBbTbd7zBwGlBkFmIIFrRlAnseuO3o4FAzse7V93ozzLvk97
	 vxuEzit5rIcWr/m3aEk1A64aXInfJZqclCbt2X0fDzFmGEN/0dfJYe+FNoYce/6PIZQtB
	 sRfu5aoJvhVryQyqqCWHIkexrTDdVDMZuW1QQTR8AwhJsAIaqhRyi0BsfGdHvA1DYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=;
	b=sf95MmysWwaQGd7j26Z7xc8oV1MuD2t3e2fLhmYmTlws6i5CHHXnpp6GSRsQMD8MeLh/
	 oQyzbB+oIFHswpeMRrAD3TqRJrDr4tcl6tQRaB3L2S3p1MC58Q5l9cJTZwE6Hf/5rqd2q
	 JAN147DWytorSH8QGrvdude/5nVi/FkCe+FUggCuwpvwRbcXcOq8HHVsGjsQj5UE1nZCd
	 vXTwZ/SmIcwjacxD6VI3lxskIHeRXu1a/gQ5d0DVuZYBZWOPpyPXKhHOteq52IrPZ8snS
	 8Ld87KOBFrHQG8MFSF5sHqX1x519YTR4s3vbmK6x2UmVit7w9rQQZryeUQf34MPQ6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kKyP6rGl;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32CF9606A6B9
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32CF9606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=kKyP6rGl
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59a1620ef2so213610266b.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977743; x=1798582543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=;
        b=kKyP6rGl31lv9JfIbaodJR8mF6hhKGu2mM+WigzdY5qPKY0SzrPVTaYU8s6Pit67qu
         c9eTb6cN60ZWMS4oFJQW1EkxQNWF6GZUuqx+BtZCHxRAb+jPxieRiUUb/taOamgdP85m
         qn/h1wUFgHPoEhFFdERBQPA/e76HR0qiK16TBhO/BmSlLdaMBGEd0XwLIfcR9Hx3doiL
         P8YDvHZBtRlGsqFh2iZV+BuSio2B5Z2is+y0nDHl9PlwfLNSAU0RyD75TPFm1gYHVRLL
         stzuqT2QqQXrD7yZEswMOfEhuZ1qCTeO/I4difDG3FEuNdN022pHBeT1cavNMhOrJSSz
         Pz+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977743; x=1798582543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+SybcR3NOESNyAFAzIjr5W3Zwp3VlI6GiNw6UYhVYvs=;
        b=Ghon+tVJQq7TrKB7BmXLfqEO+b8Eqj4obF6hp1P4um0ZbC+htemY1SXBNjcPSxD0qU
         6tWRlMV9Mg/JDdAGMUsjvdcexlEgio2B635HfLA+LO22NlAo1hOi0BMrYRDS522hB9q6
         HWOHVQkizDqAL6n+pE7whGFrkOkO8mgNe3YwGakYn/1jZ3/WIi7qL+dxWYwuqPvaaDeN
         MzYtcG8kr25VM0bpbvsys1du2BdKTjNDRLdjHsu9MqpQlCWOhBeRJzCB++OttfHisZE5
         MdXOSAAAPRfngmAYYlwXg4sBiUvHSu7AtWPmsrikTg7QrYq6fNUkQYQ4LTlVxx9hMI9J
         jvYw==
X-Forwarded-Encrypted: i=1; AL+hErFqYhxorJWHtOQ8sdj61ilwaa9GqDS+p0B0I9X+ERU03Xtj432vBN/Kn3YjV8XcL+f+itHueNHgkL1Yk50=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2lUeRS3dpv0t+mqt1k/XQKyZ0I7WXXC3Q7meOz9UJZ+kc7WLP
	SmKc4cTLAvKvf3sXtEvet6AbR3+R7AJy1dgQrsIv78py8SU+hqpU2NsCIklxbi5SQQ==
X-Gm-Gg: AZFdTZd0RB8T/im3F2Mr5HFzvKMNCqMX2u6r+5K7m9iPkNst8ttZIBMnrLuOGULTYJN
	1dicDty8ZAvf59EsQQvINDs9LClOdsA/lK1wE/eBzbP1RmerBnjU9XZndcgWUSOIKglqMRxoa7F
	QhOvQKK9hZ2+z9v+I3sFj/g3Q6R/rdWjE64Z+4N5lzpoJ7JwkWkg5q49kK4QnUVUjsWZMfqnfDE
	Q/Gs2JytA9aT9CN27c0Dd5LpinMPFHJMsFKRbVonaBGKZx3og1B6Uvaxl/A/p3edKcVc7AiMqpG
	Hgw2JLkgWE5Mwzaq+mJiPTrtGvkfvRaZFaMjrjbV4lDz2kL7g2F0NtnwVWvPAcLhwoQhEazbWvp
	knY0hTEuYMTqRUslJG+0Fz3QrGrQs80EXLCK/sdcy6UEmSqOlotX9WY8Nn24l+uy/awNVw7tqj2
	zKsZdiKeA+CAkWBp/E5cv+5WKLVYj0rSXIx033Gl38UUvsfYeNErY46BaYSn2YCesP1pA8FxJ3y
	GDyt+1adBBA1jFDJJWzKaOtw+rMLte2HVtbEMPwvKrEvFW3AlcEovFuphougjuY7HIvtcheq5MH
	17zCOcp5cRpjbJGayvu2i2B3kWAr03tZVqa6pVP4VC31EP+ClicxaS+YFVPKGHG5zv4nkXcEm7+
	y8cOWCTRPANHWuQtJV6xolRmcOyVpVSxwAt4/nOl2DRFlprLtpGwBFru5tmt3USUxFOPs5UABff
	lGznbA1dqbmdILP1wuRhS7MSSNbulwvX0VBrqghHCVkvMJ3x8aM334L3O+A62IHrSxDyl57NQuN
	3HMP9Rlnp1fin8ftR9OZ0qYlmFF4OYwadKPMnjULKofvXHdzXg2oXuxyu8baCyat6oFPncHBefK
	k9Ig0/Iv7s53QTTvHk1V8iNHZV/Glfw=
X-Received: by 2002:a17:907:2d23:b0:c55:5357:607d with SMTP id a640c23a62f3a-c59ea7c03f8mr227944266b.15.1797977742660;
        Tue, 22 Dec 2026 14:15:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:42 -0800 (PST)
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
Subject: [PATCH wireless-next v5 4/6] wifi: mac80211: take the TID of an 802.3 frame from the driver
Date: Tue, 22 Dec 2026 23:15:33 +0100
Message-ID: <20261222221535.3685834-5-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222221535.3685834-1-julius@bairaktaris.de>
References: <20261222221535.3685834-1-julius@bairaktaris.de>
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
seqno_idx from skb->priority on the 802.3 path and document that for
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
v5:
- Was patch 6. Shorter comment.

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
 net/mac80211/rx.c      | 2 ++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/net/mac80211.h b/include/net/mac80211.h
index a825801fda50e..8b0aca262e189 100644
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
index fb65a87b63cdb..6cb8ce6c04dd7 100644
--- a/net/mac80211/rx.c
+++ b/net/mac80211/rx.c
@@ -5314,6 +5314,8 @@ static void __ieee80211_rx_handle_8023(struct ieee80211_hw *hw,
 	rx.skb = skb;
 	rx.local = local;
 	rx.list = list;
+	/* selects the per-TID MSDU counter of the station */
+	rx.seqno_idx = skb->priority < IEEE80211_NUM_UPS ? skb->priority : 0;
 
 	I802_DEBUG_INC(local->dot11ReceivedFragmentCount);
 
-- 
2.53.0

