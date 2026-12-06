Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796527623;
	b=lzJy0P7+cOixD3rXX2wLgv/OwACUR4F8IEeH9lJ59RGwbhGx6IT9r1a1Wrm3awTLkdlK
	 auU7PjAgnB7ZkzH3yAF0JLISfCYJVxDUW0NH03079BJyhb82+u9pGth7IuHx2t3jsWWk2
	 GXjj8AdWo4xYARJsRVj9yZGRcoBXGEUuqhu8BHk4vEnnVWhQ5AuXz/Tgx3LWUz0XDUHwY
	 zq0GEDO2cgQ35tMiChyis8fEJb57LNAdahmgqMm5VOsn3adZvBTx2FU39Z4r2w1biMJ8b
	 wnqBiFaXO8Peo4DtUdQj4A8cbmUMX28wcQw2/Rmseux/Fcx1WB8juIvDnv/nOW9/hIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796527623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rpb3+H4KpmrlHjJaSc8MrZ51I8i6i+NMDK4ADdSsmMU=;
	b=Gm3gCeq/qEbu/zkOaJT5okmDPttINt635tRUuqibcEIq+wMrYEtoAf2pkiT/X3o6EAhQ
	 nbLgKDuTGptcyWFxdl51akLB1VaPNnFelVzBR4XCg1KRewz7LTqjPwyotm0ejc33CqvtK
	 R9IYUxqMzi8n5nDPi0qYt6j1dxOQqqOSPkIUmNHZbhHXZMqm6orLNRkC5vNHfq2B8veVv
	 QQqYbaHBP1S2EGJfc+52cC5S2pIoVPnHXR3NHZ1ec6/sQ/s7jKpy6cv3Ms2v69JEyUpSk
	 LeKF3P2lL90y6HQjDK0nCnaYnvKHwhncQuIhZX9D2t4Jp/ESOJcdxcNfe3r6KXJKHtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWl8QG1G;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228CE606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 228CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWl8QG1G
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33fb4680717so1252349eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796527622; x=1797132422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rpb3+H4KpmrlHjJaSc8MrZ51I8i6i+NMDK4ADdSsmMU=;
        b=OWl8QG1Gw1rjClqYoOewYINJuZbKUDtTmvEBrT1cm5m0LCpY2wLaUxS2y2q1+qk3/9
         Ukh+h7NZUx6USOWBS4nwIzNiU/KNw8yOas1pDsGgWcu86UUlXR+5afuB+PYHqVRXVvxM
         Ted5YmgegVnKAXjBVjvuTbTNrrS6i8sd1z//kBZ3q03vdQWIgq+vWYdUrZCeaoa+/XOL
         1bXPtectSFAazHKUYkWBMib/VE1bQZ5XrcNXDOEG0Q+LE6mfg+wDJwC+KQO6tVIwfFOa
         wzqCDHDyOh3WV3VxQbvwkgHdHf1ukbmf2UqOKfpqAPgRbni3NHSaKnRYS/CJKUU8dkn8
         C1dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796527622; x=1797132422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rpb3+H4KpmrlHjJaSc8MrZ51I8i6i+NMDK4ADdSsmMU=;
        b=tzR5s43bDAq2NZLlidjl7QHWicsDmObG6NCiXbL96rFuSNOy9M30Y7CYUiqbgtdpbM
         eFTaS04bUdBzJwrI1FXhxIKt6vPORmqZ6G2MCRjiNGvXxmrCwHWns04dzPHZA7tB+QM9
         cuLODeOJAPAEmo+26Un5q9HzZ3Bb0oSCniB0znPvS57lIT+Vu34dmJuJudmXPKMevDRQ
         9CzlnCGcdPysVbRJm2QaTYNqSkUXGm+2rMw9orhNIXJ+cegpEn7OpwgjukGVUc9Nez6z
         CgMl5cPoyTCoSj4Pa/+8P+tqBsS1jJlAIxWUf5lnHa5nfr+EdybKzffFTorjR5RTgKpu
         kZqw==
X-Forwarded-Encrypted: i=1; AL+hErEzAOD7aPPuNxgy+l8K5IJL4z07ipP7Qrf6wrgvIlyy3pKONDJfvm8uSOHxaDnfi/wbFRsBVAHWgBNBWcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSkIZGM/UthMOQ2GB2j4Q9Q/1DGJzV6gyYOu5K4VZM6OcHzOj/
	YykYd3VqGJPSeYFTxkOs52lgwNaSY9cPOYmwew3vFKUM5EfXf8Y4R7L4XzSTvMCP
X-Gm-Gg: AZFdTZfWxPciE2+dbrWpvZijyfcoKcxfwqFCIm2kGwHs2pjyWfj3Q6Ds7guSGqPMpeP
	WHq13nyNn5oKGWMTwtTIxgbVicNhn+wilbDL2WOguu9kYXeWRgLsePsh6KsoVdydTOgNEr2e7un
	nBd3g+fon6QDIdfpjbzeT4kgkcuWVxGqew4R9tKdgGkOz7rmnoIRui1QBIBfugPRJLjQirNRX3N
	IvVVmXS7AYQYua1eNCvwYJs1g4WEcPNkRXENCCtYDe5KeX5Gu0p9ygpVQ97hjRZjwFj0FmorUqO
	lOcEiWZui6VcnpFYCUp30fgHcGYV9Dz9qiQV8dp3oiytrhdNYGE/YK/WvUjtGV3iZTIArrSFzxg
	Tr0b4uPcWlpCf+iG2D6eGk+/g+13nWLMjP55jNu57FzIZCEuWLSjco5TQgs1nmZR43N2Egw4d10
	1eYUpRWW0yntafGtv5Mpb8PEivtVhxb5PT5hpuZABnrTkcrpf7Y+5bB7w56YnT9/vDgLqZ7I7qF
	uHs6vH8nzfSeO6Y42ufqWjGqYR7LHyq3/Lzz1xG4sha7ZBPB+zbdGn0ymG+KftXcLM8DDfqP4an
	tZSdnqR60TbtLFf8ykBDL4EZtneYUlyDE/cLz3t4ZugIEXOsxKGdcpc=
X-Received: by 2002:a05:7301:d806:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-38751fc5a8amr6755514eec.4.1796527622112;
        Sat, 05 Dec 2026 19:27:02 -0800 (PST)
Received: from kurosuda.i.sslab.ics.keio.ac.jp ([131.113.100.7])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm26631125eec.22.2026.12.05.19.27.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:27:01 -0800 (PST)
From: Hiroki Nakajima <3na7nanana@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] gpio: cadence: Restore irqsave locking for the generic chip lock
Date: Sun,  6 Dec 2026 12:26:08 +0900
Message-Id: <20261206032608.4004905-1-3na7nanana@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Commit 76045e90400b ("gpio: cadence: use lock guards") replaced
raw_spin_lock_irqsave() with guard(raw_spinlock), and commit
47ecff3839ca ("gpio: cadence: use new generic GPIO chip API") carried
this over as guard(gpio_generic_lock). The plain guard leaves local
interrupts unchanged while cdns_gpio_request() and cdns_gpio_free()
hold the generic GPIO chip lock.

cdns_gpio_irq_set_type() takes the same lock, and the IRQ core calls it
with the interrupt descriptor lock held. The GPIO interrupt flow handler
(handle_level_irq()) takes the descriptor lock in hard interrupt
context. If a GPIO interrupt arrives on a CPU that holds the chip lock
in cdns_gpio_request() or cdns_gpio_free(), while another CPU holds the
descriptor lock of that interrupt in irq_set_irq_type() and waits for
the chip lock, the two CPUs deadlock:

  CPU0                              CPU1
  ----                              ----
  lock(&chip->lock)                 lock(&desc->lock)
  <GPIO interrupt>                  lock(&chip->lock)
    lock(&desc->lock)

Use guard(gpio_generic_lock_irqsave) to restore the original locking.
cdns_gpio_irq_set_type() already runs with interrupts disabled, but it
is converted as well for consistency.

Found by static analysis; compile-tested only (not tested on hardware).

Fixes: 76045e90400b ("gpio: cadence: use lock guards")
Cc: stable@vger.kernel.org
Assisted-by: Gemini, Claude and OpenAI Codex
Signed-off-by: Hiroki Nakajima <3na7nanana@gmail.com>
---
 drivers/gpio/gpio-cadence.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpio/gpio-cadence.c b/drivers/gpio/gpio-cadence.c
index 6baa5d6cd167..e8b5ebd8d294 100644
--- a/drivers/gpio/gpio-cadence.c
+++ b/drivers/gpio/gpio-cadence.c
@@ -55,7 +55,7 @@ static int cdns_gpio_request(struct gpio_chip *chip, unsigned int offset)
 {
 	struct cdns_gpio_chip *cgpio = gpiochip_get_data(chip);
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	iowrite32(ioread32(cgpio->regs + CDNS_GPIO_BYPASS_MODE) & ~BIT(offset),
 		  cgpio->regs + CDNS_GPIO_BYPASS_MODE);
@@ -67,7 +67,7 @@ static void cdns_gpio_free(struct gpio_chip *chip, unsigned int offset)
 {
 	struct cdns_gpio_chip *cgpio = gpiochip_get_data(chip);
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	iowrite32(ioread32(cgpio->regs + CDNS_GPIO_BYPASS_MODE) |
 		  (BIT(offset) & cgpio->bypass_orig),
@@ -102,7 +102,7 @@ static int cdns_gpio_irq_set_type(struct irq_data *d, unsigned int type)
 	u32 mask = BIT(d->hwirq);
 	int ret = 0;
 
-	guard(gpio_generic_lock)(&cgpio->gen_gc);
+	guard(gpio_generic_lock_irqsave)(&cgpio->gen_gc);
 
 	int_value = ioread32(cgpio->regs + CDNS_GPIO_IRQ_VALUE) & ~mask;
 	int_type = ioread32(cgpio->regs + CDNS_GPIO_IRQ_TYPE) & ~mask;

base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.43.0

