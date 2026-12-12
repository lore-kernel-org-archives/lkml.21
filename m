Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065514;
	b=inoZtj78PqR1NVqMX4vPXi6XTRxlXc5d0ThYMYbe+KtW6UTSyz7xqjqYSZZq+L+6HMdj
	 zSpwoh1ghhdTbp8P5/uAuchlAnAwcuhdmEgaqWktTAVI6F3uYyeBdx6HgFAe/e7MMatRw
	 Stubk89RPL1l97mVcsal36bFlAiJXYZsZVG28LMgj3GbJorpoL0Mk9HQQFOknf5vKtUVf
	 d8tzJPxpojPujhgmHR7bLumchQIXkpYr6CiZE5mwgncpefKCKv65psjxasY0SEvwJHsty
	 6Ynsy71u8yVxEscvULmHsxDmydjEawXFL1GXk02ZGcmboha9ggzssGyVlAOGrFUNZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
	b=NWRGGi05FabCcWq61F4lkbNuZbmAEsRSJB5UrMFU0OQDtysNVeD9HKaQy6Kb5edvwTdf
	 WrRUhcRIzcE+SQ6gjYKERUpRtAFxsD21PlNG9bjMs2+EwxODoRCHX5lI6SUUeOU8DPLTQ
	 EH+Hd6XEHJmaVSlUuqF3wJiTvN/ypMtZpEXiNXtXS7UCsUh6ngMLeEXtbj4JAyesNNBlB
	 RWnY7thN6m5ejudv1QnKNRBsQYbkjjQlqZbki2c8Yjdf2bld8Y1mIyIeOoeqlnVDxvHOq
	 AlPxw8n98f5NOZjX4yWhVg2UeIdXBhWytz0yPhDNc0pm4GEWPofNnQuBjZtvV1h5FeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4lHG3WV;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF29606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF29606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4lHG3WV
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f037bc348dso14210375ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797065512; x=1797670312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
        b=O4lHG3WV3tV+4Wd2+TmRHyAZVQRknjVBKm0CCy8gPxcC7d4WkKK3GAeDd4vLsDbBI3
         3xCwXl/V/lOZMA/wNW4antpDL6B1+K6Am/M5XnLYrZlIzDJpKo+jmnZ0RUM8ZRNnS8MH
         Goj8itk/TwgCChL0pZ44l/lX4YpGjI0gYzoii3TQmnq3WewEyjgcZMQ8QUSNJg8DpmTC
         oT4uDI01e8HAaw9Ta6AliDT6VNNfbt+v1K2YKd3rsp43W94FelBk1J7b4rL9f248Ca0x
         djHnYDbX6S6F3YBq+h7ZMxEuJ7xws4uG2YtzdoW/tZqV9WE6UQ+BIMRNzO7vfKnM/n2b
         MDHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797065512; x=1797670312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+d/ZWBb9RECxf7EiQwgAtW73kH/b2v1iRe6jgt7v3hU=;
        b=LlvMEo8v00JkUchzmRxU5f8DCSOfduxDET8XXOFklqxWn8zU/mEDripuxaB57cJj/j
         UEDTUE8R5gdCGm7inKXAlKN2UkxgNPf+letaxu6xxBLEt7+LyN4rXTVo3iU3N5R/bQzu
         auSFlmQWZvVAOLaB4vYidWRT9S14KgtUlDPdzXO16vl8Jy3WSRw+OXsAhbK0ddC8bqpj
         Cey+JHf/iAFYOjVtTE641atExFDIL48rxeEkS/n4SEaFRPMv5e5sZxPwXJv27D9i7VAL
         D7ZHP4WhRvO1G8gIrYb4HfNgANPofeTO1iKqaCbJAwwxhKkLIHJZg+f/8zxd6otvOlB+
         PtAQ==
X-Forwarded-Encrypted: i=1; AL+hErG7eIPmHZcUYx6TR2hUmQqCi++D37pzyMgk1oWc5d4Ox/wJkgOcOvdleG24DjF2uQFt6ne25TuOVOaX0Tw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6qwXM0smBttvTADFHzyurE9A40Sl1cewCGQPgEJkdn4cvNCUL
	xHsW7XvNVnNxacX4rR6tiHvm9j91T+lrTjw+ALOH9m2d7LPe5ul5aqf5
X-Gm-Gg: AZFdTZdCxPW4tH2hWa9PTv7x/mrmioOz3Wh0fMrSHaA8gs/qPbnlD8bGkpTR6XBM17n
	TZ4+EniIqpJEzTvsTHMR9AaU9sPcZDI4Mo5aND2iw1VXdva3yrse/q68/ISyKmFVxTJNzmC3Oho
	IqWnW6BflP+3yMQgDYiqyk6sroMs2ZrNaBrMz4tcKaYZOMKp3TCphnBaHJzJ0VqIFFSR11QsfYl
	jUbpoIqB1OZlqcfMQ/ZZjT6h82JSwld7Phn31cODWrJWi1wGvx4jR/0yIBt980NIHDo4naEQtTY
	4ETeagIii2YfB+Hze53a1Pm3Yt5h80hrq2V/r03Scpgfj3aaHXthr0oSyC+uHmzNogvxHvMjoxI
	J/mFdgW8XcmNDE2op3X7oNhSXFUCMViVnTO+jWWkQ0+ZAbR/5S3xaNQ0tC8b6FctyhBQve63HBW
	VbJZ3p8OYbLi8lMc7dRMzYq5uiJT+BB8tTPJzyDWzvacb9pB626yHHyvi+JNAAYKIBuhUhf9Hyf
	e0f6y+pf6odeDooFHq0zrjZBCMTaRNsdtZn/u0kPtelZgtnKOKFEUbRTd5HDiLnJOHjckqGz4nw
	UtB+nPY54oOHupHD1/X9ezR97eTteeClstjMgXFsxw==
X-Received: by 2002:a17:902:f78e:b0:2e2:c283:354f with SMTP id d9443c01a7336-2f49f545f4fmr10706275ad.28.1797065512344;
        Sat, 12 Dec 2026 00:51:52 -0800 (PST)
Received: from shan-YTG-XXX.. ([23.151.104.235])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4ad4943ffsm1806125ad.6.2026.12.12.00.51.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:51:52 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	mfd@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH 3/3] misc: hi6421v600-irq: Use regmap update bits
Date: Sat, 12 Dec 2026 16:51:18 +0800
Message-ID: <20261212085118.67875-4-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212085118.67875-1-shanshanzhang711@gmail.com>
References: <20261212085118.67875-1-shanshanzhang711@gmail.com>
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

The mask and unmask callbacks are irq_chip operations and run with the
genirq interrupt descriptor raw spinlock held.  They previously acquired
a private sleeping spinlock and then accessed the parent regmap, whose
SPMI transfer path also takes sleeping locks on PREEMPT_RT.

Serialize the read-modify-write with the regmap lock instead of the
redundant private driver lock by using regmap_update_bits().  Together
with raw locking in the parent regmap and SPMI controller, this keeps
the IRQ-chip path atomic-safe.

Fixes: bb3b6552a5b0 ("staging: hikey9xx: split hi6421v600 irq into a separate driver")
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/misc/hi6421v600-irq.c | 32 ++++----------------------------
 1 file changed, 4 insertions(+), 28 deletions(-)

diff --git a/drivers/misc/hi6421v600-irq.c b/drivers/misc/hi6421v600-irq.c
index 7d2eb7ed7698..9cb69b83a344 100644
--- a/drivers/misc/hi6421v600-irq.c
+++ b/drivers/misc/hi6421v600-irq.c
@@ -22,9 +22,6 @@ struct hi6421v600_irq {
 	int			irq;
 	unsigned int		*irqs;
 	struct regmap		*regmap;
-
-	/* Protect IRQ mask changes */
-	spinlock_t		lock;
 };
 
 enum hi6421v600_irq_list {
@@ -135,36 +132,17 @@ static irqreturn_t hi6421v600_irq_handler(int irq, void *__priv)
 static void hi6421v600_irq_mask(struct irq_data *d)
 {
 	struct hi6421v600_irq *priv = irq_data_get_irq_chip_data(d);
-	unsigned long flags;
-	unsigned int data;
-	u32 offset;
-
-	offset = HISI_IRQ_MASK_REG(d);
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	regmap_read(priv->regmap, offset, &data);
-	data |= HISI_IRQ_MASK_BIT(d);
-	regmap_write(priv->regmap, offset, data);
 
-	spin_unlock_irqrestore(&priv->lock, flags);
+	regmap_update_bits(priv->regmap, HISI_IRQ_MASK_REG(d),
+			   HISI_IRQ_MASK_BIT(d), HISI_IRQ_MASK_BIT(d));
 }
 
 static void hi6421v600_irq_unmask(struct irq_data *d)
 {
 	struct hi6421v600_irq *priv = irq_data_get_irq_chip_data(d);
-	u32 data, offset;
-	unsigned long flags;
 
-	offset = HISI_IRQ_MASK_REG(d);
-
-	spin_lock_irqsave(&priv->lock, flags);
-
-	regmap_read(priv->regmap, offset, &data);
-	data &= ~HISI_IRQ_MASK_BIT(d);
-	regmap_write(priv->regmap, offset, data);
-
-	spin_unlock_irqrestore(&priv->lock, flags);
+	regmap_update_bits(priv->regmap, HISI_IRQ_MASK_REG(d),
+			   HISI_IRQ_MASK_BIT(d), 0);
 }
 
 static struct irq_chip hi6421v600_pmu_irqchip = {
@@ -237,8 +215,6 @@ static int hi6421v600_irq_probe(struct platform_device *pdev)
 	priv->dev = dev;
 	priv->regmap = regmap;
 
-	spin_lock_init(&priv->lock);
-
 	pmic_pdev = container_of(pmic_dev, struct platform_device, dev);
 
 	priv->irq = platform_get_irq(pmic_pdev, 0);
-- 
2.43.0

