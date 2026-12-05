Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499211;
	b=1vEncEsnPVVaWvPAn7haRXQ2wMRWL1xD1H1ollbFmV7osefaMQkFQvL1HUi5kH4c59+U
	 nZGF7+xjR5EC9ycvshDG3nsnGcSqidtIpCFlwBe3VJqV0KX+ZO3YjVK8M/db8vPxm0BGE
	 /Gf8wk2gYwZ/qEdBjN/M87Wj556uEypTOb5bRABqYFi5X1/doOG+kIU0R2nVo66EWkxn0
	 /xzBV/Oltp2ifYmURtPv5+qQBmvCm6HhFF5VCv9uVD4ISrg7F3V/J9FtK5/qUaX1huC59
	 RdzUpIsQ+YLD5yi6CPaRidKHYSJpPkr/o2pNqhlqfa4LxKcGMwki/8PShpXkbSBog4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RLjlr2gj8O6O1Gw95uC6I1JKPhXNFql2Z4igcLCQT3A=;
	b=IcNfuxcmhQi/QRYfcMKaRxPRdbNRMhCClift5OZDzYltfR/hN3963EgocEVPV81aHoAq
	 fto/oCQ4fcWnUDs/YLQbfVKnA8tBUcJi8LkmNls5hRAfkvEnb2j6TuIwspjMd72gRClmK
	 1CPCvjPC/cR/hhYh29It54QigeQlc0cAetawJwi2wuDSb/6cPn/ADgwfrTN2qBMk+Jo9z
	 Rt1CxwevdHL+6b4RJL1Q5o8E66yveojwKK+LtpteXGS5Nc6ImiqHT1DO1YwIwM9sWwfxU
	 c5T21XaEUCy5ziG3NRc8DRbPXWuA2XEYdCEB6RKJVlTL2TAJgyJEJEFatyomS+y0roQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSeOLr9q;
	arc=none smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9012606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 19:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9012606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSeOLr9q
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3ae2fb3fe2fso18144631fa.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 11:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499209; x=1797104009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLjlr2gj8O6O1Gw95uC6I1JKPhXNFql2Z4igcLCQT3A=;
        b=DSeOLr9qzdXKnGSOrBRGRArpHXtSdK1tt+CJKfMV2paDm6QGfknX0v95ynY8m4duYG
         GeKv8xyYMjOshaqrhgaX5kkIg96dmov225kHqCIrVV88S01o57ZK8qeSgwMn+2Zj5aL3
         HQiRXpE4fZ8KhABoCRDXtros88Y4/biqbKxKGIS0BVWU6vGSAt47oRnLf0uf8dd/OxjG
         TealKwOJBGuDAr+PQLX03/ZaMk3GbCnwpmMTM+p77/Kcgu5Vhw3iHT9Vf1xaEiiK1zuz
         ufbV5e7i9rQVxUNGDx56cfOXyoN9xiWnr1kTx0qUvESrnuj9QrTd+aarg9NZXXVVg7Yg
         utIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499209; x=1797104009;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLjlr2gj8O6O1Gw95uC6I1JKPhXNFql2Z4igcLCQT3A=;
        b=kqhjcpN8tyR2P9XGE5qCg2wha1qslCcFQkBImsqy44c9imI6ttbXY1pLwlnKsIC8kj
         JGIo5kvS5ZP3IL2qSfq/3q58Sjvvfv6/ZapAkh2NuJz3Da3bW6s8tyfCRLM7AZ7UmBDm
         DRUrOFuA6c9CCnXtsz3LcIZ7GRA3MgMQ6GW8aV4QdEftvz62MVoFjoJ1UbQM1YChjZM8
         Qr7XTS1qm+ryVtPjekjXgaYvysj5dX+O79E1cQFzS9WT3dMcdR/hI0IPDHGEky9WggXA
         LR2dURcii3GcEaIlJO0NhpfbsFtwS6Xh5uWx3V3hxeOsWyjjHuFAeuyhOA1Z6ge6iupy
         dExA==
X-Forwarded-Encrypted: i=1; AL+hErGaYjUxcMdpTPtcLC1ZRdqiGH8txK64rVt/W5ZhoK9g4WNsWxLcumP38Hdv1jY2taE1xHJhaeMkC6DkglQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUHGM1TaRGVHAmKaZr7LvHL5x2G6KU0RNtmwlfh03edqSjNbuX
	v1s8+xAZnOld4jn7sFMNeGI2U2eW7yygeruhzQbEZ+OWmB8+YhRgz2tL
X-Gm-Gg: AZFdTZcA8JI1nBFqmE6Dj9ZKwSbXvu1Q8zqB0uxawztJIEOkNSYIwE7GpPoftke4v6a
	9Ob3qVjrAn2ota759oOMcm3ENC7NNnstpUMwczN6uONRYteiSX0PrKH9K9e0L0eCEKM65k2usgC
	7npidVoAM845fWR7K+mN0F1Cu2V12JY7tIJsvAWS8PGAQGMK+MsFtnq42W3emtVY2XC9Qo8/hCz
	jIr+qSFUo7Dn1QISutUSh3IgnWRMakaL8ojXmg1QKuo6fz7Gir+Q9YEPQxOcrOwPCGGVCdbTcRW
	CLX4dUpgCwVnd5awegt8WQy6QENmK5L3q8DT7+HWsnKBiue5XY4/hHoPTT8vbB25sBFyRDeehew
	tICSeUrKCN5cQX9W/VgS+pBiPnhcdWOgbCiDBtNZMNrlS1ESPxM3omoF3wd9qqHkYn9gZPt3B7E
	ltaqa9aAXvjtKKtkdELRXC8uDJLEHorG1up0w9oWL5hX06jHyJ5CBGARtSg2h0k1b/+J4/YjfN2
	5VUxruWlmR3QMz3Fs3F9QOc/9O1H+RdpRTNUP/NkcShlkM0UZkAVk72OHnmUuSghfpWq/Yy4C5N
	B0F0uCcY3+/jYDCijPaMn0IGVUs3SA+sFdjpzQVBwrLy+rE6MFG/YGg+7aSvEIRC9/rRU1YRqYe
	/WxrXBrpuRgY=
X-Received: by 2002:a05:651c:1b04:b0:3a6:660d:a83b with SMTP id 38308e7fff4ca-3b0040bceb3mr16784221fa.3.1796499208618;
        Sat, 05 Dec 2026 11:33:28 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0035cd9cfsm19865031fa.0.2026.12.05.11.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:33:27 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>
Subject: [PATCH v2 0/2] ALSA: usb-audio: Fix Solid State Logic SSL 12 192 kHz duplex
Date: Sat,  5 Dec 2026 22:29:26 +0300
Message-ID: <20261205192928.27775-1-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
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

This two-patch series fixes 176.4/192 kHz full-duplex operation with
implicit feedback on the Solid State Logic SSL 12 (USB ID 31e9:0005):

1. Filter out sample rates above 96 kHz for capture Altsets 1 (16 ch)
   and 2 (12 ch), whose 1024-byte wMaxPacketSize cannot fit 176.4/192 kHz
   microframes, leaving Altset 3 (10 ch, 1000 B) and playback (Altset 1,
   8 ch, 800 B) able to operate up to 192 kHz.
2. Reuse an already opened compatible cur_audiofmt on the shared sync
   endpoint in snd_usb_find_implicit_fb_sync_format() so starting
   playback while 10ch Altset 3 capture is open at 48/96/192 kHz keeps
   implicit feedback enabled instead of failing with -EINVAL.

Tested on SSL 12 (31e9:0005) on Linux 7.2.10 with direct ALSA duplex
(both stream open orders at 192 kHz (10ch) and 48/96 kHz (16ch), and
capture-first duplex at 48/96 kHz (10ch)) and PipeWire/WirePlumber
rate transitions (192000 <-> 48000 <-> 96000 Hz) with implicit feedback
active and no xHCI/USB errors.

Changes in v2:
- Patch 2: drop superfluous #include <linux/cleanup.h> (Takashi Iwai).
- Patch 2: pass subs->sync_endpoint (ref_ep) to
  snd_usb_find_implicit_fb_sync_format() and check
  (ep != ref_ep || ep->opened > 1) before reusing ep->cur_audiofmt so
  a repeated hw_params() call without hw_free() cannot pin a stale
  sync format (Sashiko AI review / Takashi Iwai).
- Patch 1: unchanged.

Lee Volkov (2):
  ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL
    12
  ALSA: usb-audio: Reuse active sync endpoint format for implicit
    feedback

 sound/usb/format.c   | 30 ++++++++++++++++++++++++++++++
 sound/usb/implicit.c | 25 ++++++++++++++++++++++++-
 sound/usb/implicit.h |  6 +++++-
 sound/usb/pcm.c      |  1 +
 4 files changed, 60 insertions(+), 2 deletions(-)

-- 
2.55.0

