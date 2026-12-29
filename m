Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527661;
	b=A6+tez1F7U1qGfC5B47sveGSvr4vAlCbfRbQHhlqvVyEzeGOxM+3d0imyeAvPeEMPlky
	 K4E7y7hyZoF5SAI9rpJbKnKOGSGRuNFvcqDZZ6arH/6RxJT8iydiqUSn8ImpWP6hT8MrB
	 IJybmExkIsBvM7c2SQRTjq7GyAVj6iDwnjuVK7B71nSKcGXD/aRmdJYHzshLUatrMeT0u
	 WN+lEZXz2nR1KSO6ZKpfpxqa1AE6+34pARpu+4LXvpozkt1lxuaUTKk4RT7gfumldcONY
	 Lqbbe22rLd+naw45fSap84tJANqSioOG8TqnjVv43+Yuunsdf4PNpjsaurhV5kVsLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dJ6x/5am3Uees3SFskW7xjoMZTMDImEMBtkiOsNopSw=;
	b=S0YrtJ/J094PUs4jPXzsyjWsguWmuObn6UU0zKQjJEEmIk9WQ7hAv7rup0ht0hZpPQT6
	 9vzF58MctMB8BwzcHJZsXvNdww7HzvgEYxwro0ZGgfAWJx+aadtdFCbRXFYvMtJs+1UWA
	 oV9iWUEixUFa17a6Sh8zGN/JHanKlwBmHU+bQAXrGyqa5ib6bSIPpAWzQb9SwyqPKns9P
	 iglKfT7eOhrveUgObvZGajgIp1gr16u0hAAp5I2/7V9Jt8HjYHaVd3dSQ/9X4OnJGZSYD
	 1IFh2dOMufQX0vA7YXnZLlLMUlCROYNulpSJiozInTqxBX5F8TgjK+usaDID6nC4nnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r/U3750N";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBB0606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBB0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r/U3750N
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ffcf1681so7874666c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798527659; x=1799132459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dJ6x/5am3Uees3SFskW7xjoMZTMDImEMBtkiOsNopSw=;
        b=r/U3750N5Mjzihsv7crWSEX/Trj+IOpqW08aDFXh7sYrRHUYnCxMKQgXw9Kqai/+hW
         AjG8PqRmZeI9vN4M9THQGiDXCr4vst7QDNlZOEUDgSYNEYU6sg0wnBvfM59xYZXAI7q2
         Dq4azRTPkslf6KoVBl2QS9AGkk/xx4JrddMrbArpTZA+2gn8xoa1JGu4kQ92MgRk/wgG
         qoaN9BdB6Bdr/R08h1VOUwr3c7982TIiii57AnWFGhXzXKs4Lu3O+EHeeni+SEOU8KCR
         oBjIqkcPJs06YMIotk66QVFtVvNx9yoyGl+rpKmskXslilFJEuYIQu4BUrH08589Mm98
         9yGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798527659; x=1799132459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dJ6x/5am3Uees3SFskW7xjoMZTMDImEMBtkiOsNopSw=;
        b=PjOZqj3xrbGeZcXHkU7xGoEvq5mCKXH841OUiNeedIY7pEClcB1FEUu2EIcB3zMW6T
         pL+AvHXbKPKnKdlY2jAvPxXUpjtQilxKCDL1enWNrE4APnozgVD0wHFIHhRCabpO3pE7
         I2QGtCUcFS/+zxU8/tgDR+dUK8G23mPuTDuJRpKADO578hlUy02D45OdbwNPoeEnjzQJ
         lZDTTzXpfT0/DOSr47lVRIbW3ool4+nPMr8wMz6XQTV7i0vxDF0VidZ9EgvOOSyB57Ep
         9JcPrGR33vXOvqMXbHiggVRfhyjtmhFye1ydehOQNj443IfCqJQot8LO7QWi1uBsQA87
         L+6Q==
X-Forwarded-Encrypted: i=1; AL+hErFbJv/14DpUcjNuHId9OCZEeyTFr2W8l3YWU53kiiJv+f5gZ3U0+4ydB0L+qgMO25pNUBwMWNcLmwziVEg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtP3nHftjX1VqtH+v7N8onZ5C/Wi9Am5bONAeA3JFBpL4EKsRY
	Fs+aAR/Jy/VcN2DSigekCKcgiKnyR81woU8pwRKr5KDNhvPab5tRL+g4
X-Gm-Gg: AZFdTZeDxRzqWcRTiQXKaZPUllvyXOMMAbc3Kz4A4cyI5twMwD1azqzovplw8YcCv03
	Hh9g4+YtPsqrKURGuO0Cq9rIYrie+5YK28CINtvbC2TLApu73IEKVniJJ7XBF+VggdpDUZMCuC3
	2AHN2cmfjBIR0N/HH+eN/uRYQ88pOYsS8tOWecDqJ+VPqS2j5tqPbr81c+SFuEyCSiwOJKVDufa
	8fYaQghFBg0W+3WQLcxyjQRI8bLHFLoW2oyhAdANjnDkURoJHAu6+R6ERconggvswvoAbBC5RM8
	aeAQC8808YPQ5bQ+NwUiU5o9sWzBYp8Bd+NjDypNOUYoKg8e2O4YX2E3Hs2KZO3HDRITg47uzYN
	vnjy5BIig1YeAMYlM9RhiNwuIrR82OLS+6iT84fiP4Ms6ZBXwjVZWuy/F4yLprFGtD4s/Czpzmw
	xRqVzIzQGFYQN8zn/h72aH+VGx/5OXxJImF+Cy8fDpLZUToZG7nbH9cc0NGf/1EvpR8W6rSe8d3
	qCYqsM/UeCbnFsC7B6T3U0VyK9WNOrrgzzcpzjE9ZOcQWcD3tLk3zRSH0oFFBOSas8uYZta2TDV
	wgZGkaBuCAyWN7s9a4GOJw/tsE391PVEDrfi4fpqVxY1cgoD6x6tV5REp/VxZQV7AAk=
X-Received: by 2002:a05:701a:cc9a:10b0:1b5:1c22:6fea with SMTP id a92af1059eb24-1c9ae45a2a2mr21809979c88.0.1798527658579;
        Mon, 28 Dec 2026 23:00:58 -0800 (PST)
Received: from aaron-m75q ([188.253.120.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm95240158c88.10.2026.12.28.23.00.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:00:58 -0800 (PST)
From: Yaozhong Li <yaozhonguwl@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joseph Chen <chenjh@rock-chips.com>,
	Chris Zhong <zyw@rock-chips.com>,
	Zhang Qing <zhangqing@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 1/3] dt-bindings: mfd: rk8xx: add board level power hold GPIOs
Date: Tue, 29 Dec 2026 15:00:23 +0800
Message-ID: <20261229070025.647-2-yaozhonguwl@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
In-Reply-To: <20261229070025.647-1-yaozhonguwl@gmail.com>
References: <20261229070025.647-1-yaozhonguwl@gmail.com>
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

Some boards route "power hold" lines from the SoC into the board's power
circuitry. Those lines have to be held asserted while the system is
running and released before the PMIC shutdown request is written,
otherwise the rails can drop and come back up instead of staying off.

Add power-hold-gpios to describe those lines and power-hold-delay-ms for
the settle time. The driver reads them for every RK8xx variant that is
the system power controller, so define them once, in a schema shared by
the seven RK8xx bindings, and reference it from each. The bindings
switch to unevaluatedProperties: false so that the shared properties are
allowed, except rk817, which keeps additionalProperties: false and lists
the two properties: it also references dai-common, of which it only
allows a subset.

The GPIO array is bounded at two entries. Firefly's vendor kernel
handles exactly two such lines, pmic,hold-gpio and pmic,stby-gpio, and
its board files use one or both of them with an RK808 or an RK818.
The delay applies once after the last GPIO is released, so limit it to
a single value even on boards with two GPIOs.

The lines are released from the PMIC's power-off path, so they are only
meaningful when the PMIC is the system power controller. Require that.
A board adding these lines is expected to switch to the generic
system-power-controller property at the same time, so the deprecated
rockchip,system-power-controller spelling is not accepted here.

Claude Code and OpenAI Codex assisted with this patch.

Signed-off-by: Yaozhong Li <yaozhonguwl@gmail.com>
---
Changes since v7:
- Limit power-hold-delay-ms to one value for the whole GPIO sequence.
  This changes which device trees pass validation, so I have dropped
  Rob Herring's Reviewed-by and would appreciate a fresh review.

 .../bindings/mfd/rockchip,rk801.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk805.yaml          |  3 +-
 .../bindings/mfd/rockchip,rk806.yaml          |  1 +
 .../bindings/mfd/rockchip,rk808.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk816.yaml          |  5 ++-
 .../bindings/mfd/rockchip,rk817.yaml          |  4 ++
 .../bindings/mfd/rockchip,rk818.yaml          |  5 ++-
 .../mfd/rockchip,rk8xx-power-hold.yaml        | 43 +++++++++++++++++++
 8 files changed, 66 insertions(+), 5 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml

diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
index 7c71447200ba..38108fef749e 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk801.yaml
@@ -76,7 +76,10 @@ required:
   - reg
   - interrupts
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
index ecd9846dffec..7c35e9878a11 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk805.yaml
@@ -129,6 +129,7 @@ patternProperties:
     $ref: '#/$defs/rk805-pin-config'
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - if:
       properties:
         '#clock-cells':
@@ -150,7 +151,7 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
index eb5bca31948e..5ca76ddf6a5f 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk806.yaml
@@ -136,6 +136,7 @@ patternProperties:
         enum: [gpio_pwrctrl1, gpio_pwrctrl2, gpio_pwrctrl3]
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/spi/spi-peripheral-props.yaml
 
 required:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
index 50dfffac8fbf..d51f815790b1 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk808.yaml
@@ -119,7 +119,10 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
index a58d9455a1a5..c0c8decb2dc5 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk816.yaml
@@ -107,7 +107,10 @@ required:
   - interrupts
   - '#clock-cells'
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
index 2cb6d176a84c..6207c426835a 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk817.yaml
@@ -55,6 +55,9 @@ properties:
 
   system-power-controller: true
 
+  power-hold-gpios: true
+  power-hold-delay-ms: true
+
   wakeup-source:
     type: boolean
     description:
@@ -157,6 +160,7 @@ properties:
     additionalProperties: false
 
 allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
   - $ref: /schemas/sound/dai-common.yaml#
   - if:
       properties:
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
index 90d944c27ba1..c9b863a9813b 100644
--- a/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk818.yaml
@@ -111,7 +111,10 @@ required:
   - interrupts
   - "#clock-cells"
 
-additionalProperties: false
+allOf:
+  - $ref: rockchip,rk8xx-power-hold.yaml#
+
+unevaluatedProperties: false
 
 examples:
   - |
diff --git a/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
new file mode 100644
index 000000000000..5f6ad74044ce
--- /dev/null
+++ b/Documentation/devicetree/bindings/mfd/rockchip,rk8xx-power-hold.yaml
@@ -0,0 +1,43 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mfd/rockchip,rk8xx-power-hold.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Rockchip RK8xx PMIC board level power hold GPIOs
+
+maintainers:
+  - Yaozhong Li <yaozhonguwl@gmail.com>
+
+description:
+  Properties shared by the RK8xx PMIC bindings for boards that route power
+  hold lines from the SoC into the board's power circuitry, which have to
+  be released before the PMIC is asked to power the system off.
+
+properties:
+  power-hold-gpios:
+    minItems: 1
+    maxItems: 2
+    description: >
+      Board level power hold lines driven by the SoC. They have to be held
+      asserted while the system is running and released before the PMIC
+      shutdown request is written, otherwise the rails can drop and come
+      back up instead of staying off. Only meaningful when this PMIC is the
+      system power controller, as the lines are released as part of its
+      power-off path.
+
+      The lines are released in the order listed, and power-hold-delay-ms
+      elapses once, after the last of them.
+
+  power-hold-delay-ms:
+    maxItems: 1
+    description:
+      Time to wait after releasing power-hold-gpios before the shutdown
+      request is written, to let the lines settle. No delay is added if
+      this property is absent.
+
+dependentRequired:
+  power-hold-gpios: [ system-power-controller ]
+  power-hold-delay-ms: [ power-hold-gpios ]
+
+additionalProperties: true
