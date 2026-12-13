Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797152741;
	b=uX2UJ2iEJFpmzsXQwGfPj+dXB7UIfsAwI4KXtba7S9F93p0GXtZz5ZeQJiBKje3QwMg6
	 1884vzh2btpTcxq7L5f0s42Jao1dbKyw1NX2LrloCe8xXaiUx9v0uYtVZpTKFCLt0d476
	 /ZZmtPKItuIhF0xSbgaJbItiiRTuwpF6CMYtC4aeSQUAKNdqZipORyUWq4ba/nyBm7HGT
	 XpRhoVBttUk95DcdeIIWOVuL9N5ic2pr/dpIeJL6HT41jOHrvY13uKhnUlDn45gVwIRgN
	 0a4vBMKkMP/Rc7SUB2mWLIcoxXivtYQURer2pt5li6+jEiYJs6Gs1JI1vIbLWIv0QrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=;
	b=fg8UpN2rfI6Fo5lvVn6ObEtjqhLzmL21hs0pFjy3puxKttfv7ZiYONa4HlW9d1jqi2n1
	 j6K6yDnm4Khu/wiJXt8YGziLR8I8zoYg9VIo1YLqma10vEYIp8jXUdspgW+v4hZAQTKoI
	 fWtCNTG0M77UaRI4aRpRw+oiEXocf+P6GuDpWQhHovrUdFGFNgLsobLYofQIYP29TZ7DY
	 Ubq7n8Ti/grFlAkjIshwxJeqfEwvT622Gdxpv9VxEqJmBOetO9qxx6l82HFbu5hqrZbkH
	 PPW7lJun6lU46ePdLy885Kt81dPDh1Dk+k8y9wqyA7YM8+xk+MVpddKf6eOc53jQneQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HO8aJbvs;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25F4606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25F4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HO8aJbvs
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f045b921caso13777155ad.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797152740; x=1797757540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=;
        b=HO8aJbvsuvBCXDc9bD8kNW/SaQdbsG7x0veVDBLtnecO92plGf3mSl1eAGxP2w9P06
         uh3YpOvyOBfbwU+8tRhJA1ytYwuyNTjw3Tn4lS5wI3v9P7Ftx6uzsqXeBcer7yf1evqc
         ZGmwxAdutUe4RgffM1VHsjd4Ewr9tPnHDN01wta/J6VTW43NoxNE6bKhIYudvIoPChv/
         BRBFfYlI5dlh0vG1C7H3UZvtoFgIW5hK6KKis4DmSkLJ7ixvJ+JcMPlQVBTptNuI248L
         H4Wa8iS7gywFExvq3bGNJ+DsiHKedkkIsNQ3/1DBSYlJGCpnuga3CfenWvpldM6zAQ9J
         Rjrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152740; x=1797757540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFGaryj/8DMo4qVJ3ojlzndLBMGjqFPpHGFCIpu/geE=;
        b=eVXmRs68P6fOdk4yU+pvln6MdaEu28z8PiqoGWGBphSSjSyTLELBLTkIVQIsRrdtR9
         Amd7qrAXnRYzA/sPqzu1dn41Co48A6UzzdLM6/Sfs2WczCclfvTuF92rpyCNnyiC7Req
         uDKWF9PlfLAihqMfW93pdJKs2aWHKgWidF38qKGPrzJWdaD0bPGjqE2ApRSTEJH/auYn
         x7HO3tv7UUVphpQeQXC1hqbLrupGPRCCxXBztT7qk7iy+WwMwqth8HFz3l2BUQysyb/y
         OCx/aa/FPaG0b1LFspzOpLZBCU+wzqn1sESgbtR99gPFOCTuSioxwCtzWLCRxJl0HQmF
         ChyQ==
X-Forwarded-Encrypted: i=1; AL+hErH4sxs5yrU4XLB5JRE5fWM5w9UrtG0SBTgr1c6aMhVRt3N4JJIqj68GWqbJ0TcjC1ni0vpAONUifKZMV9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYtAHgcrnJdfz3HEoT12djA1atMNcqCbTP9wVhwSpDIcSDzGaU
	bo9F/z3t/rLLGPfpXwswzsLmPHMRjVD4pZWIcZFN4FdGH2oA2pWstwKY
X-Gm-Gg: AZFdTZeh2CAQG9gAVyhfPwINpXcT0cezZTmdh9ngKRaSJrziozsVsgI+X91LIPkC/SX
	pFmgXvEwQn0C9GwrbsOnZXCPN0Rs0kIFzBFpSTREUy1kw54sMJ2JZfLU6Fwdp5MiAsv6LHDGA/x
	rFsg4V7zYHm5MaMBeN0YJEbF+Z1QjOMPTMeFU4OSiFWt9FQwJ88iEDlAAzxozmreOZO2f7mo6Ud
	WIbd6/XbYws+RJu5XY+EwzGednhEWTonLTk7fPqAD+AOXWhQb1Kf3tK8KnjPpyxMjOhCOKwI2+E
	qafNXcBe1KOF2X8XSsOXc3+r0PGSNf1mnRunS07fUE1N29lxcBcjRgkfrY0/JHU5V111KBgCR/t
	0j6lDxzjodSQKAtoDi/lnsM4PzwjALY4n5oCO0/FSWHtnvQwQ0XbAGSQHUcVRa7GRAsnzbH0j+i
	CTR87VAE6GkLy5cHVNdCNxZqQHW85ElwvCmOcBJUphmYMti10cOvPJpIsargVeUmUajJ0ujCX/G
	w6ydhTS/IfujoHtNOKG5XMmDZEbRTUU1JIsY8TV+bzarVVJ5OE5ldEQkQP4zauPTkOnSnZJ0r+l
	d5seJeUTHLv7e5izKYE7JQMnYU5vDAPy4xkDTR2f
X-Received: by 2002:a17:903:196d:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f4a92d6975mr24798765ad.39.1797152739997;
        Sun, 13 Dec 2026 01:05:39 -0800 (PST)
Received: from shan-YTG-XXX.. ([64.118.131.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f6esm15604385ad.24.2026.12.13.01.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:05:39 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Marc Zyngier <maz@kernel.org>,
	Kunihiko Hayashi <hayashi.kunihiko@socionext.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Radu Rendec <radu@rendec.net>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Rob Herring <robh@kernel.org>,
	Masahiro Yamada <yamada.masahiro@socionext.com>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH] irqchip/uniphier-aidet: Use raw spinlock for register update
Date: Sun, 13 Dec 2026 17:05:20 +0800
Message-ID: <20261213090520.163639-1-shanshanzhang711@gmail.com>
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

The AIDET interrupt chip implements .irq_set_type(). The callback is
reached from irq_set_irq_type() via __irq_set_trigger(), or from
__setup_irq() while configuring IRQF_TRIGGER_* flags. In both cases the
IRQ core holds the raw desc->lock while calling the chip callback.

uniphier_aidet_irq_set_type() -> uniphier_aidet_detconf_update() ->
uniphier_aidet_reg_update() then acquires priv->lock with
spin_lock_irqsave(). On PREEMPT_RT, spinlock_t is a sleeping lock, so
this is an invalid wait context.

Protect the DETCONF register update with a raw spinlock. The critical
section only performs relaxed MMIO accesses, so it is safe to keep it
in atomic context.

Fixes: 5ed34d3a4387 ("irqchip: Add UniPhier AIDET irqchip driver")

Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
 drivers/irqchip/irq-uniphier-aidet.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-uniphier-aidet.c b/drivers/irqchip/irq-uniphier-aidet.c
index dca3c6003539..a96221a0f23b 100644
--- a/drivers/irqchip/irq-uniphier-aidet.c
+++ b/drivers/irqchip/irq-uniphier-aidet.c
@@ -23,7 +23,7 @@
 struct uniphier_aidet_priv {
 	struct irq_domain *domain;
 	void __iomem *reg_base;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[UNIPHIER_AIDET_NR_IRQS / 32];
 };
 
@@ -33,12 +33,12 @@ static void uniphier_aidet_reg_update(struct uniphier_aidet_priv *priv,
 	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	raw_spin_lock_irqsave(&priv->lock, flags);
 	tmp = readl_relaxed(priv->reg_base + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel_relaxed(tmp, priv->reg_base + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
+	raw_spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_aidet_detconf_update(struct uniphier_aidet_priv *priv,
@@ -183,7 +183,7 @@ static int uniphier_aidet_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->reg_base))
 		return PTR_ERR(priv->reg_base);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	priv->domain = irq_domain_create_hierarchy(
 					parent_domain, 0,
-- 
2.43.0

