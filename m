Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817819;
	b=43mntSEInxTKotI0YWkwcjQyb8w9LvwmHy0v31/vkGct0dOFPa93PYb5bslLQrztpPJY
	 fNyQrb8U7KeekNq8XzXFK1zY/gkHsMnhp8E7FJrBx+0AoDQ1rpHk5fQcZ+w3YyyRSyo1D
	 82zR6zM7tRrUAjiQK42pW8TFzKf8N3da0ETr/6/wfDNiIF/T+raIpApZRmgTjKjSFcrtL
	 uJrmEhFWtx8MFB5ZgovvZBbrGGCfoj59yYQ95u5u8vKMuOVv0dYZSPwKD7kAFWD5oyZIu
	 zuu02qki6kjpwpzOkf9SWYX3N6V8JUAWTQhV4jFkfmS5t/YPmNXyVXQSJ+5CyaOvgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GaP0C7ekrj/zRlv2lHeWPZvRAoROGsQUoX6ObNGjPLA=;
	b=e42gVZio2w1j5fucEc0EZry8aR7mP20SXvr6q0CSFAsINEJcmBP/aSIgHl7Dxbh820CI
	 GyZN2IUZiQhfsx5hSLGGvmHhvHcpduehv844WlmxE/qDzEIbMaE2deP28AsgDIbb4wwt2
	 9IDQaNABwN29qU91NIbIeEuUcxrPXMT38dZ7LRmPOlQQbkr6D+tFOx7t5I3gFLgdYTKR/
	 /atZtynDvwaZI3tFBe3dsFhWgSzVXN/od3ymnSQBv25Jgzks2DQaov+e+crKxvx7VPKrQ
	 7xCwkyS8xQWA+XTRIEcVeQ6aun+2V35KnejpQFN0IQuAwGPxuBFpvKDFzpcbEbj3hjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyHbq71t;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D85A606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D85A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyHbq71t
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so351414a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796817819; x=1797422619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GaP0C7ekrj/zRlv2lHeWPZvRAoROGsQUoX6ObNGjPLA=;
        b=QyHbq71tneNtYt5MTl24vmRjg4cEt9oSqQv5Mvb10q58Ac07rIirMQvhTO45kJ82jY
         0C9pMBJaarS/vMjcIFAlWlxxerDzJcP38HvCcyKBvPmm3AUuNwx6frtluBHZwOqMtXjF
         zdwl+QbpSrhpFdKMhKHfr1XAa2ZGocaAp8lBrTigx7o5qQ9IIV010Y5vb8pBkj2fD8NO
         Tt9eJ4gM1mAw5L/Nv55JfsRVwx8ZklMTCMwaU0Z50bP6pEQN5/jK8DyjuShKiA31hqxj
         rSrCqEYQP1J3MZV+yi5BYohESqw+0+dOmAQ++V6GiD6cP9tiS6sSQNEfuhI9l40zfUj6
         RVUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817819; x=1797422619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaP0C7ekrj/zRlv2lHeWPZvRAoROGsQUoX6ObNGjPLA=;
        b=GENHN7CQKxPn9CXgwbv7zz0j2CTV73Bzw8FjQg+MK9M/QR0J1xjz6KvpkBSRYo7iWy
         dsPgZO9njQ/skkfRZe7rIGIPTncome03lvODTMci/4ZG9XdF6X/8MpXfAtxrQm5WzTGj
         8XotzOrO2NOOb7f8KbM7o9MD2UfxN7ZtRDL84a4+7Ql4VdBb2ZlRZhSRpIinM19SlIC1
         FIUqVDPN3eU82ZODZO+UXFAe/p1kfRSeusDY2lknnxU5vBzr84cklTlMRBGznLzul+Ba
         Fq6uTKQzvSTmmb9HB1AJQjaEqrKi0y4m1iAEdt8MzA9TXbRRfg8KxADYe8ktUl0Z0z1f
         Z0JA==
X-Forwarded-Encrypted: i=1; AL+hErFdKN2bkjM54o/TZm3Jt5KZal6AnLu9qmH2Cz/xiRIkI489KzLj4RYfO50tAG/Ma7E6LSCH3wXGGRDXnkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXr7sdz/tBJTeTAd3wX1NUy6YYTcfgUcPqWf5gpA28ouW3E8x+
	1s/8Cy2HyMT+3msMa8+PZduvd0C6aItBIu9dCXGydtZPYeynHwvi7FyP
X-Gm-Gg: AZFdTZev7WuzvIijNhx7yuVU1vsSRLSzUMBVQqWE2qVbPokrq3D6RIvmU5uj1qHWAuD
	9TFGha2MIEi3OC6BtoQhx53Uncvt/ILXmFnD88m/embjk8AJdmzgH7G5iKvleEiVGR2CLLbTx1d
	aVCy+tCSBHJAgl9x0yngk+lOHl1IVeev3JCzIbSwonzbHWM117fLGwAutaoKI842hBHdbinIxy0
	3gwWNiGGDM6RRN5aN2gsuDotubWZxDv5iV69liTH0RuV5thcbJ/q1NofdwI6BdRLJQZ9kblOAyb
	1MejPCQNPEGbhKN969XbGBrepgpArVjYatCVs5XJSjcYhqcFW4idZTMnJA1NMenddAswnm3B2jJ
	+agR2u+t093ll5tWvyFUYTpT6mlO/e15uqkbR3PfDyxBesn/JVEzgJ9RPFmnsLoRzjKudaTsl2V
	d7FAEc+0EllbUx1e8RpAZ8pqlj/J7AWggOzPJO5mSk4aLdCKUidQ1B69+717dG9Ys+OcaQiSdI1
	fJam4ybviYP5dYHKQ1r9EBA/lrus/aZJF0yYCSfOVG16Ob7AY2b5ROAbqp1IbsYk6bZRi4+Fc/z
	35GvWVNpAi4bSXILn+dJejqKK0exUlovGUcWnUvmQvD6me9eEaS4OSQ+sqqfM+I=
X-Received: by 2002:a17:90b:448e:b0:3b0:92b2:2e74 with SMTP id 98e67ed59e1d1-3b86f855f03mr2877006a91.62.1796817818724;
        Wed, 09 Dec 2026 04:03:38 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.136.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7b2782sm1614797b3a.21.2026.12.09.04.03.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:03:38 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Paul Cercueil <paul@crapouillou.net>,
	Marc Zyngier <maz@kernel.org>,
	Paul Burton <paulburton@kernel.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] irqchip: use a raw-spinlock regmap for the TCU
Date: Wed,  9 Dec 2026 20:03:15 +0800
Message-ID: <20261209120316.301331-1-shanshanzhang711@gmail.com>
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

ingenic_tcu_intc_cascade() is a chained interrupt handler.  The other
TCU irq_chip callbacks run with the raw generic chip lock held.  All of
them access TCU registers through regmap.

The regmap currently comes from device_node_to_regmap(), which creates
a generic syscon regmap backed by spinlock_t.  On PREEMPT_RT,
spinlock_t is sleeping, so these atomic accesses can sleep.

Create an MMIO regmap with a raw spinlock and publish it with
of_syscon_register_regmap(), so the IRQ, clocksource and PWM TCU
consumers share the same raw regmap.  Behavior is unchanged without
PREEMPT_RT.

Fixes: 9536eba03ec7 ("irqchip: Add irq-ingenic-tcu driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/irqchip/irq-ingenic-tcu.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-ingenic-tcu.c b/drivers/irqchip/irq-ingenic-tcu.c
index eebfdf107bd9..277550c80566 100644
--- a/drivers/irqchip/irq-ingenic-tcu.c
+++ b/drivers/irqchip/irq-ingenic-tcu.c
@@ -10,9 +10,19 @@
 #include <linux/irqchip/chained_irq.h>
 #include <linux/mfd/ingenic-tcu.h>
 #include <linux/mfd/syscon.h>
+#include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/regmap.h>
 
+static const struct regmap_config ingenic_tcu_regmap_config = {
+	.name = "ingenic-tcu",
+	.reg_bits = 32,
+	.reg_stride = 4,
+	.val_bits = 32,
+	.max_register = TCU_REG_OST_CNTHBUF,
+	.use_raw_spinlock = true,
+};
+
 struct ingenic_tcu {
 	struct regmap *map;
 	struct clk *clk;
@@ -85,6 +95,7 @@ static void ingenic_tcu_gc_mask_disable_reg_and_ack(struct irq_data *d)
 static int __init ingenic_tcu_irq_init(struct device_node *np,
 				       struct device_node *parent)
 {
+	void __iomem *base;
 	struct irq_chip_generic *gc;
 	struct irq_chip_type *ct;
 	struct ingenic_tcu *tcu;
@@ -92,9 +103,22 @@ static int __init ingenic_tcu_irq_init(struct device_node *np,
 	unsigned int i;
 	int ret, irqs;
 
-	map = device_node_to_regmap(np);
-	if (IS_ERR(map))
+	base = of_iomap(np, 0);
+	if (!base)
+		return -ENOMEM;
+
+	map = regmap_init_mmio(NULL, base, &ingenic_tcu_regmap_config);
+	if (IS_ERR(map)) {
+		iounmap(base);
 		return PTR_ERR(map);
+	}
+
+	ret = of_syscon_register_regmap(np, map);
+	if (ret) {
+		regmap_exit(map);
+		iounmap(base);
+		return ret;
+	}
 
 	tcu = kzalloc_obj(*tcu);
 	if (!tcu)
-- 
2.43.0

