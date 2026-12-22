Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976306;
	b=bWGEmUF7Dd0GFiJMW4gVk7QJl/buH786RQiOJXzIkJZeYwp1qavcnC8047AdTeWb7/iS
	 i+cPdFp1ZkhiZH9ltOfpEcG2DcCPutzMHUf/85FZ1YMGJoL5pG5nO53GxoRYIFyQdFyKG
	 n4t6UZbqLN91DuyyEGI9KMXEGIMbCL4E3G2XC3OyIFdprvLHj6hAGtFMKpupxXxWh4PLt
	 dNmilGNDjkVjw8iUpwU5+bWH07xZ+ABxUgh9W4JkGMRHM2Xf3y8INX1aq8tApYZCfYo25
	 khnlVrv1+AdjjMlCIGO8f3/XpoaJyznAmGG0tjPAnDh59pp370j2d2FDWZcJB3CqaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E5zMWNMmPCwo9fxyjGIUlK7DcKc2SVwrI4DgJCni6Dk=;
	b=jNYNGZqf6NKrGSLAA4nUVVqCd4M1F5jpYMM1B6u1ldO7Mm6AGiFcGv098ssJIDxg7Gzq
	 1BH/A9QdSWyjZLBurvGwX6DM+LE1ROprH9b2bRDT56FmXbVC6PHKl7kx9rVxRIuIP+EfD
	 eH/XvfFozeB1JTUozNYHDl8XHsGN2p+vkJc1k1UH9Af4o75wsfFBBgv7e8xqyV9ulQIM8
	 VaHIaK7u23OdWqHeuCToWVY6YKAnquYCQGk1S1LDTBFjxLtY0rbZngJY5jTgD+GR0qlF3
	 9nHEW3QbCeXlhCtfIx20PXTgh7+FciNCQ9OaizbvpIOfTN/vgmkj4xlSBo8G7XHz2Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pU5QVpoL;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FCA606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FCA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pU5QVpoL
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-7321702c4f9so747885eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976305; x=1798581105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5zMWNMmPCwo9fxyjGIUlK7DcKc2SVwrI4DgJCni6Dk=;
        b=pU5QVpoLi/nuCBXFxmd2FxLsKLBNjDYFZnRB44/IEb2M34qCpbB0g4MRbeK9ty5iNB
         ui9QNBId+WxxGeDT20z6SM9FeiUOrwRB+aI5jQDFwIfyx895OWrdVSR46KI+/7nU54Sy
         qmoTggkob3k9+AA9f2/ibZfevtc/YwxiWCSIOgfyYhodr0TRI275SMMvhR4hXG/d8igf
         rtQCryI8G2+d0O1/BfOhSou/qGfQ62b8RpZcFOx7Hda8/thSNzzY5dv2O8fx9eSKaUJ9
         vAVa9inot5l57sQXbuPd6VZd179QrFzRi2kUCpmSI/lalgMMhPJDo06fUFD7JOShPHUK
         29MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976305; x=1798581105;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5zMWNMmPCwo9fxyjGIUlK7DcKc2SVwrI4DgJCni6Dk=;
        b=k7OOoee5ZFYJbh/HbQ3N1T3B1h2/QFpGU0Obh6IMyBC6w63ApO0Msfzccrf3eFFBZ3
         Ym7gNZAff6LJKwJDxmpznVYx9Scl3thH5BYtiKSMnLq3jUZWktEUuoFsnWflrRiPUXEy
         WGqBzIZkziS+4IHqLhujj/UYgnR4HhlcHpeT9YGc7tX9mlQImo9YOzDlzEuqE4pbke2q
         jqh9ZwUpIHGDCaDgMMA30Dcu/N98S6ctiCb3gcT+xVdoqEb4uJLRPq8xS10S5DmqeABQ
         fRUqnh4izjKTqfLJmirHVZH0fu4s0WyzG48slqJzsOb6AW6ccAT7xeHeBGgJZ/d/fkXL
         Sotg==
X-Forwarded-Encrypted: i=1; AL+hErGYLTmuHo1+SfYJDLSTWrOO1bqX+0GQ/aWmarX8ie05Z1WWNYnzE0YgyXFOKTUE4AIp/wahd9ZpVy3ss/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGQFYOjU/Yg8CwYcM83h6JETThgwSvtF03K7WL3iiPAYYWGkKT
	M9iEt1pYdCGV+6oOtGVXixRfkTQKU9Rf6EQu/LElkMRxblCVVZudM2Lh
X-Gm-Gg: AZFdTZdeCdr3SMttKVi1xBgU/aZm9O8cXrzRDXUsgFMfF+bciQ8syW07cymGVwfUJSr
	52D6BvWS27thDsrFnKMo9g4kF8gXGuItzbZ/4MdauynuXV59Z7eAUIfsjZo0qPyt8GwC6GX4BfP
	1XjUoGHaWex+FUdCcL4g9m1ttoZRURuBv19aiYUWsjwpKNuDv/LA9TAcYQIZlJbnAVizZ7K6DDk
	NWijrSIoYqbimVYhngkzOF5QZLXaWqdyOQvejkZLROmJqV/iQSJgea3Xy07ICsmS5S+TG6iDjbn
	I4iGMC7tRciXkKp856miRaslF4LVsQ7Ok6RYlGmz+DmX1J48Zw9Y40b29KvjAu94DJZTLfSLguf
	ZGRM1tH7s01yZ840cvrWnmbzmkiouZbWy4m47BQOInC7T+53mf/Jc/EBuE7KtD71SHnAaZw5Vu0
	hwL/z15BVJk0tmR9ca3wY/WIXsZWvtGtAyUltC9YUApuNrA8QCxNOREq82v/p7ZG6askqeUTn4M
	vt0MeGAS9yWLqj+EcbnwXGyvTH+tbT9Inh10wsYxkCJ1uDdEF5epwwA3C/zRpkCflpeuc6IZpwS
	08zWZxcLYaYBoCNSu+xCZTSQe8URFnDjPTfa/Y3mOok5Y6kvideB+uD/e0oRvnWNRfWZHDU/y6o
	Ys0ohU9Krbv00UKDYhJT5/r0bbtF/29SFZ0rl16fm
X-Received: by 2002:a05:6820:216:b0:6b6:5bf3:e22e with SMTP id 006d021491bc7-7396a71e735mr3116090eaf.10.1797976305338;
        Tue, 22 Dec 2026 13:51:45 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512098aed69sm10336154fac.4.2026.12.22.13.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:51:44 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: dsa: mv88e6xxx: free IRQs when g2 watchdog setup fails
Date: Tue, 22 Dec 2026 21:51:35 +0000
Message-ID: <20261222215135.2691026-1-bailuyao1997@gmail.com>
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

mv88e6xxx_g2_irq_setup() requests the threaded handler on
chip->device_irq and then returns the result of
mv88e6xxx_g2_watchdog_setup() directly. If the watchdog setup fails,
the device IRQ stays requested and the G2 IRQ domain and its mappings
are not removed. mv88e6xxx_probe() then goes to out_g1_irq, which
skips mv88e6xxx_g2_irq_free() and disposes the G1 mapping of
device_irq while the G2 handler is still attached to it.

mv88e6xxx_g2_watchdog_setup() has the same problem one level down: if
the irq_setup() register write fails, the watchdog IRQ it just
requested is not freed.

Free the watchdog IRQ when irq_setup() fails, and free the device IRQ
and fall through to the existing cleanup of the G2 domain when
mv88e6xxx_g2_watchdog_setup() fails.

This was found with a static analysis script. The hit was then checked
by an AI code review agent, and I confirmed it by reading the code.

Reproduced in QEMU with a test module that provides a software MDIO bus
answering like an 88E6352 and fails the write to the watchdog control
register, so that the driver probes the switch and
mv88e6xxx_g2_irq_setup() fails. Without this patch every failed probe
leaves two interrupt threads and 16 interrupt descriptors behind and
prints a "remove_proc_entry: removing non-empty directory" warning, and
reading /proc/interrupts afterwards oopsed in two of three runs. With it
nothing is left and there is no warning.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: fcd25166d950 ("net: dsa: mv88e6xxx: Add watchdog interrupt handler")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/dsa/mv88e6xxx/global2.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

The fix, this changelog and the test code were drafted with an AI coding
assistant and checked by a separate AI review pass; I reviewed the
analysis and the change before sending. The test code is not part of
this patch; I can send it if that is useful.

diff --git a/drivers/net/dsa/mv88e6xxx/global2.c b/drivers/net/dsa/mv88e6xxx/global2.c
index 30a6ffa7817b..013a739aecd6 100644
--- a/drivers/net/dsa/mv88e6xxx/global2.c
+++ b/drivers/net/dsa/mv88e6xxx/global2.c
@@ -1010,6 +1010,8 @@ static int mv88e6xxx_g2_watchdog_setup(struct mv88e6xxx_chip *chip)
 	if (chip->info->ops->watchdog_ops->irq_setup)
 		err = chip->info->ops->watchdog_ops->irq_setup(chip);
 	mv88e6xxx_reg_unlock(chip);
+	if (err)
+		free_irq(chip->watchdog_irq, chip);
 
 	return err;
 }
@@ -1180,8 +1182,14 @@ int mv88e6xxx_g2_irq_setup(struct mv88e6xxx_chip *chip)
 	if (err)
 		goto out;
 
-	return mv88e6xxx_g2_watchdog_setup(chip);
+	err = mv88e6xxx_g2_watchdog_setup(chip);
+	if (err)
+		goto out_free_irq;
 
+	return 0;
+
+out_free_irq:
+	free_irq(chip->device_irq, chip);
 out:
 	for (irq = 0; irq < 16; irq++) {
 		virq = irq_find_mapping(chip->g2_irq.domain, irq);

base-commit: 64d0b2eb8742862beb59c400a33fafcf924f1165
-- 
2.43.0

