Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302476;
	b=4Xi+0TFJpXW7BylEnr4WLcS8l/E+kimCSWL0fEddKH2EEtC9tmjO9waAzZ9638tlmIRS
	 o/YRGyolxJsrCPqKy8y1CRAcus+c989ujZ4gEusASlX/EEYHOQJcQyIDI/9DtJFbAYU8d
	 96zdhz9lAsLIRR0R1BRKy3dl3CajGSgFrSSgtTLuriah6LmL0OZJ1QQ7QGUIUCQfFM59Y
	 WDExu1fm9P68/8cvp/+lSvME4px6pdlzJTE9bJ6yB4dDNjDgxKiuziWMglGufJuGeaQwX
	 Su/rAKKlMLH7c0JpF/mV72vKXsyhDInm0hjzVGrpxtppczVZuZpSzlWXcuguokezvDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
	b=0qv3OIriGyjUipNxHsS/YFMdPlZOapwrlL5z/5QmIdnlk0KXb+DPjDNwoH4WgyfX5/hT
	 HafVTNQiFewSJltgqo5bGcGUkflQj4B+fPjt0IVKc/W9m5LS7wWFCTKjIiM31vzfNbnqg
	 SVR0b07Kl7xoOUFuNCJIaNM7uAltYlYhLvUybjhXdQIV4ItY2Gy2HGkMXQSSw7JNuOusz
	 GS7SI4z19TZJI3y0+2jYJe4nAKbjSJBs9ODadQd6wVI0ioTsPnmsiPomUPNVPXuiiEU7K
	 lfngpccpY3wq8tqAWcUkJpcA6c+zON3MO/pqldhNjCVJGhqWoA2+nDZjxvLC5NJOlDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKYzkEj7;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC53A606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC53A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sKYzkEj7
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so6503258eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798302475; x=1798907275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
        b=sKYzkEj7ShAj8TvAmvnODCBLeSZveESITBrnNQaK/EfAjcsn8LhQdQCv3as3qKRAlE
         hFrCIQY96IzwxYoYJg3T/ygJBhX505T5W6w4pMmNxRNd6JQnGxPseuCSlxAoZBqVbIg9
         yvpY4RQc3ID+M8/8xnB3XpfokMlGYjQ8sFOSk8YXwCOFvxYWHaqPO3Ou8s4BNxbQ+8mt
         odQ8IYQNJ7J7Am6iXvoWN65VSdgYSUgszAEtV2/pFPRBDgfnWg4QmNDfSufymTY/fJo5
         UmBblXRP3ka2151S4amdkFI0n7R4Nrn6oE7SGIBubXGGx3nzEmBo7rI1PjRwyV3dYXa8
         7y2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798302475; x=1798907275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhe9AAgrlE/fRBjqkt8siwShWtjuzyaCuzqg4/e8p/I=;
        b=NuhVwtsIyBqriaEaF4wEweXWDBC2Lsuq3ifWyNtBMh4xJSgnlV5ppk7A9t61ogbpSK
         IdqiabW2nRtM5gd2BHBzu0QmahflYcuUB+v+UBpR8WRFefLt5Fpe76PQ+QH2F5R64Yqg
         mOwPJZ5AmgXeyqkuQVbxqFblJf7gk0JpbHLNjMGmsVTdD0nmnkIcMULYggmGHG4zsIbV
         Qv/My7pqobSCPty1kJaUYX72fyIMSUN6VRx7LU2kFvxJHwJ8+CRjHhKmuOKhEcJaBI3q
         1u1E15losZhWx3ooy5xKkVetBMijUnfVAFloPEnFCttYuxo9EYpSfXfC71EWzDmcVuZL
         Stww==
X-Forwarded-Encrypted: i=1; AL+hErGMQEK1fOGNLjUGgBmLfD38LYXLzRwQcwnyU5Y1IIR5m1dBIlNEmlRk2/9HUvqEAovjReot3uaIlIO0SSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY1KtNotzJqyKcDGKRf8JBo2QL6WoEZIN4PUQLGjNUAUhHAUKl
	ng5fUJO8Jvoy4yKA9LmF5/zTmWZ+zg2L0PjKU/igqn9Ej5EVPYc+DtPy
X-Gm-Gg: AZFdTZf2yy4A3d0XowuEkUbt/IN4glDlmb8p5f27j2mD/en+hTbhQWWi4K/FDJ0B/3a
	1XfjvRQ1dwKPdFXBD2gy+ZNHWgBc79FUrrtIMiiho8X3MKReTnAeCrYxfn9UWAfvqfFJYppeAJo
	KWNfit3n+m1BzbAc6uvq+UoxwGsnzYG1siQWiqow1IRPsjKL02y0srlhnnyOMoZhLgEObVG+4Xp
	8vNgd/q3AbhYbpBGqb17XgMoYjRycom7XqAkx4S3ydf5oYzbEl5fPHEgD+hHt0XwfFGFcDBler5
	R/L6sKNGXu/IRUMUIa/zItzh6xW1AKpZ6CDObh4rRVqvMVnCGhU/GtwvYn077etjpULcrQ0met3
	m46euj5FoJpqPSyYzYo8EVqZuE6jT9lsA4o2ijsOr0t3pzNSzubG0o8F7BKpESQUVzK3Wv203NP
	t9Id654St9roYrpADoc+IwwRFa6Xa93y8F27ZO0RQLOnSZ4ElJmfT3Asy1tJLBHxT3UIYuxIr08
	KFu5w1FrHaBBvnRSv8ckVly8Gpay+9O/ux/cQtGt5NjPeCCUJvdIieBUMUb7ky1o/K3rm+gfGjK
	hqFtyuZIAFgGKC8E/N53xPBnJRcjsNwQAFov1BkVkTEifXyp6wY=
X-Received: by 2002:a05:7300:8c2c:b0:386:ab5a:d3f6 with SMTP id 5a478bee46e88-38b278e3623mr19537738eec.19.1798302474781;
        Sat, 26 Dec 2026 08:27:54 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm69603082eec.4.2026.12.26.08.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:27:53 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: kaloz@kernel.org,
	theo.lebrun@bootlin.com,
	Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	linux-rt-devel@lists.linux.dev (open list:Real-time Linux (PREEMPT_RT):Keyword:PREEMPT_RT)
Subject: [PATCH] MIPS: Cobalt: Use level IRQ handling for directly connected devices
Date: Sat, 26 Dec 2026 08:27:45 -0800
Message-ID: <20261226162747.2673267-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The CPU interrupt controller installs handle_percpu_irq() for all
its inputs. On Cobalt, IP3 through IP5 carry device interrupts from
Ethernet, SCSI or the UART. These are level interrupts on a single
CPU.

With forced threading, handle_percpu_irq() unmasks the line on EOI
as soon as the primary handler wakes the thread. If the source is
still asserted the CPU can take the same interrupt again before the
thread gets to service it.

Use handle_level_irq() on these three lines to keep a oneshot IRQ
masked until its thread finishes. Leave the two cascades and the
CP0 timer alone.

Both 32-bit and 64-bit PREEMPT_RT kernels stopped before userspace
on a Cobalt Qube 2. With this change both ran the serial console and
bidirectional network tests with threaded handlers. OpenAI Codex
diagnosed the boot failure, prepared the change and ran the tests.

Fixes: 0f462e3c1281 ("MIPS: Allow forced irq threading")
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
 arch/mips/cobalt/irq.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/mips/cobalt/irq.c b/arch/mips/cobalt/irq.c
index ead5ae41378d..d1aae343f2da 100644
--- a/arch/mips/cobalt/irq.c
+++ b/arch/mips/cobalt/irq.c
@@ -48,6 +48,15 @@ asmlinkage void plat_irq_dispatch(void)
 void __init arch_init_irq(void)
 {
 	mips_cpu_irq_init();
+
+	/*
+	 * IP3 through IP5 are wired directly to level-triggered devices.
+	 * Keep them masked until a threaded handler has cleared the source.
+	 */
+	irq_set_handler(ETH0_IRQ, handle_level_irq);
+	irq_set_handler(ETH1_IRQ, handle_level_irq);
+	irq_set_handler(SERIAL_IRQ, handle_level_irq);
+
 	gt641xx_irq_init();
 	init_i8259_irqs();
 
-- 
2.53.0

