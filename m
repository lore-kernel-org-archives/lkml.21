Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499042;
	b=i8I7y6Fq2hgf29VXEbeJxoEooDPxG6ZQtaUfsWI99uynAi4h7sUWGdikFTeFTISEjOrz
	 mxtpKdwhvQXVG1aPl165GqDLv4a8O9QMJkzeC/PytrnA5n/aBaTYFXiqjyWIt5HV+aG1e
	 LDB5OOQcWTz+DEYsfXg1ddFSHGlvCaUBw8ZOEF5ItnYiNKbHuGwzE3ZAahjBZWfzcC51Q
	 3le/evJusVMOJJ3SU/oNxIc0OJyeioZdVjc9Lb88fmEyiT6IMVknQ8hTMlQerPtkFMlDb
	 mV3BkrGj1yIX+M3+IlM2nAQlPdH3tD6RyJ4m+IgLlQ7dpes2l2OKQKic6usEOdH2zHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
	b=DWdrJYh0bvhQ1rMl8Q/kdtKe3yoXo/iDhxua1V3OArvrvoba7XPl10c0SeKJfbLt2o2q
	 lc/3VVoYh1J8Ey3OGFdt8dkOvyo5dJiAxsVLgjolEFsadeWTAnxY0WrW0o4vXuVpCvLOr
	 4KTmSPG2ioNKp0Mq4ku9PMH1WlyrTH57f3uXEuVs3zQVZKALfYrubc3n8zLoVsK/8d+1K
	 TrQ1bRGjqE1vXoCv4P+m0TZYHXzNsfOWJ88r4iAE4fgZILEMZkuBRu0bCVnMahxqAZxox
	 El5tk1V2n1kirJHHqzIZfanjkQicJNmBHGiivoYb2PNMospokrxaMC9RHADoEodLQeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nmCb+M+c;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C7C3606A334
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C7C3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nmCb+M+c
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so3690735e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499041; x=1798103841; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
        b=nmCb+M+caVnLhuwHQ5ejcSvQek+DguYLHSGTNuPmIXcm3a2aJu+Bvp70VlAlrG5o0E
         yVApXH2bsP/jXW1pxuBepGbR/xnuKNKhRVUVKmVfbWCLO7l3BY/KoiW0ogCn8qZZ5PVO
         pWoS7m1CzLailw9Xkt0ukN46sLgpf5yn8qxYxBG4GbejkkAVy7qa7tWjNwf9vs6IOrDn
         86wxUvDLoJ0q6peFhcC5edsAlNUP5NcRIRwmXFRRvQa2AYIPKwSdKBTbZIeZG0QcSkcq
         JKX5bdFz7BQZ3qsX+mKYOo6iQ+QWZQSXe6nYvVm7ZjLtDXbMLuya9HSu+LZNOXhNpyXN
         s4kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499041; x=1798103841;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1YYZVh6G5TtZZdiIVp7DyU59y1SjPkP2zEjhxfmQvhc=;
        b=rsqc4AxH2XwV45AcSDPTLRi7isyrCJB139ks3TFIX/j67ShL9kOzf5zXOZzUg5YXpP
         UnJZ+iaaFoH5r9WhP1XzIfpqImERgvWaWWA+vOiWmJQJc9O4Fmi0pXWo/bqYJfyGB5ee
         JiPGCFp/CQFTXyO3V3YvSjjZ+YHpMS/mg6sF0+wLp+I9QWjnyVyGvTeajB4tcolKL2NE
         ozgw5N8Ja8Td+XDu7fFgrzy5Fuh7SXnvtpUqEn1ujd4tK+WHlJRHR2PUNtpy672WrfvV
         tSokRPiZ8IgzmmOgRML7m90tpbQSVwBKKJRXE2gNa0mR2AJgYHVd+3sCt2/5Q/+YMfPW
         V/sA==
X-Forwarded-Encrypted: i=1; AL+hErEU8Y0N0m/ZeDvVRfUwB6fhAmxQbTkjnUaHR1Sqvzrc39ndgu+mD4aqX+ZnJjzwVc7QUMTjnJRFZXA2bow=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4xQMggqMN6RWciIcvv8SL2ug4mEemrm5EfCo/Trz3e9QIXonX
	Sqxh54LkdnEF30UlnbmHqYD97JHRgu6SAvhZcrH/dS3ImZ3IVo0V3f5p9/+PwbkRM8A=
X-Gm-Gg: AZFdTZcfd9jiT6xPBDzWkzzP8XXqnk/7Aa8rDL1Zgzp9m+p1BUonxmJn09Mxf9A7nBq
	Wr6tZiq0gSZLyLLchNkgROSdkMdzeYt+/RVtpcwo0yiBu2Tw57bo+s43aDTwpehrfOvssKszBdn
	445iVaz1D3ZfU4SJNREl2kGChq2K2VaIPca72lU1QjX53qHBWSm/fIKg2ahIuCFOdyg9BQmzf2v
	X6VU56WKgL+VCYR/58wN2tBMioKon+kqWRbCQXS36Pgh7CM+6NP49Pf0ahQ38jXPVIJFUT+BBUe
	mZU9f6iN2RvntEuru1mdsNk6rO906/TRRPVpoQs/T7KJc/7v2iMO4ej1JvWBtO9fvSvbKMGhE0H
	M+x8/ANa13r8Tutm7WIT6USU2quzVWwWR3XByz40TtarKS3yI7780qTz716A9VRr8QhYrx73p/q
	9AqBNYvtxvUe1do5iXoMn1gwfxoCZ/4JHfkklZ/RfHJ0uWbHWKj7IQ3HwisTbHLDMsnhZ0qfvOr
	pNVbDZL9jtdp/pwwXxCFNXRBso/UOnigYvU17WXqbwfdhwtsPt3/r0hMWhzIL+MKZewtxArEh3n
	QYZfKlfAEWpFwSSGd+pt0ME0oFhNu7voq5THhwiscU36MAyc5QfoSz6i80tX8o0=
X-Received: by 2002:a05:600c:1988:b0:4bc:3399:c9ad with SMTP id 5b1f17b1804b1-4bd9e0badfbmr22131705e9.13.1797499040721;
        Thu, 17 Dec 2026 01:17:20 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:20 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:23 +0100
Subject: [PATCH v2 2/3] dt-bindings: timer: arm,arch_timer: Allow ARMv7
 timer without interrupt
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
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-2-2e3365a99012@linaro.org>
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

On Qualcomm MDM9607 the architected timer is present in the ARM Cortex-A7
CPU core, but testing shows no corresponding timer interrupt at the GIC.
The vendor software uses the memory-mapped architected timer for
interrupts and does not describe the per-core timer.

The architected timer itself is functional (CNTV_CTL has ISTATUS asserted
when the timer condition triggers) and the system counter remains readable
through CP15 even when timer interrupts are unavailable. This can be used
to measure elapsed time and to generate periodic events for WFE loops.

Allow the standalone arm,armv7-timer compatible to describe this mode when
no interrupts are specified. Keep the existing interrupt requirements for
the other compatible combinations.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
My thought to make interrupts optional for arm,armv7-timer instead of a
custom compatible was that the timer itself works as intended, only the
integration in the SoC omits the interrupt. This is somewhat comparable to
a generic I2C touchscreen or sensor without the interrupt line connected
where we need to fall back to polling.

I'm happy to make this conditional to a qcom,mdm9607-armv7-timer compatible
though if you prefer.
---
 Documentation/devicetree/bindings/timer/arm,arch_timer.yaml | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
index c65e48a155ab..34364b78fa18 100644
--- a/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
+++ b/Documentation/devicetree/bindings/timer/arm,arch_timer.yaml
@@ -108,6 +108,15 @@ oneOf:
   - required:
       - interrupts-extended
 
+  # Some ARMv7 SoCs (e.g. Qualcomm MDM9607) have a functional architected timer,
+  # but there is no visible interrupt in the GIC. The timer can be only used as
+  # a counter, so the SoC must have another working timer to function properly.
+  - properties:
+      compatible:
+        const: arm,armv7-timer
+      interrupts: false
+      interrupts-extended: false
+
 examples:
   - |
     timer {

-- 
2.54.0

