Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914587;
	b=C2Vf1A7KqgHxXLbD5+X9ihKi2TmJzCJ1PpDsaa11dj3bjtpeoK+LEq+PfyDNNCf3KEFA
	 QRWFh4M7kazkk5VmJURAm0civHkQ49fhNFtcW2IJvUM/3ck15q/Rnyx2KfrD9UYVh7fka
	 HImXwQF8CURUoE0s+znMx/tpNlz328WuizFyNwVjz8Evd0bI54R0oWbmdN2rGySPUXxgB
	 JYJdPmhxTdQh+hPD7rv9WMFaZE0nGQnqiPcU6PjPDdnUK6wSBaA7TFA3fSSd545kv2WoG
	 d8xQIupsX2HEcd2LI/OxbfHLVt1kbhqBQfB8X4o6CaBmTiDV0RE2m1YRC81BvtOpUQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bhCWf2HFdfggV/fZ8tQAB9391Giu/O1nLgNQq2UscFQ=;
	b=0X0u4TFuZ405uoiN2VmYnpIr6ibvfX07Wsmhi3JklpoW3ZfwGTfCSAe48TnR3VAHG7KC
	 FaJSZhGx/3KWHV6C23fhxkZY/4GclcbRMZiShVG3uiUOYOXuSbTJYt/PaBtfg4Mfn1hfo
	 Ff8lG4LrPEogLkq405UrzO7fX823vpnQsyf0Br3P/VH3xqe2mEiJI3TVt9P09qNg050A3
	 VvKHABRCkzd1nA7FOIFFXOpNth31ZiJ41F/kIvmUDGYbX3a7JXRu6fJ7Awk43FMlQjLnn
	 TZs1ilZnkupqtNktGni/r638ANr/y5UIyKoDdrV9PnFwU5NVUn9I4hrUo6Nnlw/+CrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HOzpFYKj;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFF1606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFF1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HOzpFYKj
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so18635335e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:56:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796914585; x=1797519385; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bhCWf2HFdfggV/fZ8tQAB9391Giu/O1nLgNQq2UscFQ=;
        b=HOzpFYKjMAU1q2BJem6m/FtG5QchbNCRwbdeJn7S9ee6ujvu1GJuLC9H6hdl+PoMEY
         VKufpCGRSWXTwn+pCiywvBNlzjFJJfCq9wkFaXac6LH31Vj5/gnmItOwd7447kJ55VoH
         EChoWoQD1oiFlm3Y1uERNDMOTJKVlrcbXG4nFlhGtrzDcXIC/ueTiD2x5+IjG/8NWKKO
         tRghiaPGmiEyYFC4b4dr2eArgBnZxZonutzP0u59TsAHeMa2M7cNIo2dNDzr01GP3mEX
         +wk/tef8bhlRE+dlRo50WlVl7qwz3FlZzP1O7Cdaz+Zw7TQL0MG1evdB/qim2TRUdsG0
         FFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914585; x=1797519385;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bhCWf2HFdfggV/fZ8tQAB9391Giu/O1nLgNQq2UscFQ=;
        b=Zv0QYB0rDUVWM+D2xBKg6+sco9CZ2P6qHTQKzNs3SHL4i6Kw5lZTVodOV6fDz1neSu
         rNum0GSH+Wuo/hCHZYia2sXJdpr+BE7RvQgFo5Q4p51qOSm42pypFT/zzPPJ/hm3urPW
         yAD3s8T+8wJG1DqUA9u8F1StrEHHurUudVFRYFITWaEeimjSffAlhq9rmnM0wvZ6Zksk
         w9xONT38zo/R/hjzEKhclmLyqLOBDC8JktP8PBT+jGPDFOlXh3z0dWODUZ1yFWPk+KvN
         rp/6JjzosZfQYgTxJ86ES+HwfH8mMQMMpgqxPlb+1veEUgTYPuCh6rtT7owUK8js0h5Q
         DC2A==
X-Forwarded-Encrypted: i=1; AL+hErFFk7GgyGsh5ybBl2sKAyWYyCoqur8Ns00Vn4i4/UHN5SjH/QQNtLKv0K01Or0f4nfLoJiAeFEkvQ1IVPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z87PqDaGlBAL3blgxtWHUcut8tVu/3YDt8GOBgCudmNsGCHLe9J
	1SUAX+Ztqv4M67qzp03IqrUM2wDLAr3IIJnuEKTxUNF95edg5GpGnvzII6XzIi//uuU=
X-Gm-Gg: AZFdTZeerOY6KEll7DMFyvN0bB2KWnOHOS34lsql0CN6BqP32mlJVqi3b7Hpqio/0Lp
	uXD+Zs5AiiU3TYGX34Vi66PGwrHMWm6OD6+idzSofPZ+wEuwVhqn6VY2FUyb9fiqU9234hFLWm1
	aSHFGyhjf/V/WZ6Poqb+9GKFUuctCcT58VQTkFKjV/+tHgs5eeLKL0vfDm+Nbp8buO0wbnetiq0
	rxgNaO5yumqFMxYhPxloF6S+xnKDsKEsIWJolOtHAEhwQHu1iPz8jR917P82BU8nGjKvVAUjdY+
	xCh0LOSW5GRI/1swc/vP1YQD1laFOJcyHZPnxOJE6ylhWqGu0lIXrOLS0RcLXoirivdeqEPKh00
	8yAM6etPJw/Ja5XFgLX1CG+nREHSsIPGRkXIbyh0zHiNGVlj+BYzFjxS+005zwYuWPllatavWCt
	9pWqdIjQm/1og2v78XD7zad4cUL54LRu46klIW4wvqWycojCxqzCfJtwlVS/+O1KawqKnvLxakB
	WVYN/2LBfM5gsjMLc1+A3FB+nB5w1A1sj00/YfzRzxbMnWzPSj15/Yuub9ZNlDznEppnwyaUvLI
	PmbS5uH00f/LQWWpLrxZA0lngrYxcgB6AyFW/f/YnASgojuFR+c=
X-Received: by 2002:a05:600c:3545:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bc0ed341a9mr117434175e9.31.1796914585179;
        Thu, 10 Dec 2026 06:56:25 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a019dfdsm72306135e9.8.2026.12.10.06.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:24 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Thu, 10 Dec 2026 15:56:18 +0100
Subject: [PATCH 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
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
Message-Id: <20261210-topic-sm8650-deckard-iio-max34417-v1-1-602e53b62f57@linaro.org>
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2469;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=EaRA/QUIewWc6LkoPMuOqkROF54wduZyEJyy/V7gB5c=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrGr2WlyVB1jnGoxxCI3BVJCRI/GD1v3IAGHyzaUm9
 yBdNdvCJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaxq9lgAKCRB33NvayMhJ0XPzD/
 wI7Y4F5kB/6sNT+Nrx0d/9Y8j/OcLBRJTooVIzXYxxnZ0lgTgdDYvZn3KvNtKFcTgBy8/4KK3m7+1p
 4hA6fhuWw78cye1KSRnLooDOzudPuK1BRbrdVOxoSi3boULMdduVS+LPmqUgo7MhmjmxchKmbJdszT
 LFWpV2uwMGQlNroDNdnTHyvUsW8q0ZRn0sPjFyozXHjLnMmkmQ/eg3yCbCP4wry4/+54IOlSOefKTI
 OQn4YUVCUYL56JvZkRUQ6Tqcq8inuxhc27dGaK2F4ckUahp2lqulx3zTZNO5Bfby9/S7ppL0MMEkpp
 Dam+UR0B9QSUb1Ak1w4nlFDKo9fI8TMHC64xZN+NNI319JMkvXnhv0dX/wIlsIiAOQ8VJi6cGlHrR2
 RQJfJA1c5goTNCwtuxr5byPVxuH/zZYM8fh5kESqOou6sQbNQQ5fI0lguk1lU467KwbdhSH6uW6VeX
 GIJMy4V6fx35XrvjR+UzwwzQRat5F9p3MvZWnFQ5whIE/JhPKyIbutHb4JkH74P80s2w4zg0Q4uTbn
 yVybeaKItKlwLY84AEdinDuSRxn/w38z3Cl2Y4RxemaVq+P8B582KqifVM9bCu9sHPjpA9bMKwl109
 PlPhV42BwcmYhQFekBF9TECS72vVSccWDWvUaD2iMhyl5LnttqNu+K6W/YDQ==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add the 3 MAX34417 Power Accumulator used to monitor the major
power lanes of the Deckard headset.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts | 101 ++++++++++++++++++++++
 1 file changed, 101 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 4547fe1916f4..1dc76d2c143d 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -1002,6 +1002,107 @@ eeprom@50 {
 		address-width = <16>;
 		wp-gpios = <&tlmm 78 GPIO_ACTIVE_HIGH>;
 	};
+
+	sensor@10 {
+		compatible = "adi,max34417";
+		reg = <0x10>;
+
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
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
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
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
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		vdd-supply = <&vreg_l2b_3p0>;
+		vio-supply = <&vreg_l15b_1p8>;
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
 };
 
 &pcie0 {

-- 
2.34.1

