Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417661;
	b=d+5E/Ob04w0Rq1I6flyvosr7J7bkMoyMLy0+Lg71UUQBxtDqbwrroqmA9VQe+8qT6nZw
	 aLdul+BzfQLsMmLXtSFTxdaF+k2S03yQj5d3Iq2J89lpJFk0EZxFDJpjq8rzb6cV2c9+F
	 5gohxtNQ0r2+aKheu5ZiYhPJba397M7yF+q2xaxn81PyA5W8Va1RXca1lDP7wpYDszxtQ
	 1vr2qr5WI7gmLgxT912j/1woHZ9Oa9vEqAe8b7Kf2hAmzOS61yga3R4yYnWXWKYfhlBxa
	 QdOcO1uroLQ4OkwGEqcaCOnPgPVBiQqTa2TiAr1lRHMYOKNVBdRPvtmYHZmtwORoCvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a+UcHU3DKYHLe0gmdSTkg3JeSjay/qdGPVSUGt4qiFE=;
	b=zkOdwXl2HYHk6ezx0GmPrUp/tlElRNDQBY9PQml2zQudoubkh7Sfck6rpkOLbfXFkgHL
	 GCIV0fo191N+EPieURN+gitlILI1662KZg00TOuLRoE7xF8zm3CUqDObfyfCW0ZVPigjj
	 ElFyPnYY2aDDV82xR1ZSz7I0bDGUv5xzv7xVxHASjmEGN4RYnh/U6YAG8E/OGnk7nz1WE
	 214isgV9hgdQU+6gHU6Gx5CTNz6Hk3aXyipEPEimOdxWfTmmXfM51BvzKhjgrCJiOU5kK
	 oNWXKFcqGNq9w0e8zAUAq9fGfmF6zHzl2ndW83BnXOdr+NSOk/6xA+o5NzICjylLuTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACRieorR;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1726A606A690
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:41:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1726A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ACRieorR
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-492690dd5daso1406678f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797417659; x=1798022459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a+UcHU3DKYHLe0gmdSTkg3JeSjay/qdGPVSUGt4qiFE=;
        b=ACRieorRsrGTflJfSJTUVye83Ne/zIQeN3ajSERDuGc5BsQPh2ao5JaZYJKS7bo4Ah
         VtNndOrfPX2WTn2Ke+uYh6Z3K8MDsG5ZXBDI9rvU0ASBFzOKfLKYI0IVWTxAXFsbb6NN
         m/ClmRUosLMO5zSxQWjgrpdMslnqdmw77LCwLkEDIBOz6uwQe7uJF8Q/ScYOXgK0lmfq
         ARxZs1mgVVMrR3lSPykMUZO7d8Og0+ZBjFMkLmV2nrEE6OsTdjR1kGPVB+XCZqse+brE
         UjbEai9tfyLX8bP2A+CSrdNij7Faqt0pnfYuJD8msJ5HF/3Tg26fDlf7I984TZbQjynR
         NTUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417659; x=1798022459;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a+UcHU3DKYHLe0gmdSTkg3JeSjay/qdGPVSUGt4qiFE=;
        b=YgFM3ZrOrRL9TtIfSHAA89WLiVJrKJR2Eb2+zK1fJjtV/KgM4j5EcztvzgEEQdXMxM
         JAsUdz2fNMmJm09ag5EnYWVRb4Y2h02+XnFGRWsvk33ceS1YNN+CAzXjiUfLkeAiwEWd
         Fpvm8atgk8mZRbDVM0I0lOuq1uco8F4ALzj26m22YSwAiTDIRHGT7cogtKYt2pi2JZsU
         EfHhqOlo5J+5Hdt/82Z7iQ6THE1Cz9Y+VRIitKDUeakAV+V9kjUPg4L//pULiPgYHarn
         PTV0YZz1SOCyGSC074QD8H/umjiYn/JEG0eGDfWmwfTUWDN2iENb/Ron8wfabUOv4pnF
         zEOg==
X-Forwarded-Encrypted: i=1; AL+hErH0NUpA5cR6ZsXmUsavGguI6dhyiSlKJO14V2RnjNXZ6EyFFGBjxy4hAmqjGRycLPsty026HqBMrq+nZIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcdt1VcTLcTshju+ynv8VJlAl/J2h/caXBZ8We89XaFYOt1iaV
	rMZLLv5FgaoqwHZEcDyFVCrLwHmlOFyE3PrWs6oKIxs8ea8PHL+i8Cvd
X-Gm-Gg: AZFdTZdGOeNSR9PKKMYdTepgt951/G0avQoVFy/zAnnY98oU/IJXnGPCnyrv84mYBbh
	lBRBF0kr+zJQPLtWoVc8zNxM8Ri0DK3thlau4YKk0eHTFFCJiqrvKIMtI0alOAibre4XubW09Ao
	2/w8BLURSxnNfLTTQ91FQwr3FqjPrwSY7jProoYhr7DoBICKpPiD6vCliIXR8oMmh6w6WZhrfIn
	saHzlIyIihrNsKA16mKXX3apjYzUFDu60bP69sXdAdXQPag0NbnzDlaZQFRy8AdLJL+mEQR5vLn
	vMoTVuQ6KaR/XvA5JuBG7bGdppYI2o5YkcS/K583OTh81buJqOqD+ZkNUYXmyhJ76xCqPhHiu81
	oIhHE24n8hxPqS0OkORfyv7XiIHJepsBgWtTcljDj1j52N0Oj0k0CBWYs5HSpNlFwLMz5CbqlQp
	a/hyFUKrDb5Biu5kYbsQkQ2G2t+s1FzIKoqtLnfr7MIEJhrGXEcMzaX86EgH3QJu88UK9+JXB/Z
	LEcZW7kNJDUKYUZS+j1iBALZc1ug5kvPGdLVLFNYfYlVpfLnimqilBdKkMCshF2yeypHDzzZVZj
	RwuT4pP36VuZaWdGzJBzGU71am96QMhsfdLa5em9oQSxeqASwtSzD0aU76EYzNbVXdPgyjLaPsX
	sUMA=
X-Received: by 2002:a05:6000:1868:b0:4e9:542b:5f56 with SMTP id ffacd0b85a97d-4ea7eebc360mr3353113f8f.37.1797417659369;
        Wed, 16 Dec 2026 02:40:59 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e640sm4784380f8f.16.2026.12.16.02.40.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:40:59 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Jyri Sarha <jyri.sarha@iki.fi>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v4 3/3] drm/panel: simple: Keep the enable GPIO as left by the bootloader
Date: Wed, 16 Dec 2026 11:40:53 +0100
Message-Id: <20261216104053.3457080-4-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216104053.3457080-1-maximpedraza@gmail.com>
References: <20261216104053.3457080-1-maximpedraza@gmail.com>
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
Reviewed-by: Maxime Ripard <mripard@kernel.org>
---
 drivers/gpu/drm/panel/panel-simple.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-simple.c b/drivers/gpu/drm/panel/panel-simple.c
index 4455de340c34..65dc5add4b38 100644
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

