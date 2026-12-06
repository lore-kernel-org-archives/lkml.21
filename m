Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581476;
	b=ePdSrEvvVogpul+D/4dB7C6TCTii9jcC8tzW44Bwg0R9d3aua+GZFNbkTaGwBhwUYde6
	 SKMD8VIYCWk8wHfA5vey2RG4ncWusUUQRfjxZJrraOLEcFFbf7uSLzsppd71thaZ4hrOZ
	 9/GM2YxGX37HJ4mTo9Id7PgBYcF9Pg6n6nRL4yl6rcvJcBZUgOS6+EEIMQiple4jtps1T
	 X1YMc0wDv/rDNkolciTId4JbV17TmP3khw9eW7YwEhMepUkmZkuJOE4Hq3KjohyFAmaY7
	 pqz1BzSc+jmatXPxODBufu1reE5q9/nFXsrPHrJ67hCDMz/ttFwjBHbLrv2G1R80O1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
	b=LD5hkd/b5qj6/KyO7jYR5Mcum0lTE/altjfMAUjqFEaeipnXBnEG5Mhh/GkxoiCTsrH+
	 GuyMTjnN8DgW24ceUXE27dukP4n6Blc/E/fqg9rMT0RvuHgubkA7BidyTXOQJykQr6Kia
	 od9u98DUBGgiS7aRnHwT2t7mt2u1lp7nLsqVJSynPo6caHtAk6yVD3DwTQ+VtH5sUz2VD
	 380xUZKEEIuMmWcVBtRSutAu3lkL3C5Z6USRYboWjTRMFQ5ds6we9RgKB7sxcxiH3hJGb
	 /Dd1LwJaG8zC+oBqguYfXKKxbKXmSuG/pwG0HkMLJFJTuqaBrMneSeAXA+h0vs0cZYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8gjdCuq;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4B7606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4B7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y8gjdCuq
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so2291916eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581475; x=1797186275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=y8gjdCuqN5OpCePIqxyRtFvuI5RzYWrgrC4hm6HSyXm/iphUu2eki1pkGAXg67Mns4
         lqYnAuzPxxrH/1EngJjPQ/tA7jy/lyaIK5N1NalYnkdPYrpMduGtFh6QozJj0QUyio9C
         l+v4a7kiM8lTJbL2bSjwT60pbHcC7Pq9NnYR/UAqOtp6WWaWoByP/t9tZZb+1JQoUoXM
         qvEdWbbwsRiuMLb06Djd7PCUvV3Vgv9aE1rIlFwUCo5HP3OKjqA128A2BDbNtOBzvR1h
         gX6twzT/qDwvp1yB1coCR7FYZeghKbVeal+DQE3lecfkCY/XIxDDhR0NYWLa4Xe2M/k0
         +wQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581475; x=1797186275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YkKJ8vovRzlJqcyjWuSv5T7og+V60QgLLie7Rpdufe8=;
        b=E1d0VSNjkc7UCQBVEhV3fa73Uy5BeV/UcYFjz+5m+7GCgCc9XU3x8inISXh/DaYVuj
         gDY+moEDTRZJk3UlN+O8S2pal8A8Jaq4e6pg0EaK9YPiqNURncQU+H6fABYuOAjyeI0R
         Uop74arWaxpAKkYC0kWFM8KTJ4x+BxuHGwOdiq16TsBKLEyRqKdoPOp9pRThkl94+lox
         O7O2OcYNn0kIfHmst3ECG0uYd4tdD9wuzMHbiZSFYnyOD7+A40JZ/dL9wiETFA6L9mNx
         XKzROZVQP1qh2Gl8H4PQ80Olj6htl+rUI9vctBlazskoWDywLxDwXhKtu5f804C1KfTl
         Re6A==
X-Forwarded-Encrypted: i=1; AL+hErFzH+A30p8wKsg0tqiN/ct+12OKW7p90by8j4nqtZa+gfS0XxxIVaQ2GP/WzAWGMEKKUQr/wMBxat9JrFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJ+gD6d7AUgiVyjpCbZEoWa3s957A+C6Ux1levrzS4QJyDNt6d
	yrapn4wV/R5p4EBR3pBJN+weSIfamwHjdAB1FKfxVZ9pSpPl+Z8IkVxQ
X-Gm-Gg: AZFdTZebPa4Budv6nyGvSasQ5MoKxuQ90nTuF+qB8y6ZrNM1bV5nD4Kh3hy2Z7O0F1Q
	bF1oKysxFaRT5blH0lqysZN13bg4rEHSbjcwMzxMp5wBvHui5T/pAHIq26a5KOxYoJ6Ug8AeAyZ
	0QYWiQNPOrHY+LHgRASFvWYXdgj3yTSVRDD4j6F5v+8ibtv1CxjKwq5U1Es8qTQLvChZ2U/kGxB
	eFXV4xOGtgjBgtffHvMU+9mcLxruNzNuJWB5Lwgv2cLL/0lQlKZDxDZm7xkow0yrNpnBXbTUuJ9
	jIi/WLTToWzrqoP7tKs/15PTFgEvamTwJCRt7LlUqCHSGxeW9gyvN1AecBSZHt7+p9QU2Zsm6v7
	flhVUJ1SC4qUx7NOQOssbP1F9hS6BNDSS+qS0dyADpZO2lLUEdurlT9jsOW/8S6KtKp4tZaQKJ6
	6j28Vf8Gvpu11lYC5viI8YMvbRQkPjaDPdQPoGPre9zrHEWnC/2FeyknZvKuu8kciYTVpTwXKmr
	PKfbbiSIZyvyzCPMUaI6VCGebMVHkNOxQXKaSXN8eb9QfK2JzOhFCaI56Zp8jGBaYKmyZuAG2JG
	YSjlt8f4BmtiHdR7hQRlArJ3sD5VOyXHIoEPVd1Oqi1ryMs=
X-Received: by 2002:a05:7301:9f11:b0:386:9a67:3be with SMTP id 5a478bee46e88-38752144578mr11233378eec.23.1796581474617;
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:34 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: linux-remoteproc@vger.kernel.org
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Shuah Khan <shuah@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
Date: Sun,  6 Dec 2026 23:53:01 +0530
Message-ID: <20261206182304.105150-4-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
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

Describe the SCU and reserved DDR resources required by the AST2600
Secondary Service Processor. Keep the lab firmware layout and window
size policy out of the binding.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml

diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
new file mode 100644
index 000000000000..abc9496f022e
--- /dev/null
+++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.yaml
@@ -0,0 +1,35 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: ASPEED AST2600 Secondary Service Processor
+
+maintainers:
+  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
+
+description:
+  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
+  system control unit controls the core and configures its DDR window.
+
+properties:
+  compatible:
+    const: aspeed,ast2600-ssp
+
+  aspeed,scu:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description: Phandle to the AST2600 system control unit.
+
+  memory-region:
+    maxItems: 1
+    description:
+      Dedicated no-map DDR reservation for firmware and data. The DDR
+      base must be aligned to 1 MiB.
+
+required:
+  - compatible
+  - aspeed,scu
+  - memory-region
+
+additionalProperties: false
-- 
2.47.3

