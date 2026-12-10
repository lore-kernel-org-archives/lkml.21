Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911104;
	b=AG0rl/faum1XH2iFl67TEhA2Rghiug75M5W2lPUyBSoFwAngV+16rwLRvvo2aMgRXoGf
	 /kCDo8jdSzdBgtBmG15NepVo9XwkhAgaZ3Jlo8P1LKHo99Pvpe2qky9eV162scdJBfU2W
	 xd3QuaEbBcAYqUr6Kt4KUJzhHtMYvZwCgjJo5KK94mRZqwBUqADLQuQAbxl4x/UsCnIFt
	 QRZHDxNbn6GWB0EvBQ/E2yonsiWXFA1m5RIhrirU78VfxQgujaIr/kXIikqFlifO2JItm
	 x57DM5OprANkC1sF7BSWxC/cvwlfB0AEhs6H7dfiRRoxipSZLE0q5DBX1o1NZLbJ6qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
	b=1muN0oed2Oh/MwkeRkEb0d4vZns/bh47mIAvkbcDnqWNJq5s573S1EmstEsrKcH4IHKn
	 scYUGCIrDGvHUMxuK8adzGNcaOKvOu2Kvrz9yeF6VjLk2G22SQAvzqn01IAZB3US3v5vN
	 pAHnkOVzTXq8w/bcs0nDa+eNPYruaYmgngeY+G68fAdV4zmX2S1H6aYGH2opt4+7XzTZB
	 bl3Wo6eBSU5O86aY44vbFctahBCLXTwzQB4u7TJDhggAugNTlrSUbZah6Gr7niXzZYp2m
	 gSVyhHr1rSSLANjXhAfW9tIq7adMCqV5LH+1wACk3BxhCUEZhprMJeLvTEy8oydOoJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnNo0s1w;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62279606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62279606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TnNo0s1w
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so7615755e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911103; x=1797515903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
        b=TnNo0s1wdZ4bGQZdP/lfm7yHopI89B4N4a/rviCnnhh+CexbF1cYGirikhVTzIjDsp
         RyHKIuENxDjOUqW0L6anBnFdz0CheVXmWgXnS1PyEbx6LDlk0/12iY04ary/dtNt3UQ/
         w5lusZ0ZPyKn15j6WwOabH8kBtEAgzZ9UiG1tL+FynLzXEN1F+0EMzKxQNeKliYdJtFM
         NGhhgy+lXLGa1BDqhmdZpUaRKGW+arwiWerdIjauqJH/gsfEGFF9co0O8zF+0Ldqirr/
         0DnYG6AQx0r5fesCXJaGkL5Rr4tPww7e/GkVblYEcUAxUu0kaZS04HIcv4oIvOslisZj
         wUGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911103; x=1797515903;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aQ3SQl6okTL4xhAE0SVXY7ZFwu58Se9hqJTOZhkr0/M=;
        b=HvS7YCJX5PPPhky3rpz+SASZYTpeoIVr9cXsj6TLEA1R0IFkccC+iQtNl5flIkEvib
         smzcwcL7k3JT/YMZCK59RXgY3XaX/gimHqaQML4wIzvYiP86HrcEpkFXnYXBfXF2E5Ft
         waMpbb6rwbCcm2Nhq25EsusLxWPqUdV1k4Rve/3HDPctlQ8oo4T1Z+rOG60UzT4bbqEg
         +vfSEssloC0l2OqZ5DAjKPIZTQT/FgWVNrefFrjnKti6xDQAXa4LC86Ak9HBr6lVs0Gn
         L9YQIGBUykfFsgc8X93tf8v6+63s3IpqPgxPK8I5Swv+SJ7fZnBKysidKeena1l1OwBb
         RT+w==
X-Forwarded-Encrypted: i=1; AL+hErH4XnplceGrCvVrG/IGTIGbNXRK59gVDFq12csu6WXunluCja6FN2/qKJv+1v9bRsa3BeJxgY2NZd1e0Is=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/pD7P8iby7+hmLZu4ck3XytOe8frHDnjVP+IiZHLy1yXJ4FbH
	AjxIawl/V8m6nBgmLHvNebtFnUfPCe3j4z/iHG4mexlQqYaioVhD29dE
X-Gm-Gg: AZFdTZdynXNdYV+ehSW4b4c/nJdKyam/C+Vrya147GIfRdFHFXMUI4WnSoZ9oEMVJAi
	BRWEBu+/OK3eM5hpd4bVjNLWkjx5AI+LDDmQQpcYPHWuBCUDmeC7NQhVgsRYmgzDYkw0FggmDwO
	EIq2rKExI8lAFw77YSaAKyoDjSwgvwwwRJnw6SG1CvhVKTSzxgR8lDVmmlBd986+wIdjfWAp0X9
	XTAyfbisHTAXXJIkj6GCslJSh8kKpuWOweSN+YTM/6WZFCQ373MlVjx/gd45r0gT2Gx4JxPOMxx
	qwm05ETkeSbc4aKdUf94IZ+aruH4XGDpCtsebyaPMp/AvjZqvjlzT2laISsGWlX9/zxLOX14YJ0
	JlYX3BdEFhXXs6mabcVSQs1YWupz3S5rDR1Fy8SLQIJNoxDQTrNtLAjSTUheRwnRd+nSoPumryQ
	EzhUg02UiAhwc82BaVQCY2IV6Diqf3kX/doBJr0KKNgl7wMelL8SLvDwnSGlgzeoK/iThvKxGHS
	vey6PuGU5LyvaE7Zx3kaYHvZLtDnHIe0/BlaZCKkICl1GTfE2zjeKf9pzjAb3MR7cBRZcgWqfMV
	MW/J5uKbTM2UHuUV6PrcJ/Cht43h57R72Auu64HBcc15BxFpHgTdtvcZEg==
X-Received: by 2002:a05:600c:c48f:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bc0ec7006fmr117027995e9.0.1796911102366;
        Thu, 10 Dec 2026 05:58:22 -0800 (PST)
Received: from SMW032656.wbi.nxp.com ([128.77.115.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc22d52ecbsm26185425e9.3.2026.12.10.05.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:58:22 -0800 (PST)
From: Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>,
	elena.popa@nxp.com,
	cosmin.stoica@nxp.com
Cc: patches@opensource.cirrus.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-gpio@vger.kernel.org
Subject: [PATCH v2 0/2] ASoC: wm8962: make GPIO-based HP detection work
Date: Thu, 10 Dec 2026 15:56:25 +0200
Message-ID: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>

Hello everyone,

This series contains a little bit of a mix of patches (2 features and 1
bug fix) that are needed to (partially) make the headphone detection
using the GPIO2 and GPIO5 pins work on NXP's MR-NAVQ95 board.

A little bit about the setup:

I'm using a MR-NAVQ95 board. This uses the codec's GPIO5 pin to detect
if the headphones are plugged into the jack and the GPIO2 pin to signal
if a codec interrupt has occurred.

Also, the WM8962 codec has an external XTAL tied to the XTI/MCLK pins and
is configured to use the FLL as the MCLK source.

For this to work, I've confiured GPIO5 as a GPIO input and GPIO2 to
operate in IRQ mode (i.e. IRQ function) using the "gpio-cfg" DT property.

About the patches:

1) ASoC: wm8962: implement GPIO .get callback

- needed because the soc-jack core needs to be able to read the value of
the headphone detection pin (i.e. GPIO5).

2) ASoC: wm8962: add GPIO interrupt controller support

- needed because the soc-jack core needs to be notified whenever an IRQ
was raised by the codec (which would happen if GPIO5 changes its state).

3) ASoC: wm8962: fix interrupt mis-firing during runtime_resume()

- fixes an annoying issue that would cause some unwanted transitions on
the codec's IRQ line. This would sometimes make the downstream IRQ
controller think an interrupt was raised by the codec.

Apart from this, there's still an issue with the FLL lock interrupt, which
I haven't managed to get working right yet. What I've tried is enabling
SYSCLK after configuring and enabling the FLL but this doesn't seem to do
the trick all the time since there's still some cases in which the IRQ
doesn't fire. The datasheet doesn't seem to specify the conditions under
which said interrupt should fire?

---

v1 -> v2:

* removed patch 3 for now. Said patch was supposed to fix an issue with the
downstream PCAL (i.e. because of the ~50% DBVDD codec IRQ line transitions,
the PCAL IRQ would remain forever asserted), which, lately I haven't been
able to reproduce using the NEXT tree. Still need to fix the FLL lock IRQ
issue so will do more testing in the meantime and see if we still need it.

* link to v1: https://lore.kernel.org/linux-sound/20261127170039.663-1-laurentiumihalcea111@gmail.com/

---

Laurentiu Mihalcea (2):
  ASoC: wm8962: implement GPIO .get/.direction_input callbacks
  ASoC: wm8962: add GPIO interrupt controller support

 sound/soc/codecs/Kconfig  |   7 ++
 sound/soc/codecs/wm8962.c | 233 +++++++++++++++++++++++++++++++++++---
 2 files changed, 224 insertions(+), 16 deletions(-)

-- 
2.53.0

