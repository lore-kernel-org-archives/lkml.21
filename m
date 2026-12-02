Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235172;
	b=taI8X/TTlz0wWFjx5LoJZ63HEeDrs61ybkZQnSm+02zXostfkLpE3EkGf7UIs6NWkD57
	 GIYwNecI7jJwu5Iowv2ORkmG1QIjxXRi3MZLNHHary+047d4pIoOjJHiIJKQvBXJDBtyb
	 Q6fM4rym6nDQsHEDodsmaP0VqDYzpLsnmUVB1a9F7kZt3r87+ieLMv/h6xthQ5TbKg/nQ
	 b1fbe6qGom+UnPk+A6gkU9tPFPOosCBvfnmCIoFsrYuZ+q7bZ9TvlPahX9EcF8MGZFKvJ
	 7DYo4Yr7ttmRhaCm36YTaMojn3TnBdZiVXExnjsC4bpP5iMvFERnaEdFjbY6w82t5/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
	b=Xh0Y9Kqt1wkBgBYSiKifspDaT2COAbLEnddUbdE1Cd8+mrY4oJKX8N4nC1soup2PiwsH
	 3ovymSbcDJdO0w3YpHbcOj2pB5k4/4CtK/jLvvVoASJD85Jv5hATFoyODFBQOaBzMR8rZ
	 YrxASY/qo0GNSFzjv1gVxhPIUPXEe/ca/OrV8TA9XMWcYY9degbgYyaoAjEj97s6N6MBR
	 kbYbD7Wflrxnfrhad1LjJkNfBlcKXKqSRqFJr6ExatEhVBXpJzo6OgH32kle34AASz9Ir
	 fyv60p579fvKIWk23JOpehrAcEF63scbCXz7r+FkApradDJn1esY4G6ZAIfnCmUPinw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymioqZxY;
	arc=none smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F26606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:12:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F26606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymioqZxY
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c31cdbeec9so6353279e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:12:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235170; x=1796839970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=ymioqZxYFhAW7M8kto5edSG7/lIwIIBhIDe+dMVkcqeq4jq4Bwuyrgrdhaz/5XvkZt
         2TbfRqNFe3aKv5NpXOWr6ASZc5A5U9WO4Xct+asVqZ3gkKopzmj/EsA6GWmABZDjNTGa
         3oLvP/iBIxpOLFxH9GF9icOI5gwsDVFBPmvm4UZbEhkEpXSwcvu0CUFsXsVx5qcN+PEN
         3SdL8Nh7sUiMhlXvB2tCqkasLKNpJoTPnnvwguCSCJRMobUc/Y/N0HB19BLajXaZrk1r
         KVAXYM7PGyWMdJSaoGtbGBc8VLz2Jm4w7sqopNxd30sXWNjCLNlGt5cI+fOhp5C6fwwm
         XEbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235170; x=1796839970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=wJmpi2sdPT6mITOgBCDnd5bW6RX6mRoV6OpJSmuwm0M2elNPygp98SpHVF0VRytvyy
         z/rGovvwbOO1yMn35c8txo62YqeQWsoBrsxmsjwjDwi9ekpswkHobg9v7fLbgCix7Xtk
         VpB39QepyT/Y4hsZBpOOGgLjj6Xyo7cSBMZgH/hwfDfTcSv2qrcPzKf5LTPmHbZWA8JA
         R5WGwRW2zxHn1Pted25Qmjmw1m6ykcstCw3nDhCQQlG6Bpdxo+fQvTxFkwz1Qsh6/egA
         i5LKH6WhS/inanE42ikrjulRgBmaO69de9hrH/wsbuPah8Qj841ZclUUAQrH2+0ohkBd
         TRvA==
X-Forwarded-Encrypted: i=1; AL+hErGctTd+gS2LcEFddpeOTcBYj02WpjsT7v4DVOv6EhLxrrE1AR58pg/+P0kh0Kt49sTPwBclZtHp+9mdsPs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ogXPabctMzdtDLFdygGqkhvfGmmtzhI4cOanQfez+uYoc6wu8
	rfNxkfmFNEm36ng8HMpoEJxGEZu67ArwrWSo6e30ow86EEamESUTWQQI
X-Gm-Gg: AZFdTZdlxKx1qoNt0BuJqm4tSTVRGydyq2cNKWQCFbiDl8OhxAlPPR3YYGRvnPWkW7X
	lI/COgUwJIXZiW/KnitWvUChstjERnaZTHvKMPgXhNRStceijGJcfrtEq7PZELP0iEL+qSpqxDn
	M7RCRjN78o2OymcAAqi22gnmSy85355zZnQxx9PnWh9KkNLIVItCer+BMkDOVR0DFrn475qrDRg
	MQXdlhqMUn1Wt81nRqMJQC0LI0rlEIf9wm5DyF0hqkqpHax/y7d+AQgC6vPezNCJrqI0N3Giu1T
	70t182vemCAGc+1Dt231P2ULZ6ZNqniPoTH2PdCJ3xmMSfh3kbtfsp6pZ5mV8wcdQuPx1J9pz2U
	csR03N38Riw1zdyJ8C8u5Xjfi2Jli91pXVxgGKpkrqLxGrXiaKsDPTG84PkaBu2DjmaQq94YOYu
	r+K5bG760HPLh76QiuL/0Fbv1rrpH9ZHIVJrYU0oK8gdYz9syzfqdpaM/hQa/R6vOy+zEVQ7W+Y
	jCl/zz6fd0dgeg+hiwSeKi9wm1qQrKJzHYB6zcbaKL6YtBqW9RaJdDVwZZV8rUGjkFAGG96ffrq
	RXtkcBX05Usj/Sx20PRpY6qa7fKif9A2Nc/bY3rGCuhR9ZOWjmZTT4iZADNJK21npA==
X-Received: by 2002:a05:6512:3042:b0:5bf:cfcc:5440 with SMTP id 2adb3069b0e04-5c1bc67eccdmr12709596e87.8.1796235169880;
        Wed, 02 Dec 2026 10:12:49 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36b51dcffsm850790e87.55.2026.12.02.10.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:49 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL 12
Date: Wed,  2 Dec 2026 21:10:12 +0300
Message-ID: <20261202181013.145045-2-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202181013.145045-1-voilthuman@gmail.com>
References: <20261202181013.145045-1-voilthuman@gmail.com>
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

The Solid State Logic SSL 12 (USB ID 31e9:0005) exposes three capture
altsettings on interface 2 (EP 0x81 IN, bInterval 1, 32-bit PCM), all
sharing the same UAC2 clock source that advertises sample rates up to
192 kHz:

  Altset 1: 16 channels, wMaxPacketSize 0x0400 (1x 1024 bytes)
  Altset 2: 12 channels, wMaxPacketSize 0x0400 (1x 1024 bytes)
  Altset 3: 10 channels, wMaxPacketSize 0x03e8 (1x 1000 bytes)

On a 125 us high-speed microframe, 176.4/192 kHz requires 22-25 frames
per microframe. At 4 bytes per sample, 16 channels need 1408-1600 bytes
and 12 channels need 1056-1200 bytes, exceeding wMaxPacketSize (1024 B)
and causing xHCI buffer overruns and stream failures when Altset 1 or 2
is opened above 96 kHz. Only Altset 3 (10 channels, up to 1000 bytes at
25 frames) fits 176.4/192 kHz. Playback (interface 1, Altset 1, EP 0x01
OUT, 8 channels, wMaxPacketSize 800 bytes) supports all rates up to
192 kHz.

Filter out sample rates above 96 kHz for capture Altsets 1 and 2 on SSL 12
using the existing skip_rate path, leaving Altset 3 and playback able to
use the full rate range up to 192 kHz.

Cc: stable@vger.kernel.org
Signed-off-by: Lee Volkov <voilthuman@gmail.com>
---
 sound/usb/format.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/sound/usb/format.c b/sound/usb/format.c
index e2219aeb9..51e60928f 100644
--- a/sound/usb/format.c
+++ b/sound/usb/format.c
@@ -309,6 +309,31 @@ static bool s1810c_valid_sample_rate(struct audioformat *fp,
 	return false;
 }
 
+/*
+ * Solid State Logic SSL 12 reports all sample rates (up to 192 kHz) for every
+ * capture altsetting, even though Altset 1 (16 ch, wMaxPacketSize 1024) and
+ * Altset 2 (12 ch, wMaxPacketSize 1024) exceed their 125 us microframe packet
+ * limit above 96 kHz. Only Altset 3 (10 ch, wMaxPacketSize 1000) fits
+ * 176.4/192 kHz. Playback (EP 0x01, 8 ch, wMaxPacketSize 800) supports all
+ * rates up to 192 kHz.
+ */
+static bool ssl12_valid_sample_rate(const struct audioformat *fp,
+				    unsigned int rate)
+{
+	if (fp->endpoint != (USB_DIR_IN | 1))
+		return true;
+
+	switch (fp->altsetting) {
+	case 1:
+	case 2:
+		return rate <= 96000;
+	case 3:
+		return true;
+	default:
+		return false;
+	}
+}
+
 /*
  * Focusrite devices use rate pairs: 44100/48000, 88200/96000, and
  * 176400/192000. Return true if rate is in the pair for max_rate.
@@ -470,6 +495,11 @@ static int parse_uac2_sample_rate_range(struct snd_usb_audio *chip,
 			    !focusrite_valid_sample_rate(chip, fp, rate))
 				goto skip_rate;
 
+			/* Filter out invalid rates on Solid State Logic SSL 12 */
+			if (chip->usb_id == USB_ID(0x31e9, 0x0005) &&
+			    !ssl12_valid_sample_rate(fp, rate))
+				goto skip_rate;
+
 			if (fp->rate_table)
 				fp->rate_table[nr_rates] = rate;
 			nr_rates++;
-- 
2.55.0

