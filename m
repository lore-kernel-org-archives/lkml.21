Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345986;
	b=NHpmZD3jQNJhN6npun9MPxhL38hN/Tn2ZjoNoGO2kjFr6ew93KagQe/zUPvSbH1KpE8E
	 qLn+e3FWplDIV3xDS29P1YnvraAEfOhM3diX/X2IfyE9YIM8mdPyd0LXaBiVNCyKItUHI
	 kFV7WIj6dlPHWrpaTuP9vTxhyIuh1UEQvTbcNkgkHJyVUWfPiVk+JffBQSF0qu/w0VFRt
	 r5jgmLinSSynZLzdC7xdSwRg/7hgOhhAS5Y+VhB5i+G6J0b9RBa0UMzGTXLLvrHz4+MtY
	 HRsQbqdNaMoQHuSNVz2kQhdp7O9MDyYbLHhkoxQzSPAT7YoKCjtrAJKA1EHcPR2xRWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
	b=4ccKkl/hH293tK9sU+O2V6daMXxDWWwFBCbdItOs6/St2wyE5VQikdI7H1Hm5LBRyxl4
	 MaTAVHZ9tEt9tthHFxYHaSp4GYknlR/bamXys2cKcgkyOWRDziHmr/79vMX0SsuH/i8im
	 2DwGB/bd538kW2Lb9rbKfVi745d8fCWZzUPJ53HDtQ6pl0q4uEzZ1FMqAfRGXTAdPpksO
	 WqJMtGjTBx89tKRhFOjekQbOLeumNNsMljYVaW+wy00saIZ5zpjPfdlVg5enMY5zKGDzh
	 i/GONnhAl4EYwOXYPBbW+IsNgcV8tMoI5Q4b9DdNQAvxGCZLjIc+s4DCdFYfveCIXBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPp0Qk8S;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFD0606A338
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFD0606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPp0Qk8S
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so210916a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345985; x=1796950785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=iPp0Qk8SjqU56dsUZEqX4OZVyOoY2rbXb7pzAEbyjwwEKf1pm6h1JrI6LL4P2Xf2OK
         229VnNH0EHXKeM0bH6MpAcR0pKe7/64HDKe6TKe9bkJaRCoAcTHSC0hGhZ+gGpek1bV7
         96dGpHj+yLmgyHGpUOoF3iAjkaM0B6m47tJE+kk3N8qCBk0JqKnySFTthEO309JjY6Ek
         jSdA2iMZfosJ51uZY6N6BBSmEz5Sw+il9xIomHsyw77ErhNv5v8wLNdhT1UaAj6ZkOaM
         AG9wLh7upLoszfkSIiRAZFDNyOQCpNM2YpJ+2KtVs8luD79NN6t/Dbj00nmCana5O3wm
         iMDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345985; x=1796950785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jCvfM6nPYuU4Q28fIRg0sTmV/szyS3vJZwAuo4DMT7M=;
        b=vrGd7hwJ1gtxesxv4+ZhvoWueeTPOJWpJ2Q3dwgD/OtRZBeYIZY56oRPWGJCHU/PHJ
         SBlYhh7pU41tDm/CrHalWtj7WR44CIXpYQK0k5N+qafh18efJ69zymraLBOcrZYE4I/b
         O0AGxrgLlOB3MFCoWhFTU5GNn8Rzp8dvYOBR8KN7ZG6v37dLwwejKS+mf/71J3YRWliR
         ztFjtq7d4lrZ1TpyrewYK2FoAsbolU5P4YfJA/i6khodyw5wdNEiuAp4ZOoIWZCr/FtN
         sSapf5vCWAztvx9I8D/b+ADx+16IoFqvruVX8ysfwN3q8neUy40GnJw0W4xGWV9rJ9xu
         iS4Q==
X-Forwarded-Encrypted: i=1; AL+hErFvvRthiEToh6oLClmXgDilTnExzux2gACF/Fp5wuhoA5aHdd4N41uOZp5NOQw2U0Y4lTn0IRtAARD0xgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gfycinfDfhsaooGfS2+OaWm1786Zg7D9l4NBOgsWrAPIn1rPk
	jewWjsl2PS8E87Bn4jaVGH3ADaXCqnEby9WoS4bjkvyu8D70a2GUC66J
X-Gm-Gg: AZFdTZfpj6u+dB43w1uTloFCqTQnqiqr3tThXzwOmaCRMIeUjLMvGFjElS1H5OIiBl1
	+vnOEhkkLQUtHEx+SPpMkqn0j8PTNfumezyQ6MSaRcihhDQlXysdVKSyarqE5ouCVLFERYdXkbB
	/Z4n5zuLE6CVipmXLE2PBSk8BNT1Yfjjqs2pasSqanUGTiyPIwpS+CrXDhDlaL8B2KdminL1eUp
	3L0JhX7epp4Lu20o9vIE0b6HBgRMXlSN3l8mcmjeJblzsO8fhDT0W6pCZFHO1bkjIjtI4iXC+Vx
	m1lxcsP3UdzDfXSVCDAMGonovx1foLiTHR8pWaW6Jvm+82bpTqWEgDCZivpHup8xbi7/DuOODwy
	sX1yXSuV9myn+Q6bBAxbLijaKIY4463SpyuhmIdv1YPL+9M/ry9gVz2LWaWJGwVs1tlsdhk0mxF
	uJPtfWzq+WQoMU23jZbbvQX0+gfR/j/sC+CVp3j8OiWnUEQVGfcDRXZBE8QjXmZxm4zzITh+dIS
	2XDvUCItUUdWMAW9HNufsTYLfnrRp4/bILlS49k0v2sOoZB4NODY/TP2I3Fq4y7X1nkiP8Vs7Dq
	vQ6sekKaQ4afLU6YOm24S/KeTgMwnp/3DLVLOQ==
X-Received: by 2002:a17:903:2a8b:b0:2f1:9d4e:15ec with SMTP id d9443c01a7336-2f1ba139cddmr2751035ad.41.1796345985381;
        Thu, 03 Dec 2026 16:59:45 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:44 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Fri,  4 Dec 2026 08:59:00 +0800
Message-ID: <20261204005905.29740-5-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Document the top-level board and SoC compatible strings for Phytium
PE2204 platforms, starting with the Phytium Pi V2.1 (4 GiB) single-board
computer.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000..a66b9b52c5
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/phytium.yaml
@@ -0,0 +1,24 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/phytium.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Phytium Platforms
+
+maintainers:
+  - Harry Bit <idleassetsd@gmail.com>
+
+properties:
+  $nodename:
+    const: "/"
+  compatible:
+    oneOf:
+      - description: Phytium PE2204 based boards
+        items:
+          - enum:
+              - phytium,pe2204-phytiumpi-v2
+          - const: phytium,pe2204
+
+additionalProperties: true
+...
-- 
2.47.3

