Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955842;
	b=kEr1Ae1mNtrw8Cfd+6y+nTeF/NFU3LWMqouaUriZsxLVyLSlKGeFFWV31C/xH/bEJfoL
	 RRx0QKEURxALl+f6ZntMEQoO6hweLJk44DWWA2pCP6ji7WC9wyqGC+d7HP4VG0vzb6Jse
	 aSD3rreayjjwcev/LrWm5RMzyb73lZj4dTU8K9cPO6A5jjrfBengl9wbfuKJ+7kbIld+x
	 /SqSc4RrxjsjS5scGKcbDUJ8JmG5DudK4Tm8aWOuMze4QXQBRyq6nUxcUIq4ywJrmiv9+
	 Mn2sP5xeSxfxjcApif59TfWt2F8za9jkFpZ6cQORkt4Ov0QRHtm1FppULN28msOyIZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
	b=intwXzPbXaiOyJSTFYiLd7fDuTHZrcqWyUk7otZH00g+e61gsIW0aR9RTOL9LBatWYFF
	 +isCtbHFtqrKYzJ9Fj5Oa7Bj5ZVZcZrVhpfPi4N/cdKY5Go1lvAHQ2BKZx2ojXk1E01A9
	 AaL6Dj/qur/TMTAAN8wWKkIXhJnRefmCU528wZRCohER2YsR0FVmGL83VDaA+1FbWW+tq
	 IsQiaV02V2VZqQ+9Q2LRwCV+HCKLqr5FuJ8Vl7JOE3Xpn1ZFSCgUwc2RV6NVeVuQKuQbw
	 aYVE/0TvQLfg5Ot/3x2IWVl48egsW/i3cRnzCjpA/TFd57N5Bxpzry0gKrBYW5n+6Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Waqe8xge;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E36606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E36606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Waqe8xge
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5adf7eacdso1290951c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955841; x=1797560641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=Waqe8xgeEnRCcTV+qmCYfVJEB9jCTQDVFY7uxaIsrgGbqcp/VtG/NiWL5AZtYZqtSX
         LHn5RmXPyOZBDuJKRW0WwYJur16Vrnx01nW2QoaLzMgYkmwMFpKtrrhUCwCKA8DcPP8I
         xD179bOXq87f4XcCCTR3vzbDwy2QoMkZsgCsWOdsz/iTgqshJJlDnODZaGOP5LzI6bUF
         3EygVXFPV0J4wOOF002Hl7fU4PkSgjkZd3aXqpKp7XUBH97NM56IGoLBatGR1CIMGSi3
         Vo2kmqOEUw6aBi0VrdgRuadMOkeqfQhJs6eMRIxYnW8KrkYg4gogRoASsV1IUxnmAA5b
         wTSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955841; x=1797560641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5ExnJt0qck3DRDUPFaDvu8b7KIWwdeeXU4WMSYgy3E=;
        b=bhfl4AwtqSRzm2pznnSCVJhP7omT6YQQS8r79YBzw9C+4Bgcbp/aJDoNjpZHtKIWkz
         k93VBRcVa9OvlLl6rA7uxt/YgM2lKfct45rD012iVzlrmyX3ALw0w5g8lncjxInf9kYB
         tkt+MZjDOr8W8pAXWtNpXVMNZyAZYy+QslV1WbdKZ9bU+hWvUjkDIOfK68Wj2qCgkpS1
         m+fDNx9HTmLBfOZPKA9IUEQzB/2Iy43EaDCsBMNdGN6WdHB2qAxp84BtM/CbBolQfMIc
         JL3gicyJMM690XEjt60gp2RmzV2zdR7BjDHqSQpAIdNeNFanK280Fk1+MuRMze/uWI88
         +8jw==
X-Forwarded-Encrypted: i=1; AL+hErFI6rmddXIloOL/+rMbKY5Fc5QMCMKV8q7iblUyexxrmawnjPkb6OsNrEAOSLTEz75TAv8nWQQDZvHAT/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B9Gc3jUhWouU+8dpg7cbMb6k4oomlRDJkcT122m9N3xCg539C
	3MojfVckmyHanEvD5F6BJbUg1NZo3poTgbMxW2/ch/Z+c+/jBji3sZFJ
X-Gm-Gg: AZFdTZegcszavjYesi9uaocx8mWXKGKiL+syOgPHXGnZLiiDd00qsR+y8gakD3zJkyQ
	GRrtgUZl2r2tgnjGyJLEsKv+4+w1Zs21KHNsamvjhgXRJsTak8p0/Z2alxTR9MdbHq6xSjmQz4s
	sduPKTwSLFGFTaDYiiNPzYHa+E0L7o8+pUW5wPltPVqLE8qX5GegQnLhSYeCMxkCsxlwXs7Vt1z
	o7WG8agM01mdGC8V5/MKiudedw8wcjNU1fRVLgYJSYYzeG1Klqz2KtXGoLmoZzBb/9iZMIr4BXl
	QaS5F1qMgej+IT3w+vEYs7b07xu4pG6I4Nwk/N0vwyWg9jmAFJviMegSnFYageJ3c5aNjo3CpTe
	e7uq+xJd/871YQQ0xsHx0Rmiu3hq+UTELBM0mjwHNTKfh6Bzgou+3UPUmondWZeAwU/wsIeLLMG
	N504Sug8di0YNj0YCvljm22B8EX+VYznO4wB2UVSDjJ2OZr6Zf5kzmfqkKE+Vo5Ytr2T5sTcGc0
	42kmAjHV7fkPICXkh6ByRMfvPToNvKtJHuKYn1YFD1KUIlYUhZ2uEPfmalU5i2iG/Cqbttkx4Yv
	518zyFHrfQdFS3Z1Ntni76kTBpBY4RNkx1Hk/PJRl8rDVQc=
X-Received: by 2002:a05:701b:4248:20b0:1b5:d768:4ca4 with SMTP id a92af1059eb24-1b614dae8c8mr1305211c88.24.1796955841399;
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618bef356sm655142c88.4.2026.12.10.18.23.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:24:01 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: andrew@codeconstruct.com.au,
	neal_liu@aspeedtech.com,
	srini@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: joel@jms.id.au,
	ryan_chen@aspeedtech.com,
	billy_tsai@aspeedtech.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com
Subject: [PATCH v5 1/2] dt-bindings: arm: aspeed: sbc: Describe OTP NVMEM provider
Date: Fri, 11 Dec 2026 07:52:26 +0530
Message-ID: <20261211022228.124778-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
References: <20261211022228.124778-1-prasanth.padarthi10@gmail.com>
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

The AST2600 secure boot controller also provides access to its OTP data
region. Reference the NVMEM provider schema and use unevaluatedProperties
so common NVMEM properties are accepted while unknown properties remain
rejected. Cell offsets address OTP data rather than controller registers.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
Validation: dt-doc-validate and the selected dt_binding_check target passed.
The binding target used dtschema 2026.4 with a local diagnostic lookup fix
for trailing # in schema IDs. No validation rules were disabled. Two
unrelated TI type diagnostics remain; no SBC diagnostics were emitted.
The valid example passed, and an unknown-property negative control failed
as expected.

 .../devicetree/bindings/arm/aspeed/aspeed,sbc.yaml     | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
index b8c5cac..d8e19c2 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed,sbc.yaml
@@ -13,7 +13,12 @@ maintainers:
 
 description: |
   The ASPEED SoCs have a register bank for interacting with the secure boot
-  controller.
+  controller. The controller also provides access to the OTP data region
+  through NVMEM. NVMEM cell offsets are byte offsets within the OTP data
+  region, not offsets within the controller register bank.
+
+allOf:
+  - $ref: /schemas/nvmem/nvmem.yaml#
 
 properties:
   compatible:
@@ -27,11 +32,12 @@ required:
   - compatible
   - reg
 
-additionalProperties: false
+unevaluatedProperties: false
 
 examples:
   - |
     sbc: secure-boot-controller@1e6f2000 {
             compatible = "aspeed,ast2600-sbc";
             reg = <0x1e6f2000 0x1000>;
+            read-only;
     };
-- 
2.47.3

