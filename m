Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154009;
	b=ZsgWwQwoxf/CwB5NcWO/67ag9y1KlX51xtL3oq/58VoBbjy6iXneCnBy2lYisWjl68Ce
	 ZBKOr7rnT0ieklL2d2FNSRvT6KX+CqFhSnLzcpvecUQt9quZgqKlRMtXZhKmQUJwgEl54
	 sKsMFdEhvEI6LaHIKktEfgGWAhcBCAbTJ8oorqp90rWqdOK/EDZJtLUG0NUNeJJG9UpqG
	 BPmRin3XtLKFXpYH2YUn02RC4/jOvbS+/VlS7lj2F5A3/m40SjflvF9tdsMzTI/CvklC2
	 1jnawlWE87yXEe48n+P581wokYuUT9Ordurxn3rI0zeK5YTZXLk7QReqbJOgtItg3kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ie8Zwywr7f+FedFmPRdwkh4PvX1OHPbJn9yIzWICXfU=;
	b=l8fb3ZirqGSKCQGN73Vqeyq0PcHZHSN2wYDKGXbt3RcZvEDcK5orvRoFtOVtGexgtObl
	 cCJHr4gm0/2HyReC4RX4uP5UiG2w145pcqwdwXlddRqn466tWaDJMT9jc9KeGZWOW19Aa
	 ZcdfkKU/1K1BO/XIk1f0VmxLgNIb+AXHHIEgDpjB4vRySrkVAsm6ynbQ08ZG5b1lyt1up
	 1mSOyu5PhAiQH/JRlbrHOA/RarwkOXBjJQSrXPntjxbjaQYAQXgmV3lgvg6YlfKzviRJ2
	 jz920TFQAQQqNzaYzqcSq2gnbevKvaCcxRrzyLTjekYsnrBkSxvTp7kYUt63DTdcd9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMA3rlBS;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAFD606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMA3rlBS
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso2310001f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 15:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798154007; x=1798758807; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ie8Zwywr7f+FedFmPRdwkh4PvX1OHPbJn9yIzWICXfU=;
        b=WMA3rlBS4FYVRvspdeV5JAlKK7U1NVVFVTrdUqVpuaf31EiDlQtKWLxIP/md6BUMWp
         PrzPN/S7ISJ6VG+/6gCFaqxSvQWGGWB+yLLF7eC6nVsbaKRaTAw++NhdeS5KMSpMxEF+
         Tts5YXwZ+PHawmZ7WW8OPDVA5sER7XXI1QjjiMbzTgrcoFavTiPywV4z5XZw2tM3uR8C
         m0EgyHQZD8zdzsT2SbZ6PKc1sLtUUb2j3BVwcn+jWhZ3HQ6yDWms5mpgQJ6ImnCFVlmK
         LjwGaLjTgkVE5/kTP54qZ+CiKVLTdhzz7DbvmLPLqpb68LesNZf6FxGifVjwaSeSmM/4
         /BLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798154007; x=1798758807;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie8Zwywr7f+FedFmPRdwkh4PvX1OHPbJn9yIzWICXfU=;
        b=vM4EXsAgnuK9F/JgysqY7tcOI/vDEQtGPe03rebqHQl4VbwFRko8UYDpqRmALixuv2
         aqcp65fk0/QqD4gq1nwMRz/hPM9FTuRmv/MuasiMVnK6S56EWcY5XrU0TQi5clD0v3++
         a0cSFEXBdiz6g5Dw2GlbboN0rnobUZF/eulsoWEztuGeZuLx1JRnXMehAUSVNP1O7Qbc
         2AdSoMCXN/Hfiqu48f/w3bH1nBCFXSDgTmY7TgvGbj/dqp4ctXdyhwzyBS9mrZbHTzP7
         EqBO+wiUpJuDC5gsPDoCoPOqQa3BqDD4yO/Hv6SWamHHTyrhHfTaXRHX81lXdOUXqB7N
         cgPQ==
X-Forwarded-Encrypted: i=1; AL+hErFf028GGXAzW27Pg7VYlILEd/I2yPFzQo5aB8bHwlCquIfSH/d0rHvNELzaOntvlSnSGcg4aOHT8ogUmDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcTU/aAFfhb3FBk8bCojGSjrvRIMvcad/IwtLBGYjan3TwgimV
	gR+sUeQquvaANntbQeGwnjDhqyHvaAdj788TTOx7mQ0c+0Fx5BevWJel
X-Gm-Gg: AZFdTZcaecdSCBWUvz8KGffPKtutbI7IPB+ov23PeIXCZ03dGaWMHQMf1wPUriqk3tx
	4vbgBcw4s/ljRJuWHfK837eT9njdV4iPIY1ggTqfW6mMO5FJzZ9t/Lu5W5P/tAzrsvIwmdrXNIk
	Au8tZx1KJdNs7cAooVrElfnpwV3naqenSoOSR8LRDebTAU2rRHNnmQoocaiqAiFH6t6IMX0W09w
	jACpwRJAm6JXWzrispJai2rlm06OIcEQndw7/n6Sn8oahlZXL4NZjxPwM513zEENZHzf98Bu4OQ
	9EBXPvXu223XpIy+DxbKXVQMNyd3iFUU2FZHWOnN8TROEryMkCHyF6yft8VybYuJ1qpS+lf4mze
	xNJuSgPAmGLwT2bEnyLTMxtvykFpBTkaZY+1cE63qKlLDM6b5MsrL8+iXJhybwHm6emVqXJ+tUI
	wzb9geRCecZHCWusCidU3X3fTguHxAOOY07R0sR11TkqJhoEm2zyir/VXgo15glKbvD7fzdgFLF
	kJKrULm8KUQi0rWD1TuDTtwu2NNkS6k/7N2ooxErolht+0invDBI5aSKb0b2pf1RHX1iuxqmW7C
	d3s8QrrPpL8QiiWgOUyW8NpbKmOrn1ZOnquzUat17GU+jdaupZUEbpkL+oa/OD/eKItcYID0q5+
	UEOFJyxg=
X-Received: by 2002:a05:6000:240b:b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4f005e12b04mr18715291f8f.17.1798154007427;
        Thu, 24 Dec 2026 15:13:27 -0800 (PST)
Received: from localhost.localdomain ([2a02:587:d809:df00:be24:11ff:feb8:d61])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm15117859f8f.45.2026.12.24.15.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:13:27 -0800 (PST)
From: Miltiadis Xynopoulos <miltos211@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	linux-kernel@vger.kernel.org,
	Miltiadis Xynopoulos <miltos211@gmail.com>
Subject: [PATCH] media: cx231xx: make the card= module option work
Date: Fri, 25 Dec 2026 01:13:16 +0200
Message-ID: <20261224231316.90868-1-miltos211@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The driver has a card= option to choose the board by hand, but never
reads it. The value shows up in /sys/module/cx231xx/parameters/card and
nothing else happens. The option is most useful for a device that is not
in the list yet.

Use it in the probe, the same way em28xx does. Numbers that are not in the
board list are ignored, and nothing changes without the option. Move it to
cx231xx-cards.c, where it is used.

Someone who has a card= setting that did nothing so far will get that
board now.

Tested on 6.12.122 with an AVerMedia H830 (07ca:0830) and a minimal board
entry, because the H830 is not supported yet. With card=22 the driver
said "AVerMedia H830" before and says "Terratec Grabby" now. Without the
option and with card=99 it still finds the H830. Only build tested on the
media tree.

I found and fixed this together with Claude while working on H830 support.

Fixes: e0d3bafd0258 ("V4L/DVB (10954): Add cx231xx USB driver")
Signed-off-by: Miltiadis Xynopoulos <miltos211@gmail.com>
---
The minimal board entry:
https://github.com/miltos211/avermedia-h830-linux/blob/9dc702b7f972/tests/kernel-bugs/h830-entry.patch

It is part of my out-of-tree driver for the H830, with DVB-T and FM radio:
https://github.com/miltos211/avermedia-h830-linux

This is independent of my patch "media: cx231xx: send the register address
with long I2C reads". They apply in any order.

 drivers/media/usb/cx231xx/cx231xx-cards.c | 6 ++++++
 drivers/media/usb/cx231xx/cx231xx-video.c | 3 ---
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/media/usb/cx231xx/cx231xx-cards.c b/drivers/media/usb/cx231xx/cx231xx-cards.c
index e24c29996..3520ad901 100644
--- a/drivers/media/usb/cx231xx/cx231xx-cards.c
+++ b/drivers/media/usb/cx231xx/cx231xx-cards.c
@@ -24,6 +24,10 @@
 #include "tda18271.h"
 
 
+static unsigned int card[] = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
+module_param_array(card, int, NULL, 0444);
+MODULE_PARM_DESC(card, "card type");
+
 static int tuner = -1;
 module_param(tuner, int, 0444);
 MODULE_PARM_DESC(tuner, "tuner type");
@@ -1739,6 +1743,8 @@ static int cx231xx_usb_probe(struct usb_interface *interface,
 	snprintf(dev->name, 29, "cx231xx #%d", nr);
 	dev->devno = nr;
 	dev->model = id->driver_info;
+	if (card[nr] < ARRAY_SIZE(cx231xx_boards))
+		dev->model = card[nr];
 	dev->video_mode.alt = -1;
 	dev->dev = d;
 
diff --git a/drivers/media/usb/cx231xx/cx231xx-video.c b/drivers/media/usb/cx231xx/cx231xx-video.c
index 83809528d..939eaef0d 100644
--- a/drivers/media/usb/cx231xx/cx231xx-video.c
+++ b/drivers/media/usb/cx231xx/cx231xx-video.c
@@ -58,17 +58,14 @@ MODULE_DESCRIPTION(DRIVER_DESC);
 MODULE_LICENSE("GPL");
 MODULE_VERSION(CX231XX_VERSION);
 
-static unsigned int card[]     = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
 static unsigned int video_nr[] = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
 static unsigned int vbi_nr[]   = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
 static unsigned int radio_nr[] = {[0 ... (CX231XX_MAXBOARDS - 1)] = -1U };
 
-module_param_array(card, int, NULL, 0444);
 module_param_array(video_nr, int, NULL, 0444);
 module_param_array(vbi_nr, int, NULL, 0444);
 module_param_array(radio_nr, int, NULL, 0444);
 
-MODULE_PARM_DESC(card, "card type");
 MODULE_PARM_DESC(video_nr, "video device numbers");
 MODULE_PARM_DESC(vbi_nr, "vbi device numbers");
 MODULE_PARM_DESC(radio_nr, "radio device numbers");

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.47.3

