Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499041;
	b=vAarNR28rp+OGNTdHp2UWu3tR8NKT6KTBbG+FoAIeTSoIPIK9NwI16K56rngi9CeiIkv
	 1wCx5bEkJs1PFvPw8bG2YkewxPxG7Y+mjuc/2jq9ymBHRaHWVW2rk66THS3cHZ+h+YJ/K
	 LHJe5M6L5JaiRBsqvjYH5Jn/oXHX3kAi/hKRLd/khGiQ15B+/sAFDjEqzxlFDVhn7Gb5T
	 5IQSr5dwgAvoz4qc89tHQYtLvuNGvdZH51LSNstlMn90wHYR3LV4T78uCXyI/nsycn67X
	 he+PWEfrQ3XPz3l/knh2IcbsJY4V46cfGk0/fzGZqpVtCrEteqRYwLJiJ6+ZmlmnbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
	b=oSUmfSK3Iq9RoSS37S5QAGsyxfNr2oitJeUjN7dz4IUdnDLGkRVIsin7c9+38lPfkt/o
	 49WKdUsep/7yPwnWx2MA7mhvGU2diY839K1dRlPqxTdIa4Lwta2kXnnAKWgYx/ifmu4Oa
	 fokhQ55snAhJ6NikLRRSRijShFUpzV+oRVHraMDKimda7XDDUyjeauCJXt+DTP5GadoFT
	 ySvFxYU47ya0Xem5g/tMKE+iTcS9ilXC5/qchS73dR95zmd2zh91kv4jdbRq4OphAML7X
	 5ha4qAk9XRbxToVMiRYltuRSpJsowbviMOHfeF//6qBsy+KYur70OgCoRjjDJUdwdbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMtraaNi;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 694DB606A33B
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 694DB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMtraaNi
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so227586f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499040; x=1798103840; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
        b=AMtraaNin0/rnuxxskbVKGJWbL8VbRJFrffl4Ic8xLobXP1LmFJ9yUhTrxIbQ5wpEa
         xaGyoaSxZYyjEkhZvYS7TcRFO8PuKdjLLZdv5TZfLB1nRZVsME/P1qO3T4kyt9xOpMLp
         5PI/cdtL3wBgPUh1nRD4LNTosV6Hz/NqYbl/dG2TcpmcVAdq+xl2Gk3A1niNrlJbAfJP
         ZadJZe2m8c0I3UcL2fUetzJoS32XXeR/uKfn0nr77k1LlOEk73YhAxfeZDqGbx3rJ5tK
         MrFfDgysB5+igD0MMi0jGW+txeQuLqnKNbWVXbdfxrrOJAX4NCj+CSIf1GoBxplEiUon
         avVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499040; x=1798103840;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
        b=bM+3N1g+a39VfJGpBreCcOySPbWyiDCpDpefJ68J8N4bAOEOB7F4YzLCVJVeCKlNpP
         E0pW2uytcnBxgkgA/Yx8Dr1zC401FNvukcuQdXBjPRzsegPFRsoaMpxhh8Lum3XUQpB1
         RPL3zNDv6P7c+vpm/To2Dx0TvCnCfJ3vGIb141gu8jKoHYlveRBMF0xDWlq+fEfu5kRZ
         gjpOuyC3xBDB2avhDj56IfnYHxzYcpRYzF3NmFVcrLP+n1P1v0DdMAuaB0tpmm5Qpntp
         X/3T/bQFeecaAddY24/pm0Gu0bDC/AFXwRlyxqxgpD/JqkAhnDy1OyZ5ygpEkSpRfYin
         zCFg==
X-Forwarded-Encrypted: i=1; AL+hErHIcA7SQp3JGJE1FoRMZP4os0cULjHeVRVfqBkWEZdieeDPfKC1AhJKxb1T5cnYBl+KTHq/V3noLtcKriE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrmL7pq9etKOzLonku02NnZOahuA6dZ3NMLv6LHiZetsWBBS3x
	hz7eDyb8ay11eEW87c6nOcuHZA84yhPmy1NWLkDxLAhQvPETutIuuVSpzOAR6wGSj00=
X-Gm-Gg: AZFdTZe0UZjF/XhIrEcZMKZ+a0oWiMVZzLUyA/9z8BQwD4TYPPhI+cbghqvg20yhAIS
	lni56YiqgSgj+g4EebZtsnRUeALyzNKRBsU+yXVTMqqF6jiwjvNwjYLpvZIW3Q1haJ5wKZoKNuD
	4iYQIgUiYUPBg8Gjv3sFz+9ZP44+LWdluv82fBqgQcFzBlAlBF4UZkAk4R/wqeNoc7Q3Gqg48GA
	jaj789lF53sK+kxu4HUOQirM+AkPal4IX8rs90gM6+aa2CY7yBxZt47EwU7myoosJ3c0ea9Q1vY
	Cs9SxPptIqD2yj2toEGGcrlu9WrY4jyqobvvWbEXml6LY1cgirXlzgrlJVj8ohDW8gsSV7kLpJ3
	3JkPaZXPxmwDNFd6gqn1SV19EKL/adiO21a0biOCU0oASPekCguPew0VmvWVHAiqjDgs4h3/3Fm
	GPG/ypRQECc7cUtFPvpjU22lqFIN/XBujjaeh81ClQ6mIiYmKg3xYEtjPcjQN6SPb/ZDIr4Tpb/
	DGxWKfTcYWtmoomTwfjrMSyV5M9u8bT8Y+3TmrrzZqDrPgIEyZRr6zt6yYpSRoeo2iwJN7bERRP
	x9T+c4N+WktnKDjZ4xooKcGnoYQnbVwvr5dMIfsgVVNp5CcCf73BUq6j24/Xp5s=
X-Received: by 2002:a05:6000:1869:b0:4e6:ec77:668c with SMTP id ffacd0b85a97d-4ec1e8fb166mr2259236f8f.48.1797499039797;
        Thu, 17 Dec 2026 01:17:19 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:18 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:22 +0100
Subject: [PATCH v2 1/3] clocksource/drivers/arm_arch_timer_mmio: Register
 driver earlier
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
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-1-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2

On Qualcomm MDM9607 the CP15 counter can measure elapsed time, but due to a
hardware limitation the memory-mapped architected timer must be used for
timer interrupts to advance the jiffies counter and wake timed waits.

With the current setup, registering the MMIO driver at device_initcall()
can cause earlier initcalls and built-in drivers to run before a timer is
available. For example, on MDM9607 this causes the USB driver to hang in
ci_hdrc_msm_probe() -> usleep_range() between asserting and releasing
reset. The same setup boots with registration at core_initcall().

Register the platform driver at core_initcall() so the MMIO timer can probe
early before most other drivers.

This also helps for MDM9625, which has only the MMIO timer available (and
no CP15 counter), although booting with lpj= on the kernel command line is
required in this case.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Link: https://lore.kernel.org/r/46A20F89-E208-4091-8B6E-B5C38BF82B42@jackmatthe.ws/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/clocksource/arm_arch_timer_mmio.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_arch_timer_mmio.c b/drivers/clocksource/arm_arch_timer_mmio.c
index 975c31ff5cfd..cf5f1c861a45 100644
--- a/drivers/clocksource/arm_arch_timer_mmio.c
+++ b/drivers/clocksource/arm_arch_timer_mmio.c
@@ -428,7 +428,12 @@ static struct platform_driver arch_timer_mmio_drv = {
 	},
 	.probe	= arch_timer_mmio_probe,
 };
-builtin_platform_driver(arch_timer_mmio_drv);
+
+static int __init arch_timer_mmio_init(void)
+{
+	return platform_driver_register(&arch_timer_mmio_drv);
+}
+core_initcall(arch_timer_mmio_init);
 
 static struct platform_driver arch_timer_mmio_acpi_drv = {
 	.driver	= {

-- 
2.54.0

