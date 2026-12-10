Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861802;
	b=vClXW3YOK6TjAGM3krj2FWFV4LQ48NHg2NRvqAYwjWcDUzKNmr05oEgsuEf/FAEGQjJp
	 mHKH9Wug1gM5UdMJGZaufMDII100cBmPbFQFIqDYmY8Wn/qdvHTJPefNYLmbqzdHJb+bA
	 efFCSg1iiaDoliNj9yQWI9CVN1dMeB6s3/TNK0dNQrGO0jid24+K9YTjebs1nVuhQRlpI
	 6QLJYEcLRnAqUeG40URQpbUY6WlpRNUk3W8zPgWIyo0nh/Tym/5E37EsXuhKufFsdreG2
	 +q7JF9IcovfHFS29EU6VmI6ZWP0yJFUIFJJpiETfruJmBaJN0OdlKZyVLWCNnehUZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
	b=bX+9p/RbeSSmU3pkHTNG4gCC9HiyaJNjZoi8yVt29J2DCIVvr7GfeGxMkEy81ZjoGGRn
	 HCxYc5ohBVRjPbenWfGlLeSHc92yMzKDNEn3Jj5t0jpFqFgZ+AzeaVOwG6/8EUa9brwTC
	 eBBWlHBPTm9A6Hh+2VCjIPMbPv1r/vrhap7IUyGt7Kqzlo8lvjIZduYLvIAlSnMabBF83
	 emBoe7wP1MLdkixHMR94uYq+Dnsb9nReCSYDEQ9eiAQ9t3l6ecDHYnVwvzAekc2EbEILx
	 sXYs7OHCC8RFSTnYCMkymktTL3Boh+JpEyuyTLQ7RmMdHzQsmXsasWc3yKGMlSyRAeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JSGxXhL/";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13842606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13842606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JSGxXhL/
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so154542c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861801; x=1797466601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
        b=JSGxXhL/zXlomTpKd7gTVTIka3ilVJ8v4FqHRBZ+WTcuzq568PGDEnAjFTfP3JQsri
         g2ykwLIu7XyJI8FUUrv8yzlQlL9yvNhZCupwwxANdSbXsV7EklTOQz2Eg/xl+y8P8kiF
         bUuvQ8M5xnGSrordnddGE5tHNXTtuH7NyY4yGM42l+7giTsfNrcyHfetoXq4gJs5eGOG
         iROev1cTiZrAamzVlYyYfc9ncAQveIU37czw4wEAaOE78L/serd/xHz3c6Tfkrv8UMzB
         iHkF139i3fP6K5bQ8qrbGwx4SCuJrl+X++qNbhm/t4Pv10Vy+LKlW2nJhPC5Uxnk/O4L
         uuHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861801; x=1797466601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VBAnN6+lbvZqBzlH4PmUInGxbxL8f9rFFKm82tU+9ig=;
        b=kL6r6DcVqrJrEY+P0lqz1XioFAgE/RaMQJqkLgLcW4sjvuTeuDDkMXh7HUCrbBnEeB
         QJIVnTUmgKHFTrbpQZL/9Q8HjsqGa+rXIxfBG1ZjEgDbZNeRrQTzTwdCU+j9m5smNh+4
         2KZXpTMkpley/vH8sfVx1KQS/2143HSlGqWi3oeYeE9aBuooEWaMllsrSML7v7ccx6SV
         x7DsME6Sj13P3uLNPziyfHL920iYcEN5ASIkz3gclR/8NXyFdPyMgLSB1SkraLBXWHfW
         MLGGdvmBZZ1dQZKGJtOFL4E2vKAdfcA/KZXi9bv6WVh6Ba/CJHL0Yac/GOXm9hCZ0544
         Gbig==
X-Forwarded-Encrypted: i=1; AL+hErHn5kpB7PEnOA2j1nvxwYFd9xbQk71nErGuxKYDoeA9omQTd7B1o2Ja6DEhsJU8r/coCNGT5JbdAxTrpm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvzYEy1CH57SAdrd6vk+uVyt/Zj5Z+18IAjYfDNGLgRgdplPwQ
	Q9wTARZ34Yep4QGivJKkc22Imcaz735nLBMkETzYOiMqUNr8UDOKxkVk
X-Gm-Gg: AZFdTZe+kePhsDhtOeJe2ViJfKV8zzwFfrL++Y2K4iCgAYEGzxdWVGgw5kPshrKzvry
	DO8FfNU/a9b5EQU5ofXjBAxRTM8rz0GtTAX0A5XUIDI5Yvb0BBFa8hXtuUhTT+0/dAIklScX4xk
	++WZK5milyuMbj0FGve7KZcsYLIgb+TlHwLmW55w+WooHACaD7PyHiz4nzQsPYxHrQRQE3pBTMJ
	HWdN8MGdGEW60fTj0IH2EYKogTamdpZaNYc4P0gjGqc+4tPKTTAQcWorU9Y7cg83Zof4a80tYco
	D0rhvvAtXSOQzn1vEXRLGUvzMDk+nlDTFpSlMxPD0pv8dVQ2EdDPYeAoqrjKY0Qtvrt5pbWMn2c
	RoV6ebj+jmoIgoccTWBR7kD0WHOeVZgnJdg+wRnb1IohrgdBEZ4sysMb07rNvnmc6yoEmvRcuab
	Sr7Yi1/mdZwDZD42IvSRFtG+MELyEXuFdiBlmh+LTszL6nZO+KySQ8Jh4VHdOQdboKjTpoGxWyL
	QL8qvLpe/iauZ419V5VufV1QXhVLlEcAUS5SzwqGo5OLpRDYc7DZ6Zv0PUEuzgxUncdVWLC/Wgk
	VizXWxM1zDI53MYjEtBrIAmExRlKrfzDJI5+CS+nk5+3Knc2XxA12umsdqnURmLVVCscCgdK9s7
	StQgBu4iNSsliZJyc98RTqbMyNJsxuKXYdcgFtzbRaHFldN/hNyM7bERPRI9ZkmQ6fD7QNI9+kb
	CKqjn3OmuSeVm2xjqBr9e4ZVE=
X-Received: by 2002:a05:7300:e9d4:20b0:378:1191:43ca with SMTP id 5a478bee46e88-389bc57608fmr4429475eec.18.1796861800963;
        Wed, 09 Dec 2026 16:16:40 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:40 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Kalle Valo <kvalo@kernel.org>,
	Stanislaw Gruszka <sgruszka@redhat.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH mt76-fixes v1 1/9] wifi: mt76: mt76x02: keep frames with a bad FCS away from the station
Date: Wed,  9 Dec 2026 16:16:11 -0800
Message-ID: <20261210001619.110708-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210001619.110708-1-rosenp@gmail.com>
References: <20261210001619.110708-1-rosenp@gmail.com>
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

Frames with a bad FCS are only received while a monitor interface asks
for them (FIF_FCSFAIL). mt76x02_mac_process_rx() flags them with
RX_FLAG_FAILED_FCS_CRC, but it still assigns them to the station of
their WCID and marks them for block ack reordering. mt76 reorders them
before mac80211 sees the flag, so a sequence number from a corrupted
frame moves the reorder window and makes the good frames after it look
old.

Don't look up the station for frames with a bad FCS, and don't mark
frames without a station for reordering.

On an MT7612U AP at 5 GHz with an Intel AC 3168 client, adding a monitor
interface with "flags fcsfail" made the AP lose 3.3% of the pings from
the client (about 30% at 2.4 GHz with a b43 client). With this, no pings
are lost. With a b43 client sending 40 Mbit/s of UDP at 2.4 GHz, 0.7 to
3.3% of the UDP packets were lost, and none with this, while the monitor
still received about 3000 frames with the bad-FCS flag in every run.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Fixes: 7bc04215a66b ("mt76: add driver code for MT76x2e")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 .../net/wireless/mediatek/mt76/mt76x02_mac.c    | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
index 158aa356b710..2a9b51c8e251 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x02_mac.c
@@ -809,9 +809,17 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 		status->flag |= RX_FLAG_IV_STRIPPED;
 	}
 
-	wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
-	sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
-	status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	/*
+	 * Frames with a bad FCS only come in with FIF_FCSFAIL, for monitor
+	 * interfaces. Keep them away from the station and its block ack
+	 * reordering: a sequence number from a corrupted frame moves the
+	 * reorder window and makes the good frames after it look old.
+	 */
+	if (!(rxinfo & MT_RXINFO_CRCERR)) {
+		wcid = FIELD_GET(MT_RXWI_CTL_WCID, ctl);
+		sta = mt76x02_rx_get_sta(&dev->mt76, wcid);
+		status->wcid = mt76x02_rx_get_sta_wcid(sta, unicast);
+	}
 
 	len = FIELD_GET(MT_RXWI_CTL_MPDU_LEN, ctl);
 	pn_len = FIELD_GET(MT_RXINFO_PN_LEN, rxinfo);
@@ -847,7 +855,8 @@ int mt76x02_mac_process_rx(struct mt76x02_dev *dev, struct sk_buff *skb,
 
 	mt76x02_remove_hdr_pad(skb, pad_len);
 
-	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL))
+	if ((rxinfo & MT_RXINFO_BA) && !(rxinfo & MT_RXINFO_NULL) &&
+	    status->wcid)
 		status->aggr = true;
 
 	if (rxinfo & MT_RXINFO_AMPDU) {
-- 
2.56.1

