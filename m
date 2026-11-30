Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057107;
	b=msVvx4rLHBEhomsXq9f2AflPeYLd/I7zYx6I5n6+zLMubc8fmdCpNTJ6jCCy1mQClT/t
	 V4w75lYSnEfRO6cEoU/1QfXyKX+M6bgmNoR3oLN5yr4Qu90QwH9m/VoZU769E9mb8P9VD
	 d3/uUEEDqQI1sbGQhVPoxpS4k70zyi/+f4p3F4ixn/SyMaqMabTy/GLTfiH9Ml/Ty/zeM
	 13aDB6rVczwAiUNTZUIgoKnRQZtpDuQLnUS4zA2R+d5aLo8Jn/1XHZcFPXl5uGeN6khxW
	 q1JhOqHf9N1dnypGHM7v2E3yCUz/7locL+Ml/GvlpI7l08gaMvS7ymMgwgnbS+XO50g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
	b=Auvqf0wI1aONpgmzYI1jlHkPVCu54rnBI+zv/ywiUyDHsqF0ns/e3dkL9tW0bOcFZhjM
	 qxD1mkiQLgkMXLNGmAiAJdbposYpG2BQcXrbbn98sU2E297MzHs3Fyukkij5XU4QOVZlb
	 fmWMFDjpzsnqLJCdFC8iTrruc72rXObH9TpFOg38GyN2ZEC2iJCfYlC7pfkn/SSzYrUcW
	 IJBHk0JAd/hzAMi1P/+YuB55cAH8yce4KpnhMxwznj3C6um2h4VwXqkkwhGQaoIwGfHS1
	 kgos9WPsA6xRhpqT1++fcv915BQhOUR3gBoG+0L+gf/aPBeq9/tJoBqN/+I62B4946A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZztsi1H;
	arc=none smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD03606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD03606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZztsi1H
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso4738610fac.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057106; x=1796661906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
        b=BZztsi1HVe74z5vV827aw2zCXwqs8XCYpTIm/LVSfVNbpNvHwtxu6MknKrel2M97ZI
         Zt9BEE5gSGtdQ9dP2JkZ0k4Az4kvjtxmBj3hq9lOfBujUeylWyP7OjtzX7AnGzdtO15h
         +4kfrKTBcXtjmKDI5F05LntM7jihdd0lnomwrdmUsOkYkwieFKI13xXFGOWpKKeQhyuX
         lCOin8WJSpFKzcsYWp/TX0O09QB4ZFz7kGfGmNQ/Yp9pT9M5jHhNZCt2Q47znJx/mH9W
         cqw4T2y7bQwoxUgrFqZpX5hOahIc/W/2G8S+3Rp2u8YMRq0wKZp5uP4hnFD1zXSrc9Eg
         Mveg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057106; x=1796661906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JVqtB5kIfbp02/iNJxaS6L+f6DC3mqcpQbwlX/gvQDA=;
        b=Z2EOX8BVaPt48wCgc9fzxRyv9EdnmZ2m/WFZ/u2AX57+uS0gIZtgUtPT8yERNmEy4X
         QSFHO1OecWDhGO2L2a9m51tC9PBQkPgsTL7gUwFkMpxF+2QKfjD6DAcOCcEImFchRMJP
         hkFdeAsMQsIQ2+xoSz9/FSP8NH2mPmAmupaBvw4WPVwMIfGezQy6/3YdYCX6Zl72w1+B
         DjpKgZK1unD3iwp0GabCDLPC6ts2EuhI70BaRk8v9ZP8f/vrIrUGpd/RKQRXVj4D0OAF
         PfqybcXilCtnyWRJgfwB/dMjWclUg9tH7fsmYSVqpCFjcO1p21+byu8Ww686Um+rIJiF
         mRoQ==
X-Forwarded-Encrypted: i=1; AL+hErFpfhW0sR0Z6D44ewM1AEAfHdNEnPy/BoZyA6BZRQU+O0nF4TM2I732J9elTswBIb+qun537tnIjL5m3vY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/LJhBSvKDnyONXjE79/eAoTWwx4LBVAS+lZUFbcShTCeoNwa35
	17equOa6VKE3EHG0sIXP6pKXvLh0mzlAXrZx4/O5kOSMLdq8QYFCdDm2
X-Gm-Gg: AZFdTZesC877K8tiZUibik92Bi8LV0nVAFlfrBi8s23uM6saoufzU9BJt64mPRCGBIx
	ySShR9b0WS/J+hLI2gz51cNGvkYYMjaDlxhRF+xT3sBsuaZ3bigpitmb5sehlqXgC9iB/bl67hT
	0kZvO/GlwRWAyqJwkkbJK9oQk4BFc08Y6JTmWzTblf2+8NnO9QDvt5E4K2/+0FzS5RYEPnlU0hJ
	gOpoi1Y72YjCUpDBQFIQnymeFYevCNAppUv9R2ZoUQIma+PtBHK62y8qGUKOlFKgH5Vt1tl/OZt
	oBZme27ERYtjSgn0nvFyQG9lE5/zYBhpGHgLvOzn1Dp7KO3HsdZA5mZ4jpofteGMSNlT0gEzneX
	uV2kUm7gHGLcSfGdynglu4wcSAvhP06Sw8AH0IpTSf5be9xqUxazauR+KbWK8REJtS0Eg6WS44a
	n33AE9QCDIOt2wdMSoceq+ICkGgPWk78Uf9FsX0fFgoIRJYjl7Y/EsilYKsRoMqmyR2pER+bnSu
	pHzT8xGOfAaSXAsa0oRpiYdJyWsG9O5EFWTQLMQgYqbH8W2ahXW9DHqVqUcQs4srsz+lj63AEW/
	rkxWzj5/DaWqEw8Ie2ZG6/ssNPcIiJBcyJytLA5SyqKKuw==
X-Received: by 2002:a05:6870:7207:b0:4b7:1343:cf37 with SMTP id 586e51a60fabf-4bc81aa23fbmr34682666fac.18.1796057106096;
        Mon, 30 Nov 2026 08:45:06 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:04 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 03/21] ALSA: mixer_evo: Add tlv for mixer channels
Date: Mon, 30 Nov 2026 10:44:10 -0600
Message-ID: <20261130164428.2930348-4-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

mixer_evo didn't declare tlv for the recording mixer matrix which seems to
confuse some userland programs. Add tlv definitions to fix this.

We still do not add tlv for the crossfader (generally labelled "mixer")
because there doesn't seem to be a way to declare this so that userland
programs just keep it as linear as it is and should be.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index dc1bec71779ca..29b41c9ce1c4f 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <sound/core.h>
 #include <sound/control.h>
+#include <sound/tlv.h>
 
 #include "usbaudio.h"
 #include "mixer.h"
@@ -31,6 +32,9 @@ enum snd_evo_type {
 	SND_EVO_TYPE_NCTYPES
 };
 
+/* Mixer matrix: -128dB (mute) to +6dB */
+static const DECLARE_TLV_DB_MINMAX_MUTE(snd_evo_tlv_mixer, -12800, 600);
+
 static const struct snd_evo_ctrl_type {
 	snd_ctl_elem_type_t type;
 	bool invert;
@@ -40,6 +44,7 @@ static const struct snd_evo_ctrl_type {
 	union {
 		int integer;
 	} max;
+	const unsigned int *tlv;
 	u16 wValue;
 	u16 wIndex;
 } snd_evo_ctypes[SND_EVO_TYPE_NCTYPES] = {
@@ -49,6 +54,7 @@ static const struct snd_evo_ctrl_type {
 		.max.integer = 127,
 		.wValue = 0x0000,
 		.wIndex = 0x3800,
+		/* no TLV here because we can't describe the cross-fader */
 	},
 	[SND_EVO_TYPE_PHANTOM] = {
 		.type = SNDRV_CTL_ELEM_TYPE_BOOLEAN,
@@ -80,6 +86,7 @@ static const struct snd_evo_ctrl_type {
 		.max.integer = 6 * 256,
 		.wValue = 0x0100,
 		.wIndex = 0x3C00,
+		.tlv = snd_evo_tlv_mixer,
 	},
 };
 
@@ -415,8 +422,6 @@ static int snd_ctl_evo_info(struct snd_kcontrol *kctl,
 	const struct snd_evo_ctrl_type *const ctype = snd_evo_kctl_type(kctl);
 
 	uinfo->type = ctype->type;
-	uinfo->access = SNDRV_CTL_ELEM_ACCESS_READWRITE
-			| SNDRV_CTL_ELEM_ACCESS_VOLATILE;
 	uinfo->count = snd_evo_kctl_channels(kctl);
 	uinfo->value.integer.min = ctype->min.integer;
 	uinfo->value.integer.max = ctype->max.integer;
@@ -438,6 +443,10 @@ static int snd_evo_add_ctrl(struct usb_mixer_interface *mixer,
 	knew.info = snd_ctl_evo_info;
 	knew.private_value = snd_evo_kctl_priv(ctrl->type, ctrl->val_offs,
 					       ctrl->hwchannels);
+	knew.tlv.p = ctype->tlv;
+	knew.access = SNDRV_CTL_ELEM_ACCESS_READWRITE
+			| SNDRV_CTL_ELEM_ACCESS_VOLATILE
+			| (ctype->tlv ? SNDRV_CTL_ELEM_ACCESS_TLV_READ : 0);
 
 	switch (ctype->type) {
 	case SNDRV_CTL_ELEM_TYPE_INTEGER:
-- 
2.47.3

