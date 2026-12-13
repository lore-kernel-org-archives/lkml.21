Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197669;
	b=garsnDC1fRz+S3zBmkxhX++c4EoGGAKHAxo2wlwF+a/sAtwCMCDh+mNISTB9kEOqwcSh
	 /8zS1xmka+94NXe493csM21IUV4osGtZORZRRQ9aQemKUl7Gfdw4k18w8VM6v6LQejp66
	 EJcXXhljaDpi9pYw1hHHbhZdr0Ui4iX9fWbyqbwVAhua5krEAg0od+IOe3ewIvRo/lD4O
	 zWEg8xCbhkx6FUauAmxtxkDvN/7F9UWOveZj6r6E9C0f9W7uWMP+3Zi6yZfvZ6cN9uIPL
	 fbAU4HG8dBebPHqtJVIG6/10pFtUcF1KZ8Zy+G5pZHsUKBNjR3STFgJQMVJ30fNZSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
	b=QEKkbXgVDrdTO9x7J/fHcF/BYzI0vND3dexa6TDL4m23yvlu4P0BWXrw8z/jt7FJiHUM
	 U6VqG0/L+hvXOwHJi0fe/NMOpjTDtYV5UHVY3zA4dRL5RHz9H1KMEIVZPqvI0aGo9AtKr
	 c4Q/uxhxIOmWutRag/ECMeWdaE1jvx/nVEi3CokVCTk76OvWZK4BABh+HSxGvo+/Pxh1q
	 62OEXui1dVynXgLv8KtccV8zYXfzCUTqerZIYbGEdPSyo4bFAzBDRFGJjfXEQAJM7qDnI
	 izOLaq0/dSe4pd1WJ0BUDU1Ec7/4ukAYXB5ekxSEB3BoS+zTK862iWjXN5++rBfGSVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v80ZfCxq;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB83606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:34:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB83606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v80ZfCxq
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5588e01920so364258566b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197667; x=1797802467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
        b=v80ZfCxqIkUn8N+slUompoV+9rGspv7sgjRGQ8jQIYicNMvKR4p+m5nlYTuioiC5X9
         tNDa3jAXjfI0IZr8DuL2NE0taHlfoYJ2dO6GSfOdD+SyjQFfzBC7XghULPKOb64WxxIg
         ysBZtWaRnneV6OAJmRPDK1JkddU1SiR0Ws+Ugas5anO8GJ5z+kPLCEpbQhLclEuHbEVr
         Czh3vPsI38hzbw4T3IOn7JFWbC0mlmDNoCyV3ybMflqt0I5jc6tz2giRZquHegG+cVs+
         Tc4aN1fY3/ZWtzo/qNG7h5TKrqgzwQv41CNKunK7Un4v9TH/nkTd/OJhDletQumFOFgQ
         5A/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197667; x=1797802467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qlHvZtWTPCvlFYVBL1YmpJn8Ymg1THyKBVExXP/CN4c=;
        b=kSH8/dQut0DkNphtnSLvbS+vxclBlOzQbUak2p9YbkOEWDiQcTqiWSOEIYbSP2I5Aq
         3SXt3cTQWiu1dq9poljbB6dev+iRi22DEtyV0PFPl8kuT0vdloMnP1R+NudDY4MoSSn2
         PGXts6oi69TSCcIzgG0CdZ3tnybJ76XS9kKH66r3IdVOID9wGUCLwuS/hx6IIVsb8tFj
         zwRcScQqh0DmIAMa6RyHHgWLI5XYAd+W5vvwhZH+khI1zh39wVTRiI6BOJ7RA1cHJi2U
         AeYA2TPgQvoTvo83nI9oUCip938njJ2Jsh3jE9tCDWbEsF2I0S0g0z+0Jq8BSqu7zhvA
         ClEQ==
X-Forwarded-Encrypted: i=1; AL+hErFERJAu0Z04/C3ZU0/r6/GWiHjEwNnnukXPZXnk1KbqwlN9pI5/kL7ucqmH5axrEkU7vrhYBasgpOqq9FM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCBnjigSQvQCfS9LYaLZLSClpcN0xPYwl1oY1cMXC1xfYfdvmv
	00NC53+cXMKhRZTahU+5MfJZ+ru2yvgDdhFeXxQIiBgQhz+MBX9Ac0c=
X-Gm-Gg: AZFdTZcOEXWtHKplwskRdcVUS1fXayqTQ9uVeOAugGGkxr4Ib28C61b62SJd+kAQ88G
	i51DBusXyeLP1kL4oFFjn21eThqtAHCzO9kdvnpXhHFWi4472X3wp/xko4ur7pyn/mlJW+xXeiA
	qb0OnX4T52AndpxjBSpsHLZcACoBwXhqhSSAVJZwwZnxaaV5xUner9GD331QI8OGbpf9lCk8GGF
	zjWJQlFD441R6wgUIdZlnS8LKuhjVs69z9qNGvhe3byIWCjQV6WnK/RTlp1aAwimpzvnPpYz6gC
	bjDNA3PnNc2afTKt0yoRSmjlEqLkVZX1vKi9fYhAfS1sd259HI7w96chmb0Ige92Du5tgnZt0ga
	ZlFjkqbVkYMzSLE8GUgjTfnmxmP6erbdeKGk4ndh5UrGMuOVCvVZiXQVwT1dA0nlJSq1+ZNhpqo
	xem5oNOJCThMpZE7mo7HLpZuOg/HQEVZuoYadauRe9GL45Ec8J65h7Kz9UB3as3/KvK+AZSCRTR
	CRQNU4Y/iarFZ/sIgIZHw53q0+1be5eLIXutaxHqG+DQeXgQnwkGMSaISHUKYqmPO4JxN+dUO/s
	KAPEL/DuOcpwW29tBXpulg5MzFMZ3eFvn05drM0lez5kb9i5Jzb/u0X+z7ExAfIUxE6Xy8+wH08
	8xBdKu6ab/bOTudwY/HgDfoL/0G4RMO1QZE8HHx8rEb4h8g0zIiyOXkU/1w==
X-Received: by 2002:a17:907:5c7:b0:c55:64aa:921a with SMTP id a640c23a62f3a-c55e936c158mr371607266b.3.1797197666810;
        Sun, 13 Dec 2026 13:34:26 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:25 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] arm64: dts: qcom: sm6125: Add UART9 node
Date: Sun, 13 Dec 2026 22:34:21 +0100
Message-ID: <20261213213422.81366-2-majidhhdri@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213213422.81366-1-majidhhdri@gmail.com>
References: <20261213213422.81366-1-majidhhdri@gmail.com>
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

Add the QUPv3 wrapper 1 SE4 (0x4c90000) GENI UART node and its default
and sleep pin states on GPIOs 10-13 (qup14) for Bluetooth HCI on SM6125.
Use interrupts-extended (as in sm6115.dtsi uart3) so board files can
append the RX GPIO wakeup interrupt without deleting an interrupts
property.

Register, clock, IRQ, and pin muxing match downstream trinket DT (which
dedicates this SE to Bluetooth in its SoC dtsi, so the pin states live
in sm6125.dtsi alongside the I2C/SPI states). Active and sleep pin biases
follow QRB4210 RB2 and QRB2210 RB1, keeping RX pulled high in sleep for
GPIO wakeup.

Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
---
 arch/arm64/boot/dts/qcom/sm6125.dtsi | 72 ++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm6125.dtsi b/arch/arm64/boot/dts/qcom/sm6125.dtsi
index 5f558b54807e..55f44c000e65 100644
--- a/arch/arm64/boot/dts/qcom/sm6125.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm6125.dtsi
@@ -669,6 +669,66 @@ qup_uart4_default: qup-uart4-default-state {
 				drive-strength = <2>;
 				bias-disable;
 			};
+
+			qup_uart9_default: qup-uart9-default-state {
+				cts-pins {
+					pins = "gpio10";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio11";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				tx-pins {
+					pins = "gpio12";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-disable;
+				};
+
+				rx-pins {
+					pins = "gpio13";
+					function = "qup14";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
+			qup_uart9_sleep: qup-uart9-sleep-state {
+				cts-pins {
+					pins = "gpio10";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio11";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				tx-pins {
+					pins = "gpio12";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				rx-pins {
+					pins = "gpio13";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
 		};
 
 		gcc: clock-controller@1400000 {
@@ -1191,6 +1251,18 @@ spi9: spi@4c90000 {
 				#size-cells = <0>;
 				status = "disabled";
 			};
+
+			uart9: serial@4c90000 {
+				compatible = "qcom,geni-uart";
+				reg = <0x0 0x04c90000 0x0 0x4000>;
+				clocks = <&gcc GCC_QUPV3_WRAP1_S4_CLK>;
+				clock-names = "se";
+				interrupts-extended = <&intc GIC_SPI 312 IRQ_TYPE_LEVEL_HIGH>;
+				pinctrl-0 = <&qup_uart9_default>;
+				pinctrl-1 = <&qup_uart9_sleep>;
+				pinctrl-names = "default", "sleep";
+				status = "disabled";
+			};
 		};
 
 		usb3: usb@4ef8800 {
-- 
2.56.1

