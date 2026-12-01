Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117219;
	b=t6pGwo1gJ2N+za+SGsSXgVrA+iTVmJIuffC8D3hlYfpLdQLMJzCUMB4qi2nPlmghZmIt
	 xEk67NKjKpGIzjpBwdKSZZAkUNz/S8WysLfLd+oK7CvvAz24+k+NAC51QXzCyjbgkSz6j
	 QcYBhGMo93ehCzSlfSr1JRxyoTFZo4vUWk6dHKI5+oVVkCLgkhpaRTnMXqTrsOSSc2uRf
	 LEuki0TzIhNrA1TaGWpxEUw6R3UtzXTpou6L1g8CNtWRcF4xN9VfoKsThYU4H2/8gcpVW
	 bGaV+4ZIQohvVkobN8JdQ3yzmQqopsQLG4KTcS6fSXSQVzXo7Tk/EoBVZfor6bkd5eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3WSqUklcOamLXyNZBguFhOB7wzCWPxSbmEb7EC0egrE=;
	b=1t1qkadVtfS4gwpSQ7y8znazxrDD8p9AzP7y3dK5rQPK38v6Kc+WZzwohqYw9zpdaZR6
	 v0EpqOG0mHuAYxpX1X3WlDPjm7J1xRkgeyJH4jfM7rj2J12C+lVBbB8dk2uoSssXRudSc
	 gdVJtkQcMKRp2WCea3+m8UTziVuM3l7Emy7QnLLXEigDAQofLrieXgicSm/nBUIxO8x9h
	 jh7E+6aKFnuJyym7cXxCfIS0NRoxRHHbEkAyLHwAlDmVjOc2VLI7nyanTDHdYP7RAAjH7
	 4/aWHIR7w2aL3QGonPzPU7ZFNnAzzvt/5Pb5lWWmVoFdo3k8OFRWElrtyrWeI3CSTxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1dd81gS;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B34606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:26:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B34606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1dd81gS
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so146649225e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117216; x=1796722016; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3WSqUklcOamLXyNZBguFhOB7wzCWPxSbmEb7EC0egrE=;
        b=G1dd81gS19klCXHGm7RHumVJ3GnRCEK38EZQatf+h2I68M8nyZhajtMrzhuqTxlE8I
         PrODKi6eJOLrckKXAEfFecGtVjqxD8iJcoNX8bmQUs0H1a4ErBwb0wfg4uZ09Bsapw6T
         d+vY7Q6Ss5XUNa6NhNZ3V+zugxk294bMerg1dNPnwDKtXoqq2sbxGNqy5hfxHGYYJESD
         sGojWQDjoV2AqnbGNKQV7fhlF7PKuffyScmYlm1eOUdz8UfAkHPo584IedTPEEuf4TgN
         qM5g7uo4op5YV20jkEYUqVz4FZm/2IFjNOOgwKo4jCvkW728a5FnsC2H5F1TiE59xhp2
         8bLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117216; x=1796722016;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WSqUklcOamLXyNZBguFhOB7wzCWPxSbmEb7EC0egrE=;
        b=juIIpcmwo8qNj4BoGZAQaJDU4KMf+Ef4rQAkluu2zrd/RJBd1/9WHOxNcQyiw/PwA8
         PWcIYVt+HauDtBf4zyiIq/hxJdHcDyWB+/eEnVqb8AyOS75BVr3YHUVlmTnjR1/ur+K3
         bUM2in82x8rDc254P1c8ymekv9sXEpa0mKiGdAtb+ulFH999OQolqPVqATcLo+2wzu85
         A5hh3BGFo3/KXprTJLieiq+E5XelIZ9b75JMWUtR90o7PFTcUu/MEwWFjqJINpdDxahj
         Tmj3E9v31JL+GVPi2rKcIzwshsVZ9Tu4hsmd4mFhWXLlumcfukEVx3D2KrsFnVRbu35B
         Zi3g==
X-Forwarded-Encrypted: i=1; AL+hErHwi/T/OoYt3qp9ynnENi/gGrwCZt0A7uCxgnkvjFQirZf54R82JW0JiysrP0aa646pX8pAvHfGVPvQTBg=@vger.kernel.org
X-Gm-Message-State: APuU4Z95MweqErw3Rhyj4JvmgCJtRNKLIy2VQ15FVHa4oyQt2xuzqN1j
	Bic1Bd/+tPIe9+hiTNdK72RtpHcw+WHzZoPIzmyI3Fst+ct3FmciVvBx
X-Gm-Gg: AZFdTZcwEWF7ghafrpu+PTGaG+LkOZXzuqtlZRwx/wKkbwe2eP271nDCO9gTg/2Aow/
	WGYErnuYH7oqTnDs6fYT48BiY1rv0lyVryRNWgH1qCWrAPvsgLSSHiKJws0gqOT/KCioIv2+H31
	7xkhzBr87rwPbjRfWs1GuXsgJ93yGzmX7LonzBxCe2RH9dLsZGAZOk4ip6Cw1DqwUAjn3dGXA2v
	MVCLseJv81bLIm1N5o1WT4YMvmZi9S5q8kul1KlnkGCl3odA/RsqKd9q94uYCAcW1yCDWF2WX1V
	dmuMyu+9LR9d36E58Kgxn3m/CiCpBYnNBToCi93OaKwy5FCK0VjUhaAQUXM44f6Tf90tvbUjJdx
	riLLBGjFZRu+mfDux38SWsQRJAW3eaY1F4+w+XjEpKz4gBu/eyuv3gEU2j3bkfZl+LXs3DLD8jD
	1BBChYtdm8X6cFLyI0uk3QuA8WPssrUIBHZHFxYngr4kI+3M+N2UqmIkuV4M0W7Rx+4h2/gk2tH
	dHJoj6jSFUizxubyx/XGu5xArusXXgpqqaovUEGC54gmEoPQyzYuCzeZMH4p1lXGnMk56EU3cfX
	YGs3M5A1ke0ErJLGcAQthpj1/at4U+uLnqy0X3e3Y5nLYiJrUZWCwJk=
X-Received: by 2002:a05:600c:c4a1:b0:4bb:cc50:1ff7 with SMTP id 5b1f17b1804b1-4bbcc502006mr59955795e9.2.1796117215926;
        Tue, 01 Dec 2026 01:26:55 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm66497083f8f.47.2026.12.01.01.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:26:55 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jyri Sarha <jyri.sarha@iki.fi>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v3 2/2] drm/panel: simple: Keep the enable GPIO as left by the bootloader
Date: Tue,  1 Dec 2026 10:26:51 +0100
Message-Id: <20261201092651.240295-3-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201092651.240295-1-maximpedraza@gmail.com>
References: <20261201092651.240295-1-maximpedraza@gmail.com>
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

The enable GPIO is requested as output low at probe, which turns the
panel off and blanks a splash screen the bootloader left on it, even
when the display state is read out and kept.

Request it with GPIOD_ASIS instead, and set it as output when the panel
is powered up, since it may still be an input if the bootloader didn't
touch it.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/gpu/drm/panel/panel-simple.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index fe93f59c1d8e..01db22159149 100644
--- a/drivers/gpu/drm/panel/panel-simple.c
+++ b/drivers/gpu/drm/panel/panel-simple.c
@@ -336,7 +336,7 @@ static int panel_simple_resume(struct device *dev)
 		return err;
 	}
 
-	gpiod_set_value_cansleep(p->enable_gpio, 1);
+	gpiod_direction_output(p->enable_gpio, 1);
 
 	if (p->desc->delay.prepare)
 		msleep(p->desc->delay.prepare);
@@ -664,7 +664,7 @@ static struct panel_simple *panel_simple_probe(struct device *dev)
 		return ERR_CAST(panel->supply);
 
 	panel->enable_gpio = devm_gpiod_get_optional(dev, "enable",
-						     GPIOD_OUT_LOW);
+						     GPIOD_ASIS);
 	if (IS_ERR(panel->enable_gpio))
 		return dev_err_cast_probe(dev, panel->enable_gpio,
 					  "failed to request GPIO\n");
-- 
2.39.5

