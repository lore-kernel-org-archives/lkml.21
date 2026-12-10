Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916489;
	b=N56xzZPL55DViC6xu5oXgzO7KWfFKJn0oIxYDvz+IkGsgEXYWH3DvDju2xkx6LvouenS
	 iPT0xNQtyjn3p716sLMqChwqG/5b+oTH0UXT08nP4SRDbltZBVQHqAfvDutCBQG8l8DnR
	 fbMYwuq9W0FVf9hIsrEM/X5+/1ha5APefVDN1+jQk7g8LfDbRvSU0Dqdo4TYstZr2Iq30
	 3zNCSreZO1oq8y8mGBHvAuOcMadLLQeZtYUqJrA44ancT6vjIg+khKtQK+7trgaOOXfEb
	 MdOAJD8IGLuOEUw+IXSqsO7UbafOj83e6z9E5AlHdig5G2Ow6fsCLmoIMKBkl2YZZtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
	b=iZKh20wrXF+8LPFihhWopd7OZ/BT5NrAvm+BSZxGHfmgZNoxy3l8C3TzEGaC6pBz9qvS
	 Yc0jf8RR4/V8ruyeVk0jyKzyLvP/2Db0DYqewAzIPOmdkfDUkVhNebvLii/CUke5ZGN4n
	 chMaI9jl+BDiWF5ZYb6nzXAXIwUP/dU3aLE8jNQaXdY65KUucWLOtMW/oF2FS4PNIOrzs
	 7eWMEL8EXRBKR0g3h1ZGq1l4JLFHcy+Nra60YmzSYiXZDD/cJXh5OAsKmTk9lP7RQ4q3X
	 tdQGAhjPvDHgR7DOeizvraieGswIeMjg/MOBSAcSwuLAzl9h8ZD/7HaWe2QeHoNSccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2gQ2Rlk;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7AA606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F7AA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2gQ2Rlk
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f47a869962so21835ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:28:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916489; x=1797521289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=a2gQ2RlkeJvhKA5rEFVfyIqq3B9++e4Yw70+uk/UdA+5PWGwaqYECUpFNeHmwsbWpk
         dEzN7qzea1s803PO4pHRFGpAAHOqAUuXm2dkdidgQKoNE5gcY84UI7eud4kRGkGnZPRH
         AkSUhWgjE54UKNIWE45FSKI3Nhmebo+mE2pdtFgXx7LjXGl25f9pwykOp3sbpoCSvLY5
         C/wdFnXSvD2e6jWeAV3V2vrbWA0WIydcJ5qrWzQQcrMuH1G85smPzs+BVrmKvMPz3j6L
         siG0vqEDrpE4iBDRm9s+H7gbJqkKbT6Wfh/D3N7SvOjA7GjJaWzs7twQki/XzNdj+yn4
         k0NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916489; x=1797521289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iE1a4tEgX7Oj/oJNxY4BqoXWhFO6lWhOyxTPlE0Bt2Q=;
        b=jN4dyamOoScsde+248+BTGiTr5A87hbnQuxBMTFh3DBOjSKlbTw/Q88BQwMPrMyDoT
         aSBMCyvFeIghh7FBBaESNAhPh8ou5eAPE/OQowCld2eJP4uEyMP95j8nVQARbkb/b7/W
         TGVO7rslM6AS+pu46EF0mLpvdqhRUGU+q0C3ySqVXz0XJ3leEV1ufYE9jvYjYyFAXGes
         CC18bh8eN2zbKsrEgZhJLE5Gk8LEiwEvo5YB0rXBithtDEeRzyO91z9ZHQ+rX0ZPN+vG
         osdFaVWULN6xc4/Sq0I7/L8dgSsmlPixsw9t6HeDNrXBEeDToZHJfD1G/0oyjhUOMF8v
         6luA==
X-Forwarded-Encrypted: i=1; AL+hErHuvXtD/meA92W1cGFZQpgexOTu18LNfwCCW3xZETKD5n241fNhMO8GBOsGNFvLUA5SWQNVaq+ZZjJx27A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrpTekTIaaT/kCKPpS/jo8h4CI3vQHHoZV2tbMRHXI8HRPoAAt
	vywKxbkds3cPKonNJVyDuSEpnM8JPFoFuBkwq49NdU+dNSk42xtAnSS9
X-Gm-Gg: AZFdTZcJnGBlJN0RhkHTKw6NEwkcpOBZmKCkjGtB118kuhu3JM/o0Jw3O3f8HxJQgZN
	IfxBd5XN0klplawW1MmvDlEsBwcS1V1tkL95F23eHdk6gkj7piemxZf9dgqGXJeQe5LtrxXuAt7
	uo7zPt/J8cn961z9DquNfq2wDwTTGUUmNlpsse9ML5b9Dfsfca58tgcLNFdPLs7yilKQ6C2gasX
	Y5f2Lxo1sZbDM6teypTc9KgfyEK9SgBSHK0KGY9zjcbudafhIuTVQbHxX4m0lpkeSMh0ExU0wNB
	4U49WnjRI3K0unG9i68jJhjr0ZKyFflcJUI9CK6PQulsezqH0UZJhT7+bydr8akp5ZeQ5qf580y
	q+ePGXm+PzN92ic95zUsY34QrD9elurFLaHqsEhRDoxyNAW/7bR2KDUcquKe5CeBk130yiIGfX4
	D+Nv/8NcXZ+BLJ9txP7Yn3s651j4mvbzxxPlr5voOrP9nvaQjPjzan0Vh/4ZGpgtso7IwE8b6Fc
	bPufBxSlnJJA09XNf2ApX/rg4SEOzsgZnldHuMDRPiIGWPDjINw43bW3PjxyWso7MQvAlFWJac8
	07o9Yj5X8sdCvBEt+UJEG6U=
X-Received: by 2002:a17:903:4410:b0:2e9:5714:6079 with SMTP id d9443c01a7336-2f42c43a86bmr71624265ad.31.1796916488609;
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:08 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 4/9] dt-bindings: arm: add Phytium PE2204 platforms
Date: Thu, 10 Dec 2026 23:27:26 +0800
Message-ID: <20261210152731.95070-5-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/arm/phytium.yaml      | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/phytium.yaml

diff --git a/Documentation/devicetree/bindings/arm/phytium.yaml b/Documentation/devicetree/bindings/arm/phytium.yaml
new file mode 100644
index 0000000000000..a66b9b52c5c30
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

