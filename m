Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374456;
	b=R73w15BR8i0plPGMT7OSq0/vQ6xFlvrDLMhyR4fL9UdNelCQ3ukpQYf+1qGFwKu4SQD4
	 HP5yITJgvHrKcoI1+uIREkkQQeohHUISO5IJdwiV4B5IdY/hup4raTAB/S+/j2Lisnoyp
	 fJxK7AAhnUVZvfn2rx0O3KVeNagWWM2Hty1XDu8BkhiRHOuMyi54u2jfuRAZ87hzksOGn
	 AfJEwKpprgdqSv03brR0KjPAedDgsxjfZ2vIHkLRMO1StTXItspOWYrJf9675A9g3nv7L
	 nYUCs0Nu39KfiSsW0oPkdwqkPkronI/Izk7HUT5a5KLhjMUzl+G5ggY35Gqrb1Oqy5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=;
	b=1sQeNS7P2QydkekADv8v1v6kSO1dBbvXt8+Oa875ccCDMRoHpx0E+kk2+3/VEs+1HcXu
	 KwIE/hdvjGQRfNOkVDLsmQ2ceFbR25Iugxq5yh23YMrrhbb0rnYNecVFy6aYsvrSrFiCU
	 ZBxutgwDJ2Ry5wOBxatt6qfNXLyba/7yDThTO5fNH4TeBNLtgGUSK5FewjHfEAEcO+tde
	 nM7GYGPswjw4sAtDcLo/D0rvQx6cZQjIGKKSnlMHlPem4E6aiA3h3jD5boJTwNVcSrXwb
	 fDvjYx4B2JzUYPF3T+89mc9W9QKEknNW726pNYGZO8EnWPS2Yte4IXANu+l4P83HRAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K0N8fuCJ;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D501A606A682
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:40:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D501A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=K0N8fuCJ
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b620482f57so1067089c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374455; x=1797979255; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=;
        b=K0N8fuCJsnmJVO7szSiCrDnXlom4UGik06Kl106uKrYPBH98aF8teNjVAyD2HUzJa3
         FveXlz8xDYRY/NBCH2iIO5QOCUWGdaFuSbQSOznlds2gv2JL56qHSPETtf0YxDjp/Vko
         VBLRHiatcZoLI0ri/gh/ns9+uO7rjRxX+dHu7tGacbTWRX/LZ8J9TgnC/54oP+76zG7n
         +uadN589h4ehQ9SUiQwl5wPJ8jMJ+mbR2FBFgNXEb5lgaAVYz6PyTpzcWZ2SEJnf3zmy
         xHhVBn57GWkknYhqCUBwa8JmuFrFkI3wKsonhnmEMlJE8Oyw9qafO5re3T2AX/DswZJY
         wDXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374455; x=1797979255;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54LgmuyRp1qNf6ynYzBzLedGKmy32YS95DdOIYchk8M=;
        b=enGpVI1NjiaP5MkysyLPTpzBBLsCgPe5K/PExB7qRldage1L0TLwccCsg1w22ABJd3
         DnQLjyw3kx02isuz6wsWcCQ6X8/1XuizkpTfM3YFANoxgabJbFPNRUbyvLsk1VUj0P0c
         i2kf9lbwNtdIgTsg6c8T7eVP80H065JIjg7qay3/TPkbEmaxJZFZ/rvYxSrWxixRtIQE
         GL3P2ipM5X7MMClNazMmfT/N1wCrfhU6UJH34un22eOsztJ1RILoHE1eMNs8lhrz9Vv+
         Y77CSzsiBV/KoGVkB7OA8T3ZvA353MkMjAyUgw+Yhb9HIXtPZ8cYi4giHB/R/Yrzl4I6
         +IuA==
X-Forwarded-Encrypted: i=1; AL+hErHkHuX9ymCrkN+Xwm0ZcqBIuCa1uA95TVd1Zj+bReJMEp7t/iAG3m2EH1uzXQGn0E99Jwl9XSmlcKIYMVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1S+Kb8SOuwtnWYIsDI8wpXNk0PGFXoKpm5J8h6qBZUXZTeLj7
	uLstg6WqKuiHOx8AI3RtV3WmaN/LW/hM9lvmpg2hYfekPF1iy0WYKSx8HTIysrct0GVNRni1pVb
	oYHS3DSF8qg==
X-Received: from dlgt2-n2.prod.google.com ([2002:a05:701a:cbc2:20b0:1b6:1b93:182a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701a:cb88:20b0:1b7:732f:f18
 with SMTP id a92af1059eb24-1b8ebfe4908mr214978c88.11.1797374454683; Tue, 15
 Dec 2026 14:40:54 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:51 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224051.2181247-1-irogers@google.com>
Subject: [PATCH] ASoC: rockchip: rk3288-hdmi-analog: Set .owner = THIS_MODULE
 in snd_soc_card
From: Ian Rogers <irogers@google.com>
To: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Heiko Stuebner <heiko@sntech.de>, 
	Romain Perier <romain.perier@collabora.com>, linux-sound@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

snd_soc_bind_card() passes card->owner to snd_card_new(), which
triggers WARN_ON(IS_MODULE(CONFIG_SND) && !module) and stores NULL in
card->module. Subsequent control and PCM open paths call
try_module_get(card->module), failing to pin the modular machine driver
while audio devices are open.

Set .owner = THIS_MODULE in snd_soc_card_rk to match the other Rockchip
ASoC machine drivers.

Fixes: eaae2ea73593 ("ASoC: rockchip: Add machine driver for RK3288 boards that use analog/HDMI")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 sound/soc/rockchip/rk3288_hdmi_analog.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/rockchip/rk3288_hdmi_analog.c b/sound/soc/rockchip/rk3288_hdmi_analog.c
index c6b0218a6b6a..036bb958acd2 100644
--- a/sound/soc/rockchip/rk3288_hdmi_analog.c
+++ b/sound/soc/rockchip/rk3288_hdmi_analog.c
@@ -155,6 +155,7 @@ static struct snd_soc_dai_link rk_dailink = {
 
 static struct snd_soc_card snd_soc_card_rk = {
 	.name = "ROCKCHIP-I2S",
+	.owner = THIS_MODULE,
 	.dai_link = &rk_dailink,
 	.num_links = 1,
 	.num_aux_devs = 0,

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

