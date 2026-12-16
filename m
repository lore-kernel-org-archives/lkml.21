Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414270;
	b=gcWT7nJLfoKLvxd3prbPlk4JXMuDMm5btj2HK2/R3BNJ733HXiMV1KU2WSXnowqY0g7y
	 s8Xy7EvHfFPhja244qvFLTAfm4IS935Yfew6v9z1fVCePpyJNuRYmFO9I39f5L4Qp2PZU
	 Cej+L2EahNzPE4Vbnvw5DqbniK9eQvNwDMNjSK/3qxQnOmt5ZokYz+T6p8iPk250puEmN
	 dkOyNLVpG7nSlBaKxco+xXReCkxBFUh0DSIGn2hMhuj8brloMwStWtih576Sw/fyotsMH
	 KfKNUrbNaPb31PJvy+EtcIWWRIKEyi55w7Jc4JmRmaqo50H8uKdErljGD0WPssgEXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
	b=ImIVsMPkfFTZmKzEf30wTgjzUPsUC9ET80J9Q8wD6D81J8IH0zRrdm1TkvsMuawvs8qk
	 gqf0ME1DmGz+bdfg5kWPolBvOUWjgRR3nlB5tPt91ssQcVX+k9LEw8loEXzhuwDjKJx78
	 4dK9wn8VfT+qlJMK9h2WCq+/MJ+07Fw8xasvyxwA3FjI4ZiT6wCBlyUNUbhjcktdH4e9Z
	 H7ndCwhDNkn19DjwbkkGP1AgepkJm3/qC/tkwtxUA7XD9x6uf5otQkJ1to9gJZEF+JaF6
	 mvEXXi7kKL0oa8CiPMr4rIYGO28nDwb8r+DToZJlzCR0wHeL3NlKD2d6gKnrvQecKvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPLQQdTx;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E2C606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55E2C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPLQQdTx
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f0621eec70so15807565ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414270; x=1798019070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
        b=xPLQQdTxqmIvR3J0COrjC+dp6lwzwxI1G93736UrxOT+p3lQ3tYG8yVafP6GjhCvQY
         ergatz9fqHhlxHKGBlVDmhjas/cwXZWcDtDPFI7r6YyNTKdmOdSf8p6K2TtpLErfw2eU
         MVEYHKcbpFszhanDF5yEDWgCwNKBl6OoBoCatBIaZZuu0ksFD8Vvgcd8A1IS3r362jwq
         3+xEDqqp+UcshdUCw5oGfj/f/23r/uNwJGw9W8iigqEcVbZshVjjGkZjSj12ROgagpkn
         04nOj+vJ+oS5cYnLigymBcaxfg+xJQ+gIm3kaEe9BZqJ+Eg3Iba88a/JlYZMWedTZeWP
         x4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414270; x=1798019070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
        b=rH6gZ/D1ZkvavTBoiUKu/AvYm6/wADOi5PtYQnh7uKchtAoPMSmVLxW4eVmXFKzMq3
         R2jw1ZWy147zLpKXT7ICdM3g+tABww/x3c3O/gOIsru2ZAbBINLu4tMDkDf0oXL4pMnh
         Y5Ym5I//Kcv/hNcYFP/D5yxPhm0acA3t1k/GfAIx9u8zZYyfuroUMuItJ97Wn5cG6baO
         gGm/IbZ1PuFtUB5VcbR+VnqUyMCu3d3r3QIIeUalBwrfl2cBwi8ci3YP+EJrAC4wWvKt
         qP7AzywCIKZ0Qh/Anr5XUI9rbaya0d90K6VZC5urdJK9lgMOZlm6CWxFU7js4oL4Z5dP
         UyCw==
X-Forwarded-Encrypted: i=1; AL+hErFHQd+t2ukjQOHPEu1Mw77eYoLmv99aahIUmPpyb6XuQ8Zgo9JTkRTsnH9iXeYTocrTdQ2kQvsYQ8/V778=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+vdXFSQ5UFyWJSwP/569W3RJOjicdisZG+nhP9lZIPZueuMRv
	tL0gI3RSD+xw/xzXoPJT9mL2Fj/fO8V4AtKeo4HQPvBsgi1DI7HUeewN
X-Gm-Gg: AZFdTZcK/60Zf8oksRNsKOVbpS5dvt7Td4OVsehdjdnalAdctmXMW3s8LRi3gutyX2k
	ZIpxBUfXp05Rrioq22galiNvF8260+7mBVdHnH8313WGdPWTtPqxD0h0k+jqEEhS+405R4hf/Z7
	F0edh/rGy7ZahgPDCXflOxQZow7OE4fep2brBjduWF/WPyw1Ysjg6z/8spaY02R7ikcI+FLMsrr
	aQJe0nhGehZWTVulewTayuSOOngqG6ePom9YnHC6f8UCBTB17izznxeRRSD3UnBNj6/xJWz1IXT
	9OEMD1xO5ttI99+Oyja9ZEl8qD38oIQFtA6HVL5FPGxGMjeAhCw4NwE+94IRaEiG+eWCXcgKsa8
	CR48gq7fkD4UliR6Va6NFqroBxkeLLGYR7kYe2fc7aSRqFymXPC2/jiWxPrmJW6AAOr5xOwe7m6
	f5hNX0HuGCbWatbXZS5FNO6UFLj8HJlHVz0M+my2zHyw7xHZ4m9+xBfWqNypmXqg+2z5PUpWoGe
	MhafHki4ehlQlJZAA5Dae4tj/Z5N0cQ8aDfMD0PMcksdpH/rIl0wv0GhufsHAGV0B2BUvwMMYta
	ry70KxI9Jref0ZLBmLurA12p1UDKIaHCaqzO0mml8pqyJlwm6UdgVG8BtRmhWA==
X-Received: by 2002:a17:903:37cc:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f51ff750a7mr17346625ad.25.1797414269602;
        Wed, 16 Dec 2026 01:44:29 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:29 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED for level IRQs
Date: Wed, 16 Dec 2026 17:43:50 +0800
Message-ID: <20261216094352.137749-2-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216094352.137749-1-shanshanzhang711@gmail.com>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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

PIC32 EVIC level/persistent interrupts require the peripheral condition
to be cleared before the IFS bit can be acked.  The ->irq_eoi callback
writes IFSCLR for that purpose.

When such an interrupt is handled by a threaded handler,
handle_fasteoi_irq() masks the interrupt and wakes the thread.  Without
IRQCHIP_EOI_THREADED, cond_unmask_eoi_irq() calls ->irq_eoi before the
threaded handler has cleared the peripheral condition.  Unmasking the
interrupt after the thread completes can therefore retrigger the same
level interrupt.

Set IRQCHIP_EOI_THREADED so ->irq_eoi is deferred to
unmask_threaded_irq() and is issued after the threaded handler has
completed.  Non-threaded handlers still get the same immediate EOI via
handle_fasteoi_irq().

This is a prerequisite for threading the persistent RX/TX interrupts of
the PIC32 UART driver.

Fixes: aaa8666ada78 ("IRQCHIP: irq-pic32-evic: Add support for PIC32 interrupt controller")
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- New prerequisite patch: set IRQCHIP_EOI_THREADED on the EVIC level
  chip so a threaded handler completes before the level interrupt is
  acked and unmasked (Sashiko).

 drivers/irqchip/irq-pic32-evic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-pic32-evic.c b/drivers/irqchip/irq-pic32-evic.c
index 3c48288c9e6c..01a18e57d555 100644
--- a/drivers/irqchip/irq-pic32-evic.c
+++ b/drivers/irqchip/irq-pic32-evic.c
@@ -280,7 +280,8 @@ static int __init pic32_of_init(struct device_node *node,
 		gc->chip_types[0].chip.irq_eoi		= irq_gc_ack_set_bit;
 		gc->chip_types[0].chip.irq_mask		= irq_gc_mask_clr_bit;
 		gc->chip_types[0].chip.irq_unmask	= irq_gc_mask_set_bit;
-		gc->chip_types[0].chip.flags		= IRQCHIP_SKIP_SET_WAKE;
+		gc->chip_types[0].chip.flags		= IRQCHIP_EOI_THREADED |
+							  IRQCHIP_SKIP_SET_WAKE;
 
 		/* Edge interrupts */
 		gc->chip_types[1].type			= IRQ_TYPE_EDGE_BOTH;
-- 
2.43.0

