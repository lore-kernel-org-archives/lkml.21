Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832510;
	b=Ar/aPRspvIvBmxcG7F5nK9AOZbknRSQQ/7Gncl1zypYtABl2737tuYTda6OtBFcECIlh
	 HcYmFL229GxX144i0hQGHCVkNTP6GWRwoRW11StAu/e7AgOQKkr5uI8vjqXj/MQg046bc
	 r06iKMCoV4BXuUfZs4OZDZcApN+lr0lxz9Kxc5PaQkf9Vj7C/+yUyjJs9J+2k1IbgdNF5
	 sIEaZ0moCdsOlOg70OU1dly9jhbLj5rSxyOWygAzAGOCwcj46kOgSQrAznSIP7eKoWATB
	 3oa5T3FaFRgwZG4O5tFBUGGd5ki1fPM+BaxKstI3FP459/msPGjVzsB2h8T3K8opMeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832510;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=DsjaN3NBf3ROF4TPCofq3nbDKNOIoSi43zwCg384r7o=;
	b=bXaUOwTp3xzGthLO8Y/4EjURoCiMHBvyBu80BrMCreKUIPteQZUZpNFyIZBmg7tkyZDC
	 mXNUmM53XsAlsact/63pNauDjtIyy1UXUZ3D7hL/MzXKbP4TYGnJFZD8UrDtsi7VRn67A
	 OwNHomg1Pu3fAxht8kv08V6dZ9oOJpyt1ejZZ9rUVNHfDN3j+Pec6HEpEqsl6xg1QuwrH
	 hW/P2btXkw0miH79+hvgO/J2hpPza5KJgBcMDdieDSd5YO2OjdCFtBgbcw4nfONbWBJ32
	 0pU+mEk1b10HP8r5jYetKbvisgqSloJziU/ubHDqWE2vyqbDLv5P8XJEFtTyWLTqdng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=ismailbahloul.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B6B606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B6B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=ismailbahloul.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so7309895e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:08:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832508; x=1797437308;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DsjaN3NBf3ROF4TPCofq3nbDKNOIoSi43zwCg384r7o=;
        b=2Z6AwYqLmEdhm2tgBYNoSvH6lh3fV2/jBTIu9GBnBbFEYV417bZGOtiZW6oaMzKLXk
         DKhG+hBvXaBIAXHLj/2oqjYSUwmc2StM2yaQNDyIJNF/AhlOuM+KFBDDlB1Qoi10dOUV
         jLJFHp8mq+Y4mDPLJJuLwUJFbw1pd6UfItWOkc5+r6BqzNkqIWBdPhrxydrKGny9OUMp
         6lownr2kexXS1iJBdni5vUCjVXT7bHaX7wZrhoA/y6ubtK/scqYlFXaDCW4E/GhZgsbW
         OmbK+JYUpDnuKHBYz9Vkter0ySx1zy4G0Sduy7qxYyAJYxRkrOTv4u7P6R6nx+yyNCrW
         qJvA==
X-Forwarded-Encrypted: i=1; AL+hErERcggQKRfR5hX8LS4UHBm0oF46o5eMN77AqBzI3GLc//kl+MNFBI/5bhc63wAIiXRrzkqdMeumW4M/hQ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EEHlQyb9TyDRqT2dj+FOfoY1kbIck84OdZH44yD0Ztjq5Ubdj
	MDXKFHfXLnIr1qwYModLc2MZoZlOofMk+dTCVTemkPoeVRVN6A8RwQ7B
X-Gm-Gg: AZFdTZfO20E9YLIGOH0pPEyYvPROazO+qkWnDp3O2X3EbvBsXMWaL0Ti338yiP3YUC2
	68/COTlSXdJnmxgkUfPNH06t50ZD1j9Z5I2RR49BjFZ1/abWvPiCctuPGa7LTuMQ2KYEgjjnSbi
	MUI5O5yh300Cx70eziBWzYMp3HjuDZNaDTp7AJpAh/HApM51fz1bH3g2AI5ws1q94Rgn/M1JLET
	FPtVe6P/DAD8gH++PRcm+lrH5VAEcaCGT9w/ilifFLh5S7S6GHesKuT/+zqo7+GWdXTy7gXMxTb
	B10K9aiTrKKsDyABnou+XNRjdbpeawngMse2BHIxo91/wag8L12wXf7JIsCyn9JTBig632TT56u
	TNPoOoBSpo7umgutFEBzD9ShUR96Lh3Qrj9o41Rr2sTxPibr3yQieYBKMuuSCWCuUBnVDfBcKIv
	GEextoqW7szhp77Dyrt0NjwTab3pTPjNzm/J3EXxLA1QmWP4OY82VZMkVcJqVmZWbgK5ewSIlbJ
	smkHo49VfoMeYVdjGtw7kb2GEyVxhWiPY0HtjNIpfX5/zAIXZGPAoVlEgWqi4l7pjy6oSs6exV/
	UVKfzKpuZ6GhnjXAqUft7v6tbdQ+SALq7hDZtaD9DswPgiUjtjr9IIg28Qv5CeqIabqKqEVTh0u
	53XyGPUkl3k2r7dmUyu1YbJ7SiX1CZwurUcjs70KjVMAWtg25+Spl
X-Received: by 2002:a05:600c:4e01:b0:4bc:866:305 with SMTP id 5b1f17b1804b1-4bc0ed2ef3dmr63123265e9.25.1796832507774;
        Wed, 09 Dec 2026 08:08:27 -0800 (PST)
Received: from cachyos (2a01cb0c82caf900a186612f304bfea5.ipv6.abo.wanadoo.fr. [2a01:cb0c:82ca:f900:a186:612f:304b:fea5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm7195354f8f.52.2026.12.09.08.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:08:27 -0800 (PST)
From: =?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Isma=C3=AFl=20Bahloul?= <ismail@ismailbahloul.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ALSA: usb-audio: Babyface Pro: keep the mixer value out of the index bits
Date: Wed,  9 Dec 2026 17:08:13 +0100
Message-ID: <20261209160813.28623-1-ismail@ismailbahloul.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87o6b51pc4.wl-tiwai@suse.de>
References: <87o6b51pc4.wl-tiwai@suse.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Babyface Pro mixer controls keep their register index and their
value in private_value as idx | (val << SND_BBFPRO_MIXER_VAL_SHIFT).
Commit e9606148a671 added the main outs at index 992 and widened
SND_BBFPRO_MIXER_IDX_MASK from 0x1ff to 0x3ff, but left the value
shifted by 9, so bit 0 of the value now lands on bit 9 of the index.

Writing an odd value to a crosspoint (index below 512) therefore sets
bit 9 of its index: every later write to that control goes to register
idx + 512 instead, and the control reads back as value | 1, until the
module is reloaded. alsactl restore of a saved odd value does this at
every boot. The main outs already have bit 9 set, so they always read
back odd (an unwritten one reads 1) but keep their register.

Shift the value by 10 bits. The 18-bit value still fits.

Seen on a Babyface Pro FS in class-compliant mode, on 7.3.6, writing 1
then 32768 to "PCM-AN1-ADAT3 Playback Volume" (index 168). Without
this patch the second write goes out with wIndex 0x02a8 (index 680)
and reads back 32769. With it, every write goes to index 168 and
reads back exactly.

Note for users: a state saved by alsactl on an affected kernel holds
1 for any main out that was never written. The old kernel skipped
restoring it, since the control already read 1. With this fix the
write goes through and sets that main out to 1/65536 (about -96 dB),
so those outputs come up nearly silent until the level is set again.

Fixes: e9606148a671 ("ALSA: usb-audio: Add input gain and master output mixer elements for RME Babyface Pro")
Cc: stable@vger.kernel.org
Signed-off-by: Ismaïl Bahloul <ismail@ismailbahloul.com>
---
v2 (Takashi's review of v1):
 - sent with git send-email as plain text: v1 went through a relay
   that added an HTML part, so the lists rejected it and the tabs and
   spaces came out broken
 - no stray text before the commit message
 - Fixes: on a single line
 - address in the Signed-off-by
v1 reached only Takashi and Jaroslav: the lists rejected it.

 sound/usb/mixer_quirks.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 60ac92a1c..7614b73eb 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -2920,7 +2920,7 @@ enum {
 #define SND_BBFPRO_MIXER_MAIN_OUT_CH_OFFSET 992
 #define SND_BBFPRO_MIXER_IDX_MASK 0x3ff
 #define SND_BBFPRO_MIXER_VAL_MASK 0x3ffff
-#define SND_BBFPRO_MIXER_VAL_SHIFT 9
+#define SND_BBFPRO_MIXER_VAL_SHIFT 10
 #define SND_BBFPRO_MIXER_VAL_MIN 0 // -inf
 #define SND_BBFPRO_MIXER_VAL_MAX 65536 // +6dB
 
-- 
2.56.1

