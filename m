Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861809;
	b=yJIIpG8R3sY/BMsYbl9nj5t/j2/+CJVGvUQE6bWjs3yt5WKa4VOXssMbP/spHSl67VoM
	 +H7cUV2LshU4m7gpaiBkzgOLe8K4p9gXSf+uZRHDpAsyG43Jvop7Ntb5WvpyblkDGXQ3D
	 P42Nwpq/AlXeaztzfC1CP9rUIq99HkW1oLRTAkg13cyQWCO9GXjpg3XQW53zcq9Q1g9Gn
	 XU39vWzht1f74+6OFYZ0WtB+S7oa4V5/eO8sYkFWaUBg49M7DtaJvLcVMotd+CmgPsABE
	 4Vp2NxMvfNpVFGZZxQJHEBmoyzxLYrapV9xdI6xaU0kh/cLfOjdsePyU5EvxtU3on7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
	b=PogM5PO4/XoHSbJswHEilM/0Z6XPZ6kdD08W0lF8LSbb+au3qRL7lVbgAaaKCcxylOMG
	 k5g1b4llTfWhR3e4PIt92wFWSc1ueni+g8yH3hhqoXr6g0R0ETyN9yZ3Hs4HukGJVZvS5
	 QVO8WpwqXYJ55ePundXisc2Rl9aMmUYR90p5pnJkJP5S5z3b1ayeP+YgsRpWATwloz4gS
	 5toq55yfAwdJDAZvDeDVRH7XHseg5Fx+9OPAwWwHGIOi+VrT08OJpTpkQWVF355ti8bLJ
	 K+6LAUEQJcspV0Gwt5dSP9Q/bqb/oLS9zvDl0AdDEh8FOSqCfLtxw9fEpad73bd7DjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCYm6pqq;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC9AA606A6AA
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC9AA606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCYm6pqq
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-170135e43c7so2726870c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 16:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861808; x=1797466608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=iCYm6pqqL7y5lTlne9gXuRVqxY4KnZR1NI9oGiSVyIZ9Jm+pA0u5hquMN0pD/K8zLH
         +gtwojVllx78wRAVxAwCmKP1m3EgvdhuP4TD45ZDwsnqbheIMTBKD6bkXZl1Z2JsQuBD
         p23WQb4x/GVyjpQJfQqjyc73DHilEBITNVW3lbKyMtYf71XJaOVyIXc5dNHFrBgUbs5m
         5kH3YvSbn99eVVgKP0jdb0TQ6BrUk51DU90neCOt0EuAwdAFoHNY00WXSB9w5Z6D4F75
         DmJLTkW8MeSNQDS+c3M7ddpwdhx+z3XH1qv9h00YREWUqIFbYVk5X+s86mwhZLtszFb9
         /3yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861808; x=1797466608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=1V0etPQ/ggpzNQ+RYru6tWe+K5SClBi+GmuAScNIBuhMXle3zJVZ2EdkMpt3G0TU/f
         34d8jQdgcuOvoQOaQaTuJpRF7ZuD4Gp8EguzpkXany6kqqFXL9pvz2PCelahj70GJgNU
         OHwijYrEJ+y51wQLtZ+3wsDhOPKZrrXdyK6j19cepLCD8ivo6EZLx40RPsQq3DAaGQNW
         gOrnjfnRdsEFxmUTqWutxRvlYRUefjwQ5kNX4nwWvfZQwIDAQVQICiFKs1vvqbgTdIqq
         rcwAG/VQtF8+pu8zHnNXnuP9jAuSYnsSgMRmx8sXMBxV23jXXEu/ki4QDYL965zv8Sba
         wlQg==
X-Forwarded-Encrypted: i=1; AL+hErE+xTAZhyw5fo82qGXnBcrjBSb9s+pr5NgHH/PXdGvKR3hRW/v/v/UuhFOdSGQwBR1077jb7/xTINHStOw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Wmp1mhh37DH5FLptlw+3+5pu/jMRKa//gVBdj33Wy+U24V2q2
	8jhBKJYIIcXCD7cNDN85cajSuBbv8SNKr5RTtJ9hf3cTtzkKYZ0uJHzYGUnOgw==
X-Gm-Gg: AZFdTZeaylPXoau14fh918OK5lTlNqm2FfT7DM6xGkCeVqCX2FJFCF08GZNUIdF3/3U
	j6Y9mvAxoNtquo2gxJ7xfHU6X9KSeLJ7Vqhen6eCRXIsIR5QR6NejShP2Q5tFzDx2Vrh4rS5Jdw
	0qtt8NU6mdDlBVp5XkdWyE3dcVrJI9tdIQ59UOZRSuzPpLmQRAIwbkL5JbS7s2fcIHYVJC+q7S7
	ji32c3/YU0jb0IL3EEMYB5uZf9CWNA/IBYgr+6PSJz/8bQURB5r7v5AiwrS8+sZ+otnHHTX2UmO
	zPumn+VMiizsqPLOMXKLdn7ngIHEH94J2GDSMiTQEd38yJbpVkw3BMaV78Pn2WlF7Je0nvy2ORr
	J56B/d7tcNlWlGtQxIeqbKDbrdhsm6vrn94FP+GIcxQ7OlVirLRYi6j1Ml4BiJyJD/lkM9/XzgT
	pYyXQW0XBhVPpkTXLuTx0aghQRfzmfy0CJ7Yjd5TGz+YXucXjktmW8CjV2Sl9e5ip8KQagZpNTC
	Z39Fl6WqyWDwjxBWxCKvrZJ/DYB7StMrZz7C+mdXjFTzWDU2j/YZcIvWhXCqbDRKP3BrhKS7a1v
	Pdj6py9ywc4hnhaxa1PtctNRj5dr3ToYW7XuAZj/Y2CPwJRbGcYeTuiOJnajH/ke0Zotjt9XlkP
	u80L8BN8ou2chKcTIPFKHDFnCko29tKj14ugPXKLyvzyfPW6KRkBcnQn/LbFUHN2+tgGDmmLVrg
	p1zw==
X-Received: by 2002:a05:701a:cc90:10b0:196:e254:db24 with SMTP id a92af1059eb24-1b5fe85bdfcmr3607547c88.21.1796861807880;
        Wed, 09 Dec 2026 16:16:47 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6b262sm11117161eec.14.2026.12.09.16.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:16:47 -0800 (PST)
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
Subject: [PATCH mt76-fixes v1 6/9] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Wed,  9 Dec 2026 16:16:16 -0800
Message-ID: <20261210001619.110708-7-rosenp@gmail.com>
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

mt76x2u_mac_stop() disables TX and RX and then waits for the RX page
counts to clear, reading 0x0430, 0x0a30 and 0x0a34 every 50 ms for up to
200 rounds. It checks every bit of 0x0a30 and 0x0a34, but the TX page
counts checked just above live there too (0x0a30 bits 7:0, 0x0a34 bits
31:24 and 15:8, as in the vendor driver). TX is already disabled at this
point, so TX pages still queued never drain, and the loop then always
runs to its limit: 10 seconds with the MAC stopped. A reporter's
MT7612U read 0x0a30 = 0x37 throughout, and stalled for about 14 seconds
after every off-channel scan, as the channel calibration that follows a
scan calls mt76x2u_mac_stop().

Leave the TX counts out of the RX check. Also poll every 1-2 ms instead
of every 50 ms: the loop still needs 11 clean reads before it gives up
waiting, which took at least 550 ms even when nothing was queued, and
the limit drops to well under a second if a count never clears.

On an MT7612U whose counts clear, mt76x2u_mac_stop() now takes 250-290
ms instead of 715 ms. That card never left TX pages behind, so the
masking was not tested against a stuck count.

Fixes: ee676cd5017c ("mt76: add driver code for MT76x2u based devices")
Link: https://github.com/openwrt/mt76/issues/1144
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
index d0cb511ac6a2..740af3a1a834 100644
--- a/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
+++ b/drivers/net/wireless/mediatek/mt76/mt76x2/usb_mac.c
@@ -147,14 +147,16 @@ int mt76x2u_mac_stop(struct mt76x02_dev *dev)
 		mt76_clear(dev, MT_BBP(CORE, 4), BIT(0));
 	}
 
-	/* page count on RxQ */
+	/* page count on RxQ, without the TxQ counts checked above: TX is
+	 * disabled by now, so TX pages left in the queue never drain.
+	 */
 	for (i = 0; i < 200; i++) {
 		if (!(mt76_rr(dev, 0x0430) & 0x00ff0000) &&
-		    !(mt76_rr(dev, 0x0a30) & 0xffffffff) &&
-		    !(mt76_rr(dev, 0x0a34) & 0xffffffff) &&
+		    !(mt76_rr(dev, 0x0a30) & 0xffffff00) &&
+		    !(mt76_rr(dev, 0x0a34) & 0x00ff00ff) &&
 		    ++count > 10)
 			break;
-		msleep(50);
+		usleep_range(1000, 2000);
 	}
 
 	if (!mt76_poll(dev, MT_MAC_STATUS, MT_MAC_STATUS_RX, 0, 2000))
-- 
2.56.1

