Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500273;
	b=2+wBWhNgG6zdUwJ31jYIMYrsaxR2s8GE53OIoAbayO3T3APO67eHK5IabW7hAqg4mq/+
	 ONj5gv4ihZ54qjf/HcGOQJXf/7/+KC7Zqhdjshg1LkOqqh2+2FfMmzFuL9385br4iR66d
	 QMhRNObiFnuZIETvfxoKRpOJwn3xRZCaVpu37tsIygF4gfMLFDARH56THButd5VgYDMbu
	 Sz5i5DbvmCY3PGJWpO7lVrrjGGyM43b3zl8ucv/udiwcKZJxJh7XIHCbwjAWcDZwaSu6u
	 X9NBS5ORtsFQ1HIw+0enhX+yjuHgjJN8NHHu2mQORdmdkWNrHJnljJ9a708lRtakHJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
	b=lMwlJ1EmW1bs55Iimmg47dfQEievvCm2uvn86KqfM435P/g2FubvpUqtk2RXFz8BWsqW
	 zSCsakMdJUVfNWab11g81Zkf9+u4V/ipeVGsZxZBRsgMQ0OKZMo1giVoAt1jUzbEaaQ6R
	 D5Jkn7jDu4cpY4br5RdEuIo+kTp5/rQfKxU514ZhcwsCQj/zLbkUFEFyG43gfyAn+xLA8
	 a+GgKmyaWpXMn5hYAL36tbZAuYsmAxK0TZG/vLNlYSQ/PGRycxcKXe1vVeygMZAGRTc5J
	 GUUPlW2GfFsmKLGxRIHqTrUieqHe1N2hpx/JOuZFavh+7ahk9AA+yuP9leONqvi//Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aU7Uk8B9;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5728606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5728606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aU7Uk8B9
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso4842105e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797500271; x=1798105071; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
        b=aU7Uk8B9i68Q/VkyVYi7vDku/WanJGzzY4m88aTiHCXVAHxBVITR8yW799S60j0e00
         CHVEwctUce0UND4L1GMCkfuu9nJCsvH/VNuqRYDaUJd0E9IGuXTd46P156o7HP2RlCa/
         nJcVF28Ku+wy/cR9M8SBHkCinm1ZBgmhubulvT2Nv8y5StW2iP/ev7jSk4imLgbrIA2W
         fz3n3YM6Axegs07X2vSN3Mod+Mi4Qp9bVVLzvb3lnNroJJ26DIPVIsHY/OqHrp+Pm4SE
         ugAhZAB36xjOz9y7G2/0uoWmHwPu1Z9UbL3cTwAb9Vab59cY7dpwB6UijAhjJob3SQq2
         Rmgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500271; x=1798105071;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkztJzlZdusVpeFxg8qYdp2931DIWIgIJLVNITfeRCw=;
        b=d0jNpLFuqiQIJwNMD2L1JRKlQeSr+twg79e2RuGAma5WF5cy1gi5BgwHjMEXIy4jR5
         /8PlIybXMfPGUWPCngBwNIKAlE0ZvjKyvjZANEcKIqdFQPZEx6VoxbAxXqViJrHAwAk4
         O06fBH5sQlOa2gQGyvU9phOyKc6tjEUmD2cP9kiqQuJRlUrb8RcJHoYmc1BYCmOfe9wv
         J6RIqU1dYJLORi9K9cx8FSOVCIs1ISL/MtvPH31QnpCBp2KlsJd06kSAQ03hDWRrkINV
         A2cfO3bvNBMtu3MWZFBE8sEF8G+V+5rf0aVqaqsovWmvih1n2Tjcz4HG8T/rkcf14WOB
         osUw==
X-Forwarded-Encrypted: i=1; AL+hErH2sPMVaQtmteXYyQop7qED8f5vByk2vrc9G1NDm26kN8yFAD4gJScSJcD5xr4U5c0C9bs9kwUjpZgaO3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfIom5FCwwk8Q6qa4mglVEtwAY66O1lf3NK/Osj97WksI3fxCE
	BFIq5NJYu01nAVcw6bM7xZeIJxh++4HsZ9fTKdmTzw6osDTAcZlm/1BvYylteEybiqk=
X-Gm-Gg: AZFdTZchm2s0IMlslWRk+oADOfoUHO/OoNka+Aja5/u336z6GrSQ/vgSfVKekqtRus0
	kDYiA8XQRjN9MbqKbPaxGTV8VncMvI4S2crFFeLUWmCfVfD+K6b5gXIEj93JnFxKh6eg+rTBWp1
	n9MnatM6abKMzqeNyFeaGzYOx9ci5vJg38eERSf5ACGrK1hCUtzJABA6g3k0aaOafFIt1Qm2GTJ
	IOt/ohx3MqShXV6pgiOx+EfuqhvZQ2bOO+HOMrfmM2gtfQIkoix9Vrn+tXYKZ/qrC46jRyWIfDk
	PrVJ2P5xA0WakvVJsvO5te0vA6YWKxbLQwqegPOE5XSqJbhaIMEnMqAeLTok6J5k6H0sOaGadt8
	N6FkrmuhNraeiiE5AgQDHR0PAiQLBDfC6ioMY0mn7/0V7CnKH3M4ZjRgi7cnq8m6nnTgZuLiwpC
	0ZukJ15GgyhEsfHjOmGxROwbOtWkJb+hLjZDy9PAqLDfh8zrXzHoRU27wPpRyj6yV6mhOmGQd72
	QuTm/bIu+ToQsrVO4Pflvpquq0bqsIXbiKCz4ZAj+2emeqia7cSDA64kfDZWXrryRlxPEpeEi7J
	LCvD4n6NaCNVswjPA8wgDikainz5OQA+kxSWDLNSABRnlRDef4DvDWepwyvE1MQGHepbI+s=
X-Received: by 2002:a05:600c:c4ac:b0:4bd:9cbc:bb6 with SMTP id 5b1f17b1804b1-4bd9e0ba859mr23888825e9.12.1797500271204;
        Thu, 17 Dec 2026 01:37:51 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm92862075e9.4.2026.12.17.01.37.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:37:50 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 17 Dec 2026 10:37:47 +0100
Subject: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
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
Message-Id: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2459;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=r/goIhY3MJgLe3+N1bqPoR4THKhLZNzONc0y1i252LM=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrI61svyZYEJ/pgGM32x0RGecI5NBCpYN49vhnlj7n
 tSO3/0mJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayOtbAAKCRB33NvayMhJ0c6ND/
 0d1upttKAhZkBoAJ2c+Hs6FEsCYVh09e7/AYuGGRVFTWaGQQDLGMpQf9K3DeZbRTSSSmHDYYJ8XTjD
 V652L+QnOuxiuAqULX5rVtXDSU+fTeMe6c7SUC+ZrLa3kJIc/nDK8ZUop1IjWmmCdXhhGhT18XFMJ7
 JkP77/4I00XPnu2T27vzHgmWqFc8nTRoJx31Q4cVA9W5pU4TOh7v43AlyaZoI5vgZqRjNXJ/CLEcNe
 XI+8Odwc2VoSXdalcTah4ffTM29Aq1MpsRjMSBLFwlAXszZyij0QTrJ6JCjng7/iCXpXZ2qbGFIKmC
 HNhMti/NFPDQr1WZhtr7kjGCB0fxnLksLY2f8aeBM+W5Wy8Wmf/zqlgvmv4emii2gRr3NbOqcVYpXQ
 cOxhsYXiWIstmXSU4fdOLaOUbfqvvUZLa8QgXPxe7jgxBKlyL6OB1GSTqN6ctQ6U37ucFrcZH+KgDr
 Vl4NX7WvbePEA3KzEsyAOBuH4DTCe6m2gRcnxSY3A6wJYTN1Snb5bkSuS7YTRCX/ml5t78R9yN8GBb
 Q0dpFaiVgYAWDA3PoJfOfLi0oaOXwrXgnaCqKwae5xwQ6Sm8svmj1w0xjNIT51zvaG/KepIqmtxEnc
 0TqeTqP1qcqjT+u869P/4AeiyRm4cDqD2n6Hq5wnjKtp7eKIIIXs3lQTaPDg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the 3 MAX34417 Power Accumulator used to monitor the major
power lanes of the Deckard headset.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 101 ++++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 789da3ad2d6c..a95c609d7bce 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -997,6 +997,107 @@ &i2c5 {
 
 	status = "okay";
 
+	sensor@10 {
+		compatible = "adi,max34417";
+		reg = <0x10>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "vph";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "s1c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "s3c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@3 {
+			reg = <3>;
+			label = "s6c";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+	};
+
+	sensor@12 {
+		compatible = "adi,max34417";
+		reg = <0x12>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "apc0";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "apc2";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "apc1";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@3 {
+			reg = <3>;
+			label = "nsp1";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+	};
+
+	sensor@1a {
+		compatible = "adi,max34417";
+		reg = <0x1a>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		channel@0 {
+			reg = <0>;
+			label = "gfx";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@1 {
+			reg = <1>;
+			label = "nsp2";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		channel@2 {
+			reg = <2>;
+			label = "bob";
+			shunt-resistor-micro-ohms = <1000>;
+		};
+
+		/* Unused channel 3 */
+	};
+
 	eeprom@50 {
 		compatible = "atmel,24c64";
 		reg = <0x50>;

-- 
2.34.1

