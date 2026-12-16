Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429777;
	b=zNfzOZQLicaGFJYiZ8JUbMM2u+JFIq92M9i90hAMQbqFTWH0jGa8zhfc/ZjWXHf+slVP
	 JXpw/Dt9mbqnFftyTpwi9LylBuuZGQRCbja8IfmYiaQ0QTn1wuBxUA+uJ4beXLBBlD3g0
	 vYovT59dQQt4e+4RO0zLpfTOWQPYFtULlDVcmDRFWQSMiE0k4dt+FfPffuudC5/hV2qEF
	 UNObFVONW8BXRjTdUDG2IGzbUPpxkxpzNIFX9G7qRu3J0nSXPHa2Sim+znKMuyMYO0KML
	 IHSsNb49UmBBObV1hLl2UQ98quhbv58VDhw8X2znvOEsrHviQ3Vfwgy+5NKgLyXVm4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429777;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=pT5U5Nd93344Sgi0tpKxslFPGljui1CD6MjhaB6S2YY=;
	b=gWL/1uOyz4o+kZ/EToKPo5Lz/z3QOACt0exU08pRIMXxMu/haXQYJwmZlmtoBsiJa0Mw
	 4I/2Wl11rP4/bhtV0HQE+RQsrpj73Q7IhZHcAptsjz6Z0q4jFfYw5YhzYZTb4maMSVsxZ
	 RW4wnSvGD8txReLOekKo+vOFwZuZV5gb1KyU1Cwb/z4frkeFuyZltpo/hJDDK5zDsoVcY
	 xbf3TzJh4b2PFkHxO4Qe2v3Z99OmqDTnzVv/0SVT2tG9t5sONu5ykSJll34vQhkkFBApe
	 eoUpQM7bh1be6oxpKOyFhW47iP2MUfUfsat9ahnJDdhjAZnwaCwwoN717cEacNEdVtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=E8M9bjkK;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88670606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88670606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=E8M9bjkK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 444D91A1ADD;
	Wed, 16 Dec 2026 14:02:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 18C7B60887;
	Wed, 16 Dec 2026 14:02:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AA82C103C1D4A;
	Wed, 16 Dec 2026 15:02:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797429769; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pT5U5Nd93344Sgi0tpKxslFPGljui1CD6MjhaB6S2YY=;
	b=E8M9bjkKKDv8IDiRhP8XhNaJU/2HOYtv1JJeDaUIqXUmuiaEUkXoNkW6qJpdZJ/RO4Iq9f
	nLU6iUdO1hiQmNnTMgNgdFdwhTdZu8kYebucfejyQzFjAt1yyLOOpwVKvXSSF5eZeyYHme
	u8TIJnQx5aoZHqVSBTY7kE9dLuC9yowlDT04w4QTfUzjyZTVBplPe59WlPF7EnTlmAbFNA
	iR5q5R2Q3opWOYMCbPTcemj+CAxcv2gkM6xDmnlMVKuGVujHxwrVqgO8YWbv+L21kV55o/
	Rr3OTIGLHHs89i1ntjqXVD2VQKF25UcRYgnPRgW5lXxBsN1WKq8P4P3SpIjv7Q==
From: =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Date: Wed, 16 Dec 2026 15:02:21 +0100
Subject: [PATCH 1/5] spi: dt-bindings: andestech,ae350-spi: add Metanoia
 MT2824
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-mt2824-spi-v1-1-f588a5bd1082@bootlin.com>
References: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
In-Reply-To: <20261216-mt2824-spi-v1-0-f588a5bd1082@bootlin.com>
To: Jun Chang <jun.chang@metanoia-comm.com>, CL Wang <cl634@andestech.com>, 
 Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Randolph_Sheng-Kai_Lin=28=E6=9E=97=E8=81=96=E5=87=B1=29?= <randolph@andestech.com>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The Metanoia MT2824 integrates the Andes ATCSPI200 controller, but its
integration differs from the andestech,ae350-spi reference: the DMA
channels are not wired on all instances and the controller registers
sit behind an additional platform (bus) clock gate. Software matching
the ae350 fallback would therefore not operate the MT2824 correctly,
so it gets a dedicated compatible instead of the fallback.

The controller interrupt is optional on the MT2824, and two clocks are
required: the functional "spi_ref" and the platform "pclk", along with
clock-names. DMA channels are optional, but when present they must be
described as a pair.

Restrict these changes to the metanoia,mt2824-spi compatible. The
andestech,ae350-spi and andestech,qilai-spi compatibles keep requiring
the DMA channels and a single clock, and still do not take an interrupt.

Co-developed-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Jun Chang <jun.chang@metanoia-comm.com>
Signed-off-by: Benoît Monin <benoit.monin@bootlin.com>
---
 .../bindings/spi/andestech,ae350-spi.yaml          | 40 ++++++++++++++++++++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml b/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
index 381042e07fd0..3cb12daad480 100644
--- a/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/andestech,ae350-spi.yaml
@@ -17,11 +17,20 @@ properties:
               - andestech,qilai-spi
           - const: andestech,ae350-spi
       - const: andestech,ae350-spi
+      - const: metanoia,mt2824-spi
 
   reg:
     maxItems: 1
 
   clocks:
+    minItems: 1
+    maxItems: 2
+
+  clock-names:
+    minItems: 1
+    maxItems: 2
+
+  interrupts:
     maxItems: 1
 
   dmas:
@@ -34,6 +43,9 @@ properties:
       - const: tx
       - const: rx
 
+dependencies:
+  dmas: [ dma-names ]
+
 patternProperties:
   "@[0-9a-f]+$":
     type: object
@@ -50,13 +62,37 @@ patternProperties:
 
 allOf:
   - $ref: spi-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: metanoia,mt2824-spi
+
+    then:
+      properties:
+        clocks:
+          minItems: 2
+        clock-names:
+          items:
+            - const: spi_ref
+            - const: pclk
+      required:
+        - clock-names
+
+    else:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names: false
+        interrupts: false
+      required:
+        - dmas
+        - dma-names
 
 required:
   - compatible
   - reg
   - clocks
-  - dmas
-  - dma-names
 
 unevaluatedProperties: false
 

-- 
2.56.1

