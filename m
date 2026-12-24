Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075890;
	b=TOWCv9e02chlOFPGmeFBW7RgFXG+wTBWevVj53w395baj1tXoVmO+hHqrBHLRbh+iA+c
	 5mtHhy9L7wWW4PnSbNIT/VPFtFSZoiwTI4C6zyYFZ6/0cLOI78caXjV9A/Gd4Pz2u8K8P
	 bOS6jTlT4ilOUZXvkzEEqEcsQOmezGA/RlGwOBrqmcuDR/bproG8HShMsRw5UbmtFYDJk
	 VCBNjYsXrOmP2MsfjJoz6zKV8NILYxqmaO++zZC0nXR8uyRXVJ6ZbSaWtOqIcLry1ADVu
	 w8X1ExP8PfRQgCWjlyeu/Z5KTrCFPJ4c3IEgamN31OVV+ngV9pPGVr3s9XbGC63Sk/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
	b=z1wHafMmOQHKWDD92SFaBj2/j3aR1be91BoRyJ2jk4Taj/ucXxyniiCC2Ve8kKpFed5V
	 2tUqoQJVLknUHm0XzN4yP0rScF/a/eN9VhJ/LydpEwS4dfChHjDLlWQzMR2yLbfd1S9S7
	 KGqpEqIGVpIHALZj/OwYaY8n+sPtWyhW1pcIHQ5MzfGqeYjVt1XSZjVPKL7fb7nhg1H0P
	 4S5tnfYgURBOHdKjJh6NjS/0jcsaNjwpyk8BKJxKuoH0xtGnfzPcWvNQiBc1Ffka/fu4C
	 6xLFN+UG8N2JbAW4pPnkifK6JPvD0Vj+f2XPVbonOwYOTSyI5rqOu9T6Wcs3XUUmoAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Pn54Rh;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D34606A69E
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D34606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Pn54Rh
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86672d0af34so1044505a34.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075889; x=1798680689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=a2Pn54RhB+xehiFcjRxU+CMzO3O2v/Qp6PTCyNYemjZgUFFzL3gdije8UX4YP74tYO
         7ewyHHmLodacpBUeP2mz8pofhyOkTbxqPsHRS/293hiYRtPpZKAOSXv1XmTdAQGF9Lss
         chsiXhs5hJVTFjShJcMO1DYpN9BamdlTSVQ2k1R+g6EvBZWoLToWatlSOeVTTUAfaN3x
         YNagwgRQ0qlRZO+uFYqiXZbQiDm7ScTKZnVL5o8z5u5DsdymJsA4oiEr/gLZmOc9PKrH
         vrp0wWerO6D3Z7QRXU4rdGQ6AXbkrPsfx36YP3mQbkKHav/iwqPPE593XOBIFFcHpbu3
         pMRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075889; x=1798680689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=seNSG1HZjOcYf1tsH4V2pEoZVeB/4ni9AHqFZ2owYSQ=;
        b=x1HWRo2y3ZwjefW9n7NLbn59HfkreX6a+QRYi5PP03sWlcxwWj2XLgKVhN0+yFrbMw
         PKdD9UxAkNvqz4mkSSNK0A4Wy9Q49eVdh4PsG0Tz9yX7DssiXhkspeqaOsSAZhPYdxKC
         PO0KOaJXYVSRHDQfpHu4HZdG3jnf15JRU32Qhu7h1KmBcomfgBGQrOwagU76CnmSRrRD
         lMYk8jftye4c8TOVMRYByenjMJsjPjD72OhMqABpPHvM+TQC5K3qqsDguZR97LTL+rZ4
         5V1vgOeoh2G3T0kmIyXAywohKKYnGmk/f30eTw6ypQdYH2y76NHUFbZZU5ZroSPHsik7
         gEpA==
X-Forwarded-Encrypted: i=1; AL+hErETgRHbGsSeoAbUrW5IWhhVvjGG0gffs38mV0wW+OBMxk0izkBtKcG8nQKOJpE2XpqYtj18ozHKPEIe8XY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5ogaPC070tvWeXEKEkUoC5V1gfLqLI7zXgwHx+GalmdhixKrS
	o01rJeTSB0b+k+cVIFt1HrEcF1GltDGvwTm6vt4hS9ImE9gAj+EWkTS9
X-Gm-Gg: AZFdTZd1UJriSuAMaQinJxWVu+ezKPGFuRq8JYe3MMV1djNEyPOVpn6xC7utGfykmEk
	VS8fFrdERvJ/KltbvS5ZABRoQobTc4aG0CPff/YdC9OGWoGSaav6Fh748/4nZ+opC8Mq9puaFLN
	z3iJM6WSDHspIjVnrfpA36xT7q7CV2KNSJcZl341fKxKjcfGmVY6oDiZ4z7fmTQ6w8tLicSIfMI
	o/P8f9h/EJtTlX1MxYjDkzJteXtECkcI14IIf94rcU9f7c49awLRLM2Gvx3HYm2/MKGWuvLU0jw
	BXJ30ijeLzLhgARNYZYmGeHCAVDxMhSNSwoSYDVwp6nmhjc/hxKupa5I5cUpt3sFULzlC9HjkpZ
	f0WMfhKLc9hTjnH8VupQhrCIYIvYokSRCbowsDUxT6tkD9qg7IqFJZdMLEaUg+5MIEAqAxlZOsU
	g6T4VORkpDDRoNxdSSHm0vhG07qG+lAxGeDIpdOwV++37mOuIsL/gx0RVtHyM3VpacrG7ywu1oy
	PDuQp8/Au1ygqfg8OTRzx9PyFY3sWcSs4pvqO4lahAY4bNHApHyQcG02LZ20H0NQrOk9cuyFzok
	blbkUYBlkFCLnvx6uw9b/lFVF9xew4s/bgE0gZj3j5Y7dxf/52/EzS9DJIm5aCjbrrNKj+W2l31
	FgRxe04FplIHsvB34fkfGvjsLi9Yx7Ko2xcgX2BCvccL0nRWGkxUd5Wzfhvze4uWNyFqKNLsKt6
	dm2QoWhJTtHN3MNb0HZ5r8x2u/t7v3ZNWWag==
X-Received: by 2002:a05:6830:6414:b0:862:a48e:24d7 with SMTP id 46e09a7af769-8668408ee70mr6272644a34.23.1798075889435;
        Wed, 23 Dec 2026 17:31:29 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:28 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 07/12] clocksource/drivers/qcom: Unmap the event registers on errors as well
Date: Thu, 24 Dec 2026 01:30:23 +0000
Message-ID: <20261224013057.3518964-21-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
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

msm_dt_timer_init() maps the registers twice, for the event timer and for
the source. Commit ca140a0dc0a1 ("clocksource/drivers/qcom: Add missing
iounmap() on errors in msm_dt_timer_init()") unmaps the second mapping on
errors. The first one is still leaked.

Unmap it on every error before msm_timer_init(), which starts to use it.

Fixes: 6e3321631ac2 ("ARM: msm: Add DT support to msm_timer")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-qcom.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-qcom.c b/drivers/clocksource/timer-qcom.c
index ddb1debe6a6b..8154f8491310 100644
--- a/drivers/clocksource/timer-qcom.c
+++ b/drivers/clocksource/timer-qcom.c
@@ -212,7 +212,8 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	irq = irq_of_parse_and_map(np, 1);
 	if (irq <= 0) {
 		pr_err("Can't get irq\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	/* We use CPU0's DGT for the clocksource */
@@ -222,19 +223,21 @@ static int __init msm_dt_timer_init(struct device_node *np)
 	ret = of_address_to_resource(np, 0, &res);
 	if (ret) {
 		pr_err("Failed to parse DGT resource\n");
-		return ret;
+		goto err_unmap;
 	}
 
 	cpu0_base = ioremap(res.start + percpu_offset, resource_size(&res));
 	if (!cpu0_base) {
 		pr_err("Failed to map source base\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	if (of_property_read_u32(np, "clock-frequency", &freq)) {
 		iounmap(cpu0_base);
 		pr_err("Unknown frequency\n");
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_unmap;
 	}
 
 	event_base = base + 0x4;
@@ -248,6 +251,10 @@ static int __init msm_dt_timer_init(struct device_node *np)
 		iounmap(cpu0_base);
 
 	return ret;
+
+err_unmap:
+	iounmap(base);
+	return ret;
 }
 TIMER_OF_DECLARE(kpss_timer, "qcom,kpss-timer", msm_dt_timer_init);
 TIMER_OF_DECLARE(scss_timer, "qcom,scss-timer", msm_dt_timer_init);
-- 
2.56.1

