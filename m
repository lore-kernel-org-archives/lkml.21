Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123617;
	b=yo/umr43bhVChAeI1FLFyZmP3x47H1ERgqCwk5pA+KZ+XNiVP+Z5GZ/QLW4AsJrqtZZF
	 x2zIxswsFOW6yi6jl6sq3zqrQ0Q6AeCy9j0TRLuzvTqij5z7eENYvP0YU+Ub7Ne/MRq4c
	 2cMHLxrbgxZbgenRyp8jNJY0X32PsSQjcR3ZO/wfi5Xq72QhAwsyoHpbIm02DJ4hcbeuc
	 bzrcbz0ovHHZlmCfA3ZyFD0WyMQ+CJeNtLp+HvdNOzM82RTm20ED9REuZ8LfjTeWPHFXJ
	 RmzLwwJus52WmOvUKUcehU1gQH+CkVfYxu3CZtP5tt1CQHaCtJb7WRfza2B2LGILxzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=viR67LltEgGPawbYDtRxc1rKpDyZuc3+BACNVZt+NVU=;
	b=Vj2SqQx63JKGixCO9ftMOlSkH8aM7PJIRBTeE0AXNQE1o4zhqMA6BYdzfmOzpeKbRTfZ
	 eevaFlp68nAYwKYCXyNsCZTusOwLNyoEHJnpiQ8GWJY+QxaZ6zF60/CcyAM6c+RVts3v7
	 rkt2+CGMuOtdYHe4hbvxg8zKI5zlzMf6RKUowdD0p+hv7nTZGL+YxWV0PhPLkLnL3id38
	 2/Ta1iGLoWVeVTZNe60KIYgbMJ9YZtVJn1WmgVWnSQm22QSkWXBCG6509BY7nOPpKIkn2
	 Jpv/+BlZH+9tZeAZl4TUmMrK8gwcK7TgXEa+dSo1VN4tSYwGX1S/Tec4eNlCZNfLcRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwmmLxyw;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1318B606A331
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1318B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwmmLxyw
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-847ac7ccd85so1852376a34.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123616; x=1797728416; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=viR67LltEgGPawbYDtRxc1rKpDyZuc3+BACNVZt+NVU=;
        b=BwmmLxywCkDtBpqwBI+JOoLjXqW/t23VijM1G0W5UjPBNANZ+07RsX9ohvJGyjre29
         GZSaJo498BwnV9kcQy3kb+rjkoieQ+9FbTDg7dfCZ4YXHQ1dnMXDJoCfOpBXsn2t36rV
         mzDeEahRnjcyj5bWRfItxGHhVukQP2ZbIfduYYNHaHYH0vsOQuQMi7eonjwTGlWvsslo
         0qez1X4jNDvm+TgBgEBG9PE/H98oNDjr1EKK04j+pZgpCHY8QMjyjajnn0lUaWHin/Ey
         K3kL/4Y3faA9i/Gzhs4Ga1ypExv1aBXoB65QVuWbpJU5tszrinhHleG1Z2a7ZHi48e/R
         /gMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123616; x=1797728416;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=viR67LltEgGPawbYDtRxc1rKpDyZuc3+BACNVZt+NVU=;
        b=WEuPaAWnWmd48GNyTIc7QGAnOuXWOTZPn5lLLwLhVyHyO1A7LIU0fAqifkthqIkgc0
         ybQFU992+gVnK0XOgi149oJ3/dB0BlpIXQFTdaVF9Gf5xx11dgUpEfv8wT5vYgjYrD9W
         Cok9Z5RT/oOL7aKIKNJdzpQt58inU03f0CnF7raLwynm3weZ9VCZLgBgozjXkGSPGbg3
         4gNE9c8+nPuujSZ6ikRUUGKzdogA3XqLOk0f1Teu1nEcEhtrmVb0+iiMXDr5O/5eqFP2
         L3Ia80eGHy2HyBm6a8PSkpAL7+nKuij9fgiZFL8VMr/nXaQ361pN3L5zEzFVjNG5VPMw
         yVBg==
X-Forwarded-Encrypted: i=1; AL+hErEh4KwhEywFquSodI7k8K9io8xSjCJC3R85uCIi2LeDfdOoanCwBPz253J3mq/Fw1CE18zKxS+QrQUMPAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M8fgQSMuJW2/jXWxTXxO5tJ0+ln+kuy5pP6urnB+JUyiNOvxm
	URVz0jm3ZGjCVDVm0FmLY5bOwKUPAfDreu2ESPPN5eIR0Yb8Drpu46do
X-Gm-Gg: AZFdTZcimfyw+1hts8eALIYqmn+Zj2YJmX8Kk5nrLhBsHH943LBIZDVUB0yOz22la1o
	nqpLIazH03Bm4Lh/UwyybjT10d3ThyGwq6QlYhykvOB/HlYJvFOZV78GuFVS8KiEW+PVTWZFrtI
	hZstK9cxgk3BUAbQXvzqVHI/4V5rNuIJLrK3iM17fEx93X2n5ZfrGHTouFnrc3yFH+UNmDNjDql
	JVOtt7E9vtzGDHK/bIm4zFL/Jhgac9JudwBu40npLmSSDIJJWPYHnFzpJqmNmTPwd9B1IJdT9Tn
	y/oXLlcwD5m8fNoidlPMAVK8PJIJ08cVknuj73o5uI4sK0h5+O8cUn+w4MsaO9zZkax8CKdCGnq
	kw19Y2ziYu9+EBqftrJpJumb0DCfkFKBdpe1I2KSJ5DKY6K352chZ8QPXB6LVL6JFDI5FwN8lgk
	ECFdPixIMSWeb/gyHA8Szn9AFL3+b/vtWvZhJupIFdwM9LzztmXO0I+WqX9JvCNtQXVWktcNJa2
	YFdjXy/W3/ULlXDWrfSiO6VHy/5kofyGqSkmXiloj61l+Du1QDvyTtZd95BDoUAr3VabXnz78MG
	okp2YWcSp244nCf/Jg+lmyf3LASHiUHFiyB6YassWH7r/nn3UriVmNGyohj0O8lYKFmm3fn1BbO
	HOv78cXfO4v07dXhG4mDigLld6VSfh3gYs4wABMDFyMdX0qq46t8CdCG//JSIHeO3UgU=
X-Received: by 2002:a05:6830:82f5:b0:863:43a6:24e7 with SMTP id 46e09a7af769-8646f77066bmr4588712a34.23.1797123615900;
        Sat, 12 Dec 2026 17:00:15 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd1010asm2393871a34.4.2026.12.12.17.00.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:00:15 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Michal Simek <michal.simek@amd.com>,
	Haotian Zhang <vulab@iscas.ac.cn>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/2] clocksource/drivers/cadence-ttc: Fix the clockevent setup failure path
Date: Sun, 13 Dec 2026 00:59:24 +0000
Message-ID: <20261213010008.1256808-4-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

When ttc_setup_clockevent() fails, the TTC driver leaves behind
references to memory that is freed or unmapped:

- the clockevent's clock rate change notifier stays registered after
  ttcce is freed and clk_ce is put (patch 1);
- ttc_timer_probe() then puts clk_cs and fails the probe, so the
  registers are unmapped, while the clocksource and sched_clock that
  were registered just before keep using both (patch 2).

An LLM helped write this letter and the reproduction test, and run
the test.

Tested in QEMU (xilinx-zynq-a9, TCG, zynq-zc702.dtb) with
multi_v7_defconfig plus KASAN, on tip timers/core a4a28ae06571. A
test-only initcall holds the TTC clockevent interrupt, so request_irq()
in ttc_setup_clockevent() fails with -EBUSY. The system keeps booting on
the Cortex-A9 global timer and TWD. Userspace then switches the cpufreq
governor, which changes the CPU clock that the TTC clock (cpu_1x)
follows, and selects ttc_clocksource:

- base:
    BUG: KASAN: slab-use-after-free in __clk_notify+0xc4/0x124
    (the struct clk of clk_ce, freed by clk_put() in ttc_timer_probe())
  followed by
    Unable to handle kernel paging request at virtual address f0ab5018 when read
    PC is at __ttc_clocksource_read+0x14/0x20
- patch 1 only: the same KASAN report, now on clk_cs, and the same oops
- patches 1 and 2: no KASAN report and no oops; ttc_clocksource can be
  selected and reads fine

A normal boot without the test change still registers ttc_clockevent
and ttc_clocksource as before.

Yuho Choi (2):
  clocksource/drivers/cadence-ttc: Unregister clk notifier on
    request_irq() failure
  clocksource/drivers/cadence-ttc: Keep clocksource resources on
    clockevent failure

 drivers/clocksource/timer-cadence-ttc.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)


base-commit: a4a28ae0657155778d652c3bebdbd658512521e1
-- 
2.56.1

