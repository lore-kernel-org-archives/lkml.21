Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284968;
	b=ADz2x8pxjDbupVmq2OijA6/n7tv/AaKwXtHlVBB2tJjO6EI8OSbbMLJxaDxcXgeu/6vM
	 vnTE95tazGMi8PnXaznioDELugMryXiH9k+p/RqfDU7B2nEuj+zzPJqb27UjOVDiBJT4B
	 F34L6bhXBOq1qGhPx9Y7ZVkNWpmhULTQMKBwy4pBdOlynnh6O6D500DD2aEYkH9QfXYX+
	 c1ghXSeq88WvOTjuMfScDqjZG0hE8tMqnvjeIIezzrCvGceN4TqnxDZjVuH6dHWoNTGKG
	 TL+Mi7X95ZQNXl2D4pFjTMeo4dkuyfbC3pVQZG1tKrRkzoaRInaeDljss4e+IgPaw3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
	b=FZCRN+bNsdy/77BNH6Wc1PqmhRADo09eIh9NXyAilkML85iVnRgDwtI6IgQno4DAKviZ
	 eu8Wz7WWRtZbOdxFfpGcYBLQFEdI8kRHVTjlLm0laUcK+Q6MDJZU5MnOXwCnPG5wvPpB2
	 jTFCT0OU6VCyRBuXJGmnRFvSjkTj3Z/s7oG+5zSYvWciLYFOdzacE1RaTg4AxpcVrXO5m
	 Q0UJMqFr4+9orNjJWk3xq0speF2dbe+cOyS0HUELsuFZtQfI0hDvGHK8YiJmasgijB9DV
	 ZoirDivSCg7WBsgFvQcRgySeNPWBvKF6+hXZTfyh4XGbzB4soNEpd5MpkVc1tO8oEBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMizRalf;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82D32606A321
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82D32606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bMizRalf
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c52640e8b95so18745866b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:49:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797284967; x=1797889767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
        b=bMizRalfGxRUeTAtT2qjGR4WNv3WvHAa8i/eFImflYfHvrbEjFMaE5rDToxKNXP/vk
         NXx0xlxe+QZm8bK+9lMLoER9FANv1vUjzitQDBHLkV57o162F5UNoZRePsF9jW7oDX2V
         x1ClA6v4Z2bzY9xdP2CWr0tYtaolMpJO1x/7omU8PcmVjXDXr2A4SioCLBK5ivwbMkxv
         strniOvV+1IvMtw3ejtmcCXXbXE+ilqRsgO1QUqF6Xozx3BRHdwopwTuOOfezfAXJvGe
         TNTHsDHT7vOk9V6rEATOLL397rGrxXCWg6KLQG+cilRtbvL9/3xLNYv2bw0b8No5Zs6n
         JzLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797284967; x=1797889767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aldck7OTNu5i5bAgc/nn7U4o4mw0s5IG1p3ygmXMErU=;
        b=CIvsROzD9+4HKT7uz8IqWPs9WCBxBiL3aaGWUxHp3fR+rVXB2ptzRm6hkBNcZumvB6
         CxdRH820zT3llA3b+JSxv8yHCrSBSsooJUOIkkFzvHAEZojuVUKdNAvazw5ojZmcJ8FK
         TIGopYWjATK8bgmr2FMLOmiYCxAPIYojBkunm84PXqdLd0zSuyQGjVNzq7s9sBq7odWf
         RdqUnrmPyRPdUUHJX4LnwrzcRab+yhaKQ7pB8taBIt2MLm6nDp3qrjnGlryy5Zm50JcO
         OIa7M+5Bt7F9mQvwM+ioJPxrl+xjXbHYzC96eIBMaZ5wgOGn+6XpqKXkC+01NoIUvqtH
         Tnfw==
X-Forwarded-Encrypted: i=1; AL+hErGhghlxpoEllSoM8xJ0liyNr03ouUuRmhRYSV6mcrE1ccGnPgBXxnRN6uy/JG+1qY1zMasVAJNydqbft6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+q1Kh1zOmYKHSpvsiW+hOC6wo/3h+3AeXCuLYQTgL8QU8aqUUN
	bB8J3lzTSZnabUIbDZXeOfwHHOq6vQYBii0YPePpyE0a1wRUA8NJQK5w
X-Gm-Gg: AZFdTZeAPltiAFs1t27N7HQIFkxCWM+eMZmgEKIDzEV3DI6tlu4dzmsUKB+eJRF+zi2
	Z40RN5AiP91egfmbYNleOacm/bccNB70mqG48NLSCEU9FG1fMfkYJ4C8FvfEQ+qRIMcKxb1F1OU
	jzrnP2WZC9tguEauhc+1NfmnBtsTmi9V/L+mgJ+pPLoTqpLV/jUfSsBl/fQ5yGeHED/JpqybMq0
	SJH1Aeuw1SPJp48VMx+FAYcm2s2Vq7gC/WQQpmxYJEaPkkrqhBZqxt/h0H7muE/Ier5XHDgjtG8
	5qG43gOG9PpRtU5rkTkK13yOSEiUFnSbcTVdD1X9tIzc5Rs0kWw93lKBi9v30C+j1FXqjl+O+OP
	2OkTZofkcae1/PBEQSBQrY8Sx3sW4n1lDvkBpHqvw7n+g4M9Y1om+VqYjPLUqgFUTEFczHxxbXr
	7C/UrK8pPjrJl3Xlw8ceW4spH0OlD2l4aOF5h7JGQOLw35HM8sj0AvClAEiIOQ7jEZwHQdRrN0N
	jWnFd8ATYH5rK03/jb8s3n1/8bc2qJNB8I7AsbNo19h6N9Wr6pYJETrQ3uyx/XndEnqIoApmIsu
	Bpvqjhr1tbiywX3ozg72Oqy5Tf/FvL/oXslDSwHMTIsduyHuCB6dTD9p06cN
X-Received: by 2002:a17:907:72cc:b0:c55:822b:18c9 with SMTP id a640c23a62f3a-c55f399d38emr510029866b.27.1797284966663;
        Mon, 14 Dec 2026 13:49:26 -0800 (PST)
Received: from localhost (89-68-83-101.dynamic.play.pl. [89.68.83.101])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3ccbsm230992266b.32.2026.12.14.13.49.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:49:26 -0800 (PST)
From: Michal Gagos <michal.gagos.dev@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Steven Eckhoff <steven.eckhoff.opensource@gmail.com>
Cc: devicetree@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ASoC: dt-bindings: tempo,tscs454: Convert to dtschema
Date: Mon, 14 Dec 2026 22:49:25 +0100
Message-ID: <20261214214925.7876-1-michal.gagos.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Convert tempo TSCS454 audio codec devicetree binding from .txt to .yaml

Signed-off-by: Michal Gagos <michal.gagos.dev@gmail.com>
---
This is my second kernel patch, feedback is welcome.

 .../bindings/sound/tempo,tscs454.yaml         | 57 +++++++++++++++++++
 .../devicetree/bindings/sound/tscs454.txt     | 23 --------
 2 files changed, 57 insertions(+), 23 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
 delete mode 100644 Documentation/devicetree/bindings/sound/tscs454.txt

diff --git a/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml b/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
new file mode 100644
index 000000000000..a169e16bfd17
--- /dev/null
+++ b/Documentation/devicetree/bindings/sound/tempo,tscs454.yaml
@@ -0,0 +1,57 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/sound/tempo,tscs454.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Tempo TSCS454 Audio CODEC
+
+maintainers:
+  - Michal Gagos <michal.gagos.dev@gmail.com>
+
+allOf:
+  - $ref: dai-common.yaml#
+
+properties:
+  compatible:
+    const: tempo,tscs454
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+    description:
+      Phandle of the clock that provides the codec sysclk. If not provided,
+      the bit clock is assumed.
+
+  clock-names:
+    enum:
+      - xtal
+      - mclk1
+      - mclk2
+
+  '#sound-dai-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - '#sound-dai-cells'
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    i2c {
+      #address-cells = <1>;
+      #size-cells = <0>;
+
+      audio-codec@69 {
+        compatible = "tempo,tscs454";
+        reg = <0x69>;
+        clocks = <&audio_mclk>;
+        clock-names = "mclk1";
+        #sound-dai-cells = <1>;
+      };
+    };
diff --git a/Documentation/devicetree/bindings/sound/tscs454.txt b/Documentation/devicetree/bindings/sound/tscs454.txt
deleted file mode 100644
index 3ba3e2d2c206..000000000000
--- a/Documentation/devicetree/bindings/sound/tscs454.txt
+++ /dev/null
@@ -1,23 +0,0 @@
-TSCS454 Audio CODEC
-
-Required Properties:
-
-	- compatible :	"tempo,tscs454"
-
-	- reg : 	<0x69>
-
-	- clock-names:	Must one of  the following "xtal", "mclk1", "mclk2"
-
-	- clocks:	phandle of the clock that provides the codec sysclk
-
-	Note: If clock is not provided then bit clock is assumed
-
-Example:
-
-redwood: codec@69 {
-	#sound-dai-cells = <1>;
-	compatible = "tempo,tscs454";
-	reg = <0x69>;
-	clock-names = "mclk1";
-	clocks = <&audio_mclk>;
-};
-- 
2.56.1

