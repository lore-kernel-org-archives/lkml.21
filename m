Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231675;
	b=EwaS0YA4WGJkuSNI3WjK26yYOTuME/+7X/a8UmAqUZK4elDEfkD3aMxDjN83Xxj+2yhS
	 7d1qq4PeXqHHZ1mgoDENV9hVeRBv+77TMkgk0IBjOgJYB4SZ5LFoHp1XyQJoQnFCluzsp
	 ti5/vXRZkjdNTEnPy1REQ2FQqOpRacO5EvY+l6vaTYnhK60GKZcMB278t7vznbD9//DRO
	 syaokD4JMeRw0oIFShqgFMADlLo7cadN0NWrGVrrBJ9tJppG/UoO9xTCNvIZihG3bwkL5
	 Lo/Trfm/2DoqhX0pAU8IKcFyzYYuNCaUU75PWj1496iAE8VbSDFz/sJaVmvqTMBguFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dHMNYlB3unPgzuK/09ox5cuvQqMpyKEcjJm7Llxc+MU=;
	b=3l5ZdmvpdH/dKLHfcvCkoo77fxJL1hzPcBnAKqOLN+i6tBvdG1iHHzg0qTF2Z+bk+cvQ
	 onOe4PXFMReTE3MlCBKCaItmArDh09L1JInP2elRPmaXPMp1aOGMQEMZUPQ5h/ou1hlAS
	 5zffB8NIcN2xyP641KrYIzVw2Oj2Ga2JQiR4Qc1DXObDnZfL1oOaR//RSkrN6tcfR4LDX
	 qi0KnpPl8ULO6fo95ge141nVJp7ICgEm6W5Jz9BKnOwult/MDbSoXEXglx7F82SJiV0+l
	 VOM2thOn14pipL2VOUZaxYyLTH9qDpG0ECHcWj4fJoUpdVwFVbNpXTHNUnIZp+gaQgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqJRHbTi;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8625606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8625606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqJRHbTi
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so11469435e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231673; x=1797836473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dHMNYlB3unPgzuK/09ox5cuvQqMpyKEcjJm7Llxc+MU=;
        b=dqJRHbTiBVbQ21xyFzPQg4RY/zKK1+uoOIWbWAfOQ6q5nkJ/unGt5ckVb8ENYIjGdh
         ipAeslT7ZzlhjxO8RqJzX3+HNr84dMGKWQsiwXSXCvW9RdWC+mzXxuZKUcSKMvCe6OIh
         iu4UID6VqXn/Bafu8z7oMyAbV3FEBdL5hE3UPI+HY3gwLMgaXzJxjiEXGtKNlhNnPcw3
         3Iatlev/lo5em0minM7gLU5a8NM/bOTDBI7EJ/c5TX99dANspjm8CL58WV71DD+qHuOp
         xTcTAx83uoOx+GpyKOW33KIl8i2X8q9QaTLP4dqFApCDYWw2K42D6VHt2ydWqhQhACj5
         neJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231673; x=1797836473;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dHMNYlB3unPgzuK/09ox5cuvQqMpyKEcjJm7Llxc+MU=;
        b=D5AsJbercqnWTC5sVFX4qHgl0TrTn+IPOmC1klMyIpKOSBp0xn31SbmnShuqVGCMng
         QHb7OCmrRzlkTNPdq3fIdOce0dCFZzbiinLm/LnaZlfKr8JN48hsj1ykHedLybA1jOiF
         18Zu+KcUWhfRIxsXlIvDUMFP9TpeVac6U25BZWjh6t4UCpIylexFT6WAh5Wr47r98axp
         o+YHjrGp9i4BwEpKnD69DaSQ/kieyLNe/wr4LvR5+FIb7MkQOpTULLpFnYsMkCcZLUYc
         fAsjebRGh+uXZCrdKU0Es9ncwPdiLT4NjBejA5mENk6CVET6tzRKqrLLQcUAR9JQ7R51
         Gg+Q==
X-Forwarded-Encrypted: i=1; AL+hErF/rCCkoprObYrIxcNnJj/NITQPHeALFTCiygoTvT1ROoDjRpd+zSAfKQSHI3QSZTQ5ZP9B9hTIokjiUVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z84tnSlnblIrWPoCUEcuc1RSmhFYI3MEd9ElvwEmf2q+X8GZ0fT
	Nh3bK6ARYDQaKAYlfc0vyOB9xED/DYpY8kc/VQEvl4bki3jFQqHzl2Qu
X-Gm-Gg: AZFdTZcRHzYn1nepR7XX4R12h5xkKzbLDufsSQLwsvzPGPNOqqQ5RkhjiHoyeyp/K/2
	FaK+kNyU8Y8tFpTahhXC6v5ZeIQGdxIhyi1d3/pFHIewFh20C5ROUwFNF4N/4YGHythS1Rx2xYs
	bYyi9jzE4MzAIGyE6IicQbwNWoE/fU6Z8aDKlZq27zdtExPCiha5bGq5blMv+vPcKKcR+CLxhSg
	TubQhGPaCBEpl6j3rhropP4D2x/Q1EGqgTqVy7RnE7bT968edHRm4UrHY/ZIMMAzQ3UkdaKGFTJ
	beXmWAowWL/vpsYH9i3hfpEBg/lzX3zQyX9v4Kj6s+x4WreQI9F991ZDbPi5rBrGenXP3LS74mE
	3z7YeWuZOo2vUJ4XMSgExXE8ZFFHiLIWW3dezXfZQRV6fjxAyfqZCaEynSs0rArgvkUktQXP6Oh
	f2SVLRYWcuQOQ3Zld4vsem7OuadqqGp8cV8xIHxrkA7H3TLaluSqyMeOKbI3kKTDNm5VGJ2E6O4
	dHHKK9nUSYPdInluXpBeYvB3OgIuSGAaQ+CU6Ah1PwNmSYbMLvu6C4b6ClXlc23aQP8IimBi+D8
	i+9nlHjErKpMscWKwZ9p0f3ptKLWGiFbe0oqLMgj2K/y
X-Received: by 2002:a05:600c:468a:b0:4bc:2ae7:6dad with SMTP id 5b1f17b1804b1-4bc34d7c74fmr105036495e9.23.1797231671294;
        Sun, 13 Dec 2026 23:01:11 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd815efcf1sm69909475e9.4.2026.12.13.23.01.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:10 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:01:08 +0300
Message-ID: <20261214070108.1262207-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-267334@kernel.org>
References: <20261214-isg5320a-v5-2-de5c0b012d65@gmail.com> <sashiko-outbox-267334@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Going through the seven:

1) [Medium] pm_ops omits system sleep and IRQ suspend callbacks

This one is deliberate. The driver is runtime-PM only on purpose: on
system sleep the chip is left in whatever runtime state it is in, which
matches the vendor driver (its suspend/resume only stop and restart its
work items; they don't sleep the chip).

The concrete failure modes don't seem to apply here:
 - The IRQ is not a wakeup source, so suspend_device_irqs() masks it for
   the whole suspend. The threaded handler therefore cannot run while
   the parent I2C adapter is suspended, so the __i2c_check_suspended() /
   -ESHUTDOWN path isn't reachable.
 - A grip transition during suspend latches INT low; on resume
   resume_device_irqs() re-enables the line and genirq resends the
   pending edge (check_irq_resend()), so the handler runs, reads IRQSRC
   and resyncs data->close. It does not stay wedged.
I've verified an s2idle (freeze) suspend/resume cycle on the hardware; I
have not verified a full mem suspend.

The one case I can't dismiss is hibernation with actual power loss,
where the setup table and IRQFUNC state would be lost. If the
belt-and-braces form is preferred I'm happy to go back to
DEFINE_RUNTIME_DEV_PM_OPS() so the chip is force-suspended/resumed
across system sleep (that was in an earlier revision). I'll defer to
Jonathan on which he'd rather see.

2) [Medium] read_sample() can mix sentinel/uninitialised values

Correct, real bug. cdc and base start at zero with no validity flag, so
an initial read where one register is a sentinel subtracts against zero,
and after a recalibration a sentinel in one register mixes values from
two calibration cycles. v6: read_sample() will treat a sentinel in
either register as "no valid sample" and read_raw() will return -EAGAIN
rather than compute from a stale/zero half.

3) [Medium] auto-enabled IRQ + handler ignores ev_enabled

Correct. I'll request the IRQ with IRQF_NO_AUTOEN and enable/disable it
in events_on()/events_off() alongside the chip-level IRQFUNC, and check
data->ev_enabled under data->lock in isg5320a_irq_thread(). That stops
unsolicited events while events are disabled and closes the probe-error
race against iio_device_register_eventset() unwinding, since the IRQ is
never enabled before registration completes.

4) [Low] v4 changelog vs submitted diff

Fair - the changelog wording is stale relative to the final code.
be16_to_cpu() on the aligned __be16 buffers is intentional and correct
(no need for get_unaligned_be16()), and events_off() keeps its
synchronize_irq() on purpose. I'll fix the changelog text.

5) [Low] events_on() reads IRQSTS before IRQSRC

Correct; it should match isg5320a_read_irq_status() and read IRQSRC
first. I'll reorder it (this code moves anyway with the PM/IRQ rework in
item 3).

6) [Low] events_off_action() misses synchronize_irq()

Right. This folds into the events_on()/events_off() PM rework Jonathan
and I discussed on v4: with the single manual reference and the host IRQ
disabled together with the events, the teardown action drains the
handler before dropping the PM reference.

7) [Low] double runtime PM get

Yes - already agreed with Jonathan; events_on() will take a single
manual pm_runtime_resume_and_get() reference instead of the
ACQUIRE_AUTOSUSPEND + get_noresume pair.

Thanks,
Adil
