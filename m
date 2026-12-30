Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608185;
	b=KHFRvpvzN1iTWdANdksBmF1YFiewtD55OB5yTBxxL2JJnc2DOzMzGBtKmHp9UzEwE+v7
	 1gDkEiTGHcyeBSHh9wgVwOyVjtmww68Ht/u3kBE27pn3CZiKy4p83kAalUOfmHSYCMOUE
	 qnZVTBnMsYBoYBtO3lwx3ES9wG2+f0V8yhzGS0lDJMijLuhN2YFSHvl6EN15v7xWjBqpQ
	 xoyOuo2GtyKtscGsC+ctjJjBo6sC94i4Z+tC3EvvKOJ8te10zc3UPWBYZLNcZqH7YZJYE
	 OTKa1ylf9Xi7kbmW0mIKO52vvBPzoBfBWGlEJBWEvNIb+8W4tHiFMlrdDCNwXcLf+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=;
	b=BDt/8rasJCrkYZSaGBCL8mfChfmAXXkxiAjkqFDEOXMaH33a6gFXAuCvACJzSpuPB6pM
	 w7SJR+5TELQwsW34QB9UKqnUeN45D3zbQVAluRgVpJU4Erua0i8y2g4InNVHF4DrXNKPl
	 odhRPxrKdRprF7oYQ4HaEKBFxbCVVB7HYzWh0beYXEb1KilMe55h32AMu5dl65IPbXGvD
	 x0vHJD25AzNO/wrgjyIRHoqIdfwDWseWIXiX+xynfQra2+CLkqY+EdLanL7cOCWy+HKza
	 ktJV+vCScR3ev54x9Mcw8629RqqMOlUF4bNIoh9sZcj3tK1S2S/8LrpE+2SKj4eRiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykP2HO3E;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C276606A69A
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C276606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykP2HO3E
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-75badb9eb0fso460216eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608184; x=1799212984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=;
        b=ykP2HO3Ed8fcmBPbO3Q/5woeeIRmeU/eC6m6fSyg7E8FWfOe7pcal/yVpsiVwBZhal
         e1r2H5OhvgbqWP/Icd6iImpro9ADEs5fzEjzHj25yQyxtNQa32/p5P5oyS9tjo6UBL75
         qkNGqFNMkBRp2A8VKYMgweGXS//0ovHlIogBhhAcFAdkK8TmFLPDrYrPKXVfy4K005IW
         Yl/abx0Nhsz01+JO4M499nzxSr3ufMa+JD5lL1M39ppahGrxFtQgQ0cwAtl6b24NsoFo
         3+6qZ0csfTgei5pon/29TK0ilhmBw+Ix24VwOkEiZNW8P5AfWu2xNir/vXQHa0Gixv4a
         Ouiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608184; x=1799212984;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AvQw+WJZbfYGK6iJPpIoLzqOHEq/bsJ/etH0GMFDxiY=;
        b=P/8DYnREJo7sG9r4UeLN7pJbYRJ2tQPB16eAerJQsf3J5Ki5nYneTbNhMq3ZlrwmUK
         PtQQz6EuQkpmtOBaDV3dDfo4+8TvzdgHHyvoceLp1GBYfwIVnUGlud0HA/ojOm3K7XeA
         60xkk/5Pmx1ZaOISh1d8WbJEYWUo5ga1BXRaS8QmbzeMApVpEZ76XmNfVo23o9cbdFL1
         2dR2K77VquiD5+lkQbNANS75Da6Ls40w0w/xHa43O0NrNjE1IkPm564jXJLAYWEM6rQY
         OJWgiDHh+jYqpgIG5hIYXQIFbX5qkECtoK6VQDNd1FslF4PWTMqhTE6ydp1gSlKOtdqn
         Ff7Q==
X-Forwarded-Encrypted: i=1; AL+hErEgOQyRBjFOFC3Cv8LBhC2jqCAH3zdKYB3nb9sAaXqEg7VrFTbOXZ3HUtYe3LGN0ryd6q0yNd6b1MlMO1k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5tZeKupRxKuRZdD4fJaHeX+qD0JnCqDNRotGvRE9p/0/CsEOD
	r5yIQKQrD7RYqfTMdsHGibN7Qym/YDdWL7i1VGpv/9px3EQbB5Tnx1mg
X-Gm-Gg: AZFdTZctWiamV/AySYPf7LMZstW9qDzTyTBIGGfu6QdNXcWoSp62R3paE6vspwyhzqt
	FmoY3ViQX0mgZVzv50544at5xdR8gLzHIUQkdOCFcilL2hnwGnED2FI3qozJKfH/iN2iHXWFybO
	Enw5KH8x0FWnYX+bt7GXL4HcGY4ifP6IXS4G3ykRI+wLJelyFnmFHsV0v9FnlcPseTZ98xOucTt
	XP2C9ojTMapT3X2y3k/ZBdtDC6RBySGgpl51JNiNiHEXm8L22NZzS2MFA6A1PwXYuXT436QQ1u8
	YHuDAotOJbFkZ19JruMmEgNC589gd9D3VAgiCHfZ9TeEwTNiXxtwWEqHcjzcT3OE9ByWZfAnCnH
	bx4CJUPGbKw55POUb8dwnGjO7jjxaJ4XlS80CgJ0iUy/i1Vjvcyk8wewDr0lEEoecNAv4c4oEsN
	YGbXHFsUnkTNLMa/9k4Sz5pmeXWiBtbp0v6JkF2Rt3PF12rCgrIN0Q5QB2GoGKDbTmYDg+fMIQH
	V+G1RbZC8nNwUvQLhyQoLFLIa6BZpIHkyBRpmb3zF8aBNDlZeKRpg93gG/4VZBKM16y2RInGiRP
	3pb6V3+xUVQy/nujGXSlUdYSzqAP1gwsCk3YFVlJ6EYR4YYPwY0NfPnvVvyBQzSgTExICwmrAtp
	iebOa+vyvjSZbiiY47Xm8NOWHEzvOh7RCEWzNCdVGnisMngwbDddzFfskettS0ZKCtgsUSkuZYf
	FTazrLMOre+9DA
X-Received: by 2002:a05:6820:a182:b0:72d:4107:ca7d with SMTP id 006d021491bc7-73ac696146cmr18712112eaf.53.1798608184044;
        Tue, 29 Dec 2026 21:23:04 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.23.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:23:03 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 4/4] media: gpio-ir-recv: Disable runtime PM when the IRQ request fails
Date: Wed, 30 Dec 2026 05:22:47 +0000
Message-ID: <20261230052254.667640-10-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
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

With "linux,autosuspend-period" set, gpio_ir_recv_probe() enables runtime
PM and then requests the interrupt. When this fails, it returns with
runtime PM enabled, and the next probe prints "Unbalanced
pm_runtime_enable!".

Disable it on this path.

Fixes: ff1c9223b7b8 ("media: rc: gpio-ir-recv: add QoS support for cpuidle system")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/rc/gpio-ir-recv.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/rc/gpio-ir-recv.c b/drivers/media/rc/gpio-ir-recv.c
index eaa117304563..2a87fca4562e 100644
--- a/drivers/media/rc/gpio-ir-recv.c
+++ b/drivers/media/rc/gpio-ir-recv.c
@@ -120,9 +120,13 @@ static int gpio_ir_recv_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, gpio_dev);
 
-	return devm_request_irq(dev, gpio_dev->irq, gpio_ir_recv_irq,
-				IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING,
-				"gpio-ir-recv-irq", gpio_dev);
+	rc = devm_request_irq(dev, gpio_dev->irq, gpio_ir_recv_irq,
+			      IRQF_TRIGGER_FALLING | IRQF_TRIGGER_RISING,
+			      "gpio-ir-recv-irq", gpio_dev);
+	if (rc && period)
+		pm_runtime_disable(dev);
+
+	return rc;
 }
 
 static void gpio_ir_recv_remove(struct platform_device *pdev)
-- 
2.56.1

