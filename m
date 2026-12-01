Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796149957;
	b=iYbvhKe5qlZLksQwfEtr/fJ2Fig7zdwx59VSHJCCskA4OEUVo5jv7PsYKI6l50X/8zmE
	 7UTuYg8C4jlOJJNLxMTbujCuEHBZ21IaB7tA+iTt/h/3L5phRTU4SSEuDz5z2/wH0hF+t
	 RGLoPNjJtEAh8/q7v/IiWMULthBGSK2sb7ajQHGdGw2jgsEIBBp559080DEpA8pLtv5FU
	 34BiiOpxNPrtJu+2V2bHE+/NBH3a6pW9oRyGtNuura+aDtDa4jQgQfODyZPOGEfEkzh0u
	 iPpGPtmxM1QKvVDHhv43B+FJ0ljSP9wthTMIHoozd6NvSOVUcuxQH6GLzPOOb7PlZhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796149957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WgyZCZHcCr8xNP96bYHnWXAQ5YIyF9TW5uDA5EhQAYk=;
	b=37CHkK0cugJSz5msmG570kjdPTYaIYj+I5IxWVFUUhL/qGlCFDcwvHVPSVUYdrz91M0t
	 486OqKpDnCy3MWLjtnJno4DTnnTIPYOe9frYUB4te6xG0sujyZtu4ldI32m6tjOKEYfUI
	 drBBnSQW0qBMubiQnmYUKjNV5Dcm1lEV73rLOdi3fhCc03cQZCC8J/eeS2bzbGmCUgJgE
	 QdVOiFwTdvo5dhqE6LxF2NcKwfrxmF5DZFUkaiNXKPKw6WEZinBOrk4a4qQA51R+39maw
	 dObbhpQ0n5+jF1OtAHnOS7RXR6DASQFOcDBv6VYX0XcwJVBCWdPEWpv9GIM+Hj8RciA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqFFfPC8;
	arc=none smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF732606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF732606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqFFfPC8
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7d2dbc0a8d4so4056882137.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:32:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796149956; x=1796754756; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WgyZCZHcCr8xNP96bYHnWXAQ5YIyF9TW5uDA5EhQAYk=;
        b=fqFFfPC8srDfkMa+ipXrz6Ovrgdlrc9+Jd02QEl2N7efIXdJBFHVD3cT8XdtFZnfV0
         P2E8FqRikBbN3XxL/zIskIJsenf7qVA3IRg98tNBHsUJGHFA0oYYTh6JyxbgS2i0/Rvm
         VBSPCXADlxtA+CZWzw0ng+VpNe4vnSAjMAzj7nxxWDI/td2UC390n5ziCVb7JU100Ikl
         aE+lrYbEM59AAzVfIUp1/5sZ3iiXv8S5RpcxdA79n07CSdW5vXJlNRbRfNbKzYELYG8g
         I4c4F3SBkFOKeWFQ489dZ9vVnUC7/+/U7bCB9dwRoshluigW52jmYzTF/+y5Bp63fG9w
         pfZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796149956; x=1796754756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgyZCZHcCr8xNP96bYHnWXAQ5YIyF9TW5uDA5EhQAYk=;
        b=B6qNUzwapSvD4smN5fEYYuryBP4HgL7NJltlcsZdoh+HEO8duk3GioZeXYycKvdWH2
         kthvA3ZKOkrsxI5ihwAZYSLipgRVYMBcE0rYF+dBLM5ps3M99f7z3fgNmWuXVImE1iC1
         G/IkHRzdhxSbeXPwaMkmY78Sm0gUjgnLDeg+EpDcUSZa6G+8+qFO6F7nFVhfbCFRsKvG
         Xz4ewKo8RfpAtmtG/5PoAbn/GrzB6jeffJAF09TMfqeC6hycbbbcHaMaZm/cwIVzerJC
         j7NSPhFo1mP58L6jKU6sRsotsMRRGCbECUoQhk4YCWCK/SMpUzwuiFZ2cFWIscqgFc7g
         HoPQ==
X-Forwarded-Encrypted: i=1; AL+hErFqXR/ebx9GRpesdp1p6+aEo+tNMEeIg2Q+LijUbWoy3nonu5R4nR5IxMubN6KdsWfDz2HyGEBj8MOWs3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2wOTD5ggWQge4hfgNgiln6UWNHIN8U0vzEPkaUm0UICmMTZK/
	QL/+ZblPWSlcnUf+FCGeLFYjmxQTcY1K/W6VVXYYd7YrpHB98itFS+Hm
X-Gm-Gg: AZFdTZf6GcPUOFCAelMmrZHbM9susB6VbmhwP41xOh35SwX766Ujgv8ZGboQQnJi3IV
	uieBiQTOKSmpPOvO0MmogMn7Uko/IoP/nx3tpeESNN3z8afC1UF8Uap1Nrw744jzuFYzNsKDQcu
	FeyvQufbNM1ibujRpXCKVmTtIUkVaWMoy7mI+9NmJ4nS7q24x7txjUEuQdNTWhY9KYc6KZ/G2t+
	zxMQZ/L7l0xntEKec7pRO5wa+cbzs91oODdCI8ludEAfNo8SfI8n36I0NKHXOIBKR5F6xZiSm5b
	TDEk4sx9gF1CG+XHfTtu+k4qenS1+pnJv6AnihEEsrNlUR0/eDn8D7rgdG8B/LRyisP4KclAgiq
	anNrecXap6A6Iwu5aPcYeGHtg48vpsWTgeR9cc8CpDi/SM3yXNNfKmKkPRypTQzvga2y5FBE/pc
	FSXU/+MnBMVsj9n6kV+xmlLYEHgI9TKguBdNGgHMcZxw1C2SFOLXGR+y/RbvCjmySsTbt2OLHhh
	06N3Zhkb21vQ9hnj1ktrGmEbhteEzmQ0TmCSJ3QPRz6NVwprqBprg26PZN6HYr3vu74+5kLUWMR
	Pl2+PqXtwGbC+4khQP57AF9sQVryKvPiVRSB8A==
X-Received: by 2002:a05:6102:374a:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7d7393a45bamr21522503137.7.1796149955627;
        Tue, 01 Dec 2026 10:32:35 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d76b74sm38968958137.1.2026.12.01.10.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:32:35 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH] ALSA: usb-audio: Fix Mic Capture Volume resolution for WebCamera 32e6:9221
Date: Tue,  1 Dec 2026 15:32:31 -0300
Message-ID: <20261201183231.34279-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The WebCamera (32e6:9221) reports Mic Capture Volume with range 0..6144
(0..24 dB) and resolution 1, triggering:

  Warning! Unlikely big volume step count (=6144), linear volume or
  wrong cval->res?
  [5] FU [Mic Capture Volume] ch = 1, val = 0/6144/1

Add QUIRK_FLAG_MIC_RES_384 for 0x32e6:0x9221 so the mixer uses a 384
resolution step (16 steps of 1.5 dB across 0..24 dB).

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 4ec1f2a0b359ad..03f32af1d697d6 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2827,6 +2827,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 	DEVICE_FLG(0x32bb, 0x0004, /* HiBy FC4 */
 		   QUIRK_FLAG_DSD_RAW),
+	DEVICE_FLG(0x32e6, 0x9221, /* WebCamera */
+		   QUIRK_FLAG_MIC_RES_384),
 	DEVICE_FLG(0x3302, 0x17c2, /* TTGK Technology USB-C Audio */
 		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x339b, 0x3a07, /* Synaptics HONOR USB-C HEADSET */
-- 
2.56.1

