Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589493;
	b=PogxiPfF9KuKMtjz/e/Qanc8Gi31BbtWYLkYDyuKATX61yezCeJc0F7MUKYx9nM0RNrl
	 IY49gFVOVyo24mri6QXTSzsfQbGWe0/jp7LvzxSp2cAHfQGNyoMEWA3lAoEoDB7mnMGvF
	 nolraNeCo+PmeVNW5QXgEjsK7RTf4VDaadV5rDTT18SvltfHPqZjRk4YTTR/ySTJZVs9v
	 Ovpv718l3aOq1nWhdxxFYakBnhIy+X0AjBjQeGPeEtB8UI4FgiFBtptPUpU/XFOV9K6qX
	 ougjOt+Y9suT3aT6DnSYGeLkLB7XgseXCBCz23eCPaTvPBpk/vjN9qvT1sqAqSkzrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=1OhQY9PQOMJqPYwbVlNukDsdOXxqa8ybWWN1/pnfG74=;
	b=mrzk+P8+coegQpNuStt03BBIIdSxSlysOpcMFG1CcFSSMIWmSa+Wy0q6dcEIgKNkkoCw
	 026SgLoa5mByIkSM77Cfl3nG8FZ+m8i+akfziTUHwsejlVBNf+QSaJnV6ABadhaHwQ+Ii
	 R93mrYKfO19W57Wi/BBGJBT389aI4C/H1o+ZDbsMsMQZs6qD1qtiU9ihWihZcx8lprhjN
	 uiyvzUduuT5jUfCqjJFRFEv66GB6ofanT0NVgYjH7TC8tR7KRcnrXjHiBcnt/lUk2aEtJ
	 E0zPwClCv13Xjf+AC+RyHsJTR6gHQadqdB02N2dmT7wigBn9ll62yKQZBgaosC10RvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gdpE1HDU;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F808606A339
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F808606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gdpE1HDU
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd81927addso14177975e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589492; x=1798194292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1OhQY9PQOMJqPYwbVlNukDsdOXxqa8ybWWN1/pnfG74=;
        b=gdpE1HDU+16N2L2h5pqsuNKu71K0x39NeMXU+rfY4bOtrzGkSqD/YEP1NqDH/jImMJ
         zMia/39Mng0PtxwwHcN23lb1LkZJgNZYa8M0vFfEfLaSF36ZufRpXzS8tzWftLKTNB9p
         N537v8Jj8J4IiEIhL0gV25IWJ/vZTpqnt8DN7nMVnlaK9DETLVAbT2jTgj4nU91+s88s
         ZP9lcCjVJOYIMB+n4IOf6mvFI8jURDUg+oJyFRLfhF4vIOnWRHmfwlkvPcQ6M0FOdEkF
         NG9qi+6t4h6C/8hm0bqk93ParsycO98y7VjSsBOlVhLkVd/zgIA2TpB+c7gPA2LY9vKV
         tMgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589492; x=1798194292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1OhQY9PQOMJqPYwbVlNukDsdOXxqa8ybWWN1/pnfG74=;
        b=kaNiPWRRes9WeJcCJo99O5BZVckON2vH/Ckp54kB0kucgWuJeAonmizZ/t8+80kePH
         rT/tUOeHL8usCwpKgjF819I3o6fXKir9LRBXcaTWX6cEzo2jE7A4pcahWn7kmslXbAXT
         tknwH9XWMLYWtAIr1nFPGZdyC6KYuGBywa8bmiov1ADHjbLKoQzvjKNVoHjP57DZP+mq
         M5eVIf4x0jfaXQ/MpSaT5BJiXlLNspEzzVgNB79dSW74mstiw6qfGlaP6z6DLSh5/eVR
         I3OKbtfouoGNyJRP7VctZoiFXNW0maJTRAmYQQpsIzklBC3x4J3vkL7fOtESfxRC57+6
         WTaw==
X-Forwarded-Encrypted: i=1; AL+hErH0vIXDB7znRYvYYZCihWXkL/EgTPTsNiQFiYamMOcrtUgc0z6vmQOynEHHn445mkGTN+PPNV4+Emzzq8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHai4jKXlAoxchGa9TQsSQXfL+bKwSQ2dkm5u4p5E3xRZTaV86i
	C59ytf8w99evs5MaqF4DBHCaoARbQSQDCUZkIKeQjE64kOkL46dClClu6cq0ROhgEfw=
X-Gm-Gg: AZFdTZeie0nz4AWfSOn7sA1LmbJA5d/fzyv0bW9+8s+PAMWt2xHmsBtfs7+NPWR+Ltz
	vab53KONt+CE4POv+sa/pPblBpxmM5v/r6Nx7SG4v/rP7oSWuViTSA+23I+2fXPSg/Nstz1pHnA
	R7RwGA22gU39RyAuaGijtilj9yCzbjC9IgpAugBu1h72uFb606ibglAg9usve2pl1vaYBeE31qP
	6H91Hi8SSKO1zUtwoVIRPMocBi8QQ22vjH2ANUwxziXRiTjwWdFYtgXpueHXCVPCcwDhf0F8aJU
	jIk+9UNTM/yL7ruT7H6r5LfgxxXgJdR6l4sMIyp1EaTNsz38U6IEuNwyTWBQF20VtirUlaYMJPy
	XwhrY6YAURxth8HxTpnpE1MvSZNCu2YYiVMAinICfVZUVGeHreG0QZU30QEiJOaEaBo8iXUIUr6
	vM0yolvj0M2mrqFmVMe7JL6nec+w+1Ao8HUe4YFvlnLFeNC6m470vZ8bUWJaRU4spU/YBtpw87G
	fnJTlXIxlrsQLIYyd2inus/EuTX/NbCOMrgg8FvX3BrJZt20HtSW+i7TbTDvZTgNdsVHaY3nKnP
	RMm4NwA49FB3PSaDzbjeUg+zwHhBtqIksY4nY/GNS+31ZJz7SlluRJe9Kmoj+RZiNAd3yWk=
X-Received: by 2002:a05:600c:3ba2:b0:4bd:8fea:5795 with SMTP id 5b1f17b1804b1-4bda5ee1f50mr28562975e9.4.1797589491413;
        Fri, 18 Dec 2026 02:24:51 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:51 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:45 +0100
Subject: [PATCH 1/5] arm64: dts: qcom: sm8650: add the LPASS audio & clock
 controllers nodes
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-1-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6095;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=amlkn5q49NORdIEQIyXt/ShQnIh6WO4/fafjIRYBII4=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnvhW2VTMtRHoCZSjKuTl005+hpS3046FuOmBj0
 0wU0OYWJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ7wAKCRB33NvayMhJ0TJwD/
 4rfSyFbYOfw/yeFJggrPK770Qz/9/qn9ARCtun+lA2tezgR9z4h2sinbTab9Q8d2Flz+lEoPH1yYwK
 z7mO/ed5gLFugHDuC/aJaCzUNhbOIOqePx6slt2g8VMed0hHeVUpflsBdc0x7kaX72g/CjGTKFYUQr
 CicHXqHTln9jaiB+fn+bAAcGOj5xQazMfZWo9vZcdUz/ogg7+Y3MQs2iU/w4r6UUoxLIiZ3psXbSx+
 UKo0qJChmjWyx/TiM72eEBL2WRCuIagP5tcmpjfJ1mW1IBIWFOhR2BAHF7VprTxfYxcNppAwhhUq4E
 W6P+q0Tx/ONtRjnXwsQ/ceD0fA87eyeljrPeDElgePgedrSz5yWm7ohsOTYeHIKzY0e4xGEgS37O/4
 i7cyx10mL6YBb6sUNiIIFgDDwk8jaMvyNf34/CNemTxJm7awkrAfTfYx55hykT9z+ON6Fxj6yFn7BM
 f5hU6XaB5TL1gJcGHn9Lt39qj0fxvEdAJb9kTAD86jCpio13AOSudfVEkF/0CWKFXgC1lXDkDcAxfT
 lWnTuRzBt8wYwLdWX7HSVCsX+1becS2N+mClX7buLSaqaYkvKIQp7ujgPaRVSDx9W9Pcwc13WlHHol
 dHlQPy6r/4R94x2n8OpmvqSqyxazb2VhTxOU1nbCTqEPSro31VUWqlj/f9Jg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the audio clock controllers and the main LPASS audio controller
node, but set them as reserved since they are usually handled by
the ADSP.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 149 +++++++++++++++++++++++++++++++++++
 1 file changed, 149 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index b886d850dda0..316c942de785 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -4,6 +4,8 @@
  */
 
 #include <dt-bindings/clock/qcom,dsi-phy-28nm.h>
+#include <dt-bindings/clock/qcom,lpasscorecc-sm8650.h>
+#include <dt-bindings/clock/qcom,lpassaudiocc-sm8650.h>
 #include <dt-bindings/clock/qcom,rpmh.h>
 #include <dt-bindings/clock/qcom,sm8650-camcc.h>
 #include <dt-bindings/clock/qcom,sm8650-dispcc.h>
@@ -4820,6 +4822,24 @@ swr0: soundwire@6b10000 {
 			status = "disabled";
 		};
 
+		lpass_audiocc: clock-controller@6bc0000 {
+			reg = <0 0x06bc0000 0 0x38000>;
+			compatible = "qcom,sm8650-lpassaudiocc";
+
+			clocks = <&bi_tcxo_div2>,
+				 <&lpass_aon LPASS_AON_CC_MAIN_RCG_CLK_SRC>,
+				 <&lpass_aon LPASS_AON_CC_CDIV_TX_MCLK_DIV_CLK_SRC>;
+			clock-names = "bi_tcxo",
+				      "iface",
+				      "tx_mclk";
+
+			power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+
+			#clock-cells = <1>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
 		swr2: soundwire@6d30000 {
 			compatible = "qcom,soundwire-v2.0.0";
 			reg = <0 0x06d30000 0 0x10000>;
@@ -4867,6 +4887,23 @@ lpass_vamacro: codec@6d44000 {
 			#sound-dai-cells = <1>;
 		};
 
+		lpass_aon: clock-controller@6e00000 {
+			reg = <0 0x06e00000 0 0x30000>;
+			compatible = "qcom,sm8650-lpassaoncc";
+
+			clocks = <&bi_tcxo_div2>,
+				 <&lpass_core LPASS_CORE_CC_CORE_CLK>;
+			clock-names = "bi_tcxo",
+				      "iface";
+
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+
+			#clock-cells = <1>;
+			#power-domain-cells = <1>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
 		lpass_tlmm: pinctrl@6e80000 {
 			compatible = "qcom,sm8650-lpass-lpi-pinctrl";
 			reg = <0 0x06e80000 0 0x20000>;
@@ -5002,6 +5039,118 @@ lpass_lpicx_noc: interconnect@7430000 {
 			qcom,bcm-voters = <&apps_bcm_voter>;
 		};
 
+		lpass_core: clock-controller@7b00000 {
+			compatible = "qcom,sm8650-lpasscorecc";
+			reg = <0 0x07b00000 0 0x58000>;
+
+			clocks = <&bi_tcxo_div2>;
+			clock-names = "bi_tcxo";
+
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>;
+
+			#clock-cells = <1>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
+		lpass_cpu: audio@7b87000 {
+			compatible = "qcom,sm8650-lpass-cpu";
+
+			reg = <0 0x07b87000 0 0x68000>,
+			      <0 0x07d00000 0 0x2b000>,
+			      <0 0x06c80000 0 0x10000>,
+			      <0 0x06b40000 0 0x2b000>,
+			      <0 0x06d00000 0 0x2b000>,
+			      <0 0x06d40000 0 0x3000>,
+			      <0 0x06b80000 0 0x2b000>,
+			      <0 0x06a40000 0 0x2b000>;
+			reg-names = "lpass-hdmiif",
+				    "lpass-lpaif",
+				    "lpass-rxtx-cdc-dma-lpm",
+				    "lpass-rxtx-lpaif",
+				    "lpass-va-lpaif",
+				    "lpass-va-cdc-dma-lpm",
+				    "lpass-wsa-lpaif",
+				    "lpass-aud-lpaif";
+
+			interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 268 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 176 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 180 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 179 IRQ_TYPE_LEVEL_HIGH 0>,
+				     <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH 0>;
+			interrupt-names = "lpass-irq-lpaif",
+					  "lpass-irq-hdmi",
+					  "lpass-irq-vaif",
+					  "lpass-irq-rxtxif",
+					  "lpass-irq-wsaif",
+					  "lpass-irq-audif";
+
+			clocks = <&lpass_aon LPASS_AON_CC_AUDIO_HM_H_CLK>,
+				 <&lpass_core LPASS_CORE_CC_SYSNOC_MPORT_CORE_CLK>,
+				 <&lpass_core LPASS_CORE_CC_EXT_MCLK0_CLK>,
+				 <&lpass_core LPASS_CORE_CC_EXT_IF0_IBIT_CLK>,
+				 <&lpass_core LPASS_CORE_CC_EXT_IF1_IBIT_CLK>,
+				 <&lpass_aon LPASS_AON_CC_EXT_IF1_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_EXT_IF1_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_EXT_IF2_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_EXT_IF4_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_EXT_IF5_IBIT_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM0_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM1_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM2_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_CODEC_MEM3_CLK>,
+				 <&lpass_aon LPASS_AON_CC_VA_MEM0_CLK>;
+			clock-names = "aon_cc_audio_hm_h",
+				      "core_cc_sysnoc_mport_core",
+				      "core_cc_ext_mclk0",
+				      "core_cc_ext_if0_ibit",
+				      "core_cc_ext_if1_ibit",
+				      "aon_cc_ext_if1_ibit",
+				      "audio_cc_ext_if1_ibit",
+				      "audio_cc_ext_if2_ibit",
+				      "audio_cc_ext_if4_ibit",
+				      "audio_cc_ext_if5_ibit",
+				      "audio_cc_codec_mem",
+				      "audio_cc_codec_mem0",
+				      "audio_cc_codec_mem1",
+				      "audio_cc_codec_mem2",
+				      "audio_cc_codec_mem3",
+				      "aon_cc_va_mem0";
+
+			iommus = <&apps_smmu 0x1100 0>,
+				 <&apps_smmu 0x1101 0>,
+				 <&apps_smmu 0x1102 0>,
+				 <&apps_smmu 0x1105 0>;
+
+			power-domains = <&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+
+			dma-coherent;
+
+			#sound-dai-cells = <1>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
+		lpass_hm: clock-controller@7e00000 {
+			compatible = "qcom,sm8650-lpasshm";
+			reg = <0 0x07e00000 0 0xc000>;
+
+			clocks = <&bi_tcxo_div2>;
+			clock-names = "bi_tcxo";
+
+			power-domains = <&rpmhpd RPMHPD_LCX>;
+
+			required-opps = <&rpmhpd_opp_nom>;
+
+			#power-domain-cells = <1>;
+
+			status = "reserved";  /* Owned by ADSP */
+		};
+
 		lpass_ag_noc: interconnect@7e40000 {
 			compatible = "qcom,sm8650-lpass-ag-noc";
 			reg = <0 0x07e40000 0 0xe080>;

-- 
2.34.1

