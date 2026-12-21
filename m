Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839121;
	b=PQ1f75HMHexPy0mRurY1LYxCznRrrlSQf6jQQGfr1Au18K71LhXACeW/bXZ7CRY8ou0C
	 aWTQHn50QBXoLLH9v50U4rP3lMGdF1HaRxRmpz/wmggzVIR8gpzczW0+LvhHbJbFt7lQ/
	 20hTyM21Hq4go7OZOkfehreSb96W/y8VlJ+eS2TUu86KiQeRtLusN2tdJd9CgAIi1ZajE
	 k9hXB+1lAlec+vGF8s3VnCu/25SP8UNQ23fw1Uv2ofsETWf0k9/QMdmtemUHBeXkjbRhT
	 R0cJO+977Vp3JA+gOeP20Y6EsOze/QDSlXBUO9KKGvdmeL6MJhpShdzUo6L/mOh0slA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wkg9FIxKurWze1HQPutp6mMwmu3lLsoc1etyfVsTk/k=;
	b=JambXvcyfLc7xNiNS23T89pW4VsKZoZlQsqG87/8dZexsxjVDQnhI3KfhdyiC5KTQ1rH
	 B1tDE2Ks4MJkCbVTnN+O1hnkEwXsYi9hisCpQHHdwJu+FZJ/nX1r8wqIzN/JOhq3Slr+8
	 tqRbofId01qWtJNvRrWaWWiOzhm6SfNDSh9qmt+ALOPNqac/W+uRnxsY4t7TkoHJ9jQuG
	 UuvWtQMYQdBxcDWlDxZtHlGgzrSwso/kRG5PrPVAyFUK9Gs4A3QXG9vMxx3fflrmyrbCp
	 KEiUR5FPXzjyFgmJemgbnoKiQSV2XfbtEqu3li2J9n124DlMRWDthUyAzKAoJrwhyeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihoJb+ie;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FACF60A2608
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FACF60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ihoJb+ie
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso3405285e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 23:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797839119; x=1798443919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wkg9FIxKurWze1HQPutp6mMwmu3lLsoc1etyfVsTk/k=;
        b=ihoJb+ieQx1Oc+lvermQVFF6PEm1ffGck9iUc/+IkFuPC8ywVBYD3osvBTjslhMojE
         4yBeLk+SwAt8oVwp1WNTKE9uQXq9kYVHmJYRff1r2wXezaGihCrE2b1KpLMQPqDn5XJB
         YrgbNkFfJQDQoCnUAzL7MJyk5wJ3HvyvHJh5LJoqjpR7ZHF87THqIL7LiCgU/GhWamps
         cvPbpIFHTPeRCIJ9yPS0UxDrL+4HvqUkUGAEtZN1cW0724ceVk+jAeC5t00lG17sZzMr
         T9ZIBlnM3ymI5m/N7cwDJd/Dgfkwf2dCTL96spqytqYLK/z1fwTicNMiAZRwSdgK13oX
         3rVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839119; x=1798443919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wkg9FIxKurWze1HQPutp6mMwmu3lLsoc1etyfVsTk/k=;
        b=Rw4eVAumc+Qg9kTHDcS1uSGJyzIdRG4nUQvr2fmdnGctGnu4MLbM6/WZYYEHGon+/3
         gQamUBhx3xmCtudRnmELatgDMPttehPT5EyZapYI47Zm9P12e11eQkKHZBRTcCD3RsoR
         jl9pkb2ubdfQ/sC9ggC2PHpHXjyKqCYhtm3QxtG3MpQc4vPIU4eM+27cT7yJOdID+ZiR
         iw3voNEYjAJGISvMN5DRLonD6nUbBSjLxdtolO5zpMLQskJPj0AYFCo2VGTnoSuRAMyW
         72VUe8ANJrcQJJrcxDujf4oczKJ44Mvfx+P3TJPB+ISiKg5VjZRw0RehwY7XvEGHUIa1
         8lWw==
X-Forwarded-Encrypted: i=1; AL+hErHTN/PQJaiBwux6SkOLJY4Wt3l2Q2suXrAzFszCendUO0KK8pmWH7hFAWLpCYxO0+cW2KsATIWzBzJtoMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb8LT9Ta+em+JdSwHJwXBZ3L9jwiTNM0yVHSGKUbcRBfrmICPw
	jYKMyVzH7uwI3jJLLZ91SilC7rLbh6rOOOHDaw79UxzXludsWB2mt/a5
X-Gm-Gg: AZFdTZflsi9+gN36h25HoxsT8xz+3DEDPKyC4/SxQ2rAbB4tdqS7PaPmXu4e7jK1E0M
	OzlDtx9vje/c3221zBoXG6UW6wUXtuK5SFUrl9ZPSsrI/Dsng/bOoIo/g1V9g2zEHNm51bDmwac
	pmJe9/xara0HRd1SWyGRixnxRBBGHjQchsn5OvCKxqSvVr8y3L/GIEUMLZhTtae4jIMZz6sjcd/
	Mq9nHpdkopGUPRFwqOS+/MPj/6izSj6nr07czphZWsIzekksjR6nwMEQlVgfbWAC2nHtGwoYa04
	uyykgqfWiy3d6IMP9H8p3xoJNEUM1OSf6rtp97mH2AOWv9duuL8/KtQSdFI5PgokckZFMwggwDH
	fdRj6LpulGXpfEAUz2x+uz9PP0zIOxWJRuWQgvkjCxP1CvX3IvyW1GdicFl0sMf8BrX9YLWRJIg
	SvOijax6TeoYxeEuQoGxXWX74s2jmi6XJD9HtQ1jZg8F/TYM4tj/mhqYRr2Q9PdCzTyjXdtSVGQ
	sdcERA2gRa/PQ1uElD4KWKMXbiBT7/0S/WfontjwD2Kw51D7T/YNo4YxcGAZZSKOQZzh6WuNM5X
	Cis7R538qeS93haTSt8p16UuKoCWCG4rjF2IDJFa3m+gV4z3JVyae7EuBqGeZyxxrU/IUumv5KE
	lgVoMLkwdh9yrX1ZZoPvEiuCUcxdeUSBq6fvwrQPM5PFKfsZhOTK+iXMD6sQThf/77jeJF92CTa
	OPbkRrRvCTGbVHa0i1GQs113/EG5lVzeqBHslU3DDrC7/zOgeYBwm1ga6vYIyv6fBbEl39GIjr+
	0bqELrJ0od7tFdeu6WS
X-Received: by 2002:a05:600c:21d1:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdb2540cd5mr67992575e9.2.1797839118998;
        Sun, 20 Dec 2026 23:45:18 -0800 (PST)
Received: from esteban.home ([2a01:e0a:acb:e8a0:85ee:7fb6:d37:aa58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm146264315e9.12.2026.12.20.23.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:45:18 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Brian Norris <briannorris@chromium.org>,
	Francesco Dolcini <francesco@dolcini.it>
Cc: Antoine Pichot <antoine.pichot@gmail.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian LUCAS <sebastian.lucas@actia.fr>,
	David Lin <yu-hao.lin@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: [PATCH wireless-next 5/6] wifi: mwifiex: finish the disconnect when the firmware does not answer
Date: Mon, 21 Dec 2026 16:45:08 +0900
Message-ID: <20261221074510.27297-6-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221074510.27297-1-antoine.pichot@gmail.com>
References: <20261221074510.27297-1-antoine.pichot@gmail.com>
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

When the wifi chip stops answering while the laptop is connected, the
driver resets it and the connection comes back, but the kernel prints a
warning with a call trace.

The driver starts the reset by disconnecting. With host MLME,
mwifiex_deauthenticate() first tells the firmware to stop forwarding
management frames, and returns if that command cannot be sent. By then
the driver has marked the firmware as failed or as being reset and
sends it no command. cfg80211 is thus never told of the disconnect, and
warns in _cfg80211_unregister_wdev() when the interface is removed with
a connection still open. This patch removes that early return, so the
function reaches the disconnect itself, which already reports to
cfg80211 when it fails.

Tested on a Surface Book 2 (PCIe 88W8897) by forcing firmware dumps
while connected: 8 of 12 made the driver reset the chip. Each of the 4
resets without this patch gave the warning, and none of the 4 with it.
Without this patch, the warning also appeared once in normal use, after
"Firmware wakeup failed".

Found, written and tested with an AI coding assistant (Claude Code with
Claude Opus 5.5 and Claude Fable 5.2) under my direction; I reviewed the
patch and the test results.

Fixes: 36995892c271 ("wifi: mwifiex: add host mlme for client mode")
Signed-off-by: Antoine Pichot <antoine.pichot@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/join.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/join.c b/drivers/net/wireless/marvell/mwifiex/join.c
index fb844e24f45e..5d49e275cd8d 100644
--- a/drivers/net/wireless/marvell/mwifiex/join.c
+++ b/drivers/net/wireless/marvell/mwifiex/join.c
@@ -1553,7 +1553,6 @@ int mwifiex_deauthenticate(struct mwifiex_private *priv, u8 *mac)
 				     &priv->mgmt_frame_mask, false)) {
 			mwifiex_dbg(priv->adapter, ERROR,
 				    "could not unregister mgmt frame rx\n");
-			return -1;
 		}
 	}
 
-- 
2.56.1

