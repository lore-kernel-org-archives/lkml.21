Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695823;
	b=U5qJ/1gk5lxgHZc9BwHip0ANAzRDmtYJyNoiC43/3M4oTmryKRY1zrlrmaDqLL6W3Wmi
	 4d+Zgpd4ju4li8033XFXJIdfIuOqAGKoU6fscsPgaIXtu9k6DPHc2i/7yjQE6hJqr4Pu7
	 taTjf/mUkt+ziBFepYe9i9AZxTfCNnYPivzbPVMPdrphGXm15GjRrzd4Heetfm4hgkxJ2
	 +6Y/Kjg2BZd/OCH82hoi/AKrDCo9/ak/DAVmibf2WI7Ds0riNi4t9L6DqnQrNCFQi3a3L
	 AYvRqKRynXoW+xQfa1EPjtvpRRx9Hy+B4c8YHouCNKj5CoW4UsSFJNg/9RKoRZisTUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
	b=R66nZMYt1ZMo19FFEHS8clPwUm/mtppH1Sl4wNC0iNap2aaWcPbJWcWbWvFuFnPBewXE
	 qEM8E2Ee10KVLIg7RJd6X9ljzFQkWrGSBETmx8UK/eBN4r/aWMTw9Z/aTdbRGNCdroSmb
	 KNfeHmtUEsol9NV4+L18v/gIgyoYyF5SzdqQ2I6s9jsdWUG7mpxflurmgU4hOc783BAm3
	 PDMoJiax5aa8QcT0yY73gwIqQ0r7/t8yn+sgCVBItkDXfNg+OC1i+bQc0a41P6vtMVtSw
	 gdhQ9B4B1DRMlmcHUIHueaNe8SyzBB0jyYgYCZgcGCl72pm5xCDyd8T/1Ud18pn5KJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR7FgmKQ;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AAE606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AAE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR7FgmKQ
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ee4098b973so624123f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695822; x=1798300622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
        b=ZR7FgmKQL1T8C7I/0mNobNk8BYQax3EXVk9GdG4XMV+CqUbPPuFJyJ2zLtt0jR+KBl
         AsQ57RVExG2UDcZSe0figaKWxeco0rnOhJ+pr3hQFvq9N3mhf1ttVD2hLo1GgY8DP1B+
         0wOJyaqqBGl7xJWTBnqUUBysOw+wkTmsiTb/skl27SbVg++VP6QYEI77EjWBre8yhqe2
         fe0JYkSK3D+27seFTXxqD77U0WD/d9LsGD6nGLE/TCFOzFcDvK2XIkcA6HjZfkidCK0Y
         KntkOk5HYuR/XuHVczWGHFcXpyGt4iPLfU/m871VGLPj2WLMowuJhYhDyDwUJNu3eFjr
         EYyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695822; x=1798300622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
        b=L2XGNj4fxuxxLr9AmdlmCPXsa8YEd8UQxvgL+tBOa71A1RSok6MxLl9aEVwktVH/DG
         Ap3jPhlBPC8IW2SxZ3RtWH5avitMFfKmjoYRxSNDJKQSUoB1GMp8VLROEygrNjBQecSc
         p8agnKzV5DTVwljPKDPnXhOpXidTlELSRhV0d5+0VIgTJuosvtfxRA0CdSxPmzcSNr2a
         K0Y4c/AvLO3J3YmsX6KHjVDBP8KtT+6AZC0BpO9FvELCX/BMXxOtVMvvOSrAl3WVv5hp
         0RxP7//kLeW3hoOFs/aC43WstooXEZnTGm5vtZ3bnyhDxMasLRj9gmXm2n1dS7BXv8ec
         lk5Q==
X-Forwarded-Encrypted: i=1; AL+hErEVW0lEvUcOgV86ZirJLFB/+o4HCSk6TGdyDnVjMwGI4gldFLP0S+lTo3yJ8KjZurizjFWdeIOkQ2EcWbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+LZcmTYdFg+skHGSd3Lf10s7KXmOSqXX3xVeoFtWj+0Ab1/hv
	7J8MF6JWuudTj1SSfBiX9FmuLyXfpPmyL4tJMIynxMZaiLDOyGj7xrkg
X-Gm-Gg: AZFdTZfpNs6AIcN5k5nIUgtSqC/NKVMY6eo9fOKoZlm74BKRxaRQTNHS7YKoQN76d2s
	tz4F/egGMhXfBxvSMCnFcVuuBuuvlcxtRmxX+DBrAl+W0FDrxGPx/XaCLLm8uGqQSErGL4Oh8jg
	d9HtJ37rAvoQlhfjHgE0mKcsqBfVTM60tFpN/9frH4aZ9wJ1+ZJuIw4EHfI0rAQ41SnsWC3VEwK
	OavgMgY+I607A8qvI755m4RbbUphtWEzddc7Wn6UzNYN0nOWY92tU1239pN7UlUAVKK96VRfruS
	YxaTni2/ZAHMtViAbi43JjxL0Jqdp13Ak2uh16e4dvseHNXpipM4gqg97OpstkLMjZ1P9vqwQh5
	yTJwuwpnykYaB+k0aJQeHiYBJL/Y8dEV0qT51KNBypEcccrwZOcccfgBKak0bRKjyUZ49aUjQiX
	0mvNCaT8B64WTSL64bR++JKSbzNpPlQZbXUJVWysovPZYOi2kjLFMLR4BVLxUPeaJM65j6k/TQq
	uJ4sdlyByBITAp4woOj5yfBZEy1LtPbYkLAiKyZwM/q1AcY8oe1MkSiUN1NtsgjULw1qhYX07SG
	eR6ejzixpcyv+a8/iKi+9Hnpp55D89ZclilrJk3F3kHl5TJgwGo6w9nGcxyP9EjNA4UqaMqpPMA
	Zpy+zl+9dtPpz
X-Received: by 2002:a05:600c:a016:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdb2734050mr33182215e9.1.1797695821485;
        Sat, 19 Dec 2026 07:57:01 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:00 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
Date: Sat, 19 Dec 2026 15:56:53 +0000
Message-ID: <20261219155654.97927-4-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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

Add Hal Feng and myself as maintainers of the StarFive JH7110 RTC driver
and its binding.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075..ade1361b48 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27359,6 +27359,14 @@ S:	Supported
 F:	Documentation/devicetree/bindings/sound/starfive,jh7110-pwmdac.yaml
 F:	sound/soc/starfive/jh7110_pwmdac.c
 
+STARFIVE JH7110 RTC DRIVER
+M:	Hal Feng <hal.feng@starfivetech.com>
+M:	Owen O'Hehir <oo.hehir@gmail.com>
+L:	linux-rtc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
+F:	drivers/rtc/rtc-jh7110.c
+
 STARFIVE JH7110 SYSCON
 M:	William Qiu <william.qiu@starfivetech.com>
 M:	Xingyu Wu <xingyu.wu@starfivetech.com>
-- 
2.43.0

