Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581489;
	b=xmKFYBbjh5KtWoWh0A5bJPjIvrxEm2tGgW4JWNxNdNnVklGqmVClP0kyYleU5JoRgc6j
	 p136MfE/pMfiTOGe9wv213S6A9Uyj8iV2XqyYJKT0eFLpUP/xwMTZPbqhbv+S9Wpvnhy0
	 fLDnSVsOj8+GHfQioSPX/URsXp/4BzPPUb4K189wLJ2WhloepzdQR3J6j+tQB1/XWPr9a
	 ZRvFoK/hOBAn3BAv2qGnu/Jv+bQQRPIzdZQx1VltV64z+7qglOxKsyMdp1Dug9k+mlUBz
	 tg/E7lPBKyWgwc8Ub7CFWQUH7r5PEpY4LnUPmbBHkRNimM4YOc1T0b4iZ0p/pumYzZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
	b=im6AkcBs95ZTMw9rkjgNg9i0JQvB5imy5gKDDgggLk7FkDNRrOcOdqICBkg6r5M+z3rc
	 rR8t7a3fKX7NitinUK9+projkkYCodebU/SLZ02D7BUPWh8SrMyss2aTZbx60wQKwIgSG
	 ZJ6FCjhF5CDxP+ymGG6WPNx+rIqMIW3wAmFCSkwDW+nE3tSGz4QEJqO6RNgV0sUoyQHG0
	 xr98Q4jFK9hItqK0gJ3iZdlB0CJnYNkfkG0i5aLyRyqAbU7OkXk1/+S61QS1h8qksvRw5
	 Obw7ivFuALymzCpj/fvtFErZ1YxUq+wcV7mWK1D/nfZam/031dNKoqA4GafmkCof0vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hv7leF/8";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7EDE606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7EDE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hv7leF/8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so3905634eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796581488; x=1797186288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=hv7leF/8b3gR5/1PXIWl4VG88/P/OEUjSt5i9vpmJhiBqBYCOeW+60ESnYTqxO9tJY
         Q4ipSnFkRqZOKkMao0aZg6ri1b1Wv+zGVcc82iGGJ/ROqOEgJ3YR37jr/B4ZENIbJmJi
         MxHrCqJRtBTECub3ckBmcJG2ucH3b+0TXJ4Ab9ZwVidIyWM4Ht7Bv4pC4LMZEeG4bgWB
         vXsfVtNMYWcYrqiVyLO/GLcV6hgyG4lI79iwIgOu6fUGH/pRhta+CyqTTGARY6c5ai00
         BNdBIDiygpouGl42pS4dFk7D0Zd9pMP6uQzFvtkhhQPos/i1mZb3ZLl2Xu+LHBEppyM0
         kmvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581488; x=1797186288;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w1773JaZdHJ9uuJnzZg0ltVolqmQhLrUS7CzPBPvHs0=;
        b=sgDLIn9hOHQTxnHzrgpLhbN/jcuhPhcxnHgoHPTXWBl7vFf0Vc+KifMr+0qG0BGbPo
         5Mt4rQBJ1BUz7bHy8wYwCubmwKdos27jCMKt54SuBywqc1XjkxIUFMQmV8UdirVK5tZJ
         AEPDrPRRZtJBJlLMBv1SwTQIQY46b0Ejaq+38OdtgeMh8pJdCE8BVDzQWQiVVIOWHoF7
         NdPNcAuoibcUKjzha/q3DtqfXyvhkzH4FdSRTuldald38wzm6v+qQqIKvNNKv/KK7ct0
         AtlgxMxI7VWEd146JWVS5Ymrp9T3PiPHYQu9ncRb5sGc8TO23sy9Nj3UzKym5uAb/ITN
         +Fow==
X-Forwarded-Encrypted: i=1; AL+hErGwaaMEyRSfLt4Bqs0U9HC0XguUo1T9hH8yXOYBpOmrnHGZhQm3VK8HMeFHIUH3ahZVhDdoTAupSd+d0+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEcCwfFX/e3EOkuWkKOX2EltPyl7zKvBQ+wd9GnbzBFA9dLNvT
	8VLh1tRlkyNFHk1R2SlmiDMv/3x+vDsszQgRk7x2SGgtLdwIFcYYyOmR
X-Gm-Gg: AZFdTZf4djMlbqZa4JN1/DavrsyOL1ady97s8y8ctLsmzIQlUwvTZPpic8364cS7xiC
	NQVwsJ8m5YOveC1h8hRdWc2MX2tiDt7YBKseNopaD37ltigczfJQmFZilhQm5Qr2t993gpzNQGi
	NTUmAWl51Cr82xmZjk+EjwqwDUfHfHLDDZSzXih5utJOrtNgTW70+4JXJyL2xUwCeXDXPr5O9CZ
	aY+VAGr9aAnsu4G//8Bcp1CYolmHPElgY9uc1+la199/fq6RSRk7aTl5Yg++UQNZ7qHXPgysrls
	ZDmE4+8NpAWKb40TGhMRAx61OVw1sGPUJSwVgaAT96k6PDOJ+LTfQy1OMfPU7EKPbSnAWOn+e1/
	+LcyU8tHKEgGb9sLtFb90fymJZgiLJT+GD3Nwclo8JR4qHrc6XDpyDUNWcfwSFsiZFQyea+k15t
	sKdoYxWk8qz53dxN10pZeSOFtsmwaq71FHCdIfjTaLDHmC1nh++KLdHUEbBWL7hcBtbWaGGL0TV
	HsojsbGl/YxaTVACYNp73jIFKR4RBLmkzzN5VXBNoAZv0xc/kVgWs17LIDHjbsepGMLgY8B2Q8G
	DAq9xTDs51qeWb+XZBq8Fv8MxuP1vqNSLr/W9WQdEhV3fpk=
X-Received: by 2002:a05:7300:2a93:b0:389:9662:df38 with SMTP id 5a478bee46e88-3899662dfd1mr1663305eec.5.1796581488043;
        Sun, 06 Dec 2026 10:24:48 -0800 (PST)
Received: from debian.prasanth ([103.175.135.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm33301315eec.12.2026.12.06.10.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:24:47 -0800 (PST)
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
Subject: [RFC PATCH v1 5/6] selftests: firmware: Add AST2600 SSP counter test image
Date: Sun,  6 Dec 2026 23:53:03 +0530
Message-ID: <20261206182304.105150-6-prasanth.padarthi10@gmail.com>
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

Provide a minimal Cortex-M3 ELF source for the B650D4U SSP bring-up
test. Use the same vector, stack and observation addresses as the
driver validator.

Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 .../selftests/firmware/ast2600-ssp/counter.S  | 40 +++++++++++++++++++
 .../firmware/ast2600-ssp/counter.lds.S        | 18 +++++++++
 2 files changed, 58 insertions(+)
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.S
 create mode 100644 tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S

diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
new file mode 100644
index 000000000000..32f2fa8cbdd0
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.S
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+#ifndef SSP_RUN_ID
+#define SSP_RUN_ID 1
+#endif
+
+.syntax unified
+.cpu cortex-m3
+.thumb
+
+.section .vectors, "a", %progbits
+.word AST2600_SSP_STACK_TOP
+.word reset_handler
+.rept 14
+.word default_handler
+.endr
+
+.section .text, "ax", %progbits
+.global reset_handler
+.thumb_func
+reset_handler:
+	ldr	r0, =AST2600_SSP_COUNTER
+	movs	r1, #0
+	str	r1, [r0]
+	dmb	sy
+	ldr	r2, =AST2600_SSP_RUN_ID
+	ldr	r3, =SSP_RUN_ID
+	str	r3, [r2]
+	dmb	sy
+1:
+	adds	r1, #1
+	str	r1, [r0]
+	b	1b
+
+.thumb_func
+default_handler:
+	b	default_handler
+
+.ltorg
diff --git a/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
new file mode 100644
index 000000000000..d6ecc6ccdfbb
--- /dev/null
+++ b/tools/testing/selftests/firmware/ast2600-ssp/counter.lds.S
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#include "aspeed_ast2600_ssp_layout.h"
+
+ENTRY(reset_handler)
+
+PHDRS
+{
+	image PT_LOAD FLAGS(5);
+}
+
+SECTIONS
+{
+	.vectors AST2600_SSP_VECTOR_BASE : { KEEP(*(.vectors)) } :image
+	.text : { *(.text) } :image
+
+	ASSERT(SIZEOF(.vectors) == 64, "invalid Cortex-M3 vector table")
+	ASSERT(. <= AST2600_SSP_STACK_BASE, "image overlaps the SSP stack")
+}
-- 
2.47.3

