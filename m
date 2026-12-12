Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051344;
	b=o+8wqncV5qF7UnUYC4P438zTNiaon7CR+8NLk85Uh6ihsQnBur2RKnwi8Er4hP599VDl
	 6Mz5V7rYCVi2ditcBKPkNMCjexvW3WcESM70Niy8mn+1PpYwP/yiX2Yqt0GVrSqmhJ7qD
	 pJmJhR5dCzx7VF48JSHDsupkedK4fS9+9AGwG0NbPmX84cfRFi3OPj6Cs1lhu0AF7Hb/p
	 1y5kru75S4QD3+4hDJWiSOTvAdLJxFU0ycBnTWEXyv042iWwVEmce4EYkmSd7aWCS8AhL
	 K6aTSFDkxmh4DMkggPU3Q6LXgwipVA75bo+h9cKpU6wD3vzHt9/Ey380WPqu7+BK3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
	b=TEVw/kfaKu9+/+spY8qItd60k2nmYhY8juOoRomf34WCU4VhG8J94zhOeBsEDbrNzjmM
	 HmSFST43Ynqf6VeFroyi1GMBlWadARTQw7LUUJvr7CSq4a0JFVcOGzlpuh1mMVbco8IK5
	 77hkP6zHx+iQC5zUFvhES4kwTnQ60MD0b92QgIIlpA2/dEu6sn+G0WT9GJ1Lr18kTO5lH
	 LjBOkv8LndzE52IsKUGLtRzqHK7FL64e08fm9N0JFNVMAX6vm3gJWTsiPZpjVLyI8PrPV
	 crBVW4MZaIBgjy0FOj31JoOpAbuQmr69ZEqOt5Z8/Opc0qjLl0snqHUefzRrHlB3mPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nu54F3qh;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6540A606A6AC
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6540A606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nu54F3qh
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04bea9a93so14370175ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797051344; x=1797656144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=Nu54F3qhYNlnUgZRB1OR08UqNpSxwU9AB+yvWcU0HBtbbQhuVla8RerNgtbtZm3SPs
         noUSlXC9fkioBE/H7f9upSxsZg4iUOdPaI1m/qn18OflR97Sfeuk48drfHBLJ4t+Ph0V
         GuxJFWVxF720dF5HQJSdei+Z2uOUHtJy2OVIN67Ht52gLNlhr2XV7Wrq+5bRhEihlYCU
         eWs2Bwqgkt51EI6p3FLNcEiQZlOGMCkrS0s9d02ZiIPVc0EIOzaueb1aEYp4nPFuHnvf
         2l+FRMYgUs9IENU/o6ph1RBMu+03QjNxu68/eZEC/ns0n+AHmI9tgPOcTREBHShzOg26
         NPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797051344; x=1797656144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1/c++dTDoVM/upvX6DXYJu3VxDkZDSvHiXPKEG+1ikg=;
        b=kf+/0waSusWAr39wI7v1+fWLhX6F1IeWlAakqQsBtO14y6gaKavuExKKQsDNCCoav7
         yk75MkTz+WXPaNAafq9nlDAjs2sGbXuOmeaxndbquVgmu6hgyL0ohdj0VcM7W/LnSzdm
         IOUwJnjkkymIM+xTGTupXihTze2Wtk8de9eONVFA+Yk4LkEY1AHhWbGmRYBBwkf6qDvj
         +aGWAn6AxWBfX3c82iVGeI6AGDoTawkjpLkqECw4u9lj4Y+KAZNHBUBt/lbikL7Q1Lb0
         8MTWx90D3lXpSoHSIz2TreFHmFdoMdalvqBTHddkVzK8P6cb9zWjds1w9YZoN9qATy/4
         RSbg==
X-Forwarded-Encrypted: i=1; AL+hErE+Xzlk9RB7oDWPIaSF4YlwoHblCikisqs4aSWnxwMP18QbsT0XHsuNfvWio/MB+giMDprzsEjbQy2oVYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWHJq8sMNwgzePq1E0lX1Dhl3D69KXMRhlSzInF3E7jA23ba+b
	5/DKzO36CpJ3iF6UF++pMBhFzVjj7nny9ij6DZNFKJU7r5NmTonZYWcp
X-Gm-Gg: AZFdTZe+pM/j+nVjneikif9wtbndhpOK1fIgjLbdi5zZbdXqhNMkv6pf6b+/6OjXT5Y
	6KM9UMaPrn9Hzd5LFw+PADC5ZSaxrpCrdFO9+QRl+k00Fiq6Kq6HTz1VZlkZmz74hPNSel0mjIE
	nPvUb/s9IZ+IZIna5s4ePqRZQOHfbSScyHyoDSmv+jwJCS4wx/c2LEGr5Q2l5Lb1rQ1ys/FXn8O
	oiXxNrzKSCvtrxSTrZA2ZAQ/i6n2mvjbKuUiQ+Q9UC9bP5gqV7ZKnbCj9S82MRc+MM31IgLxMDP
	KQcBgqjWXZf0M39yIynpZzr8JGHQsN+bOxXzrY2xM6j8pZORX7ta8dn8Lo9tiUKGiWxyfSqvXdF
	R4TnWve4/KlpTzvBRHSJ80yTlCTME298KWHONLh7SwL7bNprp24xFSdRX9HBBxbdYKafKC6Fz/E
	aYgZE6CX7v5qPirqyuc1Q/0Kw9U6onWhiT2pA4apgP0S1Jbz+raECK9KgW/qodT3GKq6oHL9rbo
	dIBQi13LIEevg7c77LwYAfyovfXV44HpxEtMvVypgeoL486vuDcQXB+gGSIDNgecfarWsltDii6
	wsVasW9BciytJNazBMS+iDmyteKp9Kv+FqOV+ng1HQ1Bswe3fR4Fr16JrFzHgmxEPahwWr+4qzg
	0brYn2Lk3dVZYfrzwl/IcnrFU2gyxmgGWTzl2wlG/GZYpkxbykXM4w1bTwNn1uDeaLBVzUZCubF
	oYUaOrO8gw6GIxj0aBxc8TRq1CU2QRPTXl5CUHe6XnMy9xHTG44inAQRtzfW8=
X-Received: by 2002:a17:903:18e:b0:2ea:e084:332a with SMTP id d9443c01a7336-2f47ba0da36mr47894035ad.56.1797051343812;
        Fri, 11 Dec 2026 20:55:43 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a364dsm31399105ad.49.2026.12.11.20.55.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:55:43 -0800 (PST)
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
Subject: [PATCH mt76-fixes v3 06/10] wifi: mt76: mt76x2u: don't wait for TX pages when draining RX in mac_stop
Date: Fri, 11 Dec 2026 20:55:23 -0800
Message-ID: <20261212045527.1437149-7-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212045527.1437149-1-rosenp@gmail.com>
References: <20261212045527.1437149-1-rosenp@gmail.com>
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

