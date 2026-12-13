Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127008;
	b=mLrao06nY3Bdxn1sJRWe4KJb37FxqySR8avvkg5OEEGuGHagHEvrhmTwg5pSGFlgLuOg
	 iEhy3ukXXBaqQOBgD6qQSEp8QO6jM4l+UrzzN246gP2ZBZrbd/Nj85b2yjkTdPu+iFiU7
	 znshC67vTQ4uDe6M8FxtU0aa7IAvs+tyVojpeRTpoYD0wcJy+dir1XwR+okCRfGYUC+/0
	 wsR24Jx872S9xnvg+OYgh34MGVEcZgVrn3x3EZs/YYbTYI0izOQp5O5BhwBeGJ6rqiS4B
	 itZBXNyV+gqnb9jBPuvfu6YRB2ytXX15AKQGgJc9jDCf9u6agRluBiV/rjEFV/dSDqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jvR2ax/HNmM7mvUM+euwhnw8ZgY+BtbW0oAz2h3wbd8=;
	b=a1UOQGvdHmyDNMpanOEIhkuOeDlJ15WGWgVt1WcOWwrI3X7qKAOp/H2qDJ9Bw3HMAjsn
	 9/5C+Abb4uuqTaIAbWPmp43x2YTXtwdRZrh9W5NHNaL2zPLc9yFF0OQBKim/fxJ7Je7XZ
	 Ne874hzG6FOEf2UPEEiWm3xT4aVHy7pf0wR53sKKvCnVZ1TUsy9FLSXLPRsDrc9zcuod7
	 oDeZcKrb/fknwcR/pxJxcftNPs7eSRjb/7qtweZjuT23muywu7v8oz9mo7CvCfKL0Tpam
	 Fq3X/3iqGEIU1hB63fFkDQ3VNOrXWh2OUX9wcpRfyvo8W2waWMYCzInFqdDC6tDzf4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hkZNinEF;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2511A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:56:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2511A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hkZNinEF
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso2805248eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:56:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797127007; x=1797731807; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jvR2ax/HNmM7mvUM+euwhnw8ZgY+BtbW0oAz2h3wbd8=;
        b=hkZNinEFAgAnMkG5OEqY2EKkaLQGSqpFu5c4aa7yTzRrkA3ULL+zFd3Q1jjpTSmurM
         UnsPm87dp8YkglBCLKhKfVpUuaWssEs48BfLUUxBS0KP6VGl3jpYeRv6vwBD+weW3Rqv
         IarLcTOn7A2Vd1PkZjcS97oPeVHiMiqqS9GrZYp+kPhLsJKzFZvDt6t5CADPbc71n4mh
         rpqXeGaUuCbeFT7hrUygLXZioHJ5StZacMhN0Jwf0ZroRsjVwwItTOirKC2x8vRpgnEU
         Z3VQlarY+cOIu2tYoREdO/VKZ2yR0zhpB+CVhp0ckjIepoIb4ydQT+Ar3hojOv1OpozC
         /utw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127007; x=1797731807;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvR2ax/HNmM7mvUM+euwhnw8ZgY+BtbW0oAz2h3wbd8=;
        b=xp1f1kmr3woJDSFyWEJO69ulYXJh4F9Mj0KURyQw9lHONgPx3Ztdp+iglaqYBKHkNZ
         mVpIiRRiKXCxKnrz/3ZroVkPffq/etZJU0jLTaNoPo1Tr+YZOh9YTqeATb33dwqjrSfq
         gbHPkZnWLGb65U++FkliCGW1dT8T3EOx8dyWvlafJdaO2nFQsPlWJVVRGoevpDMeQrAN
         Vxf2D3r+nkhMcC4hpjxk/ul/76+kCa3msBQ7uoDTJ5xPfsnyW/PKJ6WQhrsnH2y5yex9
         iJXZcxqCInMynkw0qbYQJ/7tNxBpKqMkj1rp0yD6H2Hv5wGEp4ioroxTi6ki/621I6Cb
         1oyw==
X-Forwarded-Encrypted: i=1; AL+hErGD1gy/YOXZYLLKhx2uUh1TR1+ZQTcsBFEU9l0bSjylxhsPuV7+GrLvDW0h4MBTm+YjDXqORdNXNWQ0708=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHO7TtuS2NReeAIYOYi0vNq1z0vZzkTAV+Z4s+WiVkIy/gLvAk
	qPv/cYoW5Wms2PPP077RPwluAYjZL7ej9KZfKmunBg79nnyRsbONn4gg0qWbgyc0Gq2shn3N8Ho
	XJJbPUWEht7EoaNG82xSoZ3VH1R6waA==
X-Received: from dyvs23.prod.google.com ([2002:a05:693c:42d7:b0:387:30ef:f784])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:6c20:b0:387:43db:4d9 with SMTP id 5a478bee46e88-389f63c7a6emr3870293eec.16.1797127006778;
 Sat, 12 Dec 2026 17:56:46 -0800 (PST)
Date: Sun, 13 Dec 2026 01:56:43 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213015643.3390400-1-samagazaryan@google.com>
Subject: [PATCH] i3c: mipi-i3c-hci: Fix PIO IBI slot recycling
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	Nicolas Pitre <npitre@baylibre.com>, Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

When a PIO IBI has to be dropped part way through, because the target
address changed between segments or the payload grew past the maximum
length, hci_pio_free_ibi_slot() returns the slot to its pool. It looks
the pool up through ibi->slot->dev->common.master_priv, which holds the
device's struct i3c_hci_dev_data, but reads it as a struct
hci_pio_dev_ibi_data. The "pool" it passes to
i3c_generic_ibi_recycle_slot() is really the device's DAT index, so the
interrupt handler dereferences a near-NULL pointer when it takes the
pool lock.

Correcting the cast is not enough. The slot is taken when the first
segment arrives and dropped while a later one is handled, possibly in a
later interrupt. In between, the device's IBI can be freed, or freed
and requested again with a new pool, and a DAA that re-adds the device
frees the descriptor the slot points to. A lookup through the device at
that point can find no pool, the wrong pool, or freed memory.

Remember the pool when the slot is taken, and return the slot to that
pool.

Fixes: 9ad9a52cce28 ("i3c/master: introduce the mipi-i3c-hci driver")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    i3c_generic_ibi_free_pool() can still free the pool while the slot is
    out. That is fixed separately by "i3c: master: Drain IBI slot pool
    before freeing":
    https://lore.kernel.org/all/20261205065552.2594113-4-samagazaryan@google.com/
    
    Tested on an AST2700 BMC running a 6.18-based kernel with this patch
    backported and one controller forced into PIO mode. The targets there
    only send one-byte, single-segment IBIs, so a test hook dropped complete
    IBIs through hci_pio_free_ibi_slot(). With the old lookup, the first
    drop oopsed on "pool" 0xa, the device's DAT index:
    
      Unable to handle kernel NULL pointer dereference at virtual address 000000000000000a
      pc : _raw_spin_lock_irqsave+0x2c/0x80
      lr : i3c_generic_ibi_recycle_slot.part.0+0x2c/0xe8
      Call trace:
       _raw_spin_lock_irqsave+0x2c/0x80 (P)
       i3c_generic_ibi_recycle_slot+0x18/0x30
       hci_pio_free_ibi_slot+0x50/0x78
       hci_pio_irq_handler+0x6f0/0x848
    
    With this patch, 60 drops against an 8-slot pool returned every slot,
    and IBIs and MCTP traffic kept flowing.

 drivers/i3c/master/mipi-i3c-hci/pio.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/i3c/master/mipi-i3c-hci/pio.c b/drivers/i3c/master/mipi-i3c-hci/pio.c
index 439578a6eb54..94760f99958e 100644
--- a/drivers/i3c/master/mipi-i3c-hci/pio.c
+++ b/drivers/i3c/master/mipi-i3c-hci/pio.c
@@ -125,6 +125,7 @@ struct hci_pio_dev_ibi_data {
 
 struct hci_pio_ibi_data {
 	struct i3c_ibi_slot *slot;
+	struct i3c_generic_ibi_pool *pool;
 	void *data_ptr;
 	unsigned int addr;
 	unsigned int seg_len, seg_cnt;
@@ -953,6 +954,7 @@ static bool hci_pio_prep_new_ibi(struct i3c_hci *hci, struct hci_pio_data *pio)
 	if (!ibi->slot) {
 		dev_err(&hci->master.dev, "no free slot for IBI\n");
 	} else {
+		ibi->pool = dev_ibi->pool;
 		ibi->slot->len = 0;
 		ibi->data_ptr = ibi->slot->data;
 	}
@@ -962,11 +964,9 @@ static bool hci_pio_prep_new_ibi(struct i3c_hci *hci, struct hci_pio_data *pio)
 static void hci_pio_free_ibi_slot(struct i3c_hci *hci, struct hci_pio_data *pio)
 {
 	struct hci_pio_ibi_data *ibi = &pio->ibi;
-	struct hci_pio_dev_ibi_data *dev_ibi;
 
 	if (ibi->slot) {
-		dev_ibi = ibi->slot->dev->common.master_priv;
-		i3c_generic_ibi_recycle_slot(dev_ibi->pool, ibi->slot);
+		i3c_generic_ibi_recycle_slot(ibi->pool, ibi->slot);
 		ibi->slot = NULL;
 	}
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

