Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796919307;
	b=AenDL0Pu95z0BqILTsrcmHL8QUMPoke5UdMfHX0CVh4bYdeGf/sIjPsvZzInTtarR4yz
	 rTi2wIPm/kTPac0IaIUXMmQDM3cpAEMqc6ISfVG4Ks29OVzv0h/IpOJbBONzREEzRD32u
	 C5SRu7eEt6ezP3/4DPusilsThiC9XqmoPjlTLBbdnFWfeAhaUy0wJbWUpckGJH1jnfYbr
	 ioefYwRPtl2ifw9gbCRqPEYXUwYAVx8vfnAUt00j+Vq0HXjZMbe0pYNh7g+/Q1M6llREI
	 /fExIyrjIw0BW6/+3mHO79WyVCO5tKJalO3Hj88mNa/jwN7mPbYJVe8KsVhkY7aezOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796919307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
	b=aDLO2gEUSeKYRa8foEuufQhD6cLSlwuO/b5u0fEw5jes7XYQ1QOj6v025oWoJolnLCzB
	 7yWj6OeiAGmyrWrvW37AjATyEvusbb6KFCFNGBTq/Fg/tsr/izYp2Wxrzmeq8K1EyPF3X
	 k0WKQHFh8VrwLDRyCOFFuX83W1oFauKGDwkfnlNAec/l2Jz4aoj8epRS4RfTQh8y4acR1
	 5iTfi+jFyKuUxwbFT0QpHdJLxG9qk6U7Sp7mvKPxaa5VCvSqd8wxRppmIWQbgTtdnKd+D
	 J9P/WnT8nivrWY9Z/O2o/OGtxb5lkZIGhxj+Wr91CKtBRSV5lLT50F9NhwhHRlzyPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arduino.cc;
	spf=pass smtp.mailfrom=arduino.cc;
	dkim=pass header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VzxIg7wS;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BE6606A698
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BE6606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=arduino.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arduino.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arduino.cc header.i=@arduino.cc header.a=rsa-sha256 header.s=google header.b=VzxIg7wS
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so1926980f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=arduino.cc; s=google; t=1796919305; x=1797524105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
        b=VzxIg7wSF0Hvwkd4euOZjz9NxDP19AavAprzfHDcKDAgq+pD0iPpOUEZ0AYCHr/Yd8
         jqyFPPsxKEhzpirWrMaV0tNOAGF80iH8CxHQGZc/ghP3gG9M4Y5cUdGi55r/OwWkAx7y
         bgq/m29VR3Qkf0piqQUCioau7YemmdKp27f9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796919305; x=1797524105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R1YzSeQoQAvY+xm7vMchXlg7DRqLL3HzWO2nn6Jcrqc=;
        b=M36BWRNNCmAQPAFDkDP0h/EW1wNC+kMeHUpt8z558fIv419ImKfKe12TQt01/aIssn
         9BAuBY5ocCnn5iPJxQLCRbVdrwdjC/nofmriYN6NLWGgIyXsNzjeJ9Mj3+zDVXJ4gEsO
         mt2WKS0PItLYNEB2K/n7hmnhb4OgMKQzslSwZ7QHgj0sAYHZ0waeSAHA3hOAIZkFggBS
         IRE3TLFCPqWnL1EmxgQ4h0B1lJ7tLV8iFXQ2PVVQzo5B84uCJjOvoDStl5LP4yMZFGdD
         vSsI2AOqsaQ7ANng5K+pV/Q0Yara+MDcYGKstlFGNSUWc9PYItlZDvV4drqb5Ui9wkh2
         Mqqg==
X-Forwarded-Encrypted: i=1; AL+hErHLH7C/fF2D5Jw3dwlDl1su2FHqondt8sH1l8Q7dFL8Vlx/VaktrZ8KAK4aJZCxKCNrVNifqqz/zF9Zi24=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fXCMKRz2n1peA4gY5mLb7Ajga7xa+JJdhyuL52I9D8Z41KXij
	xv/2RwicoBLiDokohWI1mFU3osf6yduROvGa0juuJnqLrwe5yMcr4tHqVjddWwHnlOk=
X-Gm-Gg: AZFdTZdhTB10kU4ExRlwRZFJ1wjV/bazMmEtoyvg55UeHodIzO0L9PEoG9CkgNdZCae
	HzihN27vbPgHESontE0iOT3bmGjRufuvhP4TeqSVcc7x6Tc0Vs75hgthtu1Lflimnrj/C4OW6za
	69mUI9GkyHJPoVfgoC+0P1ryBsOiIo+JfceHLChcarF8186N59Wbr11SYN8Ou8Rxbd6p7tqe1c9
	413pMp+5P6kl3bM9jiYV0ZhsjJnRogMAwp9tWWxYXFkX5PeHWNAcOS8oEscSOYhrSprzZdaPYvX
	ktEMtsesXRu863ef911k1uSU9sAseBcWNTdMbNrm8FeMKahfrNGbLjd3L01z6u/ZtCgUlcyVwLC
	F2KSHT7nEK9y9arUX7cMHltbNqN62N6el8VTL9TYMOhc98s4e6W7c6f5/vswG2vYoBbPy7MrfK4
	a2QHWif7/BkrDVqerHQjLVurNUVqa3mrm+VfZY0/Vtji2zFnAeDdBbStQW9y11ddDseh0URBFTi
	3CKh/ZT1hA4lHLKszaIUxHwEvjdAt/cCcG8XY1Vx1f96l/RNWQgP/0uDsh/bpKThsWepyDwMXAZ
	OjcuibiQzWpBh9PYNOC4vMLUjmctBGb6NFln0DWN696OJQ1xtPTtUKWuMsv5Dg==
X-Received: by 2002:a05:600c:3e8c:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bc0ed35848mr119276565e9.34.1796919305176;
        Thu, 10 Dec 2026 08:15:05 -0800 (PST)
Received: from riccardo-work (public.toolboxoffice.it. [213.215.163.27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1aadb107sm56246965e9.3.2026.12.10.08.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:15:04 -0800 (PST)
From: Riccardo Mereu <r.mereu.kernel@arduino.cc>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Xin Ji <xji@analogixsemi.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>
Cc: Riccardo Mereu <r.mereu@arduino.cc>,
	Srinivas Kandagatla <srini@kernel.org>,
	Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Igor Opaniuk <igor.opaniuk@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Alexey Klimov <alexey.klimov@linaro.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] arm64: dts: qcom: qrb2210-arduino-imola: add DP audio playback
Date: Thu, 10 Dec 2026 17:14:57 +0100
Message-ID: <20261210161459.642000-4-r.mereu.kernel@arduino.cc>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
References: <20261210161459.642000-1-r.mereu.kernel@arduino.cc>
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

From: Riccardo Mereu <r.mereu@arduino.cc>

The UNO Q drives DisplayPort over its USB-C port through an ANX7625
bridge. The bridge takes audio on an I2S input wired to the LPASS
Secondary MI2S interface, data on SD0.

Describe that path: make the ANX7625 a DAI provider, give Secondary
MI2S its data line, select the LPI I2S2 pins, and add a DP playback
link to the sound card.

The ANX7625 takes standard I2S with its channel length fixed to 32
bits, so the link sets a 32-bit cpu slot width. The link name matches
the one used on RB1, and a MultiMedia4 frontend is added because the
qcm2290 UCM configuration plays HDMI/DP audio on it.

The DSI lanes also go to a panel connector. A panel there takes DSI0
away from the ANX7625, which then does not register its DAI, and the
whole sound card fails to probe. Label the DP link and build the DTB
with symbols, so that a panel overlay can disable the link.

Signed-off-by: Riccardo Mereu <r.mereu@arduino.cc>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  1 +
 .../boot/dts/qcom/qrb2210-arduino-imola.dts   | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..201b77e58a35 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -289,6 +289,7 @@ qcs9100-ride-r3-el2-dtbs := qcs9100-ride-r3.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qcs9100-ride-r3-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= qdu1000-idp.dtb
+DTC_FLAGS_qrb2210-arduino-imola := -@
 dtb-$(CONFIG_ARCH_QCOM)	+= qrb2210-arduino-imola.dtb
 
 qrb2210-arduino-imola-el2-dtbs	:= qrb2210-arduino-imola.dtb agatti-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
index cc0afb63bb6d..518e21323e1d 100644
--- a/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
+++ b/arch/arm64/boot/dts/qcom/qrb2210-arduino-imola.dts
@@ -111,6 +111,8 @@ multi-led {
 
 	sound {
 		compatible = "qcom,qrb2210-sndcard";
+		pinctrl-0 = <&lpi_i2s2_active>;
+		pinctrl-names = "default";
 		model = "Arduino-Imola-HPH-LOUT";
 		audio-routing =	"IN1_HPHL", "HPHL_OUT",
 				"IN2_HPHR", "HPHR_OUT",
@@ -132,6 +134,23 @@ platform {
 			};
 		};
 
+		dp_audio_link: hdmi-i2s-dai-link {
+			link-name = "HDMI/I2S Playback";
+
+			codec {
+				sound-dai = <&anx7625 0>;
+			};
+
+			cpu {
+				sound-dai = <&q6afedai SECONDARY_MI2S_RX>;
+				dai-tdm-slot-width = <32>;
+			};
+
+			platform {
+				sound-dai = <&q6routing>;
+			};
+		};
+
 		hph-capture-dai-link {
 			link-name = "Headphones Capture";
 
@@ -203,6 +222,14 @@ cpu {
 				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA3>;
 			};
 		};
+
+		mm4-dai-link {
+			link-name = "MultiMedia4";
+
+			cpu {
+				sound-dai = <&q6asmdai MSM_FRONTEND_DAI_MULTIMEDIA4>;
+			};
+		};
 	};
 
 	vreg_anx_30: regulator-anx-30 {
@@ -259,6 +286,7 @@ anx7625: encoder@58 {
 		vdd10-supply = <&pm4125_l11>;
 		vdd18-supply = <&pm4125_l15>;
 		vdd33-supply = <&vreg_anx_30>;
+		#sound-dai-cells = <1>;
 		analogix,audio-enable;
 		analogix,lane0-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
 		analogix,lane1-swing = /bits/ 8 <0x14 0x54 0x64 0x74>;
@@ -340,6 +368,21 @@ &pm4125_vbus {
 	status = "okay";
 };
 
+/* Secondary MI2S uses SD0 for audio on the ANX7625 DP bridge */
+&q6afedai {
+	dai@18 {
+		reg = <SECONDARY_MI2S_RX>;
+		qcom,sd-lines = <0>;
+	};
+};
+
+/* The qcm2290 UCM plays DP audio on MultiMedia4 */
+&q6asmdai {
+	dai@3 {
+		reg = <MSM_FRONTEND_DAI_MULTIMEDIA4>;
+	};
+};
+
 &qupv3_id_0 {
 	firmware-name = "qcom/qcm2290/qupv3fw.elf";
 
-- 
2.56.1

