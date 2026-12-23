Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011277;
	b=HQtBqfqOr7E7HtMtcUQcAnEcUJh2/ok2k2Nsye8I3m6Vdi4btsBGkhDIp8VZps5vc611
	 4HhIX4jwC5JZDpfdwhkRGBpcG7TDIAtrwb/7bESzhhBmxrDGrAIk+ddb0gQp+sk6UK74R
	 bBQNvKa2WPR+W06Zsj87ObUls2YxaY8eMKC2Khk6lljH9fht03qNzF7H3sm0lofR3Qakb
	 vxtUmN+RK7MAUsx0QAGA4ju5KzymGAa4qW6/DZeibATOpjCTQKMYa86tavgHBiq0FN5zn
	 Doo8UZQy0vAlMI1QBAR1XeqHDYOjTwzmSOgw9oKcsKDpNkzDw39ONKxAzn7VBCCkQcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
	b=x9F/mdD+TElk58dDUhlNfPffePvZgr5oEaltJn6GXZkVvpVOO3Nm9C5UJWf6yyoq1TNz
	 ZFV8rIuG+LciIEUFyTyn+LSkJO66qziQio6zI6b6gkY+t/EF+NDA8rq3VgeoO/tuqdV15
	 4F+zbjd9qgwakTYZBVfvxeKQuan36zCt6Lpd9PJEmfnq0yzgtDBeMZAhcDWhFZrJ20OTM
	 bEvuUcxiX/Ti5qb8NHh0CiI5RPJ+L/jkENnQ3sylUbvMdCk05/rnhW7x+RSN9wqCZwTSZ
	 41RheqINbtt3mkr+NwB4q6uUhtynhBrIg8/5ddX4Al99kOgfgIRwpdH8tNT4DT3rAkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYheuPpu;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282E0606A686
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282E0606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fYheuPpu
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso1097277b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798011276; x=1798616076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=fYheuPpuxQCEoBYl3qSJv0Kj7uif84BaaHc3hM64rij/J5nxtVZhCP2rqHLhxjQqEc
         ROl4g00Cvkyjsc3vSBoIU5RPZk/n7YULFXYieqakT8q6bo5SJDNGp/6m3ynsz3cAOXn9
         1XZWdF7ie2Cv4ElFNy+uBLHmdKXiV+Hn1wp9jb1SRb10IotqYnNGMR/cCkIXIDz1wmWs
         Q+H2InYSlmSIDucA3JIL532Sr8+eviaDMLLCunJe1paYZ9zf8pebbzkF7TxMAI6JVp/2
         z4H51SbB6xm9E/lotgVmNw6f4Mt2XJRNQv8rzAnr5t1HWrs42Wrpa4DWU05L+QrhAeKN
         nNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011276; x=1798616076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pLOVKR2N2eSMhBt8tKuyHFEx28MDBwxnludwwPaJPTM=;
        b=MHztmRNqQ9W/JspQjp2ws+hbo0Q6zoFxUncKINJuxqATi3b0fPQen+oP0EzzG+w5h5
         Ou8biZwtB3XAjT6rQiNBPNhmCyArwoGh57ss3cXNv+Im8+P4t4zrmwLOV0a+qSaHeHP2
         H7QIfhuv3DjYCdeSi7Ol+lPqvKgEPFDWdxJBRKTYrQUNscRtccM06tPL+kgynBSxGI3e
         fNNvOB+vjeGzWrQG0fwQw1pHP0TIM9qFBVJu9UaS5/Cder9WBAxPARlCknY0KcchqG6r
         H3SPnCoT6pnexawps0NbImB+cLIHa1SdxYknesWfNQSlijLTuaNrnEjdYD2mH+zgcIw2
         c5Jg==
X-Forwarded-Encrypted: i=1; AL+hErHFwviR2gR2cth2JqUxB3O1x4i9FgFRYHUMAAObGBjD1GodmrbOQG+1MXaiKhJbAQnB7S/rI6vLkGcDdU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxXq+LLmJK5g5jn/n8nlW1w4qXgPs5NgeAfevfoCJugMuAABuP
	Kw084RNKX3jdKQoy9XXK9gQNxS6mdCbadw6vLwJwsV5pYI3NaU+OmJBm
X-Gm-Gg: AZFdTZfRt/BbhR5rXCMlGK8+l2S9RfzhRpirqFHGXNIw4EXeokYo1dJaaahlkSj6OuE
	hrmPsA1A7om9H/lkMH+rKStYQqVh+498OW/i5yM1G8XLGYEwDqOKhTBOU/1SCXUpEVh+VTXLhc1
	SUe+VfFKWUNXAsCirNHToqUf80iO5LekxWoed//GXRMO9O+gIV/vVYqT1GAA48pwFFzhapnMBV2
	zt8m0/Gjay2TGYbCVDOQa/kX7TndPZ3yFJSlG5yM246cTAR/xj6W1CYxFYPjOLeYUTElHBgp+I6
	K1Pohsc6qqMrJ6lSWPJApkgwe/MhWFPIRRiuNSv2StwXqlQj55kseQ6ESI4SI6+7V956GKg2pur
	X8ugHsQ5+G0v02zeCpPWJKtfq7MYFtVUVYJos7EYmw1YfgIZYEzpHu5LoSNkNN+jgQi3kZPudeD
	tOJlT0lF4eRm+d7SF7Kmm1u/iFBRfxXJ5K0z3siaHms8uigf3227O/eiFXoEHqOVmD6giPJO1sy
	bU6GyR43dKt4V/pWyW8yiNoIOJDtqmLjdm6jyEeFL+IldbjgttgOujTbt83H0pyUC8nEfaBegDU
	EEdBbaJEbEBDzqqTtVTpWd08FA5QDkFyIqV4JP22GpA1Xycos5M8uY5LwF8TBVFmvKukqlIPns2
	6GRW1lwUXy8mWGVLD2VugrL8oImfyiUHqVZKj8RTWIHbBao+uDYrXCIcQ0A==
X-Received: by 2002:a05:6a00:1882:b0:8f2:3854:ccd7 with SMTP id d2e1a72fcca58-8f274dc0437mr4223632b3a.54.1798011276336;
        Tue, 22 Dec 2026 23:34:36 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm10174763b3a.9.2026.12.22.23.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:34:35 -0800 (PST)
From: Shan-Chun Hung <shanchun1218@gmail.com>
To: ychuang3@nuvoton.com,
	schung@nuvoton.com,
	vkoul@kernel.org,
	Frank.Li@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	kees@kernel.org,
	gustavoars@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Markus.Elfring@web.de
Cc: Shan-Chun Hung <shanchun1218@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Frank Li <Frank.Li@nxp.com>
Subject: [PATCH v7 1/2] dt-bindings: dma: nuvoton,ma35d1-pdma: Document MA35D1 PDMA controller
Date: Wed, 23 Dec 2026 15:34:26 +0800
Message-Id: <20261223073427.4053504-2-shanchun1218@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223073427.4053504-1-shanchun1218@gmail.com>
References: <20261223073427.4053504-1-shanchun1218@gmail.com>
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

Add binding for Nuvoton MA35D1 PDMA controller.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Shan-Chun Hung <shanchun1218@gmail.com>
---
 .../bindings/dma/nuvoton,ma35d1-pdma.yaml     | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml

diff --git a/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
new file mode 100644
index 000000000000..eff843a0dea4
--- /dev/null
+++ b/Documentation/devicetree/bindings/dma/nuvoton,ma35d1-pdma.yaml
@@ -0,0 +1,71 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/dma/nuvoton,ma35d1-pdma.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Nuvoton MA35D1 PDMA controller
+
+description:
+  The MA35D1 SoC has four Peripheral DMA (PDMA) controllers. Each controller
+  has 10 channels and performs memory-to-memory, memory-to-peripheral and
+  peripheral-to-memory transfers.
+
+maintainers:
+  - Shan-Chun Hung <shanchun1218@gmail.com>
+
+allOf:
+  - $ref: dma-controller.yaml#
+
+properties:
+  compatible:
+    const: nuvoton,ma35d1-pdma
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  resets:
+    maxItems: 1
+
+  "#dma-cells":
+    const: 2
+    description:
+      The first cell is the PDMA channel number. The second cell is the
+      peripheral request source number, as listed in the reference manual.
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#dma-cells"
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/clock/nuvoton,ma35d1-clk.h>
+    #include <dt-bindings/reset/nuvoton,ma35d1-reset.h>
+
+    soc {
+        #address-cells = <2>;
+        #size-cells = <2>;
+
+        dma-controller@40080000 {
+            compatible = "nuvoton,ma35d1-pdma";
+            reg = <0x0 0x40080000 0x0 0x2000>;
+            clocks = <&clk PDMA0_GATE>;
+            interrupts = <GIC_SPI 18 IRQ_TYPE_LEVEL_HIGH>;
+            resets = <&sys MA35D1_RESET_PDMA0>;
+            #dma-cells = <2>;
+        };
+    };
+
+...
-- 
2.25.1

