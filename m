Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288746;
	b=wcAcAJXaEqzyC+Mb/YqwtN5A5KB0mxstQQD6ppcDaFxmTcQt0hyxstGG7/dxuecdt9Yx
	 TjmddzsOFxRC0xAwwPKvqXBwhLX5PRRblkx0Rm5tAlSHeqLhiPL+grRJBb5d4O4MWHTJ3
	 IZP8sNqy8BPCFS54xsXLee4MysWSjzzxSO5YzOejff/15lMdpr3rB1CarY4J5zk/kizj7
	 alXNE9KdYQkXZ+BsYc75RDltdljV0t2RCxtVdKukyYcuqsllqcOMQO6Hzydjeh/h51+8F
	 8aESnsXRcnyMd1S2gTTQdEXI475thxZbATLVcjwiVIaMuNMznszkWhmc+50Ptk7ZsSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
	b=sviOkEqNdQiRm9O31/xvSwqFbf1PuXd+aXJhbK6u3mLcxyjzse0b5dz9f/gDpM/ubSVu
	 c3DZEAu4Z6gxU8TaTX0iiYPx1b2fuust3iCebsLxczpK6/TczZqDOaXcspgBjlA/IK1Af
	 +pRr0JpVdDnE60VtlRg6VjQ1kUZ7D6evlf0mtqOYBbOyyCiGJYH2B1zDwrbhSFJPnt456
	 fRJsI+q6NyV3Kgu8057tWJ9wNQqQVl1mRNS+IoKQO2JJzGaHWgmPH1SEdmQKyLVECQe1s
	 tUiuW2dCzqrfZ2zhP/XgwCxd+GZbVCph3NlZMRK6Y9up1MBdAxJnKbMewnOCm/gMZ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h32gifU5;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52BD8606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:39:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52BD8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h32gifU5
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2236452c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798288745; x=1798893545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
        b=h32gifU5n9M6j1AyQQqLZq6c+u9XFzwuvxEjV93MUYb/Ge0SmZ6v/QGfVAq7Eaq1st
         2e0kMsyKgqpzlkWsfAibiDXNEEXaEYInHxMVCfyBmVUEXqr+ViTPTAtGd5y2R4lI1iG3
         +wpW15PLhVysO+HfZzVpfj54SW5/rkOm/LLGHztPU3SXYl90GAFiyw9QPLBdGOYOlhVd
         kOq/gQ0zOLUiXUEmEXBeFw6Kf97bLNoPOr17bRHAsJ8oXiG5VnrcbTMcYbGyooPpqSQR
         +hpmDDRW8pDdxOPADcp7oq/FTR0ltsn6snlym7gGG5DItjQcU1CBp0857wnrSdnWUpWX
         /JDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798288745; x=1798893545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7BySNGK/kvQYZlfEoHRO1Tmt9NzIpATdtbuaQXJngY=;
        b=z6cmhxibAP85+nLhhrjxxDK9g7DluR2K0Up8+RL7P/voQ69Hk8JKGIDqyuJ4TNuVxR
         omt2qED0efzhWRkt2dUuwoT9ab4L5ZjXB7NiZlBD6BG1kh5cjxanFRNDhQirPiq7u+Xt
         3unQ+pztrBj1V2s5VT01X2sodmqW5YV80RPAyH5MUZFRzYslUBaL0jOhkJ429N3dokMM
         Np9jMSuyuapNQAve02X9gzNBtpXT4ddSF1RjifOTVYdJPrRzFwMsgOLDR9Sb/H9ONSwA
         UHccYS5A3aslGXyoKajZnRA3rE69Q+PdEKkI7gAV711Cr3bmdYTQfMbIWrWUDdKcoJUb
         M+hA==
X-Forwarded-Encrypted: i=1; AL+hErEaYg318ck8DAz/LfdCmiG50d0VS5DX08Iz0pDcyQpK+QgynzALr98TS0sICKf45ZJVoElGnEQ1hhr+X+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQkXj+6DB2RxNc8ideCrDL2jvVmsia89ZN8bwugdm9c2OGVAjd
	MmZE8u2TPMFsxRcH4RjD6lYK8rOY55Ex54T3WNbN/JxwKoKezU2TZboi
X-Gm-Gg: AZFdTZcAZdeFw+0+Sv3aN9byIpjW7TjCAEY4IGaGayHWZS6rBXKQzmtlWgCL1cHEPkr
	N40r+p78BbwkLQ2la1OLPE8P7kY7Ot+yyRhRmdD8t5LAp/3SKsJVn3ubFx2xmd7dsVPaQ86SKPn
	wNwnxnlJywsy0M61GuNgJr3pFuXKm9+JB3YDvehI58tR0fGRVIXtXHQYSgc37m8Ci/xR+O9UeJ+
	YF/8f70EglXu/pRjPglVh4hUPNQ156ZPIzsuug0iMCvuePYe97UsPXeGybyJBhkT44HpiPn4eHY
	PdJHb2w5yUiKX6tcgBKCAl+Be2Kya6crCh4kWN0j97wwDxKnNW/AG8DmgvR6LisiXhWLEG0VV/s
	fycQ35MPT5Io/KUPFMZU9srWfItey+2mdDYLVcGEoh4LypHcWtqoB4IyfHwfngAkZ3bX1619fZH
	Ylhm1wwomWI1LEUySBRcE00044lAuZyphAdeu30bRy1XXLTTpXuDtuNCxV9SkFX/4gdAVkPMbCF
	I5Bp+EGUpv3gkk6uUf8AhdYeHPj/SF0VwLJYuBFiT++f/LP2jXG65WI3eHzCjLgtC4MAd12I8YN
	vJ2IOHZ5S2QRMOpK0NikrMYkYknJ5S49FkBAYVyr5qz35IUuq09/Hbv8LXfoab2g6PO0v9H+nIb
	ZAv/F5wl23xBT8bWpDxicSFJuZDSrPaN43DGLuKJPlJtdD1jSEbCJhDhhlNQCL1Qpd2tuMw30DP
	u0Fo8hviXO/BbE3qjD54Tkw/I=
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id a92af1059eb24-1c9b6b6c44dmr11895013c88.16.1798288745106;
        Sat, 26 Dec 2026 04:39:05 -0800 (PST)
Received: from localhost.localdomain ([118.69.116.162])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm76772181c88.11.2026.12.26.04.39.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 04:39:04 -0800 (PST)
From: Adrian Nguyen <thenguyen1024@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	Adrian Nguyen <thenguyen1024@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 1/2] dt-bindings: power: supply: Add Qualcomm SMB1351 charger
Date: Sat, 26 Dec 2026 19:38:25 +0700
Message-ID: <20261226123826.63923-2-thenguyen1024@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226123826.63923-1-thenguyen1024@gmail.com>
References: <20261226123826.63923-1-thenguyen1024@gmail.com>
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

The Qualcomm SMB1351 is a switch-mode battery charger with an I2C
interface. Some phones use it as a parallel charger next to the charger
in their PMIC: both take power from the same USB input and charge the
same battery. On the Vsmart Active 1 (SDM660, PM660) the SMB1351 is
powered from that input alone, so it does not respond on I2C while the
input is absent.

The SMB1350 has the same programming interface, and the two can be told
apart by their version register, so the SMB1350 gets its own compatible
with qcom,smb1351 as the fallback. The version register of the chip on
the Vsmart Active 1 identifies it as an SMB1350.

Document the chip with the battery it charges and its STAT output,
which it can drive as an interrupt line. On a parallel charger,
power-supplies refers to the PMIC charger whose USB input also powers
the SMB1351. The SMB1351 can also be the only charger of a board, with
no PMIC charger to refer to, so that property is optional.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Adrian Nguyen <thenguyen1024@gmail.com>
---

Notes:
    Changes in v4:
    - None.

    Changes in v3:
    - Drop the Assisted-by tag: since commit 1e035297ffda ("docs: remove
      Assisted-by references") the cover letter carries that information.

 .../bindings/power/supply/qcom,smb1351.yaml   | 69 +++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml

diff --git a/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml b/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
new file mode 100644
index 000000000000..468899c15fa2
--- /dev/null
+++ b/Documentation/devicetree/bindings/power/supply/qcom,smb1351.yaml
@@ -0,0 +1,69 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/power/supply/qcom,smb1351.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SMB1351 battery charger
+
+maintainers:
+  - Adrian Nguyen <thenguyen1024@gmail.com>
+
+description:
+  The Qualcomm SMB1351 is a switch-mode single-cell battery charger with an
+  I2C interface. Some boards use it as a parallel charger next to the
+  charger in a PMIC, taking power from the same USB input and charging the
+  same battery. On some of them it is powered from that input only, so it
+  does not respond on I2C and loses its configuration while the input is
+  absent. The SMB1350 has the same programming interface, and the two can be
+  told apart by their version register.
+
+allOf:
+  - $ref: power-supply.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,smb1351
+      - items:
+          - const: qcom,smb1350
+          - const: qcom,smb1351
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    description:
+      The STAT output, which the chip can drive as an interrupt line.
+    maxItems: 1
+
+  power-supplies:
+    description:
+      The PMIC charger whose USB input (VBUS) also powers this charger, on
+      boards that use it as a parallel charger.
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - monitored-battery
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/irq.h>
+
+    i2c {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        charger@1d {
+            compatible = "qcom,smb1350", "qcom,smb1351";
+            reg = <0x1d>;
+            interrupts = <61 IRQ_TYPE_LEVEL_LOW>;
+
+            monitored-battery = <&battery>;
+            power-supplies = <&pm660_charger>;
+        };
+    };
-- 
2.43.0

