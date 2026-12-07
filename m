Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640996;
	b=CFWywjj3zvfRkp2yXguQiZm/Mc8vZFSKSy3OKNG+uVVFeW4NRKI8EbV3PN4t6A1Afqw7
	 SHCtEGhhWd9ra8mgpKUbLHMe4yy/vpZWnKfreuMVIVmb2Z3ekIGhArS81AQU8mCAkFcAI
	 y42Me4cdrEfDL/dFGooUj8RyL2VVvlD8B4wErIRU+oYhtkhNNMKpY6k19vskAkTA2eUPO
	 fryDL4reDGNfgbfdm+sv/41XLGccdLVkGzotZtqgVXOrpcwMhWO5Qgz9c04TVEOuRU3uf
	 66Te7uy4EzQApWWojDsvjHDEpS3zH8zezHwi7pg+DO7kLn9nb0gN921MF5my/toK1dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E/b7hZQiLoM4OIYJvmkf/aswbpZMA+DNBOC+o/yiVw8=;
	b=YWV/iQF9+6AeYEtKMc+uI4g2EqxChHWWZe0AwJP6Zrd+dDfTn35JsRirBstezsK1ZxiU
	 V6yQ20+QLUQZHiXOnCeDPbYtlcIZRSR4c6t52jwQpRnRDF4nEYS5RUgmj5m+QAn1UGxJL
	 WMrPtsZfqM710bvdXROlgv9fWnwgzyi/RVIGuv1MXDaqqVpJRhjqjNrJhVAGOa1Q9l31Z
	 SNKgnUwdgCxRS5UJlIV87NFtS7PhOuBh90ijnq2wHGFZpXjy9Wm3pSppKCBd9hd4/JTog
	 u8y92UMU5EPxRaVcDjdn182tVang6kpywYhmiTnc5K09kEvZwtIZI3JTvNcP4a1t4BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oC79F9M9;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D485606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D485606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oC79F9M9
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d1859e1cso3081262eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796640996; x=1797245796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E/b7hZQiLoM4OIYJvmkf/aswbpZMA+DNBOC+o/yiVw8=;
        b=oC79F9M93hwwY/VhjtkFbgi8TAa7jTGVtVQk1q1Gr5P9jy7z7/E2NdzDf1U4qRIyGR
         n5aQaOIL7fmCmYRK1HUGWCPu9cNAmspQpeJ8wAtjDNngAFII+djMMnKl8/X5HoHFE3+H
         NcsxhJE1Mxzu5L5rl9QoZMMjNKKaV6gKlQRYw1X/8wfus19Qk2YKN/n3SQUa7ypE6+XU
         6OfxsoZn50gdVN6HWaiNoJ/EbuX07Wi/PCEwH6M/Y0iz+pRg7vLuxEQQM+oEECIuhS6m
         Pj/raGoq79gsLYZzUK+70mROCMMbE8mu2OEDhHRtXEYcIT/yPlqIhs8fDpiz1a96g5dG
         +2nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640996; x=1797245796;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E/b7hZQiLoM4OIYJvmkf/aswbpZMA+DNBOC+o/yiVw8=;
        b=WqxRa/fqTJIhLtYZK90OZii28j3gyTIid2s0ZY1tcDnXzkdsg4DnU8eIRMbc794KwD
         DmTCF5rykCxDwpaOZjpEVbTotwFneGmc0Paz5UjTCzJR4lfQkCsXneg6Os2g41mRUiXi
         z6zRIjXYl+kULAIcDvrVeW6bx2m85/tEHErl5V0mcnN+vpZhHarOCIJbE7G5XkZnYL5n
         E5j8Jb8nBop0J6xSoRAb8ghNeEzhSWRegVNRtyyEo+6VxJANpH0j0gH0fUUNyAlxZHhn
         ZeLKZnzsV8fFb5fmyuKEgvUD2115JZYDhMHVWJq9sjvxWEtiaXhDLN2kM1z/OjZdB1h4
         6++g==
X-Forwarded-Encrypted: i=1; AL+hErFgMSGzl0fFGxQ9VISK9uRtcNVz7OvMCWjGOXupAbPwnXtllJIppHJX/RRMHiEmJghc1SzS7RHH9HkUUQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjrFKxLeWDCuha+B1GaA5vf+Fv1rhQJBJpnZOeBGyJyXG3CAA/
	JZJOEgqNnN+fTIDP4TJykjrXSGXLMy81GCOJeBe+AI9RYTpD+2cf/tw9
X-Gm-Gg: AZFdTZeE9U2zVkHb4MTcxrTirFOjL+mbq7UIYqwTgwVIoRygHZigY1RkwABsYppM7ZN
	AlSc/qcD8R8GhlaTRY5OvwA+70h35knN4husGErTKKqDxBUO3wQd6wb5sss4u76aQkPuGRnI1lE
	ebr1cafTfGv7qxLRheMpcJXhmyuwppmX+8NRNrM33i0j30YSsuRHRiPDdGYcvGq/GP3pSVuFZuC
	OiVaufRTi4PfVICwYetjM+hjHjj6zDoJqoFoy3QZutm9a8ZI4doWzpzGGVo5O9+cAisvktWBaHf
	f8xscHqH2iTKGOzQpl/Jcwo5XZ3+a5b8FjeyCbLa1zJpHIVINBdmjEJLHgGaOC3jEOwDanX9tG3
	oxsGVizZwfbD2LYopJbHX144la0gh1EUInBjIM1F377Hsb3D13lxKkTwh6oAm3a1iUCc7X3mkte
	2AaVpsGhYLigTLaV+5M4n6NS/J8Ca+fjOoD6pSMOwZziW52WIGY4L94xk8Fz0WRSmFA9OA+yLiI
	QXkk9qe0eAqL+NX+5uAmkcQQXh4w3VTv/ZLIvyxJbEcju9Pz6LFplavRk12Wi3/95kgSJ4l0e+o
	US/ofawHr09l7Byhpr75bcp1KIpkItKxpxFbBrj0RvsVo4U7l8FAC+xb09HXwQus3K+FZYeBPm9
	0RBw=
X-Received: by 2002:a05:693c:2d8a:b0:386:ebd4:c0e4 with SMTP id 5a478bee46e88-38742d7ff8fmr18542872eec.16.1796640995579;
        Mon, 07 Dec 2026 02:56:35 -0800 (PST)
Received: from ThanhNguyxn ([2001:ee0:4101:4a8f:64ca:555:3797:7f8a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm42045880eec.1.2026.12.07.02.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:56:35 -0800 (PST)
From: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
To: Ian Abbott <abbotti@mev.co.uk>,
	H Hartley Sweeten <hsweeten@visionengravers.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	syzbot+516526e174b85b412d92@syzkaller.appspotmail.com,
	Thanh Nguyen <thanhnguyentuan2007@gmail.com>
Subject: [PATCH v2] comedi: comedi_parport: reject per-CPU IRQs in parport_attach()
Date: Mon,  7 Dec 2026 05:56:25 -0500
Message-ID: <20261207105625.639-1-thanhnguyentuan2007@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

parport_attach() accepts a user-supplied IRQ number in the legacy ISA
range 1..15 from COMEDI_DEVCONFIG (it->options[1]) and passes it
directly to request_irq().

Because CONFIG_COMEDI_PARPORT only depends on HAS_IOPORT, it can be
enabled on non-ISA architectures such as RISC-V where virtual IRQ
numbers 1..15 may be mapped to per-CPU interrupts (IRQ_PER_CPU /
IRQ_PER_CPU_DEVID). Calling request_irq() on an IRQ_PER_CPU_DEVID
interrupt triggers WARN_ON(irq_settings_is_per_cpu_devid(desc)) in
request_threaded_irq() and returns -EINVAL, and a parallel port can
never legitimately use a per-CPU interrupt.

Skip requesting the interrupt when irq_is_percpu() or
irq_is_percpu_devid() is true, so the device still attaches without
interrupt support as it does when request_irq() fails.

Reported-by: syzbot+516526e174b85b412d92@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=516526e174b85b412d92
Fixes: 241ab6ad7108 ("Staging: comedi: add comedi_parport driver")
Signed-off-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>
---
Changes in v2:
- Also reject IRQs with irq_is_percpu() set as suggested by Ian Abbott.
  irq_set_percpu_devid_flags() sets both IRQ_PER_CPU and IRQ_PER_CPU_DEVID,
  while some legacy per-CPU interrupts only set IRQ_PER_CPU; checking both
  rejects all per-CPU interrupts.
- Kept the 1..15 ISA range check from commit 790ea6844593 ("comedi:
  comedi_parport: validate the IRQ supplied by userspace"), which prevents
  claiming dynamically mapped PCI/IO-APIC GSIs (>= 16) whose descriptors
  can be freed while the handler is still attached.

 drivers/comedi/drivers/comedi_parport.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/comedi/drivers/comedi_parport.c b/drivers/comedi/drivers/comedi_parport.c
index 94284ff15..c631d834b 100644
--- a/drivers/comedi/drivers/comedi_parport.c
+++ b/drivers/comedi/drivers/comedi_parport.c
@@ -57,6 +57,7 @@
 
 #include <linux/module.h>
 #include <linux/interrupt.h>
+#include <linux/irq.h>
 #include <linux/comedi/comedidev.h>
 
 /*
@@ -244,7 +245,9 @@ static int parport_attach(struct comedi_device *dev,
 	outb(0, dev->iobase + PARPORT_CTRL_REG);
 
 	/* only ISA interrupts are valid on a parallel port */
-	if (it->options[1] >= 1 && it->options[1] <= 15) {
+	if (it->options[1] >= 1 && it->options[1] <= 15 &&
+	    !irq_is_percpu(it->options[1]) &&
+	    !irq_is_percpu_devid(it->options[1])) {
 		ret = request_irq(it->options[1], parport_interrupt, 0,
 				  dev->board_name, dev);
 		if (ret == 0)
-- 
2.56.1

