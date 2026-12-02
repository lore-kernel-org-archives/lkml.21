Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235168;
	b=oCrij7mCnj3laN6Nxo6OMhQWG8Kq5UhMy/YaQbFmlhmkwCe6Pbm9zziTH3fKL05I/Uwy
	 XCCxn81nHlrvpySdgk6Ial87FRR/zPAN8qSfb3aXKrYLmbadAJ7W7zyQt3s+gbOQRMwJd
	 4f6AC1TOP+zWFHbeHbLJJbbKn3wa0sUbDdLNc5cJf1rMyduUinA/jC6QcbItAF9fcg70p
	 Y4CjlMkdHUtFhleoH7ydJxHmgZzUZe/0ImXq2dL0U7gNx9jv9RvCOZXUDwH7PFLCvIVMt
	 aeuzEunRurGqXazTUuPraBWmD/jrpxmu7lwNHDuai2mGMMfHfD9xvBNvLW5oj0hiQIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Of5oGCc9Ihl/fBFaHO/W0GgFaOnWieKAMYf2NitBGGo=;
	b=X0oCfiSjjrETaL3Hbol4hWtF0L/hHFDakDiAkNoxau5tiV2DaHActcEXg4MqDmDzBmUF
	 qYiZZsTufGb2NnR0jWiXelmRXdPlJDA2shjVrTmWXOAJw+Aw2J7RPomHcm4YjS3+94QW1
	 4/auiATfOToWE+BplS6T9sbT+sZJKj3gS9/McdUxdp98qkkt5BP0iPMlTW1axIb6OgOkN
	 rJ8h5BwPEN0axNUt4JfK0Ohw+vQdcrP8MBF8E/4kKUC/2NMjRsP9iCFVsxsV+9Iv5qEiE
	 TQdAib3ddqc//zqEag4K38KiuBHY2u8byHg1PadSXM/Jm1/Pm1CXo5jJLQ5Hyg5xdng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOy6X6d4;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD432606A33F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD432606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOy6X6d4
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0a520df2eso12732057e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235166; x=1796839966; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Of5oGCc9Ihl/fBFaHO/W0GgFaOnWieKAMYf2NitBGGo=;
        b=bOy6X6d4+fxArVHHu7BsD1nkAXGanpkUSs7mfmXmh131L4O/NwFTYPm+uXUGnp3ifD
         JnRtKzFXWFNGxo8+yORmU7osMhTPmILPdgTJ3C1+SJ0fcVL5NodAvLIrXZHtSqiFvFSR
         NhEUbc6YUPb43Q4m1MAh+LmCB+t9Q1i8lW6Ry2YLZ1BYfu5shx6Qm6It3tID5mKlxDkY
         tyy27sy402cVxuGfDXi8fHDrFn64/oiVuLxt/nAJ8NlmIrcHBTCyYQHSYgNC0lHvk9Lj
         45Bae8z9yowVQYAo+jnP9O4jrynpfgJYjmQXQCZMvq47jF76FBf1cyx0v7CdyXiR6FYb
         f9zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235166; x=1796839966;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Of5oGCc9Ihl/fBFaHO/W0GgFaOnWieKAMYf2NitBGGo=;
        b=vHYWuCwMP/fZYlEuemHHpckfT6XBIGfhWsCWbfLRzlQ9dguvxfGgPKgqMTwfmRtFj2
         LrZ/XZOFF43EbfWyZI1ghv9SMr7uQijorRvD7DsSdosWRHMsuTVPXZEkZrxM9qf8wj7Q
         KcYIqn1gaMwtBKRpIrRSaWpuec15ELxgC6dwLXsMluH9IUDhNjamBQT/jf6KL+CkLWq5
         qTOaflXWtagFMEEXV68Fevu2t+e4lYcDHNNi+U5wYTEXoISiO5UIOi6RUnsCvfAxatWV
         3b5G+ML4XM6nNO8uUVlqJo0M1e4qDe2DOVvQVGdjy9LeV0IuyEqHJLCzTA+loz9+UhrB
         RZFg==
X-Forwarded-Encrypted: i=1; AL+hErG/v+TZjUz9W8nJwtjgbF5GOa0u2KL+tR6AczwPW/AOG0Ce+Symfv6PU+jMDY/l4S25+dpLc1KSZwuNeoM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pQv+bBePLwSKlQjngKkVyJLLO97Elg+JRe9CWDX9EkHhCQ33u
	rAXrAcBl4RNF3+ImNJUXTPFqc1d2pMUJ3barIQQEuRYRs0FPv4QRHtag
X-Gm-Gg: AZFdTZe3jVAqz4y60BHioWWh2UkFaArIW0oy+7WCnBaIjzKGJLYhGhCk8Kc3/GJr/Mf
	9ZMUi9E+dDcUc0azfq3S/2RcMomhSqGSNrM+cwAYNq7tieCn8uMQcTS8QhrX81VOJZTYOFTS+7f
	g/d9fCA6985mqzRBrhtFfj2js4GIZYcoO3MFwRhlumhhxqXdRDToCSKHNsJtz04QsIxQtl3dkje
	QykeFfDgmThKtfzh7Ve8DwVHuQnsU83D8soiK1Ulhq7WYXDc30NxNH4WZV2lm/EZkBrIRCwyrpG
	EqMZs95ktGbRg2BE5Wb9IgaJUozq9MRl+1SzgKZ7a3jQVtBfg2HY5ZMVs64ltc8wxlZPAMHWIZ5
	wZJ7gE+JgPVV+gMUyO57meB4QzGPGSvZLcKLEh2W6UB5lm/JfS/pG57Tj1EO3WeY/T4bXoqH+S7
	Xs/mlJN+cjUfltGi6aiGIKd5JhLeWHbnutnvvbA3jh/SpTgJe6dqSJ18hNQEwgMdE/m0Dm4/0GV
	kQT3ZrqxvMC4YSjbOpq61OWCiO36CZRyDs8kVYRdY+flQcX4lM7H3Da3rUIzVs27/pzPpZZBl+J
	MIniT0HCaGLGrl8ImO0ircFTgl4eYnC+RdGBF9/F2G57YvBG3EaxmHy1fOP8LAA0bw==
X-Received: by 2002:a05:6512:1052:b0:5c1:5703:8b36 with SMTP id 2adb3069b0e04-5c1bc7168a8mr12208266e87.9.1796235165827;
        Wed, 02 Dec 2026 10:12:45 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36b51dcffsm850790e87.55.2026.12.02.10.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:45 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>
Subject: [PATCH 0/2] ALSA: usb-audio: Fix Solid State Logic SSL 12 192 kHz duplex
Date: Wed,  2 Dec 2026 21:10:11 +0300
Message-ID: <20261202181013.145045-1-voilthuman@gmail.com>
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

Lee Volkov (2):
  ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL
    12
  ALSA: usb-audio: Reuse active sync endpoint format for implicit
    feedback

 sound/usb/format.c   | 30 ++++++++++++++++++++++++++++++
 sound/usb/implicit.c | 24 +++++++++++++++++++++++-
 2 files changed, 53 insertions(+), 1 deletion(-)

-- 
2.55.0

