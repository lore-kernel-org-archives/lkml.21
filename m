Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797138238;
	b=4tjF5lYmpgS4kaynSyoG3x7067vIrY+dxh/3EVw3ZB4XKWa8LA/dUWhTDLAhlGLiC+at
	 keYUc8PUCRzyNtFb7K/BRAd0q3VoQBuq3ijLgNOlnfgVdN1aa8sKVkvHCnr5FxpCPQzrO
	 0RFpe/+gyfkaZkqfu6Rw9RhFhyXNGDEFEJey3SeXJpmoRPkGOgOtOavbYBcGhZgk8nq8d
	 CikbDa/xHuAjjjiLK6z8XusLzsWt4jlanmDjNpATF/nqT1Qt9vUNivp/DM/NJBBpIJQ6r
	 wDd7kR57qUwa/iqH/ye/T/YO9scsORyE8ow9jxgrkhPZiWo+I4H0ZxGQqOGgXVmvvkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
	b=ujn/fwWg4k5swVdCtvnOVXUBc3CLTJB33prVbpLxhe6H/2Cz2ryXHEC2vF8Cir0JV9T2
	 YmvzRWG3v8Z7hQI+EzS4e0yX6rNDcKW41u9GaTLnCaZ+bsHGJteHBW0K2PUC1YKCQp8KZ
	 gB0vuLq1GVydNTvLVWjKwaIdQfMlmk+P78Yyqbc12aeVTu//bagmPrwPsnPvCZqEACKXo
	 B2p5ZwHeeNtnPfPaVU/m9rFk/WO/l3hLFa1/6GUE/oQV1poY1h0euSmCAxI3Ahle6DQL0
	 Nbf3U0KyVrb3Sk0vu/yoIx5z+aOOIYLCE38uC4h5URvOXQpV5eteByPebzx5UtR4DNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZKm8dQy;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13A9E606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13A9E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZKm8dQy
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71b7b706946so887938eaf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138237; x=1797743037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
        b=zZKm8dQyqfeNd2dpSVy5EZuVMBgmtHXyvmefs4fAGYgS2LYDJ0Fs6Fu3fKMe4O3VIh
         TG0A+wYTr5mKSYU2VJyFaaQKc1GB+SMuuPuqrze0dZWWjVB4Zd/ZkuyIdAjDUC4rbtFG
         sRW0nPe5z7cbS38dan5aG+hgBDjM80uqzOID/JtMC0iCmVok6ICGYSvfNhJE6xPctn8Q
         rJa6B867/ej2kzlNp0AgM6Q7yqDb2iJSBlXUzMcnY1qH7McbM1m3lA3UFN8DMRJzo9uJ
         JXk6F6Zmm8ZGTbeR9l1mB2CDPT71QV+2Dr4NoJi7Pbj/J+HhLWDGybE7ClN96EH5+BJB
         QBmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138237; x=1797743037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P/zw9fzRpEVI1nffwy35yqoLfBIwTaS4+03Fhq9w1QE=;
        b=nnkVn1rnppgnAZFzlwpJ4xjypSZrFIYTt2tmZUFkDGEEXVmKf4ZUPlTUIWQVh7bR6H
         ATINzkhm4QCzufu9nN3rVSnHywkRfCJ+9OXKCl77P2EldgQ0vMwJK8jOoykBPi0FEqeH
         T7wzzdexDCYbpD7cr4E5oH0HKQrC86XIO2eXfzNF9kOQE6Q0bJsFrmtGyVjNAlnFvkQV
         wxXk7Tmu2TSEvLcASv3VxI70HGjoPAFPpr4JyL+rPMLgAhMYS7zArx5IkfLTSoSl4Nmk
         Ah/7gFhyNlhDPgESog8gAK3+whjkEVjt9pAmfY6KGMEedGjB3Pds0AxfiGF4Qg+KfgVS
         qY5A==
X-Forwarded-Encrypted: i=1; AL+hErG6OkolOOPLxuuFVdoVoL6VhnjrNLwX8Rd+owBgInTt5zoVP/PZvo4SdMtP4ekQK48UGt4wEZ+pNq0cfKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/E4UocSRVHF2K/mginUQcrXPgQzl7fEx7R1PWzp89RPxF6XcSx
	341DOfw26XynZUG0mTH8SbQXy3OZxviNBjDR4NRSfS7S3yXWAVt3YThc
X-Gm-Gg: AZFdTZccqqKfPmvObDW7AnwCfkl3vA1+KbgEPfEPsKu6tbY6QjmvjOpHfa7bbLJMd3i
	cEcGCNwYfr0nqWlOxwKXxd+jbC3d9JGooZDUrtxaaq3CwV8TK3jJ/uQi4CiN/oAReJ6o12xIXgY
	NlrbWw7ez4XNNDUyresGCXQiT1jFW9GtIA9RXhr/e9kp7fC1qos+Z8Fhwm9y0dkOC5kYXzOB/Xx
	CFEp941lgp7T+//EhsCa6FYaJLvBZdop6uA2xaCOl7jJdwz7+7VjAlWHMY3FhhhLJ2y3Y66TDL3
	iqS0m8KtQJf8YOYWX0CgbVhwUPkgaQAD1pcO+eUijHCrRtF1dA8uJHYmc38lNcpceSeL+zf9hFs
	qbiNJrRNm0bn8ZmhU5xBeMfmAqjAxNCzCBkm/UkVtQyRLZRiaHwlAj5z7Jes70akQmwZt9Vsywy
	pkG5C/ilOrcAhc0WzC4iyL0bNlwSIIwyZkrwy8zQm1/TfcRJczG+peYiFDFWxN1cf37x2p7R70M
	L016dIG+Gw6sDxKvYSl5Lrz9fdAF/LtU5mGQyGUPb/hsH6U+18WGPVEQf2cxVyJ/btLRFf4DDY7
	d/yBOyCwkMxg1kZMH6B/uDfka6DMjX5F1D+HUZKRRWBj1g==
X-Received: by 2002:a05:6820:1693:b0:700:371e:ee02 with SMTP id 006d021491bc7-71c623c1e64mr3023459eaf.53.1797138236946;
        Sat, 12 Dec 2026 21:03:56 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm3766640eaf.3.2026.12.12.21.03.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 21:03:55 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v4 01/22] ALSA: mixer_evo: Remove double end marker device list
Date: Sat, 12 Dec 2026 23:03:13 -0600
Message-ID: <20261213050334.4145299-2-mrwillporter@gmail.com>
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

The evo_devinfo array accidentally contained two end-of-array markers.
This isn't harmful but not very clean. Remove one of them.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index c327b82c8d2d6..26846108a3e1a 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -196,10 +196,6 @@ static const struct evo_devinfo {
 		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
 		.controls = evo4_controls,
 	},
-	{
-		.usb_id = USB_ID(USB_AUDIENT_VID, USB_EVO4_PID),
-		.controls = NULL,
-	},
 	{ 0 } /* sentinel */
 };
 
-- 
2.47.3

