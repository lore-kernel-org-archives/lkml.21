Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349473;
	b=zadXCX2j9pWH53IAXhuWIZU0vvM6l6YuSBq66jcTNsfqE4u6lVTWvlHa7B44jSTP/Pc3
	 DyT2m3RNSotSvl9KwjWbaZ0qi+c0FdoQjWg4jAtben1gz+yb5PoTh7wUAZNQc47aLlbf2
	 f/qIFvzSD0FomeGuMAH59izqWQhJg2lW7opAW/mdUil55UzXWbirP6/1MVR7OjUaE/Paa
	 UcXS1Dj7iD+Jt0tjiJPO4XPsUNLBXnmFwR5lbO/FRgmyx1750FwNmHJ3FTtOb+2tFIR6i
	 0L1Md6dk859o7pp5x1Q/OjEWBbdYkLHlftb0K/r2HtTDdRNc/RwrglS9ADr77aUvTOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
	b=WM22Qz5/FHY0Ahb/h/XVu0OMofRaun68yh078WVF3z65AVq9TrJVR1/TcUUQnT83j8su
	 vKJaAfAAPa+/KVY7/SfsTa+Srr42GzrpX4otBpzCyKXWqMGmQONQiAcJ4QjDoS3tAki0w
	 E5fNdSO1b8i/GnjwRcRmbwU3GzLRnVvQcW9tOzX8qJza1YbpMsIgjTSCPdiE4TMsnUlq4
	 Dl2lBrxZ2yis+DDcnni+odERu82Rw+oWrvhIuBy9Z7KHOx49qCbLn2/C63Z7dHAQg7ETN
	 UBYfvtf1O9bTVWhUN2D3Vxx0IRkVakqMc4XJps56yZ1tJDuWrjgrPUBUEWdX5jkh80w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QDvg+unu;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B3E606A698
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B3E606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QDvg+unu
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55410acdb0so136744666b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=QDvg+unuV78x7y46o4sQ30Qn7gezMGoSMEvv1xfUeZSqJtmKZaZh21flQrBwHKvEwr
         MdocMv/+G6Fx7VNDNMGqR8liLhzToHuOu9/M1iKzTpgwB0+NncKZhiaKkY+L5zZ5XTXL
         H+SlOSSoN13cBMtFCfiEF65u0/WnVx+bWibIMShdF7P8zZBXqRQe4bnhAx4tQcOwf4ik
         r8sM28VNSF8wJiVmJCFGAi2GxFU9A7ZEAGHl9XSyxywNB9lQeY/IbIoww9Ci/3VunGaJ
         1cqb67pUFdJEaMpfBHedhxSpF5YTVlqJMfW2WSVy45hOptR3F8iMqD5j85bXUym+hh98
         evCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=00IFCqz9RR3HNjQJcjHSRbzwXoj1q6yFJOZWPOJQr9tuye3uSv2LASobVesE1yiLKX
         wrt5D8YfSE74ax7yO/ebt6DWNCKXXgM9impwMyhEnCn9MDxYGnOimi724vpbiPCgEcR2
         aw0R2BpPgocXAdbTbBi+rtnykuEe4Nk8vnoJHwkNzRmKsQlhudU0ZTokSC2e+rO1Ru5Y
         i+dybT6MJ01nzSUzX396BPZrrTXeAclbnfHgy+VzzNR/lbFteaskZTgSBh2aTvoTG5Tp
         Qtl7cM9JghAWM9hMmvlYsKStPx/Td0GNN1jLpK+BF4E/UNMZ6O2RMI3GcgS4qdQH277l
         gLaw==
X-Forwarded-Encrypted: i=1; AL+hErF5ord3Lfl5gfyPDdZ1eyxO7nP4ELbPHkIToBw0YVVmTD49Cy9rqzpEWVzM8h3W5vXfF8EXGl7A+PbZKro=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxozZUOzo+m4DkTThZaRdH3Prlf1FdY2RC0f/w0sKtmtXNFnT2
	rcligF7rg45cZkl6rXlrxecffrKe+8nHk4HfWi0l7CpQHxq94WVXHUQA+wV67ZS+vcA=
X-Gm-Gg: AZFdTZcVCYTECm3GoYAQYH00a3UIUA99jKDmbC6vfh8qlb996cYkLsaB43ejC0YoUY6
	AtEGP8nvmCOdOuKuYZJ18XBi7b6oc1DGx3N8/XUlrJR1v1Szl8RosuNH2OQIRps301tucastkJ8
	tZDql0PH+ojuVVcOuq1T/3A47abC6g8VubpfJsDGtWmQDYdJYl07k0jarrSnS+kHNPGse5pjUe6
	iFt8RycMAO/4vIhG6MEI1p1za3xQf11nlWEDEC+rjD0diGOacKqc8XC4+ppkXt7YhWFVXkGGbFf
	lNsgqd03KRrOFsqLCUMlGo/jj1hedv21sid38Vw5gkSnGuhW+aYEfUoZnoy4TrZ1HBut9W4/iF8
	HJfbWE44l2Z2j/Cg4gETCVk4yuzngWebpeuuiNzVCM6byjGNYUrKj7+pYcMcpx4UcqoUKCt3Za3
	wFeNOlX9zoir+3ZYHUqSWwVLmPVedFvChOwYtCSzDZ78iSFPA2q2BIxXwbFA3ia/tnXpu43xMbd
	ARXqsZzapDYe72djRzJQ8kIVe10zlg/I7I18AoU48Q8hGuBNL9WX1nDwHA0Y3p+TZqVf0rkg7y4
	pjynSr29Fs1sXUjwrbgZBhGF80l34v99WE3IJND/p1j5pRTvdcZD10HyRGXZyjdqxVN7qfkpYLf
	bX9UeuKbjYnuIUgfJqo5moQLfJy1kunEgeyxV27A=
X-Received: by 2002:a17:907:2d29:b0:c55:9a54:403e with SMTP id a640c23a62f3a-c55f3a7bd67mr747277966b.15.1797349470714;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:20 +0000
Subject: [PATCH 10/11] arm64: dts: exynos: gs101-oriole: add power meter
 and hwmon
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-10-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Oriole has two board-specific S2MPG10 LDOs (ldo14m as avdd18_tcxo and
ldo31m as nfc) and an additional shunt resistor connected to external
sense input VSEN5 of its S2MPG11 power meter (unconnected on Raven).

Label the two S2MPG10 LDOs, add the VSEN5 channel node
(vsys_pwr_wlan_bt, 10 mOhm) from the downstream DT, and add Oriole's
iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem, vdd_aoc,
vdd2l_mem, vdd_aoc_ret, vsys_pwr_display, and vsys_pwr_wlan_bt.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
index c5a3958c2320..f3ad7a1f8f49 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
@@ -14,6 +14,36 @@
 / {
 	model = "Oriole";
 	compatible = "google,gs101-oriole", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>,
+			      /* vsys_pwr_wlan_bt */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>;
+	};
 };
 
 &acpm_ipc {
@@ -51,3 +81,24 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg10_meter {
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "avdd18_tcxo";
+	};
+
+	channel@2f {
+		reg = <S2MPG10_METER_LDO31>;
+		label = "nfc";
+	};
+};
+
+&s2mpg11_meter {
+	/* VSEN_P5 / VSEN_N5 */
+	channel@2 {
+		reg = <S2MPG10_METER_EXT2>;
+		label = "vsys_pwr_wlan_bt";
+		shunt-resistor-micro-ohms = <10000>;
+	};
+};

-- 
2.56.1.987.g2ec0ab4260-goog

