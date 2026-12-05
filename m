Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499214;
	b=oZCyZbv1fvEbWtFcLaWI1XArifnDp+kASYjUOpbwlRqXPZnY2SBoCjkzlgAvED6mkFHk
	 SXbQdCCtgOjFyXTxulAv3mWeyFtAMSNr6/jNm5Z+IK8kClTMxitCIeBB31pVNcliWIFom
	 WVfQ1qOgTLvDZb2yVIyjuO2uja8o6q1Zn1gy+fxPa0j8VHwuGdDq3nQcv23ys1JbLIFw0
	 MfK5nTte6I10C2oLN3Q/KyjhEwJP6cOK6E62KBN9+LphL15ECTlPlsVATExGS0mtobsZD
	 cJVDXu1AzP+mscflcIR5ujWaVX7IQeB6oK7A3lQqRZod85ZzKQvtXEGJn2HBuEc2Zbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
	b=hWUYVDPs2VenCqDoQQ3gS54fNTdXRSOVc9wiHiNuEinb+ljZg2XUrILmouFsEb/5ti5S
	 21KWgSBpp2k+to2LJKJpc2GqtRab8wPlolOWpfmjnq0Fv16xeFrT1ijiNcMyF04DUUQiM
	 G3LBsrpjPWDwWaI6MHdb8x4s5gYVJiXFkcDBKb2U9wTGZFmbhFdfvU70W+iacSrl2vZg2
	 90BDs4NLzu8HsKJjp8rrqpTu5Z4TdrFzy7Ij6USZNdRkYDGqvzKwl1a02Km4j2hPqzMX5
	 TLoRNvlFkXB5ty3kRBzhvmI0M8/AUP8j9LzRpxqmJzNnRYi1GdkGO4AOZX1IxI4Qg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfNFhuOf;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2590C606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 19:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2590C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfNFhuOf
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c1a947b4adso1476656e87.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 11:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499212; x=1797104012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=XfNFhuOfCjps1K3ufpN3jlWcIIZ4bS96hy2/rzhdjFkp8indjUf805RLPoLl0iJT4W
         Z/6+gTZPk2iCq+fo0FFeEgf7Nq++1y5trdoYBwL+hbatNCWvBYN8CnDvcQyBQCfmc0y/
         96LO83JdiCIfKToD0wIC7lhNyHhXAqbktvBczGHFdk1uyi4Y1ZgkKz4SKbJqVzQY4Pc/
         nTRGS9vWfzvMDuhC3nYsjeJ/FWlMgCZOhQq7e545zdq2gPxCNEm0eMVvjfxj21hSNOf6
         FrRL/0RSXbaJof/dboL1su0w6RSqFZmELNawVH+dwZckF78pFi7F0a209MkI9d1jsgUx
         eOmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499212; x=1797104012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXXS5SXjPUr9RoLXjTkHtNQsSaTnQ9JLmSQc/BRecx0=;
        b=jYaFY43WttHKRGo5+x0U6X8BRFWP4h+iIfBZvBITX8w+eMxlg7n8iijumXJZBrFDfs
         9V0DgL8YLu+opqlSynu37+90XaW8frhytnIvCRsS3kiML5z58dxy6jyT8oKL3HzfF+OP
         K4M/pI445g2twzwBTkshkDP5Wa65g7EJOGVQKLpyeQE9wXsBf5JDtYxPc8NtP43tj4nv
         HmnlvpGnXtapndrtMWSEw8lcxaR3rv3gQKB9X4fH2lLu/iKIq+n7XEo4zzYQj8Nab4Xn
         lmO8NCel94s/hvxUX8MNRizagmSh80duiT/S+UTrFk4A3HiGX5Cy1equGvPZmUylU7eY
         H/WA==
X-Forwarded-Encrypted: i=1; AL+hErG7dnYbNqwUuKevW1EyKj3OiFpSworp1LzadPYbEp/a9uWtCDG+X9TwrDh8WilcplRne7yV3u4SHErw25Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVwiH9yvwZnnqsox/hFST01kTC+WhRkAku8WPsxMo8rvangOed
	rc8qZ1fth8l1pfiECo4ot5rAGwonLddvd1CsCTLf/DaPClc9MI/ZXCK9
X-Gm-Gg: AZFdTZdOHw/1fpSs5BlqNLqLYrnLJZGYwHYHXuWVCyzEgZs9ea4vkkX+rOSQ6YnVveJ
	1DuTnzTdeC32zwAHEkzAORh0+pJvjzYUMaA94PXsFGjNDn2JHSF6RywnNe91HYcTrt99Ya7c4BO
	leVFB4/UlGhWk+AVXhuZ1BA/4/xNheTv3yJHM3Et3sV7xn5U7CqUB1sEiAuJG6gj30ECxrHr63a
	LUlngMHKvz2pRSCkn59vFQOEy/GhLBue1F+RWQxQwzDfKwz/ynB2QaxxmbPSdU8Jeo8slrfgfm0
	wn37hWy2ZudfHUnSDkJ21fX85HDHcxB+43k3fPElpU+gtoZugucZERLGptmmNr19RTKmyzcVJrk
	rmzKFnFzMx7CQswMTyGVUiSFy3GmlU7da4cJ/mea9baULptFkIvenV2dLZ21wlw6WzIPLrf8o5U
	xQbEe2WtAmMo7V5031ITaJOQ+sZlG3WJQGgZeYMQXCSY3nj06h8Ta293fzACJNjj926kJ+cgjsg
	ziANj51G9tIJEE3UvhhfScQA4IkIdz025luYldMzWWsrYN8ls3L49770eVlxDskBzhk0TqSHnzn
	cqCcbcYZZgD6IuT42L/XgipHRjKTyTxpSfdkA/bvtHWHzcPjbIj7d4BYlX0zHOBW7AjbMrxGufy
	ssf1HKSb5TJk=
X-Received: by 2002:a05:6512:3088:b0:5c1:57d3:9f06 with SMTP id 2adb3069b0e04-5c3861858a6mr1392526e87.31.1796499212176;
        Sat, 05 Dec 2026 11:33:32 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0035cd9cfsm19865031fa.0.2026.12.05.11.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 11:33:31 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] ALSA: usb-audio: Filter invalid capture rates on Solid State Logic SSL 12
Date: Sat,  5 Dec 2026 22:29:27 +0300
Message-ID: <20261205192928.27775-2-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205192928.27775-1-voilthuman@gmail.com>
References: <20261205192928.27775-1-voilthuman@gmail.com>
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

