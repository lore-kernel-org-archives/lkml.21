Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785281;
	b=vd04M1npjsuaGLQ75j6VLKvlBO+41810HjPz+v/5ybJeHMwdOscTIk36bznaF0UyA8jR
	 3gUUr3n5oLk4kshdeIuiLS0DlwfEgaTPEEC6LbCE3O0fpgNpelGMUsgLy1wey9vr0cdeG
	 59UQByh1F6pmogJv9GAhU/DVTq4uX5zefG4UDyBtVG2ymDXMMA3GouMSH5KEO0bAal+yZ
	 8RVuKAK3osmvRLPH5fmWcitYDIfGyJG3n/OoCGM+F4TsaLSJlJ30ry8jeBZBednkIRT3U
	 Yv713mYZz8wwbNtRalcxzC+wYyZ0R602YWPf+C6PMmijPu/7pJnpmwHmLilrPUD89HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
	b=nngNBHnGgejZa4JQWeHD1tDqdOtOb2Ho8xQG6YczARcyMfj3nAOUF369be+/3ICsgFIf
	 6aPqDj01SMUPH8R7YHqP41tXQVFyn3HIksAKr6Kq4fgujZa+R+xOutHkBqjRX/0vMFSTu
	 jzyENHbpgb44ZHxhGToFVVnwQoT/5KjzlGZ0NLcq3GiaQmyQrVc/rrV/Buieb04UmTMhS
	 yv1xXO3+xfmL78H8K33k3MyssjXk8rUKsetKYyPXRTcwmFnzAUOIYExf/P/dq0GkxpKH1
	 kV4ljD4fL/YJTu5N8HUw/KDiBUd5doLOovY+mDuInND+PwiW6Eoi+eKHOvc7qzVB6Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ql6uMuQs;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4651606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4651606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ql6uMuQs
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ccca948203aso152457a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 19:01:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785280; x=1797390080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
        b=Ql6uMuQsh6+TlYeBLEiD0V28rpEc4oDEwABMxdODCZ4djeqmbof//HzosiS/W59Q/u
         BV42xBSHz8WeuoaXZsWvauvYazR6AHPAmx3CcXybTrs2J3nHjKrOSkZrMZnzeFNurMia
         erc1ivw0z0T2EDTcDrSR6SeuvpzO5zN12g8DHx5HpHfLI03Pc5yi3XpPaU6fcnunOFCt
         Q37d5vs7q89ENzvh3uOKErtYWTHRd9Yte3kt0MJXeaA7YKrN/Yf2qawByvdIhIq+ibok
         3sTXiYj1nEqUm80JoDRwCuIf4jH7HBfPJwQI2S7OtpitnoEeH/hULizj2OEKPoV4Ze+h
         pH3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785280; x=1797390080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ropai2ChRARL9zqp+QzgLQrAxoNEMZFTEtaEdAA0Q7Y=;
        b=DTeI1VxL24ND8W5vVnFf9IB8xfqaywbi2eussQEfUb1S4OIrXLdP2o9XjLjkkwT48E
         r3Q3D3+9/m57NBevQRXkw/ymxs31hKu+g44qoBolLlbp00yKi5mbHKHV6OvW4BahqRnf
         N6J5+N6mrtzN77MHWs14igAA5Kt/NTrk9RAYkmdglpBb3YBm7tPpCncjCSZtWTDew1RU
         /MxhPhJA3Vobvp9re+ICWQQLOG9MIzW2ciZz3Z2PvkwySWL03o4YOmuX7dmcfTQorOMc
         t8xBdTJ+hLRzUmVjiGjL2C0JqdxJNgWCNVtw6LSJ5GxiJSvk8f6/r+MIPIyVubgD6CgV
         +QVQ==
X-Forwarded-Encrypted: i=1; AL+hErFcJdC7OMuqxuCnPERBeeu0LkgldevxXplH8jhQLoU5CIaiQg8cyfKH4NH8qfl2+fmZZDV2GoEv9oJiI7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+6+FvBvR/UmL3nMBdGhvnFKZNSYlkdJMxM8VOQHKqEME8nthJ
	EocNTkD/Vut5b6zXGp0ONmRqGeDkGOuW5rG38UkOCwUw7XmDIQe9+6vs
X-Gm-Gg: AZFdTZdMhCD8A64wv1kKoz9o4zU7xTE43CD1eXb54mUQ2HcR5MXWAXLkbYvoGUh66Ez
	G5dArxRz7Ju9tFGTnBlGq/jg37uA3ik7uyxS4FDuoQEr69D57FiBQtW4n1ZWnjBU//T8AZp0g8j
	erftxI9jl19cTV0Z6ORJ7AkVcESoISz0CzCZxBakW8p0S8G8J25txyr13cJivB2YzO+7YNTkajg
	qJ1pnACLqHisFkoYZpJfXE0SGoG6DROkWIwllzvO0atRDrp0SFWNJqHH0gqxdetUg8rvDSxQEFZ
	xY9Lw1pqrB8QAokpyvWJbBeEZqVxEuVV8EkHvu+5x7Ka2ayy36oFsfyoVLu2i5VWYkK4h+OJorH
	HchuMPV81vMscsUA4WLT6rLQA6LtL0a0dLho4mYFcA+fmpdhEEIGM6DKgQex1WA1jPilNubHnH0
	19w0WJ11O5YDSz5J5EdSrQQWQ6eHWeisjZDswFAj2jSsBgPeNOEXprwBdnmv9zLUfrUfjkfwt6J
	h8uAGiR8VoSTtmdZHfmvpWv911ekMb8e69D+80F3SwFrOrus5bjKxrU26Kkjsa6S3oAg7sPRjOs
	oj8z+8IWj2jnr2m7v8GW8wMNz1veASRLvnlRaaae
X-Received: by 2002:a17:90b:3912:b0:3b0:ac2c:1619 with SMTP id 98e67ed59e1d1-3b86f3e5460mr1581865a91.39.1796785279927;
        Tue, 08 Dec 2026 19:01:19 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.160.121])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b873440280sm545265a91.3.2026.12.08.19.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:01:19 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: lee@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	bigeasy@linutronix.de,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	quic_adharmap@quicinc.com,
	sameo@linux.intel.com,
	shanshanzhang711@gmail.com,
	baijiaju1990@gmail.com
Subject: [PATCH v3] mfd: qcom-pm8xxx: Use raw spinlock for SSBI regmap
Date: Wed,  9 Dec 2026 11:01:06 +0800
Message-ID: <20261209030106.222878-1-shanshanzhang711@gmail.com>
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

The PM8xxx PMIC interrupt controller is a regmap whose .reg_read and
.reg_write callbacks go through the Qualcomm SSBI bus.  The regmap is
created with .fast_io = true and without .use_raw_spinlock, so it is
protected by a spinlock_t; the SSBI bus serialises ssbi_read() and
ssbi_write() with another spinlock_t; and pm8xxx_config_irq() takes a
third spinlock_t, chip->pm_irq_lock.

On PREEMPT_RT all three spinlock_t instances are rtmutex-backed
sleeping locks, but they are taken from atomic context:

- handle_level_irq() calls the irq_chip ->irq_mask_ack callback with
  the raw desc->lock held, and from hardirq context.  This leads to
  pm8xxx_irq_mask_ack() -> pm8xxx_config_irq() -> pm_irq_lock, the
  regmap lock and ssbi->lock.
- request_irq() -> __setup_irq() -> __irq_set_trigger() invokes
  ->irq_set_type while holding the raw desc->lock with interrupts
  disabled.  This leads to pm8xxx_irq_set_type() ->
  pm8xxx_config_irq() and the same three locks.  __setup_irq() itself
  is not modified; it is the caller that makes ->irq_set_type atomic.
- ->irq_unmask is called with desc->lock held as well.

Taking a sleeping lock there triggers "BUG: Invalid wait context" /
"sleeping function called from invalid context" on PREEMPT_RT.

Convert pm_irq_lock and ssbi->lock to raw_spinlock_t and switch the
regmap to use_raw_spinlock, so the whole chain uses non-sleeping locks.
Register the PMIC IRQ handler with IRQF_NO_THREAD so that it runs in
hardirq context on PREEMPT_RT as well: it only reads the PMIC status
registers and calls generic_handle_domain_irq(), so it must not sleep
and must not be force-threaded.

pm8xxx_read_block_irq() uses raw_spin_lock_irqsave() to keep the
locking discipline of pm_irq_lock uniform.  The lock is shared with
pm8xxx_config_irq() and pm8xxx_irq_get_irqchip_state(), which are also
called from process context; taking it with interrupts disabled
prevents the hardirq flow handler from preempting a lock holder on the
same CPU.

The critical sections only perform MMIO accesses and bounded udelay()
polling.  The documented worst case is 20us, and the poll loop times
out after 100us, which is valid with interrupts disabled under a raw
spinlock.

Fixes: c013f0a56c56 ("mfd: Add pm8xxx irq support")
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>

---
Changes in v3:
- Reword the udelay() polling description: the poll loop times out
  after 100us and the documented worst case is 20us (Sebastian).
- Add Reviewed-by from Sebastian Andrzej Siewior.

Link: https://lore.kernel.org/all/20261208090233.214120-1-shanshanzhang711@gmail.com/
---
 drivers/mfd/qcom-pm8xxx.c | 21 ++++++++++++---------
 drivers/mfd/ssbi.c        | 12 ++++++------
 2 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/mfd/qcom-pm8xxx.c b/drivers/mfd/qcom-pm8xxx.c
index 0c3634f46cf3..2be2e65cbd43 100644
--- a/drivers/mfd/qcom-pm8xxx.c
+++ b/drivers/mfd/qcom-pm8xxx.c
@@ -70,7 +70,7 @@ struct pm_irq_data {
 
 struct pm_irq_chip {
 	struct regmap		*regmap;
-	spinlock_t		pm_irq_lock;
+	raw_spinlock_t		pm_irq_lock;
 	struct irq_domain	*irqdomain;
 	unsigned int		num_blocks;
 	unsigned int		num_masters;
@@ -83,8 +83,9 @@ static int pm8xxx_read_block_irq(struct pm_irq_chip *chip, unsigned int bp,
 				 unsigned int *ip)
 {
 	int	rc;
+	unsigned long flags;
 
-	spin_lock(&chip->pm_irq_lock);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
@@ -95,7 +96,7 @@ static int pm8xxx_read_block_irq(struct pm_irq_chip *chip, unsigned int bp,
 	if (rc)
 		pr_err("Failed Reading Status rc=%d\n", rc);
 bail:
-	spin_unlock(&chip->pm_irq_lock);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
@@ -105,7 +106,7 @@ pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
 	int	rc;
 	unsigned long flags;
 
-	spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, bp);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", bp, rc);
@@ -117,7 +118,7 @@ pm8xxx_config_irq(struct pm_irq_chip *chip, unsigned int bp, unsigned int cp)
 	if (rc)
 		pr_err("Failed Configuring IRQ rc=%d\n", rc);
 bail:
-	spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 	return rc;
 }
 
@@ -333,7 +334,7 @@ static int pm8xxx_irq_get_irqchip_state(struct irq_data *d,
 	block = pmirq / 8;
 	irq_bit = pmirq % 8;
 
-	spin_lock_irqsave(&chip->pm_irq_lock, flags);
+	raw_spin_lock_irqsave(&chip->pm_irq_lock, flags);
 	rc = regmap_write(chip->regmap, SSBI_REG_ADDR_IRQ_BLK_SEL, block);
 	if (rc) {
 		pr_err("Failed Selecting Block %d rc=%d\n", block, rc);
@@ -348,7 +349,7 @@ static int pm8xxx_irq_get_irqchip_state(struct irq_data *d,
 
 	*state = !!(bits & BIT(irq_bit));
 bail:
-	spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
+	raw_spin_unlock_irqrestore(&chip->pm_irq_lock, flags);
 
 	return rc;
 }
@@ -482,6 +483,7 @@ static const struct regmap_config ssbi_regmap_config = {
 	.val_bits = 8,
 	.max_register = 0x3ff,
 	.fast_io = true,
+	.use_raw_spinlock = true,
 	.reg_read = ssbi_reg_read,
 	.reg_write = ssbi_reg_write
 };
@@ -555,14 +557,15 @@ static int pm8xxx_probe(struct platform_device *pdev)
 	chip->num_blocks = DIV_ROUND_UP(data->num_irqs, 8);
 	chip->num_masters = DIV_ROUND_UP(chip->num_blocks, 8);
 	chip->pm_irq_data = data;
-	spin_lock_init(&chip->pm_irq_lock);
+	raw_spin_lock_init(&chip->pm_irq_lock);
 
 	chip->irqdomain = irq_domain_create_linear(dev_fwnode(&pdev->dev), data->num_irqs,
 						   &pm8xxx_irq_domain_ops, chip);
 	if (!chip->irqdomain)
 		return -ENODEV;
 
-	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, 0, dev_name(&pdev->dev), chip);
+	rc = devm_request_irq(&pdev->dev, irq, data->irq_handler, IRQF_NO_THREAD,
+			      dev_name(&pdev->dev), chip);
 	if (rc)
 		return rc;
 
diff --git a/drivers/mfd/ssbi.c b/drivers/mfd/ssbi.c
index 551a18fcaa85..313251b2693e 100644
--- a/drivers/mfd/ssbi.c
+++ b/drivers/mfd/ssbi.c
@@ -65,7 +65,7 @@ enum ssbi_controller_type {
 
 struct ssbi {
 	void __iomem		*base;
-	spinlock_t		lock;
+	raw_spinlock_t		lock;
 	enum ssbi_controller_type controller_type;
 	int (*read)(struct ssbi *, u16 addr, u8 *buf, int len);
 	int (*write)(struct ssbi *, u16 addr, const u8 *buf, int len);
@@ -236,9 +236,9 @@ int ssbi_read(struct device *dev, u16 addr, u8 *buf, int len)
 	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&ssbi->lock, flags);
+	raw_spin_lock_irqsave(&ssbi->lock, flags);
 	ret = ssbi->read(ssbi, addr, buf, len);
-	spin_unlock_irqrestore(&ssbi->lock, flags);
+	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
 
 	return ret;
 }
@@ -250,9 +250,9 @@ int ssbi_write(struct device *dev, u16 addr, const u8 *buf, int len)
 	unsigned long flags;
 	int ret;
 
-	spin_lock_irqsave(&ssbi->lock, flags);
+	raw_spin_lock_irqsave(&ssbi->lock, flags);
 	ret = ssbi->write(ssbi, addr, buf, len);
-	spin_unlock_irqrestore(&ssbi->lock, flags);
+	raw_spin_unlock_irqrestore(&ssbi->lock, flags);
 
 	return ret;
 }
@@ -299,7 +299,7 @@ static int ssbi_probe(struct platform_device *pdev)
 		ssbi->write = ssbi_write_bytes;
 	}
 
-	spin_lock_init(&ssbi->lock);
+	raw_spin_lock_init(&ssbi->lock);
 
 	return devm_of_platform_populate(&pdev->dev);
 }
-- 
2.43.0

