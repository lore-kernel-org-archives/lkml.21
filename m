Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499040;
	b=NCa3Ghs62FxUQLnZ23q4yt64+QnuZUN/W+u2KzcrooAnH4c2X2eoGTT6ddcRFzj/jFbq
	 E1SgOR5BxOuWcUy6dWJcPus3qd+wfZacXxkaH9WfdmdM7CsVmEm05nZ3L1NSjaI8h9VVr
	 1DL9S6oAB456cjZo+3f2DcvIjhP18w96yFyzMshxkA3ZO0BP+itI8qA+hT8tbm6SBMrlN
	 PgdDgBdUhsNReJRi5eWNq9b2xc3f3/n99/B1T2hJiVsWTuVu+nyR334m4FpXt1nnSl5N0
	 p3xStQk7GfpkPIlBaid4+lVLepPm6nqcnm37g36B8OkgCpTtxpvmVKVuHExOzhYpRoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=;
	b=QwPk1EmFmfmDwrq3bB+uHrby7V5s186XNRxtFrCaXahKCBLChxyiDsLFa7A9tPo8wwWS
	 9MYXpm0ryNhGfoAYk9BX7Y4XXMxxj58SPQff0kuy5Ye9J/EAEFz1IGRiZqyrl8id2tjsk
	 7pJCgkDuzUPxpTny+yMiUM1zzFnJHlFIkFqg3v96CkSi20nCrzYkRMFJxI2+cLKRwKxAW
	 mjMjJlX2ednsqDHFekJT9868bQU3qRGjzmB0O53ad5adAY8o4vZzZyozx0687oXFhyeLO
	 wRbLO6bKEFSJLNkAqI4kkg9/p2VXAXyT3trPiAoEeboTj7TLtJkcaAixv6VWeCRSz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cinFmKlD;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A723606A687
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A723606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cinFmKlD
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so335153f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499038; x=1798103838; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=;
        b=cinFmKlDLUmbjWLMSxIXm9Tkui+zwzbK2j+u4iYMFD8VKWtX2nhF61u4zjPjlxv+/s
         BO4q5aOKhs9+7z6ZyPBgJ7Qp+5ZRYspKDADH947sc5md7oWcAW/GhS6YPULIMZJPtduU
         EM7Iu8N6Acmzo8SBJ4BF8cTn4D3ZBrqFKg3KgvAi9IksaejZLOQirWRsm8Qvi3qvo9gH
         EB3zgMt6qHOpSCIvS73yvishYO/wlxSWw+aA/iMb68Hz0bZLm0C57iXp3nBwDuAGXz+I
         GL2nmtyt1WRV/Or0fAa2OQnfJVw8DHf6Wxefviu3Z9RMYhclLGKbx79XJzwxcXs2rLt4
         z5vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499038; x=1798103838;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yIY3mXoEoygql4LKU9Lmp4Uf9aHOjUS107RAq3kH9KI=;
        b=t/LJNqwS/iukHrYNJouB6wpCmpu2J0PJGanSqA7cSiVgR5Ha+3uHhsvxY/T4bInJTJ
         6LobzWSn3k/6aUjv7eQ7eBzJ5+RJVLYHmQvv44TpvBeLm6MSWwmODixTDVJekjiZyx5j
         KHsV7cCUhNkng3JJACjvxPFGcAFp7g9+G5f98jMRmr83UqXvmoziVt1WTn8nmY+HpxG5
         prQy6CqQSRX+X1KshlqnjxjKCxcejSDs/WOkyFjeMjILuN0+cdy5eTT4DMImUKm74ED+
         qycADD3ORHOCrPvo0FaU6DuJQSFPKTO/TasRg8cVImygE2iQl8zF+jKuDfqVy3y7seYn
         Pwsg==
X-Forwarded-Encrypted: i=1; AL+hErFiWWsysIl80XhrQ230soD1cTHkyfnivx/fhTkKBYW+It2sibbUJ4OhDBIOXMzy3fcBsnoPupoV2WOvFIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlG5SlOSlBT3s9CFZQT87VuuC4618G5z4+K6AwzPEdLOGw1vTa
	y6SjDoVQrBJxYkx3avoUxT3T8Mb7PDAJgx+wmEsb3L5uZpnKKqRB2+NcKKd3PPHiWfE=
X-Gm-Gg: AZFdTZdVP7t+cShlbGeC8SFfVG5mu7uWTII5b/NvxU6nYQxpzM4+4ettQ3iRXpmeg/Y
	AFQAWcZ0DEop1LLVARhmEwrhoCpq1nubZlaP8uaVuaRemgtznzpmi9rP8IVvf987voi/lnY9+FI
	7SwJkYR0LSK0EE/rHB7W95Tol07Iufkx76vBnGX2JlgxECrdyS6dKGfJKvrtSejiPaAfNTaigAm
	3BuubcSytaTHHfoeyp2lY+SwEpnOT+2GuUf3HcaQJlhd7yyYYCjgO/ymXd5hYaeCJrixFRM9U7b
	/IS4CSE0G/MHlslPnHedxvYLQn/rNEPDLXtyu6YmoSzW3o/NEsliHoVkjfVVDpqCTkNUnXi1i6S
	46CPYlOqcD7KcHkArs35gvGOs+VTJaegVnBRaCSACC7r6HTHA19qmpsRYa1lV/g/inPB0R//qyn
	noiRvgfEMZ1LgosmXeC5rwgWgNmx2vMU4qZub/Y6eSZGsRNMxUHzQPagOvkXNL751/u/O03ir1K
	QPCkBp+uox49K8ExlXEJyioe2fWKCzKT2/9rUR61rWRIIwrgsGjnVABcMSmBR3CKs5K6NXf+JkH
	HmJmEfuOmoB60pbEjXa0IrvC28F2LoAtdxAowxoUtJSVsU68nfzcKbUKnQywDak=
X-Received: by 2002:a5d:5946:0:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4ec1f58441dmr1433329f8f.14.1797499037773;
        Thu, 17 Dec 2026 01:17:17 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:17 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Subject: [PATCH v2 0/3] clocksource/arm_arch_timer(_mmio): Make timer work
 on Qualcomm MDM9607
Date: Thu, 17 Dec 2026 10:16:21 +0100
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGaoI2sC/32Nyw6CMBBFf8XM2pq28nTlfxgWpYwwhlIzRSIh/
 LsFXbuYxcnce88CAZkwwOWwAONEgfwQQR8PYDsztCioiQxa6kxmshSGXTzbiZEcsnCOvEDD/Sw
 aLHOVpuW5wARi/8l4p/e+fau+HF71A+24DW6JjsLoed7lk9pyP4+SfzyTEvFtVa5Vgbaok2tPg
 2F/8txCta7rBxn9MGTVAAAA
X-Change-ID: 20260609-arm-arch-timer-mmio-early-de97155938e4
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2

While working on adding support for Qualcomm's MDM9625 modem platform, Jack
reported that MDM9625 stopped booting, bisected to commit 0f67b56d84b4
("clocksource/drivers/arm_arch_timer_mmio: Switch over to standalone
driver"). The same problem exists on MDM9607. These platforms rely on an
obscure timer setup where the global memory-mapped architected timer
(arm,armv7-timer-mem) provides the CPU timer interrupts. This setup used to
work fine before TIMER_OF_DECLARE() was removed when moving to the
standalone MMIO driver. Without a timer, calibrating the delay loop never
completes. These platforms are not fully upstream yet, so this is not a
regression.

Per discussion on v1, the goal is to avoid restoring the TIMER_OF_DECLARE()
code path in the MMIO driver. The delay loop calibration can be bypassed
using the "lpj=" parameter on the kernel command line. However, with the
MMIO driver registered at device_initcall(), MDM9607 still hangs in
ci_hdrc_msm_probe() -> usleep_range() between asserting and releasing
reset. Patch 1 addresses this by moving the arm_arch_timer_mmio
registration to core_initcall(), while leaving the actual probe code as-is.

In addition, MDM9607 has a working architected timer (arm,armv7-timer) in
the Cortex-A7 core. Unfortunately, I was not able to identify any
interrupts for it in the GIC. I suspect it is not wired from CPU to GIC:

 1. The downstream/vendor device tree does not describe an arm,armv7-timer.
    Only the MMIO architected timer is used.

 2. The CP15 counter advances and CNTV_CTL.ISTATUS is asserted when the
    virtual timer expires, but none of the typical PPI assignments deliver
    a timer interrupt. Scanning all GIC pending bits via GICD_ISPENDR shows
    no corresponding pending interrupt either. I repeated this experiment
    multiple times, in different configurations, always with the same
    result. The same setup always finds the timer PPIs on other platforms.

 3. The little available hardware documentation does not list any obvious
    match either.

Patches 2 and 3 add a counter-only / no interrupts fallback to the
dt-bindings and arm_arch_timer driver. Enabling this on MDM9607 lets Linux
skip delay calibration without specifying "lpj=" and enables vDSO counter
access and the event stream generation.

[1]: https://lore.kernel.org/r/46A20F89-E208-4091-8B6E-B5C38BF82B42@jackmatthe.ws/

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
Changes in v2:
- Register the MMIO platform driver in core_initcall() to enable the timer
  early for built-in drivers that need timer interrupts during probe.
- Add counter-only support for the architected per-core timer, to allow
  using it without interrupts on MDM9607.
- Link to v1: https://patch.msgid.link/20260610-arm-arch-timer-mmio-early-v1-0-ac17218ec8b4@linaro.org

---
Stephan Gerhold (3):
      clocksource/drivers/arm_arch_timer_mmio: Register driver earlier
      dt-bindings: timer: arm,arch_timer: Allow ARMv7 timer without interrupt
      clocksource/drivers/arm_arch_timer: Allow ARMv7 timer without interrupt

 .../devicetree/bindings/timer/arm,arch_timer.yaml  |  9 +++
 drivers/clocksource/arm_arch_timer.c               | 75 +++++++++++++++-------
 drivers/clocksource/arm_arch_timer_mmio.c          |  7 +-
 3 files changed, 66 insertions(+), 25 deletions(-)
---
base-commit: bd97f3b85fea74b184905bea1b8d8ea683fd691e
change-id: 20260609-arm-arch-timer-mmio-early-de97155938e4

Best regards,
--  
Stephan Gerhold <stephan.gerhold@linaro.org>

