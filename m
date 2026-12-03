Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258921;
	b=bJ4u2b4lnyVFIjqiyAcpHcJTLI5X+fOf7xpB4P6jiTuby1c+kE/aqYOaFZ3BrNwShwnS
	 1lSsCqaoAO5xzZo2UEezNT2w7Qrt1x5AyKDpYsDVKPwIjuZFg2hbVJXCVjJefMpnOCJy+
	 ZIv4EGIlbCRsldWi7IlaPSzcV5vmI35ZwgjGAuEWBcfiOEVZTAE/OmBLcm6rx+UsGTEe0
	 Ux7E807pFlV08jR0qjWKEZdARrz2XJs3S5qT/lcdHIdy0wIzeCTnorLF0g0inGygC+nAY
	 vH4Mv7kBAyb+2H+5otiMxSVOd8X/MrghjQNRQqoJ7/zoRAU/5oqVhk4u2Yi0cPlqezg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258921;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=KrMVbK0MUdXTZcdUxGKhHHWYruTMwkz71K88+BgoKfk=;
	b=kp0RUmgc3oiSyqMDe9UTIMU5TQ3dOmZXM2IulR2EffvE+HrDurnmh3jIFW7CTS5uT4sJ
	 Ech+iwMfayt3sV6zGpR36Dz/LD7tecZ8unKnsCVWDKBiqFroYiclr4W0NdlkpPusmJKQu
	 2LRyhXUPs5/qgrGY6t0+BD1G2HbeuVeewfREqOHk+eIa+2lXchjaLXFsroW5YTcyqZ+iW
	 xlGYNpXZhoyjLNkKTBoQtkFRijD5pZXHvsuNrHHWBcGTeZyjqhvn4olWmateY64oFx0NK
	 Z19RMsJ/ulQ5HXH42oC5MVMZnuvk3dcMh5ABYjlrKUeeYvefKy8G6GyyxSYoWcwi0AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6D9606A330
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA6D9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b59e19b33bso2184384c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:48:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258919; x=1796863719;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KrMVbK0MUdXTZcdUxGKhHHWYruTMwkz71K88+BgoKfk=;
        b=nrva9hDiOO1Ix4QRtl5L7yA9h+h3jZQdhiqj/FNe2rc/N9pp5WcEL6crgjSkYybot0
         zP2fU3EBcxzevLEV4NgHGBeVcsuXOhud1W9KZ9EnP79c9YiQSWM2ao6PIHhdZ1u1wv2M
         /suXcCF2Ofct56q7BP2n9JFjJ31s6oie9X+UgSwDWV6ydbwUTEwPSbT/Ot/TD+SI0ovr
         2Vq3RCOZ+Lzd2Xf5jDMCC20EmEn09IPmfbZNjKRC48WXuAcyWJ8PtJqGOw6wjwBjswyc
         Rrd4TGWJOWyDmX174WyyIwls9vi30Dx6nSNfovcuPlgygBFmv0fUH0CZZpFOux3Wuk2J
         ZWJQ==
X-Forwarded-Encrypted: i=1; AL+hErHt5eN3U4N3Swi8VwIzeNpQs4zxnZrqgcj2C9y9neySVumlZTuRh6leHkkL/xj335DocOGbn5eu738eygA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+qInhI7SfIXoxymHMm1zn0HBAG6+4457FqWeU7cpYYyTOM2+e3
	iX/IbumAJpEL2TNKNTJcajBMaWGM3dce8IwV/Hueh1k9WAXoUs4J9Pr5Mhz6fCFL
X-Gm-Gg: AZFdTZckHj6WyJDIi4LTDpX811hXnnYw0waxDP3smSTODG88BIXOt+69StAJr5AG8EV
	18Q8mDgFCUyhK0llGe5hmOSN1mQs9NrXffr31wpME3NozUh2y8Yhpq//MQPoRn+TXciekip8DDu
	4vdRTnFgUf1m39hP/2q19lLOpywB0gi90YD4wubp7Qfi4ehSxAJf/mssFG3A3ldw3NpBOqkOtC/
	fInll56NG3NUgnUvi9EScmvQRrAgC0QplHpAto1++y38DGxa3F/ZBWcm5go8gNq10OJA4izKOOK
	m0mTE6hoKo/4K+cDYXcZGadWDWGhs1LLBhHe0x9yIlQsV6WFeCftZW9GkLvGNwklRsbehf+WPUr
	IaevRLLjFQDKerJyOD9d8iDpN3qh+7Fu50g+NMYsaNAJoYvuGmgn4qPwLjErQ9g3odR9mx0E+ew
	TAsBiAi6U0E0y6EuU/FYi16SAZcyjN7T8CGqSv6UoPIiEJgEVGdnzI0eLoAAJCQXoZBC5rtqCAp
	7EbNckQMQKBU0plGVhQHhlgtJJ24pIa2V2phEERs/6mdXmtDda6W+GIq7O0kF30mVqt0NdYkuJx
	+vWAjkkPmJZEP69+IJBTfYk+3CqiX8/iw+nJS6gd4HAACXV5fSDCk8O4J+5Ku8Eq8/3FrLI=
X-Received: by 2002:a05:7022:b056:20b0:160:a80f:3ed2 with SMTP id a92af1059eb24-1b5568652e2mr43037094c88.10.1796258918610;
        Wed, 02 Dec 2026 16:48:38 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2602:feda:f390:d9f:513b:a385:56d0:4afb])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm95288870c88.1.2026.12.02.16.48.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:38 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To:
 Greg KH <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oneukum@suse.com>, oliver@neukum.org,
 Hans de Goede <hansg@kernel.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/3] usb: core: Fix three use-after-free windows in the USB
 anchor protocol
Date: Thu, 03 Dec 2026 08:48:35 +0800
Message-ID: <179625891568.5518.7782041808979544421@kylinos.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

This series closes three use-after-free windows in the USB anchor
teardown and URB giveback protocol:

1. Serialize usb_anchor_check_wakeup() and usb_anchor_resume_wakeups()
   under anchor->lock so a waiter cannot observe the anchor unused and
   free it while a giveback still touches anchor->wait.
2. Atomically re-check urb->anchor, increment anchor->suspend_wakeups,
   and unanchor the URB under anchor->lock during URB giveback via
   usb_unanchor_urb_and_suspend_wakeups().
3. Protect lockless urb->anchor readers with contention-gated RCU and
   replace busy-waiting in kill/poison/scuttle drains with wait_event().

Changes since v3:
- Use guard(spinlock_irqsave), scoped_guard(), and guard(rcu)() in
  drivers/usb/core/urb.c.
- Annotate __usb_anchor_check_wakeup(), __usb_anchor_prepare_rcu_gp(),
  and __usb_unanchor_urb() with __must_hold(&anchor->lock) and
  lockdep_assert_held(&anchor->lock).
- Shorten comments and rewrite all commit messages concisely per review.

v3: https://lore.kernel.org/r/179578612505.44635.14553263875690325600@kylinos=
.cn
v3 review: https://lore.kernel.org/all/2026112752-comic-stream-65a3@gregkh/

Hongyu Xie (3):
  usb: core: Fix use-after-free in anchor wakeup protocol
  usb: core: Close anchor capture-to-increment race in URB giveback
  usb: core: Close residual anchor read-to-lock window with RCU

 Documentation/driver-api/usb/anchors.rst |  14 +-
 drivers/usb/core/hcd.c                   |   5 +-
 drivers/usb/core/urb.c                   | 305 +++++++++++++++++++----
 drivers/usb/core/usb.h                   |   1 +
 include/linux/usb.h                      |   8 +-
 5 files changed, 276 insertions(+), 57 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
--=20
2.32.0

