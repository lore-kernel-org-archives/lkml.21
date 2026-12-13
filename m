Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138265;
	b=claVvFd0BS5JejoEMyvwbpT0QsNITwgL9aVsOFDnx1BOagrmdKbZpyF7IXyTtoeDJx7r
	 PCMldxLwrUS3de6m+2SJJAUn15lU6q20Vs1BteIlF0JSMrqDiYGNTCIaRI2RyvP0Pit+U
	 RK4BXAT+hBusP8u0D4i0ADjXzKUu2GM7BjFCg5nUC2C36iOMAdPBTIFfDL0SMMNLQgrNE
	 RsxWmfdF2YwjvP1TCAfdvOIG2D/wOGLTdUVwa6c8MabSEU0Dy2T9GSA/oP6f76e4aFXTu
	 JMkUAK7cLTlEyB362AGpqBl5s3WkYFHVKqPKyv0T/qXAmmztz5gwg51mOsolQvzuYZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
	b=CQoakuAfXOUvSa1ZOV9Frkemcutxvko9llHcMPj9nKk9COTUUf//jKm+bI7viIUS8dhy
	 zYUIKg9BeXhP0kTCDEQHYj9jYMU5AeC9bMrz/R4BavM2FWcWC1oo5FE8GVqDL4+BmLZvJ
	 aHmAidXBPQVwAmPgZADRxkyTGR0/a3U9HjAb4dwfsXCpWIvmoN1HR/zyCU+c0N5Q3gAmo
	 gP//EMNtX9AN68DpLL53FJJjWciMakgeXs8oLDHA68sTGNkblynXqIJ+z9cTiZJaWBD9y
	 FMs/QpQdRolH9VD/yJO8ihm0u2xwa5q5V7B3DlDQcvsKJZwlaBYMuLzzMGKMMu5Nr7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PPOh/aM3";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90EFD606A68E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90EFD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PPOh/aM3
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71bec1453ddso2541392eaf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138264; x=1797743064; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
        b=PPOh/aM3rhmJyTphHUB8U0A4kytY94nG1CV+sohvGp4yipPioCRmpqNZSGkBWOG18Q
         AwzoFN58bg0U3HQr5T24qOnYS8nUZwVui1rDhLqD1gi45ENyYfXITObqEfWp3ZfVroeN
         fTgSdRGInJiAZQDKdvUytj0y9SwV6m9Mxe0heDbw4jlwXuqZInyMEmHwUmtLFk9ff8zw
         QuRIHkrXORbrZjTU6xc7vC/LNZpxmh8lUJsq0Z/XX0WsLNXSm+eYX8r6ttej2czinotp
         /KvYBRa7TWAhqwtijADg/MN1KcqDx1oTdF12nql7EBPOazaJ+lFQYNvjQQ9+krgdZweN
         Yx0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138264; x=1797743064;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0suMJ4me/mKvyJPF8OBEz6xC6YAC3dR9w09DB6k0Wh0=;
        b=uxQNXVCbuCYSBqzNmQwhckRqqAEAQJm4p/1O6hzn55hryvsPEJXVwrze3TWXglSvKd
         /PJAfcy+krdj3o7JzhaKZR10cc4wf88S6VLvg2tkRhYUf23AtevuvyQnXBaYOyOuuzgF
         K3XlfVoCLp+NV/pHlkgWr+y1S5mKNkZ99IpNzqG+hTKaSUCL6oAXY02FMwMrURzX+WYh
         EY7sh4BwTVYB4zMGa/ppPMUep6QcHVPZEU4djgkZ5zy9poqVDpbvH/jn63GGXuEU/+Fk
         /sPiPLwE3vbHyVpq0ZaZv9GNsNLDqQDI/WVgDZC5n29Gf4NKaO45fPZsZnS0qWgB0Tti
         lhEQ==
X-Forwarded-Encrypted: i=1; AL+hErH7QjVIF3xWp/fFR0eVq+fwJCJ7GJEdwg2/aKTGKeHuYnqegoUiU277Kge4qetoWH7enJl7XhXmaVx12MQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Sf/rIZf48Umcu7mWxSXEmcpspmRn9c4jsiuSXPvP91iXrY0ZX
	3l9L2Q3PwjQew3M4iRHd9IbrsUq4LlFPj0n0PYzrkbYRpqouv1ENZCOi
X-Gm-Gg: AZFdTZcge0M1255y03d1RRD/Uy3i5ZVpKwpG02rBwvGgwwAa74Fj3E3qzOwSMq3oI6z
	8YOieqKmHyGJ+NwrCsMmrlc4IVFZfOU3U1xEVtyvl0nsjW9yfL76DdCQXdufB5HyCoIHhj9qfsk
	UmquYmFkmZfR8MB+oXZ82GBr6aAbxb1x2OuNw6rPGOPUz6gloTBbGYxUu8a9f6oeecoYx1wtpSi
	ma6WmiSQnuhA8PnRBbYvFtUFOUYFn/eVSVq5vWa1gFHyNdVFlbcKymG/qe2sUZ/UyxcEyzEoaOA
	NdR0/O9318tKZNlvfz/fULF72AiiFA/TmPRHbW/HzvcE7OTR8VzosJdj9d6nRubDKCkvX2HE4TW
	SL04F5PhkCCYE9oCJR39K+Gyb0GsR4RXVB9x1CMOmiB0gt7RO6fZt6owD10cmKBWitNJJbcRvKV
	mUQBVuzzFAI7R+h8/TiEaNkXqtf38lKxw8hjRPrSnXknuLSLxsyGurIhIQwr1s6YEMAmaK2qi+8
	O374DZ9eRefqzGYa9kWoxsgsJBFnT+zJYIGiQX0YPiwzgGNErVhmpxwrTtnlfUGE9FC6E+u1Yv6
	cU8BirYDDQCCTwLRg2h0KzJIVSyBpn1BwTYPwIKvPM2Ddw==
X-Received: by 2002:a05:6820:820:b0:71a:de3e:e334 with SMTP id 006d021491bc7-71c6236222dmr2949398eaf.16.1797138264657;
        Sat, 12 Dec 2026 21:04:24 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:04:23 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 13/22] ALSA: mixer_audient: Add readback-free parameter set
Date: Sat, 12 Dec 2026 23:03:25 -0600
Message-ID: <20261213050334.4145299-14-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213050334.4145299-1-mrwillporter@gmail.com>
References: <20261213050334.4145299-1-mrwillporter@gmail.com>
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

Add a flag to systematically force parameter writing without prior readback
to certain control types. In preparation of the id14 driver.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_audient.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer_audient.c b/sound/usb/mixer_audient.c
index 70ec3274a5e4c..bdfcb7fcf531b 100644
--- a/sound/usb/mixer_audient.c
+++ b/sound/usb/mixer_audient.c
@@ -39,6 +39,7 @@ static const DECLARE_TLV_DB_MINMAX_MUTE(snd_audient_tlv_mixer, -12800, 600);
 
 #define SND_AUDIENT_CTYPE_FLAGS_SIGNED		BIT(0)
 #define SND_AUDIENT_CTYPE_FLAGS_INIT_HW		BIT(1)
+#define SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN	BIT(2)
 
 static const struct snd_audient_ctrl_type {
 	snd_ctl_elem_type_t type;
@@ -313,9 +314,13 @@ static int snd_audient_raw_set_one(struct usb_mixer_interface *const mixer,
 	int ret;
 	u32 val;
 
-	ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
-	if (ret < 0)
-		return ret;
+	if (ctype->flags & SND_AUDIENT_CTYPE_FLAGS_GET_BROKEN) {
+		val = !value;		/* just make it different */
+	} else {
+		ret = snd_audient_raw_get_one(mixer, ctype, cidx, &val);
+		if (ret < 0)
+			return ret;
+	}
 
 	if (val != value) {
 		__le32 buf = cpu_to_le32(value);
-- 
2.47.3

