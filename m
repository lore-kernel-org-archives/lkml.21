Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797805118;
	b=4glS61/n55KIS0HJELN0ezQEwr5EHesOYMjF1F8TufOsXrtx5mxudTHMF1terqvcHNXc
	 +DX6FdIXd9eca3BmQe2HlXCE9b5/Es6pO3Di+fWUkY2+d/ed6ndQCswkyWHVox2y+FVJQ
	 rKgK9I9eVwMzV/4QYVgyzQQ3QIDIdn3EfEUzsmHQB0tnDTosDWolJSoyKfZInxyDfbtv5
	 H926X7zXQc9b0YtXGGYopRPAAjm3JWGKPScogCbjAUsvxCzir4MTSu/AmekbZ1bOpxJ+7
	 5qyN+KY0gxLByqgpNDeeUQbY89XH2ee74FX6opI8sQ3ef0kI5Sl5pyYl1jvID3+iBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797805118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
	b=RVvcC575alI7+NRu4x5Cd8lakIt8NaofhnUgfvMeh06HPC/PKWlpENPRah4dMRQ7zzsU
	 IIdLvcH0L+73KvdDm/wkFaEwyCELKrXxNuhFNB029ghHkFV3milOerQhPbMxfNZC4G9pi
	 RojQ3nYWpNy19kyAvYL532Rlerws3BzRKh2xwIMDN4hopYhPHkI8j69DGmJ2e87eY0oEa
	 V4r4o7czjPMobtmSO25e4wKjiaA8voLyaNCftt6CBfD/Zfy9CSRZlDKR0dkEFTQ8OSv7R
	 vIZz7MMOjMo30TyOFQ5Nt2li3MYyR2beYBTngU3DjDfJAh6foIe6Y+KBki3CxeqFJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZIr8Uu2;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85AD606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85AD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZIr8Uu2
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55995a9ca3so486155766b.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:18:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797805116; x=1798409916; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
        b=yZIr8Uu271O+K4lObxS17eYUNZf2knLjkSnTz3XHsYwK7FoczMQoKtTJ2Wh0gz/deB
         4w2IzEzvekcto2taJT7IHjja6hBxMP3VA3NH2/poYucCpx0KSAYCuwWmv871HL1WOJja
         oImkepOoJMU29C7WC8tTOR9oUqyeu6643uNn2+XTgUnXL5iCP5R4ZxzV/nwwBdkpXYch
         U3kigTE6DWEqHB5BfAKyxcCTBWGKQJ15vT58NbFbim3zWmOCUBxCbVZgX6SaraEswFDm
         8VCRsJijr40qmddQVGEabGO3bo41Nz+nYE9byNUqxDsG6dKihaczpxkTKvJ7qiU6MRCv
         EQMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797805116; x=1798409916;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ocCtVV59KrnN5y47e8CulFqGEqZiTmHUe34uoe1UJ1g=;
        b=uCLEBtohhfl0x9YB6T58GhbTVIHWRnofhvblW3JQsEV1LrH9ziPg8zGhAGz51ZLj6z
         9e00N7sBjUE0ys+sqm96/t9xVhYXvRNshaFS04OWy9d+OgIISHBYgW7J4kOuKsczJThK
         g0E3IwfZynlJm7PxvebdpkRK76S7PRJegd4sIYytOlNSVjsZHS8cAYixzkROtiMll89q
         /TZ8Ebz7sW80L9FFskVXzBFLWftfyB2bTKaFVnAbPoYLGERd9r0qelcoMaj6/k+5RFc/
         OViR09tlaJmZLxgIXEu0ELTINQ2a+f8pWjnw+prU2lUOZCvW7yA2whragIZL3G6XLVE9
         eKBw==
X-Forwarded-Encrypted: i=1; AL+hErHPBL4kvAW3x1MRV3NE4uPQGo1HuMdLqNh/IyXFJHmOQcaToeHvuaoo/RwFLxvhcz2GwrQJpHw80yy8sH8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8UO3MEUDk9XHZwWZzOTTv10ypFWyeukj0/ZlfmsjfSMK7MCyq
	g6pgN9/nKg91AmRbj3EfcAKeGFbH1WgSnA9DBMntU27V4+f8qseCjY++
X-Gm-Gg: AZFdTZdMPpYfp/+bUib0XNRVi9DnPpN4EGV9gmbMUXUyUVLUx4NTqbcyQwAlwLjJdM5
	6+8r45tzGG2FjQ3f2AYwyNArdexaY9a6PetSVQGGIHfumoKsGjZeejC1qVMXPKD4QVrrEbMY1Ob
	4sITgnK3Pvqwo1m4wPp49YGQtv6TTC42niC1zJcPvu49R/+kEUeFwR2bqSiWetBJG2aYrQdUYOj
	Hprv0ZduBIeLRfPkYkMQHAavIp+jlZ35hxPdQo/vm+owI6ZmHmA5x/c+IMtRQcH/3Ob5sdIqlUa
	fAg8Z0B4GQI8g9e5bnf9eQuoA0grV4qFDK/Gzu4E+2B4aJj17wNiBZm8HMtWO8Dv+/tbRXYI6qo
	2PIsXrp8eijLJT3zQ5vRDWlyyZKVJg/mtx03vXbKuxXQI1lqxSuyI6w0RpPK1ygNytDTY4dqxc+
	JM/hsP5Efu25JXDLe5f9TADPye0C7TIZw9MnzetYOdEHm+6hgVAcsd/T0YNWV2SOpcBWtJijN6r
	9q7HOfZthzEJM6aLQ3Sn87/+ejLvT2n8amnxdMXMWMHoycMeMLZvj8FNOlCa3Q7bCCcTXaGqzX7
	KvVFofQoDC0W+3GqRq2HbUac3y0Z8e8PaaXmLYDKnI9geuqLlw==
X-Received: by 2002:a17:906:c108:b0:c55:9597:ce0 with SMTP id a640c23a62f3a-c599c6558femr302714366b.12.1797805115840;
        Sun, 20 Dec 2026 14:18:35 -0800 (PST)
Received: from debian13.lan ([185.12.23.156])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374fdsm131650766b.62.2026.12.20.14.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 14:18:35 -0800 (PST)
From: =?UTF-8?q?Mateusz=20Trzesi=C5=84ski?= <matjss3346@gmail.com>
To: ukleinek@kernel.org,
	krzk@kernel.org
Cc: alim.akhtar@samsung.com,
	peter.griffin@linaro.org,
	linux-pwm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] pwm: samsung: keep the output running after a polarity change
Date: Sun, 20 Dec 2026 23:17:14 +0100
Message-ID: <20261220221714.982616-1-matjss3346@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pwm_samsung_apply() stops a running channel before it changes the
polarity, but then decides whether to start it again by the old state,
pwm->state.enabled, which still says that it runs. So the counter stays
stopped while the PWM core reports the PWM as enabled, and the output
holds a constant level until the PWM is disabled and enabled again.

Start the channel when it was stopped for the polarity change.

$An AI assistant (Claude) helped to find the bug, write the patch and
test it.

Fixes: daa986d5f8d8 ("pwm: samsung: Implement .apply() callback")
Signed-off-by: Mateusz Trzesiński <matjss3346@gmail.com>
---
Tested on a Siflower SF21H8898 (Banana Pi BPI-RV2), whose PWM timers are
of this kind; OpenWrt carries the support for them. With the output
running, writing "inversed" or "normal" to polarity in sysfs left the
auto-reload bit in TCON clear and the counter (TCNTO) standing still,
while sysfs still reported the PWM as enabled. With this patch the
counter keeps running after each change of polarity. I have no Exynos
board to test it on.

 drivers/pwm/pwm-samsung.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pwm/pwm-samsung.c b/drivers/pwm/pwm-samsung.c
index a30bd7c305ee..da76774ffa6d 100644
--- a/drivers/pwm/pwm-samsung.c
+++ b/drivers/pwm/pwm-samsung.c
@@ -455,7 +455,7 @@ static int pwm_samsung_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	if (err)
 		return err;
 
-	if (!pwm->state.enabled)
+	if (!enabled)
 		err = pwm_samsung_enable(chip, pwm);
 
 	return err;
-- 
2.47.3

