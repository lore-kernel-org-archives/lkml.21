Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154272;
	b=WVQB9IjlNL3bi2bVk/dtfDvTCYbK3lOFWf52Cy24v/8JF0Om3kmqiw8dR5bWgZ1YUhST
	 2ODYoHgS7MgebZO1I9VXo0Obl3JDH0aRUSyoEhfUhXEBdotePWahQSemjfgM8O1yIkA8g
	 SkqLjjeyysAM81shaWlDHtRjmtI1dzy2zF5tdx0dyhmonY61O5ai1PsOi9y6G5KJSYObI
	 wjIlopKvas/46havUR2lMy4tjqz3v0K+18fZkDj2h8Rto8EUKZVC12xqCHGD1aXDrtgfT
	 4vM35HJKD7hL+jSTdSnkLgnfCEbmYVw/kaHysOEWz2yPfyNiTPgPWKl3TCLns33whgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
	b=c15wBBmObQC+q10/hvhFt6QsXK+Wl54IkcmC4p9whFb620Pr60BSzagzsqW5uKe3Z9i+
	 9szJsk1BwC8BmyeIrMamRAxcKxZcMb0dJ7FMRMuoeyLI5moC84kPYpb1osu/1ighK0buI
	 Pz00BscDcsveKmydHKw8xdgjnluLt1O6Ws/itPAOUM8iHQoba1nZ4rJtS44Iud3p2Cudk
	 XHOhztt7A6CvM0fnBnN5DA9Is4EHd1jRWYctZYJuDVTsSZnGRMiMLQyLjsGjU7oM/owba
	 ot9jhA3barL3JqMAfu5QBH2hk90CzoJy/pvrUX293YBTGosgCNnHdy8d6VqGZKmpN9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt3ypkd6;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F95606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F95606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wt3ypkd6
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f01f296937so20197465ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154271; x=1797759071; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
        b=Wt3ypkd6gMof2g8h7Pv78xfu5kbUlsarfheW5jZb2hMXoRT4lYgrmXdDSuk5e/k3xi
         5j+R4rkOkvGYqpBYeGrsVeeCLYmYTr+XHfAExLuuc9t+ydDae0xw2Ut0y6xanSr9Y87W
         Wgmknjx2vnRBD76qZOfm8jXvoRRLbY7j4Ll1KSz7mcybidZeMT+ANZ2s+utfP8aFrDwe
         HhWwhthlubHYJbR73MRLv91/FP6ltSOe1ZxBbAOD3Z3hM/H83o3LSWD2t9vI/D3a86l6
         eJHmLdOViwSxL0CdA42/BdfIlP/AHTlmQMjWOVkI1ojRhu3ibmYxasIjW2UiF8K6btqT
         /XWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154271; x=1797759071;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uDfNkYkBocVQ2wYDEw2JgD7lxg1u9J3PJWwLB1BAgks=;
        b=q5qVgYlouHkquof2SKtboaVXxtiIp89yICgQ7rwQz/9RSss1ZAkPpCUhuUysIYjzsw
         g+BYBJGm3s9N05OZepX53MDZDWf5HeoLnrQBZqk8wuPuRj2X+rXG4fVkB6x3/dVWYwtY
         fYHRy/Kq7Q1ia54UGDIiAINCo4Nts2wDTGP0RPNA0JDlxqh11Xzx6HyzucoJC8CY8RfX
         Unojm/BNjSxtAjYXRDxlKmLonLwYpn2Vk0OhMrbCabUm9BPjP0FKsIEbUF+yVFVmR5bk
         PiCyTH9aaQo2brHbwCstoPwtxVOJV2MlS1nPryBd6qs+5UxkAkZMsHGmmV9LCIPyLCAa
         EVwQ==
X-Forwarded-Encrypted: i=1; AL+hErEoJC30TcmLCBSiVYqlAE2nqotW0/GCtZ4+njBE1o3laSrPIbinMBoenO4Z9jYJpW3dyHTd2LKM1gKngpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcCOTSk5pb+ioNHjlUeVZ8HJoAAl26FaLAROZ05pKNfHM7cFeG
	lcMVUktQsPfgD5hDX52YmSZy5el1kmqBBQ4qJf0PNjx7Y955AkCR8GHq
X-Gm-Gg: AZFdTZdXk4n1WAzx19XmRkUzX1R5LbneGta0/LPZJLgSHZcxS5hkpJ4HJZ84azY72zG
	bsYq7Bpth3rrMMvvxHrU1nV8SjhidQpBa3hYUKjv6eaS9z2YxSzC37ccpVcrJUKDu7Rj5/sXbPt
	PIREJlMPeKmss/xyRXwCTvUfanDfZW75QSQGFo0M3IgBk9hRrSlYoMjHejLI4BFjV1R6MaWh/J4
	MR1VvnDioMsWBklvjuMrImmrPrEHv3Bfvgo0vZugg5xFwpHFw2Ezk7Fn8sN4U5ljwtv9RTDLTZg
	g6aDtsM3/0qNbDTtIjRyKUi/m36AglJ25bgSR8UZjVtXRbRwZzNkTASveynYutRmlSIVWp3nOLU
	ObXNRlmLvGyL9Aqx+DxczeX3SQ/SkhaoOOmTsXIzJe/h/+6GRoy4KCuXs6CnL4FxOPSFt2Yrfmn
	DmvqjBlXPQA2Fj9kr7lMULd49dCfjFxmzvpZa1RQb+HKrqXbqahdnJaV35SwcYso94Luh5P6G/A
	i+ar1Ju9MobHuUlRb/f5SsWf9JrAVzcaaVErxlTL4aYXLXb53c7tFYmQs773E/1z9/tY1G4hP43
	qWLLtODuT6UkGbvcnN7JaD8ryJqLH2+SkXH0G6O2lqP/zYtj+ScOLsFw9Mjykq85vO065NllhjP
	EP93ikDErtTFElnFc62w=
X-Received: by 2002:a17:903:3888:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f49f388df0mr28249505ad.1.1797154270949;
        Sun, 13 Dec 2026 01:31:10 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9c320sm15794825ad.64.2026.12.13.01.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:31:10 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: linusw@kernel.org,
	brgl@kernel.org
Cc: hayashi.kunihiko@socionext.com,
	mhiramat@kernel.org,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	yamada.masahiro@socionext.com,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	baijiaju1990@gmail.com
Subject: [PATCH] gpio: uniphier: Use raw spinlock for register updates
Date: Sun, 13 Dec 2026 17:31:03 +0800
Message-ID: <20261213093103.176418-1-shanshanzhang711@gmail.com>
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

The UniPhier GPIO IRQ chip implements .irq_mask(), .irq_unmask(), and
.irq_set_type(). These callbacks run with the IRQ descriptor raw spin
lock held. uniphier_gpio_reg_update() then takes priv->lock with
spin_lock_irqsave(), which is a sleeping lock on PREEMPT_RT and causes
an invalid wait context.

Protect register updates with a raw spinlock. The lock only protects
short MMIO read-modify-write operations, so it is safe in atomic
context.

Fixes: dbe776c2ca54 ("gpio: uniphier: add UniPhier GPIO controller driver")

Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/gpio/gpio-uniphier.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpio/gpio-uniphier.c b/drivers/gpio/gpio-uniphier.c
index cafbd5f957d6..7a55b7acfe7f 100644
--- a/drivers/gpio/gpio-uniphier.c
+++ b/drivers/gpio/gpio-uniphier.c
@@ -29,7 +29,7 @@ struct uniphier_gpio_priv {
 	struct irq_chip irq_chip;
 	struct irq_domain *domain;
 	void __iomem *regs;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[];
 };
 
@@ -62,12 +62,12 @@ static void uniphier_gpio_reg_update(struct uniphier_gpio_priv *priv,
 	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	raw_spin_lock_irqsave(&priv->lock, flags);
 	tmp = readl(priv->regs + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel(tmp, priv->regs + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
+	raw_spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_gpio_bank_write(struct gpio_chip *chip, unsigned int bank,
@@ -374,7 +374,7 @@ static int uniphier_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regs))
 		return PTR_ERR(priv->regs);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	chip = &priv->chip;
 	chip->label = dev_name(dev);
-- 
2.43.0

