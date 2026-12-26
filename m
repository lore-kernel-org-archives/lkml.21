Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304337;
	b=vXGyKXOEweOd1ys3yDc/vP2I+hE+1j0nJRDbsfYHyefz0SmRWCSTVG8wzFTx+bsaj6CC
	 y1oq0s0A6fZW8+Y/NzoQIW2CsC7nuwlTbmo5EDBEdpVx3uxyrBXk2hJ6ils7Lpe3eqpKt
	 twRC/6uyumvkIDse0PTCkAqn8bl87slVROdBwTqHEoe7eoC6uCu/V0rYa2d8+HYDNG/D+
	 5GZQKoq7jHVjcVaokdEdx/ioFvABCrixHkuexegdXetUyIv6tIho0Mw18/ivH9tp4aClJ
	 A61TAd1XWjEfhG6pmsc0pJsXc6B2AkohFpSEwvjnsrcDChmHFt8Kc5hqN4dK8Z2TL1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
	b=zj9N5crvuCEX21S8ybBiD/RR1T/mYoX6mHXEUPo9Ed6eWxAxeIt73yEWfBKAWa9WoyIa
	 l7rcRxxIaRja56lOik4Lggw4gG8tR+YWXqzZyIIrZgbAbuPHCvd2Wpa9FY2/hexa6sfnl
	 jgsxtJpMn9Dor6PsR+5puqgWQFSREmaGbuBVEGRlN2EmydCXLvZ556L+75D5A7XsiEGNk
	 /1AM9y6NNag8CIB+1N8D+iqOm1xH6BtXkFDbDZTna3QXkzTTXVGSjwD9rrlZj61L8zqWy
	 bOcMV+fGt54bl/yqaL5DC2WTuTana6E0eph31Fns/XCIw3xob/PmHm8sXjmgJAuEGLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwZ95ySy;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11CE606A338
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11CE606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwZ95ySy
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56076c6532dso46768681cf.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304336; x=1798909136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
        b=GwZ95ySyKGqY8TI58GmWBCAwXyyzttvbdhsVQmBX9IrWkO946tk8SE8RL/0IUVP3dF
         /v1vPw6I7otUk2roMngOQrYR8bYRcVZ4d8bHEFzEzN5JlBcb4/P3E5+V9mMS90Bo5wTr
         p8s8s2IZ2WMlVVh5jimDHaiZhGKlbZG+pyJmIqvMzqIoCYby9zfo6N1V12wXqpVrY1Tc
         p92AUy7moVdvV/a3DqnqXdo4wwArVPbL/YcCIRa/giubRQ6U82SnmQnrIYUnlCUOb0BP
         pOwQhriUs/hKYJXdoxAw/GFgQuZSRrXDB+OzppJXgF+QIPwSx/nwXX4vXH2h+zgA8Coq
         dFqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304336; x=1798909136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v6tktwa3QXSSX9i6/Hi7iAEDt4nAbdnJa+EYvYmhEU4=;
        b=xbGJzTR9La2JkpK5lng1nPZSF99KAvKeGGWPznxIQquEipr3dG3NhCRZyMc+vW1UpM
         Ru3j57I+hPNt9KYanwl1FpsVsCx2it6v2dLhdDp/IoVSmJXo2HbRnxSnGDanqboJ0kNL
         +KDXVtFpGHD/ScIcF4ck3W3eSDlnJ/Os42VKF0PzLbU4XzjQIah88JkriPM91++GvZM7
         YgS1dPtos6QkABkvwt6oX63KF0U5WIUJTq5nnUfoB8SDV5LL+da/vwPqINuRoBZVeLS5
         icb5mSNTvCqYgrbhZOw0AleSwRkzD10VqXNZ4fS4+md7bSAuy/uiYtHi47fw0rm0FTJ7
         NsCg==
X-Forwarded-Encrypted: i=1; AL+hErGC052uNv95CpNap792reYBQXyHm88RwcdxwdWoqNDWlzwguBCrK51qhWKS5G5Bm80x5yfBSeXUdVkAibY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzWVhHvG+pOfpjt4TalqNy3P4BxIM0KTEQSllpFbp7pFKzC2y/
	eVSodafuAuWDvak5id9byT77G8O8g89wRLV7Fgzu/UpK3P43eNYZ+Tz/
X-Gm-Gg: AZFdTZdGhkotvaHJ02jZzm4Ejh+Gw+UzyI4+zNBJWQtyYvPGi3DayrzrKLdAv4O8Y5Z
	Uw3nbj4TBk0Q6+xke8tmT7W1329hpN8/lQwt/OOZnBqFrLsy8MRBZ8F/x+TPWWreASya9qGxa+x
	1ubnH3TA33nZ+VkTjlj8nGlRwrq/6UuW8Urmh9UmlU/jqwJKX3WudrF+ADG2KaPBmk6u1xJEgyi
	gX1NOWI+gDG850z5V0S4BYeSunBarV5HBTamwRSwXuJDzMsfDGdHn+1kVjF6pUAsws1TVjB3RUN
	0zM6d2r3EBLV9w631ketz+d+g68QZn22kuzDhPnLxgXcZrcD/azmc7rwQZ5MZBF15bYBid/JTiM
	Z62VBLzYUPkIl0Ge2610bDzYQ358oCOxLhz2jFFfBAtanLJhnFAiJmVuzAvzR0cNnl+Nu/Yf3Uy
	4TqhsZLXLZognv/dr+PDHRR5G4Ez+8iNYn+uldxD74f90NBWo/qzJvO5TMJIciNK1i710R8gMs+
	tzHtkeWP3oH6Tquisapl6rOzVC4of1bn7w2Zbzsp+ShJDijCqGKM1k0y5yvHO9lUNxW8N4YUaiu
	Oe7Ib/bgone75yxFA/1jCkxE2N8/2mKrQm9rZbBWNsURDBVMB5raQ/OG9IPLhohIhS6mylmjonw
	9XHRCahLvI+hq0y9n6BOtC1nRG4NPlE57HLMRXNmdlHldYxbsT5IjkCdk98vHkypwS0/m822uib
	nVfSKEYNoJMd0uFe9iooO64x/PRwfZRvutIAfINkGSwrhsSzBEQQgbfA==
X-Received: by 2002:a05:622a:8d0e:b0:560:7de8:3364 with SMTP id d75a77b69052e-5608f54489emr206333411cf.75.1798304335908;
        Sat, 26 Dec 2026 08:58:55 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:55 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 3/5] pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
Date: Sat, 26 Dec 2026 11:58:39 -0500
Message-ID: <20261226165841.95848-4-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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

The number of a wakeup interrupt selects its bit in the wakeup mask
registers of the PMU. The driver gets the numbers by counting the pins of
all banks with wakeup interrupts, in the order in which the pin controllers
probe. This is right for gs101, whose two controllers with wakeup
interrupts are numbered in this order.

On zumapro (Google Tensor G4) the numbers have gaps and do not follow the
order of the controllers. Counted numbers select the wrong mask bits there,
so pins like the wakeup request of the modem cannot wake up the system. Add
a flag to struct exynos_irq_chip that makes the driver take the numbers
from the bank data, and use the so far unused eint_num field for them.

Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c  | 7 +++++--
 drivers/pinctrl/samsung/pinctrl-samsung.c | 1 +
 drivers/pinctrl/samsung/pinctrl-samsung.h | 4 ++--
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 6b8ee7c3905d..5e75564861f4 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -41,6 +41,7 @@ struct exynos_irq_chip {
 	u32 eint_pend;
 	u32 eint_num_wakeup_reg;
 	u32 eint_wake_mask_reg;
+	bool eint_fixed_num;
 	void (*set_eint_wakeup_mask)(struct samsung_pinctrl_drv_data *drvdata,
 				     struct exynos_irq_chip *irq_chip);
 };
@@ -728,8 +729,10 @@ __init int exynos_eint_wkup_init(struct samsung_pinctrl_drv_data *d)
 			return -ENXIO;
 		}
 
-		bank->eint_num = eint_num;
-		eint_num = eint_num + bank->nr_pins;
+		if (!irq_chip->eint_fixed_num) {
+			bank->eint_num = eint_num;
+			eint_num = eint_num + bank->nr_pins;
+		}
 
 		if (!fwnode_property_present(bank->fwnode, "interrupts")) {
 			bank->eint_type = EINT_TYPE_WKUP_MUX;
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.c b/drivers/pinctrl/samsung/pinctrl-samsung.c
index 0094b7350b98..05d7abd75af2 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.c
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.c
@@ -1165,6 +1165,7 @@ samsung_pinctrl_get_soc_data(struct samsung_pinctrl_drv_data *d,
 		bank->eint_type = bdata->eint_type;
 		bank->eint_mask = bdata->eint_mask;
 		bank->eint_offset = bdata->eint_offset;
+		bank->eint_num = bdata->eint_num;
 		bank->eint_con_offset = bdata->eint_con_offset;
 		bank->eint_mask_offset = bdata->eint_mask_offset;
 		bank->eint_pend_offset = bdata->eint_pend_offset;
diff --git a/drivers/pinctrl/samsung/pinctrl-samsung.h b/drivers/pinctrl/samsung/pinctrl-samsung.h
index 5390c6d1d7a5..0a8c51c3ff8f 100644
--- a/drivers/pinctrl/samsung/pinctrl-samsung.h
+++ b/drivers/pinctrl/samsung/pinctrl-samsung.h
@@ -141,7 +141,7 @@ struct samsung_pin_bank_type {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT control register offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
@@ -176,7 +176,7 @@ struct samsung_pin_bank_data {
  * @eint_type: type of the external interrupt supported by the bank.
  * @eint_mask: bit mask of pins which support EINT function.
  * @eint_offset: SoC-specific EINT register or interrupt offset of bank.
- * @eint_num: total number of eint pins.
+ * @eint_num: number of the first wakeup interrupt of the bank.
  * @eint_con_offset: ExynosAuto SoC-specific EINT register or interrupt offset of bank.
  * @eint_mask_offset: ExynosAuto SoC-specific EINT mask register offset of bank.
  * @eint_pend_offset: ExynosAuto SoC-specific EINT pend register offset of bank.
-- 
2.98.0

