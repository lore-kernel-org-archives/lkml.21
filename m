Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469538;
	b=FLxalpEgCg86HzRlzVK8W1lYu+npbvp1EFXaQ733e+3z2O0Ebf7KVH3t/Sq6nA2ETNx3
	 ss5561a8lXsIhchkhx/gM3j0EweSvfvap7cosW6oWBVicO4vCmFwtrF2XFT/klf9rfQnq
	 7eejNhkwW2mbyCcJWgWe/E8X8RZV2bPkz073XgVjA77IL1rWN8Mn6f/rog054fsubhWJj
	 iTa00XBWvOSp6AAsoniNiW6SFTjs2uLBZ0FIclJAb6ZRI+6GDRAMTZxvleBjZo7s+JB/G
	 fQRQELrW2YAecSQJq9mKnzBqwHS4N7+jV2+0W1bN1GMSRrWs1Xs/EguP0AtyuU9kcfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
	b=fLXv3KHZ68byEJNN68SHzFH9/d551QVDHnJrasb4+qnAtPcD8NigrHXEOahK3LZYf482
	 MOsLteXpqVlL1Bl/msvjaGRjwXQwBDchpvPVr5dH8P7xQrq1S0dSmMN+SnOFPFA9yQahk
	 VeLuNW5i699TySCV1l1OFIOM6/K/prg5T9cMRnrniID6BgbBXXo6ksJWDVWxFlWaref6I
	 VXPJYDQP31x6RxrN3ayvN8qXaH9UfoilkE05gr0FFduSkcgF4KpQuoDnFwCHt/nDGM2wi
	 VJ2oWVQwpnJG8dIFPW0vxDVoctzRB4Uj9nRihQ1O+AbRAG39o2mrgPCDHP8npSmba9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RRva5gi7;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E369606A6A1
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E369606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RRva5gi7
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso34699765e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469536; x=1799074336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
        b=RRva5gi7rNDwIpOGRdK+M3L3MdS6N1OA8DEtqsfCSOsewuLgcI9LZcI8ihKk1CVY6/
         i5vFr0gJ8zDzOxSqoGtJA1D7kKSj8gnuH59PkMkWNvbyrhrUDI8taVghDKdl5GbZwC+L
         NRf0SAHT+kVMlH7r+VUe/5wrs7Y9QMHdTong5YgFUZrTk4oyvX/F3bBcgyPcbokUEoGB
         kO9NU7eiySN5caSV49U0kezS+OxCvO868EI8/JOyvE922st1vqrco9Ox/AS5+va3e7sJ
         TISQV6etv9z8BRkeBEGU9tCs93AbsfmDfTuZMA0irMP8S9r1wIXo4U3Dke9EtMvfKnDc
         yIDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469536; x=1799074336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OTq3p2n1V8Gt+1Sf4ciY2Jrgh0I65YmUqBb+Ol+ptaU=;
        b=SxM1KftaJ/o0noKk0+6LaUxujG7uwQ51/wWedqpjvJb44t2bv3SeLdEHJGaXJo8gGo
         xBmerIRLwXEwYFMPwPnWq9eYUUQAtla2hFjeBfzgFRA6GIqEfqkW5F2bGlzC415UCqbQ
         /pL4Fuo6X6E1ngzJjR5JlzObq3IDenxmXotLDmma5bEFc7yE5ubk8j2afq+1+NmC1NWw
         qCoXruQKzu4eH62/1U0rPaSO4JlYAAWlg2XaNGwIaQqJL8JC8hMKYzhygFWL6DNXc+wK
         FPNH1R8NGSP/tb/TscJmLb4LAy0o7cDR81E48Z2A0blv7b6u/CY2ssAjUFll4muTndRg
         F9Fg==
X-Forwarded-Encrypted: i=1; AL+hErGTxgIsB8ZOlH3ZZw1OhLPH1Cg4vu1XG1jfVZGCBFWa/cmrsb6QCasxn83YYpCCXDZU1xtfy7GvHmB0Yj8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhXxOn7I/lVqtf4hEsSWkQyNfYnQKKl5xi6PwqqRe4JOGLdJDL
	fOiwAqdslRYnwOddeea3pN0Y1k25gc0GgC1gLvdW8rWQGdMdbf895S7wRjMxvsQIj1U=
X-Gm-Gg: AZFdTZdN2Cp3oLUyQUrYxucPdDO7T18d/kQNEFCg1VyeVG8wCsrVaCpujFY0e3v4Vp1
	ljFC6kdEv6dTGr6a+B4UmPUBpPpH+2TJs/SxcdvxSgcp5q4q+owjy8vYkXplJObkLQG3OFuh/3S
	lDkQuKRZMXatoto7WWW8fS96tunuRP6qnGE0XAJOcHPB0HVABndUa+kzDHfdViaef6P8PE39h93
	LqEhWn/2YQOsfwmYFs/pewJ6C5bvQMNnixwrmF54E4A5sdZuJ9YJT8aZBwbROwd2+8wPl9oeIfm
	rlON+nAZL0fUuW+EpzLpK+QyijgN1Mq9aGw+/mxhLriookyaV01vdX3P8bIzXdfbQ7bjKoIGy5f
	Hz80qpCJe42vD+0LPMp+LlB+IiOUpDMT501QBVkdomNkYqYjXvoVhWQ0tb7VMTAWLzp9gIFbg8g
	uTJkb1820nf6Nv1jIF5Ftdgs9bmwWgP/HuPKNsfzc6ZeFbIS6gXNjOQ0YqaJTpJfDsw0Dy6O016
	JKBOlzlZsO8gUidSTvbhhM5KMGO3JglA8UNsNAZ5VRYBX16NhCXCKUVUcK2ZGAqhGArQJfKXKCk
	gCfkzdetDVIqHGMZjNzKTkPajlWRVLpzzke9dMD3aGshP0bksNmj9ujmfua/
X-Received: by 2002:a05:600c:34c6:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bdcf8e36d6mr294832675e9.31.1798469536436;
        Mon, 28 Dec 2026 06:52:16 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:15 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:54 +0100
Subject: [PATCH 6/7] ASoC: dt-bindings: qcom,apq8016-sbc-sndcard: Add
 MDM9607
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
Message-Id: <20261228-qdsp6-pcm-v1-6-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

The audio subsystem on MDM9607 is similar to MSM8916 with QDSP6, but
requires additional registers to select the interface mode. Describe the
I/O mux registers as a single register region.

Add a compatible for MDM9607 boards, such as the Waveshare SIM7600G-H 4G
HAT. The NAU8810 codec on this board uses the PCM bit clock as its master
clock and needs at least 256 clocks per frame. Describe the frame and
the active slots on each PCM link using the standard TDM slot properties.
The CPU transmits on the AFE RX port and receives on the AFE TX port.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 .../bindings/sound/qcom,apq8016-sbc-sndcard.yaml   | 95 ++++++++++++++++++++--
 1 file changed, 89 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml b/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
index 6ad451549036..4dcdd4cd38bf 100644
--- a/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,apq8016-sbc-sndcard.yaml
@@ -14,17 +14,16 @@ properties:
   compatible:
     enum:
       - qcom,apq8016-sbc-sndcard
+      - qcom,mdm9607-sndcard
       - qcom,msm8916-qdsp6-sndcard
 
   reg:
-    items:
-      - description: Microphone I/O mux register address
-      - description: Speaker I/O mux register address
+    minItems: 1
+    maxItems: 2
 
   reg-names:
-    items:
-      - const: mic-iomux
-      - const: spkr-iomux
+    minItems: 1
+    maxItems: 2
 
   audio-routing:
     $ref: /schemas/types.yaml#/definitions/non-unique-string-array
@@ -69,12 +68,24 @@ patternProperties:
       cpu:
         description: Holds subnode which indicates cpu dai.
         type: object
+        $ref: tdm-slot.yaml#
         additionalProperties: false
 
         properties:
           sound-dai:
             maxItems: 1
 
+          dai-tdm-slot-num:
+            enum: [1, 2, 4, 8, 16]
+
+          dai-tdm-slot-width:
+            const: 16
+
+        patternProperties:
+          '^dai-tdm-slot-[rt]x-mask$':
+            minItems: 1
+            maxItems: 16
+
       platform:
         description: Holds subnode which indicates platform dai.
         type: object
@@ -87,6 +98,7 @@ patternProperties:
       codec:
         description: Holds subnode which indicates codec dai.
         type: object
+        $ref: tdm-slot.yaml#
         additionalProperties: false
 
         properties:
@@ -94,6 +106,11 @@ patternProperties:
             minItems: 1
             maxItems: 8
 
+        patternProperties:
+          '^dai-tdm-slot-[rt]x-mask$':
+            minItems: 1
+            maxItems: 16
+
     required:
       - link-name
       - cpu
@@ -106,6 +123,36 @@ required:
   - reg-names
   - model
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,mdm9607-sndcard
+    then:
+      properties:
+        reg:
+          items:
+            - description: I/O mux registers
+        reg-names:
+          items:
+            - const: iomux
+    else:
+      patternProperties:
+        ".*-dai-link$":
+          patternProperties:
+            '^(cpu|codec)$':
+              patternProperties:
+                '^dai-tdm-slot-': false
+      properties:
+        reg:
+          items:
+            - description: Microphone I/O mux register address
+            - description: Speaker I/O mux register address
+        reg-names:
+          items:
+            - const: mic-iomux
+            - const: spkr-iomux
+
 additionalProperties: false
 
 examples:
@@ -203,3 +250,39 @@ examples:
             };
         };
     };
+
+  - |
+    #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
+    #include <dt-bindings/sound/qcom,q6asm.h>
+    sound@7702000 {
+        compatible = "qcom,mdm9607-sndcard";
+        reg = <0x07702000 0x18>;
+        reg-names = "iomux";
+
+        model = "SIM7600-NAU8810";
+
+        multimedia1-dai-link {
+            link-name = "MultiMedia1";
+            cpu {
+                sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA1>;
+            };
+        };
+
+        primary-dai-link {
+            link-name = "Primary PCM RX";
+            cpu {
+                sound-dai = <&q6afedai PRIMARY_PCM_RX>;
+                dai-tdm-slot-num = <16>;
+                dai-tdm-slot-width = <16>;
+                dai-tdm-slot-tx-mask = <1>;
+            };
+            platform {
+                sound-dai = <&q6routing>;
+            };
+            codec {
+                sound-dai = <&nau8810>;
+                dai-tdm-slot-tx-mask = <1>;
+                dai-tdm-slot-rx-mask = <1>;
+            };
+        };
+    };

-- 
2.56.1

