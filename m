Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044452;
	b=d9UoJLfLlFAzLO3USqe8o5zEcWCfX0UsOE2jBYCLberdJrUKKDcV0JUVulAxbh2QuP8m
	 tHaz23t8UWeIzLc4fLSL266M+rVPmHUwiAxRHebZxwDS40m/HKyuPHIRIIbEzV9uL06Hn
	 Rzv8bBcyG/2654ezZhbByC56CvBAsTeKYAosZj8b9NQgIgkItkwHzp7qTYb0VE12TwhLy
	 Ww2Xp2VixqyXeIVjzycgnxyAxxRn3ljN6HTVsIji/H1jdf8RfZaScLPcn2nRBetNNiPng
	 L/J1LjQGSwPFL2NRhn6T0iRhf/jLM5qJnUXNjRcouo6OsGKTt0QJWaGRY1DSzCRTBxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
	b=497sAT+e4iEBrBWvAKLmRwsDbDkjEpshe9kk6mPaUXl9AwpusaaAy+nSm4HCEPZPSI84
	 YJY8hcNJshLI7l7CU/Wn8HSklZG9yDQZzDj75rlb8Nvp4xFdjquRfAkWIcG2MAAggr97O
	 eJFp02SCNmgoSL5vAPwNSm8NqDjJAhJZIgQjDIXyLHYz9fRv7I/5SofJYE9TKNBA9nE7u
	 1onrU2nh+s2PdViyClnNoJshM9dqTi9+RpxYFFo5zdZUvAJh+04DCNPr698wPvLnsRBlb
	 F1VV/z4tdNp4ZxU/qf7hDTZ+ipFxH0VUr1pPvzusNBDN16JVVzhvP9XFXMB7Qr7wNfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxeDegaq;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AB2606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52AB2606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DxeDegaq
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38190551625so19713088eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044450; x=1796649250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
        b=DxeDegaqDPFuSfHDC2hNVVjX3Phk7ZdVfPD9Gqw3/n14N4/eBPE8fVW6trlh0VN/jF
         oOELHo+7CfsJN5t2dz2JEHxQ3xlbwbCn2/9SfvVh9OtmnBwIFvwh9upBJSl4UD8LNDx3
         6GJaQqluYaUh/zihKNZy9TNHoOoiM7f3koGxKKqe4brTz1szaN4uDqkpHkLWLNJA7BKJ
         kvXDXPIcwncKd0YtlxYx6ehPo+BRUlrlD42jbyA3cYZvZ+DUHxb27eGe0ZAEfS9DOyYY
         xRurIl9kdOJRZaQNl06Y/5CDXsKP13K4UC0v9/iHDWem0MKLDlSkVqhx4AGrw1L5Vpqa
         v1yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044450; x=1796649250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c0qePBNLIjqYYxTtxYUK6Kb8NrFRibngjjLrtD9I2j8=;
        b=UvJuEmjM/nb2apsOGtZZzr+et7lLsafmMjQvNnqEdo9pWoLpqrCkLpdX27kSjKyZJE
         TTWGesw65eN+zkMcHXzGlOMM5pDeMExiXtpdn4uBeAxcD78asptqDi8euSpZLk82iBqY
         M8z3gR5PRjhHpVYqaejvyxMAh00d1T65Z/TobAY8sjLqp83cTkoLnBOMc0SqBLXOH1JI
         7g+L7UcE/iYp1x0jVI9g8NozMKDtKQEqAXwnmhEhOfNH1XZXzaI0bI3FCsA2eAkcGr2/
         tqQf4pjIVbLoxmlhrYDNuoyjlGVP08r7bjxjOKSE2vOF3CYwnURt8+2twqml124UTvjM
         Mppw==
X-Gm-Message-State: APuU4Z/llftPInEks1YLkIu9AH783TAWtbfeBKy3O67Ui1/AUcHb8Nbn
	7Z0Pedz/5jbA0PMh3UcByjyAdDTC4I/io73cp6RhDVNd2qY5ZPqW7Irm
X-Gm-Gg: AZFdTZf2qiEu4ELvqKKhIGv93jd1x2Hlst8tY0JNFWzJeYH7s+jraapLAiXr+SB74JP
	Vgt7N3jTf6B0aeZEKaHWS/jLbvoNrjF5ubEarMrJWqs0G0Eb+x72Ar21yUca4twtAJvVea6AzeN
	EqyfQ7ZW1lju7uXj4JNpOV6M+2kwpsDo8meK1NuzNUIua6UspfFypjJubOI9bh+yW7NdI/HebVl
	QNcsAQIW/jhqlgWZJ6hHTPC1cKvPSUNZqR4OJA/Ed1NrHJ8SpJq5R1Uf/PotCUwxtAh+RuaHPzQ
	IbcO44XSLMa1/xU0ePrdzVAPZQZu8YvVBJdoOrSmOYL8S0pSKVu3CjCsbhvpUFinT+b5w5kzXMy
	L0QtE/suWOKkgi8mjOF2qNYOvKiNiPxAu04h/sXp6UHCoiRwFRtNmvgpNw8EqhJHyQg4WZF+o4p
	HFyeA76yhuGfpYkW61xbwb15I4zNzJDfhBps0DlXX67TwPU4RS2nGt7YkGiFmTMIQMP0VGUrUfC
	EkKLUJ40e2Hd7kErouqt+I7h9XCLJ0lJ3SBxKc9+/W9qj/9UNIGivJmvC1v7wsAuVLRh4+5bjbL
	Dpap6RnRGLvvgatkts7L2NyDPcSfpAd5rY+bmnzMGBjZyILetQ==
X-Received: by 2002:a05:693c:69dc:b0:386:aff0:6109 with SMTP id 5a478bee46e88-386aff061f8mr24543343eec.2.1796044450419;
        Mon, 30 Nov 2026 05:14:10 -0800 (PST)
Received: from localhost.localdomain ([103.170.55.66])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm60566268eec.17.2026.11.30.05.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:14:10 -0800 (PST)
From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
To: sreekuttan2156239@gmail.com,
	johannes@sipsolutions.net,
	perex@perex.cz,
	tiwai@suse.de
Cc: linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v2] ALSA: aoa: Fix GPIO notification IRQ cleanup
Date: Mon, 30 Nov 2026 13:13:10 +0000
Message-ID: <20261130131310.3114-1-sreekuttan2156239@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
References: <20261130130232.2813-1-sreekuttan2156239@gmail.com>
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

The feature GPIO implementation checks gpio_private when
cleaning up the line-in and line-out notification IRQs.

However, ftr_set_notify() registers these IRQs using request_irq()
and tracks the registered callbacks through the notify field.

Check notify consistently for all notification IRQs so that
registered line-in and line-out IRQs are released during teardown.

Fixes: f3d9478b2ce4 ("[ALSA] snd-aoa: add snd-aoa")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
---
v2:
 - Add Fixes trailer.

 sound/aoa/core/gpio-feature.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/aoa/core/gpio-feature.c b/sound/aoa/core/gpio-feature.c
index 19ed0e6907da..2549b660caa4 100644
--- a/sound/aoa/core/gpio-feature.c
+++ b/sound/aoa/core/gpio-feature.c
@@ -285,9 +285,9 @@ static void ftr_gpio_exit(struct gpio_runtime *rt)
 	rt->implementation_private = 0;
 	if (rt->headphone_notify.notify)
 		free_irq(headphone_detect_irq, &rt->headphone_notify);
-	if (rt->line_in_notify.gpio_private)
+	if (rt->line_in_notify.notify)
 		free_irq(linein_detect_irq, &rt->line_in_notify);
-	if (rt->line_out_notify.gpio_private)
+	if (rt->line_out_notify.notify)
 		free_irq(lineout_detect_irq, &rt->line_out_notify);
 	cancel_delayed_work_sync(&rt->headphone_notify.work);
 	cancel_delayed_work_sync(&rt->line_in_notify.work);
-- 
2.55.0

