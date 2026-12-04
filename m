Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419110;
	b=eIxhp+df+atXgeEAt2wmO+UTEcXHks0EOVCGpI+j7OgWxVpVUHMR8RPx/+gU3viIjugW
	 TwLhRpiI6IwZWfeH2zdKUi+V7oPOyhHRVPMHAgzpbTmDNZYr1jR143t/uwS8CyysKcRRd
	 s7nXOgOq3KGGsBeqMHJrYuk98cxlwfDmh6zPhPfW5m5awLo5AvCPdxPl1h0I5ivEVoMTV
	 M8Q2JNMxxdCLlRBxhzVZomV5K2/dlnrBAws1Co7BUd4Bx/kIAaxkUjrgXOvwR4Cg6v744
	 SMzUVNDb7AnGwKppYcV6g24glJs/rwjcPTy43f89muJM3IflnQrsDQ2+4PTapUbn4fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419110;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=8tNlmwDXpIfGYZ9XjGQv+y87N9puO1Hy89QJ/+CxlZU=;
	b=dEiE8RWa/qdpcLoxCwGUPbPQSab0wMkKp3I2fLABnckAvXCvpV543tBFwWOQxFDXq3pc
	 JeenQLwAGVYqEpNRPStgLLxdb1nxYAceJosYglKX4cSVXRXgiidrAcTb//Sg/lZHhNVSA
	 D3LOCrbHDRqGKjfC1W+8yMDcGEBi6MGFqsGXA3znKzbWThdwygfNIh1ABGVQA/krNp9i9
	 N9bszWYbw64+G0o81QLNP8EaaMaRmpdZ7v1ZJgs4HXHraNGptJloWEvaVMDy8T3CRYO5I
	 PkblIEh0yJMv/H6WGx0tOJpN213JoqFo1DigxZ7Sg3BstVWYurX8/fcqur9wUNs61MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=fHzmLfkI;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B643C606A322;
	Fri,  4 Dec 2026 21:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B643C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=fHzmLfkI
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4AEC3A162F;
	Fri, 04 Dec 2026 22:18:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796419106; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8tNlmwDXpIfGYZ9XjGQv+y87N9puO1Hy89QJ/+CxlZU=;
	b=fHzmLfkIPYt/GL01ts+uQ/PWixcYjZKtgFXZwk6ddQHBuF+AArjglk0JbXRflxVFRJ5o9h
	bjE06yZRiQ3IHzVkfgkKbGOpfGFURnbX4xPPqbvaNBxj5I+n9vKLI1MPIifGQV7044BYAc
	tKnV6rylZSneo5aCbQRe9IuuNcvXoDLwRlqhFdbNLLWckkpK0gXFSAVJY4rNI8wqGdTVas
	9/TwWFyHLIXpxV9GZiZyYMoI2LEGZ6MLpp8xlED0hpTP6PWD1DG34ZU0B41vaG8qjym0pl
	WIyH+KO/WcU8oDMFx5FmwPgjUyC1SJd1nBAdtG26v3xHRTsci9ZTAKd0J9rg+g==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Fri, 04 Dec 2026 22:18:21 +0100
Subject: [PATCH v2 1/3] dt-bindings: interrupt-controller:
 brcm,bcm2712-msix: Allow multiple ranges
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
Message-Id: <20261204-nb-bcm2712-mip-msi-ranges-v2-1-d3f31e52429d@tipi-net.de>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

The MIP outputs are not wired to one contiguous block of GIC SPIs, so a
single msi-ranges entry cannot describe all of them. Define how several
entries map to the outputs. Allow the legacy brcm,msi-offset only with
a single entry, which is the only case the driver has handled.

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 .../bindings/interrupt-controller/brcm,bcm2712-msix.yaml | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/brcm,bcm2712-msix.yaml b/Documentation/devicetree/bindings/interrupt-controller/brcm,bcm2712-msix.yaml
index c84614663b5d..5ad380b28c57 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/brcm,bcm2712-msix.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/brcm,bcm2712-msix.yaml
@@ -16,6 +16,13 @@ description:
 
 allOf:
   - $ref: /schemas/interrupt-controller/msi-controller.yaml#
+  - if:
+      required:
+        - brcm,msi-offset
+    then:
+      properties:
+        msi-ranges:
+          maxItems: 1
 
 properties:
   compatible:
@@ -29,9 +36,16 @@ properties:
   "#msi-cells":
     const: 0
 
+  msi-ranges:
+    description:
+      Each entry maps the next consecutive MIP outputs, starting at
+      output 0, to the given GIC SPIs.
+
   brcm,msi-offset:
     $ref: /schemas/types.yaml#/definitions/uint32
-    description: Shift the allocated MSI's.
+    description:
+      Legacy. Shifts both the MIP output and the GIC SPI of a single
+      msi-ranges entry. Not allowed with more than one entry.
 
 unevaluatedProperties: false
 

-- 
2.53.0

