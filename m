Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798150811;
	b=Y115FOCqr90/+tJMSHurA50tlA0H+ydLYkmnW6GOUM+U5lG57o5BolCeM3ImZEWxyXUp
	 q41+ze1nPflIRK5EK/BqWrwQzIg7euy8RF0Qn2DxU8Lq4xGHPJSvw7ZxmsLanlGqb9vhq
	 HK3lroxBDkEJKUokF2ugruKUrbMY2h8iC4gjAXOo/GS89hUrgYTgevmn4VL91Er9/W9+M
	 1e0C+vSN0A6YwmzwVP+yCpksv/r4jEN4Na72IGnL8fIb1VT3DvPC3RQO4BJdUOJECeENb
	 vYuZlTB7+dL6CcenbzhgetIVpw9nQNjKMBBc0sdw8bjZt37g57wZyc9raCAsxEwN71A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798150811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Cc:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
	b=AKKy2sToTogQNxANE58dUtKHtBTG9Tmg6853Lg2b9wyIgpXZvoYobdS9Byt3Oz6wIuSA
	 nViouNa/nQqPiJz6SkVEweo42PkGGrKnTvlYucqxgD7mjsBe4593ImhyDEaegKablfyPg
	 SBWV8YZrhwkxYEKeIJRpnDGtp6szglVlqKAtonVaQNG3GlgO73fsteAZusTpv3KyJJHhh
	 KnOrJhV8eRdm2/qQ1M6aZPa7yN0U6N/BDO+cqwBiwUTQ2XREEyj7QQ4shsu0ugSW3BUHv
	 3Le/L4gflhJT/kSmHeC5iUWMmvhrTpmy0VyFWy7zdV7yaoafrnDOYcgZm0uNDdHrH4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVV71ONg;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD9A606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 22:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LVV71ONg
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so31046071fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 14:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798150809; x=1798755609; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:cc:subject:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
        b=LVV71ONg93KY1W8QT+XfT9feRro7cQzw37EaBnXg0VPs8Okpk4rcPE7YB9q66PkuEh
         8bNALAbVmievRrt4201WTBBDNBOwwQt8wNAZ8F6rMyqzrQrtP0E1U14Hm0vi7EsiPp4J
         uzwZQTssXAnRou5LLhV0Mb/dTDtP5soGfY4KvD1BiXtHUgoP6x9GJPAD+2U9/jDDzaYg
         3xxvPTffVpc5CgMl7MXXXJWKeg9wqcJebajqm//Acv8rQ0/HZ/6lUI4yRl/bK9aQfedM
         Z2lKPcQg0wYvrvtTkqWCrjiolcFBayMT06XktYPim4D/aVQiqfJ2Qv1FqYIBfe++Epbm
         2t9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798150809; x=1798755609;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:cc:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXpwWtXO3dgTynIMvHX62dkLfw/+DZY5rjVLH52qHVo=;
        b=g5453Do8UIdeyC3OgoFJ4aYikpNzCEpinFUHFWyy5i43p5iHjcvoqxtKZZls4ANodu
         EPFALry8WH4dnr31U1RRzRX593uFbeZrrVBBHheiCBm3OTjSrzRfDDopaDBq/Ua/6uTz
         4+8DBHHbmHKmqliIy8HEVc7OURNK3SKrve7/Ax4ReXM1+wEDcCzwPxowWyyIGRylqL65
         /cdUITOOcU4RCCb0nNXQlPppuoOqraNaYPffuca15LlO4PPyxQ3jvUSsIdHelchOZA3U
         s2/iSzcLwWa4tbGc+4Kj6AUGBdaP1jHxXBru0eCFbIk1zEMuviVZFeywLYra3pYt+Xbd
         +dhA==
X-Forwarded-Encrypted: i=1; AL+hErF/LuLFyved2ZU+oQdl0pSNnJ71XD+FQHD7kwAsZd941r2l/fkQt7/piiFMkLGdxC48tOEOE1Z8zmKhsOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeK3estUE14twSzKzoZ4P9O1XUEPIowFhRDBR1GgIhV2snpjzl
	2OVjxODOoJ6NqldZg8VZk9Vp30JkiP0ei/j7cGwAVIfVadkNmWNsoEIL
X-Gm-Gg: AZFdTZfVI8e9aE3hvRd/w11oEISMms3xIGzkMx5xEgezqVodUK9fpGzLijVMlobC+FK
	RnWYrTymiMUDIY1JHi653TTQb4a9gBnMKqeefOb3RMtKVBQec2eqw6uBpfhksPtgIYlKAeajLQD
	A62cJW7h01NNvBoSln0hVN2j3d3opeBl83LXFa4coIX2YmxFQLMr2QJ7amjnduTUpVzBrDgQJB7
	Y6+l/IYjVO4FUt5cK0sbTT2O0SPac8AAWzjONqXF6QI0DOEkNOFBjajKteG+iNfrKQIZClsTVvV
	VDK5+OyDgiSqq87Bt+cDKv5ifsHv6tqZbKniVeYX40qZvzBvVzk6+Brm8niMlHyFNXzF11iYQzm
	a716IlZcmjGCk/TmjLzRnk/CpuVAG4qau1uMJ13rgq7IDiREHcEnEo06QwJ0HsTK0o+D6QDDQmN
	IBNfxIticH9pD04UEXOTmV0DFi2kX0ar8HXuAYKs4mGEbWIC9TAsgDUXZlbr0xbfEPsGtkOzfJS
	1vgHNKT+yoTeBYvKPwHVwBVBVwb0nBDW9yFFCWQPw3eLjes7fYGISah7w1p+nJMEOindpQJ9DaJ
	2LRLWTS9XmAN9iyxHGi4ojRTvzgPW/NS6fLQVJeYOhNHIfACVDEJdc7/owyEa/Gxg09gefHLTCo
	krwxXNg==
X-Received: by 2002:a05:651c:984:b0:3b0:4980:a116 with SMTP id 38308e7fff4ca-3c254b1f03dmr23382911fa.22.1798150808866;
        Thu, 24 Dec 2026 14:20:08 -0800 (PST)
Received: from [127.0.1.1] (177-35-53-37.pool.ukrtel.net. [37.53.35.177])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bf722cbe44sm37457311fa.1.2026.12.24.14.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 14:20:08 -0800 (PST)
From: Oleksii Voronov <alex0plays007@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Subject: [PATCH] ALSA: hda/realtek: Restore mute LED on HP 250 G6
Cc: Jaroslav Kysela <perex@perex.cz>, linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org, Zhang Heng <zhangheng@kylinos.cn>, Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Date: Fri, 25 Dec 2026 00:19:43 +0200
Message-ID: <179815078385.17714.12568326150446907586@gmail.com>
In-Reply-To: <2026-12-24-1-daily-reply-0007@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-200-sashal@kernel.org> <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com> <2026-12-24-1-daily-reply-0007@kernel.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Commit c7096486dc64 ("ALSA: hda/realtek: Fix quiet speakers on HP 250
G6") added a PCI SSID quirk for 103c:832e. Before that, this machine
got ALC269_FIXUP_HP_MUTE_LED_MIC1 from the pin quirk table. The SSID
match now takes precedence, so the mute LED fixup is no longer applied
and the hda::mute LED device is not created.

Chain the speaker fixup to ALC269_FIXUP_HP_MUTE_LED_MIC1.

Tested on the HP 250 G6 (103c:832e): with this change the speaker
coefficients are still applied and the mute LED follows Master mute
again.

The regression was spotted by the LLM-assisted AUTOSEL review of the
stable backport. This patch was prepared with the help of an AI
assistant (Claude Code); the testing was done by hand.

Fixes: c7096486dc64 ("ALSA: hda/realtek: Fix quiet speakers on HP 250 G6")
Reported-by: Sasha Levin <sashal@kernel.org>
Link: https://lore.kernel.org/r/20261221171316.1184659-200-sashal@kernel.org
Cc: stable@vger.kernel.org
Signed-off-by: Oleksii Voronov <alex0plays007@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2cc76b251..7ee8fa4fb 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -5226,6 +5226,8 @@ static const struct hda_fixup alc269_fixups[] = {
 	[ALC282_FIXUP_HP_250G6_EQ] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc282_fixup_hp_250g6,
+		.chained = true,
+		.chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1,
 	},
 	[ALC282_FIXUP_ASUS_TX300] = {
 		.type = HDA_FIXUP_FUNC,
-- 
2.98.0

