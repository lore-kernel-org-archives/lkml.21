Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399610;
	b=nGL1ZS7wFbvMuQiLGTh+xxxVLi6VYf8EEnzhdOKdzFsk4Bp6xYpO3ygyP52sS4ifDQYk
	 rBNXPu9ONZdKZCoOxVfR9owFAfDse1NwzBUJpV6hKiE3hF61ihf9/EYW4+vVTCmCPDOud
	 hyye1F0hrdEBtUqN9nFCweRvkWTbF0ggkMx++d3TOIHn0E5IO8VnQBcVwipq6YvHPEsGy
	 wI4d1KCQgh0o5Yfsc+zaTaLFdK24o+AUkr+tdYnup1Haazil8yGIjLsEN2OB+KW3UMF/g
	 5dgCa7FYV/aPUEnteyq/KSFeuBNH7EKzdy0RHs00aKkHfPTKLwExd93mApn4ih2wjzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
	b=cpGe7GD/v8t6xlStWOEj3IvslQ0E/myfiBt3juK2HyMaUOVo7hWAWCk4QqMo/825SBjD
	 OPaw3EkY6VSeg/H0d+Qe/Fcl7OS0YN22KH7IPPXavz6jBh/RZH6wTddXzjMq1c2+ZcAyd
	 AJ+fxpzsfeflRHy7tl9F6m6L5Qcqi43uCE+p59+NKFmaGXEo8W6xnq2H7XiUj2vPyWUgV
	 2Dy6FUpjlD2uQDP6+h8E1Dh+lD1p5xHAmV3xDpmIBj4vh+P6KVrZqPWVmo7otKbpHVE8n
	 gNLAJ7Cu7HH0ucD4HPuvstNA22CWPtR/lhyK18V8Q0KCgeukMZ6Yl5xdWP8yrKsOaFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmP8+HXX;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF3660A2616
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCF3660A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmP8+HXX
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso1047610f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:53:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796399608; x=1797004408; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
        b=GmP8+HXXZ7AbK4JaE5rKaOjqC3eDoFk1+1r8KbtxjOJDGmaADt3LnJRD4k9jKMUo8l
         bUjro2KEzyCZekgU7nz/B3GnzT4qr7X8yLPojhC+8afPa3+aWVXK/MnQDqXmsUekbnGo
         8U6ejGk7wrgkQVktuUSEyB5fLvnhZACzzzff+jjQ3394SkO3EjzXshhqhACveqLkGoWI
         JKGIYviku0FssLF7REhKKHa2VsjM4UkFYgWQGf8egVvxwveP9Aw1G27c2Yrh8yqw121x
         OlwcVtVIvMLYQjDDTwltzeXJH8c29Fiy/jPGjmJktAm+j5GisL5JFf8kyepIK9qXmVlZ
         XdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399608; x=1797004408;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3q1hrYeE0wOw8FAjfGdNFbJ1/Byv1CABMy4Cn46oU3Y=;
        b=zpCh25+KnfClKBBDWLgCS6KbJ4S3Yp//qPF/DD/i2ZA4nKsWMADPnEZenSsBBzH41L
         2/2Iim1Ebexrm00NguNjX6huoYlXS1SuBjtopGwBzIhxn6zIjP86nGicwOhAeTLDCltB
         6BX15Bg8YaaJv4KARVimow0x5c1uryAKVUsxK3MwcwmLw+ZBGRxo6VTgqLvk1lwSyMAq
         fDUjrcArGFCfmwAm3iwPYeiBrox5PwmZoTG5KhlVhmRuScXWMnGKubDkdGtKuhGC7CYM
         Ur4cQsOIIQgvn6w3Mr+ppP6KnkwQ1ykcDOPesBrl1yNQTb8WrC0mP4JoMp1kfBNfjdAn
         YdSA==
X-Forwarded-Encrypted: i=1; AL+hErEC3jkF+X2MjlJ59Ws/TJDFKLkzkm0m1UWb4OTdLtOXa7cxmeTtNSj9/E577bnf+vxX2N/BOArTrlvYjf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0bA7HswPcigYnwKMvDKm+TeFggB3hrkei0MJP4zzKlypcABg7
	r2ABmq8uuVjZtOtNUmwfvC+SI9r3JuVy/f2JNBVobazLzT1JVdsC9ml4pqZIvILNlS0=
X-Gm-Gg: AZFdTZfgvJpK7BDwUuAuCyzoxW3KqaGbkHsMNwA/nEGc3MfNe9RWvm224vmiIou9CDD
	Kk+YTiSBj9e7WD/mv3ysHwayaKb/pBjEBUvHZxRCt4uCdx6U/wOWOJIfo0fhBYwi8CkyiV7ZLkc
	4sM6+XbWNKAFNZ/oLQugHKdOFcUC6ubOyquDaX5879F73e4kr9YkvLyXcjZBo68mA/CMiRee4Q3
	R5QUcLs7cyPvqXlJAvzQJ908VtmXvlJOfSxpsVKpf6xus/SnD3YcL4+3GWuq9bFdAL42SoHc5uY
	iePS6A2Gp+kMjJKKXQ0e0tulspL59BhDtzzne6LMD6JLYFQ60x0q8aI0i8y+bsgJdmALs9qfJw5
	w4Ktj+TpEWon3tq7m3+WsgOUms5U8KhN+889OjOzGSL83tmtbf6Mp9ThIfefQEg+wTejXhmMABD
	Kd8tqn9NTX22ZyT4GMI0P5PvQ1y81maTg2TTTth6s+hnz4ytcE/TTWeXXgbfD5Ljf0/x6aWBWY3
	Wju8rrnfcQ95lC2POlvrKvnEATjtmOkouyCLSAi8uJDM0j2QRZ1ZsPn6ZtekNh4rEjqAVQvC23T
	hUKOVBikLdFNAbAeIhjHANC3kiyF4+inmXX+iVTEtWSLlulvxg==
X-Received: by 2002:a05:6000:4208:b0:48d:df08:307c with SMTP id ffacd0b85a97d-4d1eb7d712cmr4350055f8f.44.1796399607977;
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm6397857f8f.37.2026.12.04.07.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:53:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 04 Dec 2026 16:53:14 +0100
Subject: [PATCH v3 06/19] ASoC: dt-bindings: qcom,lpass-cpu: document the
 SM8650 LPASS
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
Message-Id: <20261204-topic-sm8650-el2-v3-6-8384ef0ac751@linaro.org>
References: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
In-Reply-To: <20261204-topic-sm8650-el2-v3-0-8384ef0ac751@linaro.org>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Srinivasa Rao Mandadapu <quic_srivasam@quicinc.com>, 
 Venkata Prasad Potturu <quic_potturu@quicinc.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Rohit kumar <quic_rohkumar@quicinc.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3708;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=bULZy5kNz8tOJ5AClQBv9Ib8hoAuvrQ3kPpn1OA6mWk=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrEuHsEbDo57KpPoUnyRGsv2nJJEiJbw86dDTPyisE
 oI7hgT2JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxLh7AAKCRB33NvayMhJ0VdOD/
 9COtBM3I4hbW761mfvgQplKHdXlUcKlS+PZ+gb27+DfXQW8XCPmjN+VnnSR50w5yTdtYkyD9IBJSRZ
 YVIPhK1oSRJpNxRElYmhUhpZ4hwTFjs0xCTOnO36k8WK+KcuC5QRAHui1QfUHCEqZqyn3/7r3Nstao
 dRP4/3e8Ssgkoz9X0gWqjV+gpHZdUY995zZjaef2czCGQYMclHHQdN/3EN0TofJj/fon63nJ8copdh
 I35bwAOsqg7QvLTJdRFINdunl/eHpjin64MV7mwrnFPZ9wfHs4yvkkEuICID9ImE7jWk6OXk8qM93k
 wfdrvKbZ7L1OUjj0F8cBfHJhBmimuG9P4EHfzbmt7MPrO8mOTLNNt05plcgHOoFWwPH/G3AIFqke7X
 7iMiRWP/KKTdO/M0ZSTPuIbflC/xa8nUPI8XV+eZp0uNwb7VpMrxXf6YmG906d+YhGOAL0d+1OC51g
 9hO1zNgEVTbZ2lWxMpKeNuuHwWyrm+/tS1/5sejqOhEOdSyFGdqmtc3cSmrsrH+82Es0SorEt4eQO1
 xF54fay1pCaLU463Ag1dvxUUVvUAFqgY87IoTylRkk7LFolQfqILjs8/yog1/mxh6/VkpQr4lS2ke6
 pPYr405C1lcmIpVRWCgTRrBd9xm2jhlcSRJa8xCWstjjDi/GoEpc2fQ5evDw==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The SM8650 LPASS can be driven by Linux through lpass-cpu, with extra LPAIF
instances, LPMs and clocks compared to the other SoCs.

Document the SM8650 LPASS CPU registers, clocks and interrupts.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../devicetree/bindings/sound/qcom,lpass-cpu.yaml  | 74 ++++++++++++++++++++--
 1 file changed, 68 insertions(+), 6 deletions(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
index 3a559bd07a79..f431173a0e88 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-cpu.yaml
@@ -23,32 +23,33 @@ properties:
       - qcom,apq8016-lpass-cpu
       - qcom,sc7180-lpass-cpu
       - qcom,sc7280-lpass-cpu
+      - qcom,sm8650-lpass-cpu
 
   reg:
     minItems: 1
-    maxItems: 6
+    maxItems: 8
     description: LPAIF core registers
 
   reg-names:
     minItems: 1
-    maxItems: 6
+    maxItems: 8
 
   clocks:
     minItems: 3
-    maxItems: 10
+    maxItems: 16
 
   clock-names:
     minItems: 1
-    maxItems: 10
+    maxItems: 16
 
   interrupts:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
     description: LPAIF DMA buffer interrupt
 
   interrupt-names:
     minItems: 1
-    maxItems: 4
+    maxItems: 6
 
   qcom,adsp:
     $ref: /schemas/types.yaml#/definitions/phandle
@@ -59,6 +60,8 @@ properties:
     maxItems: 3
     description: Phandle to apps_smmu node with sid mask
 
+  dma-coherent: true
+
   power-domains:
     maxItems: 1
 
@@ -241,6 +244,65 @@ allOf:
         - iommus
         - power-domains
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sm8650-lpass-cpu
+
+    then:
+      properties:
+        clocks:
+          minItems: 16
+          maxItems: 16
+        clock-names:
+          items:
+            - const: aon_cc_audio_hm_h
+            - const: core_cc_sysnoc_mport_core
+            - const: core_cc_ext_mclk0
+            - const: core_cc_ext_if0_ibit
+            - const: core_cc_ext_if1_ibit
+            - const: aon_cc_ext_if1_ibit
+            - const: audio_cc_ext_if1_ibit
+            - const: audio_cc_ext_if2_ibit
+            - const: audio_cc_ext_if4_ibit
+            - const: audio_cc_ext_if5_ibit
+            - const: audio_cc_codec_mem
+            - const: audio_cc_codec_mem0
+            - const: audio_cc_codec_mem1
+            - const: audio_cc_codec_mem2
+            - const: audio_cc_codec_mem3
+            - const: aon_cc_va_mem0
+        reg:
+          minItems: 8
+          maxItems: 8
+        reg-names:
+          items:
+            - const: lpass-hdmiif
+            - const: lpass-lpaif
+            - const: lpass-rxtx-cdc-dma-lpm
+            - const: lpass-rxtx-lpaif
+            - const: lpass-va-lpaif
+            - const: lpass-va-cdc-dma-lpm
+            - const: lpass-wsa-lpaif
+            - const: lpass-aud-lpaif
+        interrupts:
+          minItems: 6
+          maxItems: 6
+        interrupt-names:
+          items:
+            - const: lpass-irq-lpaif
+            - const: lpass-irq-hdmi
+            - const: lpass-irq-vaif
+            - const: lpass-irq-rxtxif
+            - const: lpass-irq-wsaif
+            - const: lpass-irq-audif
+        power-domain-names: false
+
+      required:
+        - iommus
+        - power-domains
+
 examples:
   - |
     #include <dt-bindings/sound/sc7180-lpass.h>

-- 
2.34.1

