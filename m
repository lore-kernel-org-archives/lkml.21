Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206333;
	b=47DPA8dB4FtKo8AIC6F35Qcaf5NXEngQTxcMoUXZ25gg20DFHHfYjIhG4DqOu+zY5ryu
	 tH3fgeDFEFovmuWVV2vzf9Pe2TnFfGVgQXbzgfCnTUbf283TeKisYR8ZCAtD5i7Lk6zl5
	 P7fhJwlp+4d96Xe9jByQt91IMh+FcuXA6eu677nOp3tWA7wZcGBMu9XWOims6TDwt9R/t
	 3W7+MXQpfsEze10ihrSCnLoamNM9fHS5EA6xfGebaMWE5nNiuWy8M1XhK3ruXme2grq8F
	 SwWlreSUXEhE+XDhKEW6sfyAndHY/kzobO6TXwQRVDrCOJfAonlVe4S1i+l7Zj2a9bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206333;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=8tNlmwDXpIfGYZ9XjGQv+y87N9puO1Hy89QJ/+CxlZU=;
	b=yGRbn1Pp57aL2UQ7X+Ai4x3YSmZkeFehwrmghxm7osCzET9vJL089ulEfgeC0SR6qeA+
	 KSgV5Ro1HNWN7zAh0qr6Vo96xHEi0eoqUc89a4f/IB6JogS28DRRYzq/L4fOIvQG3gP2l
	 /Q6jKKQjAIVCEJgHS6bFO1hJkCn74EryGqwTl82Uv4WexDhaJpnKcCtILwsJCU/YKm9aL
	 Y9ZJzwujJcJ8cGuqPodL0BUrmr49gY0KsIst/bOpO2knZeZ8wLq6DDX65krJIU7K0Qkis
	 XidGxwUU1eRmQwCD9bP2ldld2QyhJnsJEoOS7vzfgH5XW9MkqbK4nx6zvUeXbIuo/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=VgT1BY8c;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EDD606A683;
	Wed,  2 Dec 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80EDD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=VgT1BY8c
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 22435A52F6;
	Wed, 02 Dec 2026 11:12:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796206330; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8tNlmwDXpIfGYZ9XjGQv+y87N9puO1Hy89QJ/+CxlZU=;
	b=VgT1BY8cRVa9vxSy8FVAH/ofc9JWY2vtGKvS8HbJaQ9yRQ5ThPQJMf3PxTmG0xEiNZvBbQ
	fUAOX+xqFVOQfMPZx4YwRkzX7DgRscTMOpmY9xvB55XDWbnPxAlBDXyf2QpaV0+MVvXJlM
	iZsEjtZUUCDKkvoGi5y2wgc09Dyzi7PM2BjE5DYvz7fwRHMqMvv0olhEO9e6z6e8vuORIW
	3DObkxxa83iW9DxkKgbwlankY2qHpVEGrib7Kh0QyhTep6y69MBG66iXtZTwUQGrlBzWyQ
	oYR64nXVIMMBB2EYee6yijELWlCcnETTrJAu7K0BAw5IefXh+kV4E+r/vOgfyw==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Wed, 02 Dec 2026 11:12:04 +0100
Subject: [PATCH 1/3] dt-bindings: interrupt-controller: brcm,bcm2712-msix:
 Allow multiple ranges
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
Message-Id: <20261202-nb-bcm2712-mip-msi-ranges-v1-1-eb3db393f2e2@tipi-net.de>
References: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
In-Reply-To: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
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

