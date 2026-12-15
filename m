Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349473;
	b=iNCFgFEUwmNmd0n/Sd79hOAWzn8/ixb/7J8NdV01UM8GgK0yGvY861dafwVNuuWfUImB
	 pEttFBYQ3oCyy1CwGk7dTVx08ptN3D1a6hq4F7QA4PICRyfau3fPc9gI9aMrHI7Ey/UoG
	 Ns2qW9yUtjfoe35XGHHVjhmIRf0O5sGzvERomPnf7fxfh0rw5sypwsPt7maDjMU7P/I0I
	 sXPsmSw05tbGc9xqREc617C5BtLZyeCC6yh1kRjtPZpIQY3PirC25QjymUshk8e4GvmCv
	 p6hSGnkN8AZvZ/2k/JpxzQJ1o9wBDY6wrIAawxHvL1BhJViHe9tI0dv1gdIOAdg0Cew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
	b=QiPq6IKTf0nvFTTyYpQ16vTxDUXdYNkjohU5VWYm6OaJwcU9y4JJxhZVUyFEBZ4ZZ+77
	 xhBA0DKo3Sszy7P0omf8ygq/9p/+GVKoxChbjUGqaJ5UEFQzedPnoC8+gunND3s1LCYcN
	 xvKjRrnv+wTpBCCHPVPXhRJhcGBqtjUz/bus5QtDdlz//cxaLRf4Ry2vHFotbhGOwg7iu
	 Lz54WeMYb/vEtnVUzSdW3BfR8GKWo+momtQ3gsFBjcznDO4W039iYRqEtrjOuOurBJ7IL
	 faTfLwBJ6nnBtuRbZGTWmFOWgi7LHSvYIbWdgmLFM2GsHK24LB4INlx75oby/FclJXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLCqIQ9h;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C8760A381A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36C8760A381A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLCqIQ9h
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c566b9e2899so28648366b.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=HLCqIQ9hxvumZhdgEmaefLxtShgxdYDwM6VAB0WzU/bpWPk7kx+Qo1qASwToBvykb1
         i2Y/6Hn7R/3VQ71LggE5ye5VxrRD0xAGMzrBdP8RtlrjAZ/MedSzk9QyWXGDbS/X2c1y
         H6MB2I4OAEsoRmBM2tRjYIj/KaQa10KQ3zksODUMcCmyFw6yQsc44d5/xg6AOID1ylU4
         og+GcuiTqQEczmsIQJYS/vw5bRdL4nq29TGR8hkQRevEU9JGmbQ52Z/gab11xIShVk16
         OpzYEeQAiwYEZZ2WsnrDcykRS6upW7e02/GEpvbRx7VyPg1XMdxh8w7SUXaoUL5Y3cxU
         8YXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=frkFHAtYxp2q6CawiaLmoMZ1Vg37qLYEQ9LwhDgF8Gv85SAH69TI0Aqs5CkF7A3TF+
         rvYqSVl8EYpHMCJp1K7W6pWq5jGXGtAgJMPKdiG/YzrgS3NqHIoe2wYA2rw+/uxEmy2Y
         F7QBpAkHX0BSRZ5Y99mYYRCo9q8yFJU4bbr0BNPl6s24AYCNlcRTk1OocmaQKm2sJhtu
         AnuDahcZhprZVPbC7B0JTL/pzehJQczphgyrL/fx4v7WBrRXFjJNNBuUrIVxpI1wm1BJ
         aI1oeQJbWqkdd/T6nTp5/poQbEzAU09Zv4flGFh4NbGJDkPaS1pSI/OZeD2aGtRPZWI8
         8wyQ==
X-Forwarded-Encrypted: i=1; AL+hErHPOKxq7ojnbgsPZRQdM7xWuwxXcYuiTojs4hO1DhhS+xkyiIND6Wc0N8jFHhl1jfFO3LcbVgJKeUWxMwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJl/3qLhhJCctR8QB8uCoQFCfMurYhf3XBQu3vHN91lhX16qGi
	uzi2bMYW6iTkvs8QSHqCFwYRJ00YQ2coMLmtqocWl23CRyo8+9fJ9Mc9TWyqhPfNjZ8=
X-Gm-Gg: AZFdTZcVIFrC6ZL+rGALBbfDlqq3+/KBcXccB63wcwbatxM5CvegdX1R/E2TXuYAZf0
	eqP+tw2ByuFPti4xdwyy+qRFielE77qLhw5lWMStHIcDBufZVd4dW4Fybp2Mp1NN98aSt7f4lev
	n7gjJPRHrHnjHzWqgGFL8SDcxeXJVKdFC9qmpOGoh/igM5d/4xUUCJrEzfT8Sba9Yffv++2NRlL
	wnjd67pYs/U97JdWuBsj7acITqHpkvJy4Rt8owbJwAXMLbhlVHY0JN8D8zdQXkkuBxocg0XCN8/
	BkhZ+4OaILOJRoxoXtYlxMwy2EfMWFhkA7P8jL/fruxWZQCeZ8RNuI9IOqt9kMqII/EHKm+NpUG
	tpCJt7ZXEbau2hEzlgQA+GjWr2qtMMjBpbUQjxHIqwC5siaDBm0lD06YrKJUGx0vJ+cQsOe5V1V
	vC6V9xhk7rCzn2ibrg1Kopy3fAycyHwlQDg2T7RUt/jLVE9gfnlQGe5hYzk8YlWeldjNefiGAbE
	VueYflsVcMirNXZGtTjTRT7EGe6BB9aZb4dhDgIgprsY7BhL+62H6W1Af0srTrbMBLR52GLGtB5
	3iFSJQRK4vF/aAfzXLBn1HXN3yr55eSV++DlXoaxMwSLwP5Qi7ZWTGeoUwSFtdtK70ZI0oCuqDj
	LmnM1RfaIpO77HFynEfBXzmJcEsWWdqsGRwYMfEpN
X-Received: by 2002:a17:906:4796:b0:c52:1b7a:5e5a with SMTP id a640c23a62f3a-c564afe44c2mr236104966b.5.1797349471551;
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:21 +0000
Subject: [PATCH 11/11] arm64: dts: exynos: gs101-raven: add power meter and
 hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-11-4e28d6b77caf@linaro.org>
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

Raven uses two board-specific S2MPG11 LDOs for UWB (ldo4s as vdd2_uwb
and ldo14s as vdd3_uwb) and leaves external sense input VSEN5
unconnected.

Label the two UWB LDOs in the S2MPG11 power-monitor node and add
Raven's iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem,
vdd_aoc, vdd2l_mem, vdd_aoc_ret, and vsys_pwr_display.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
index 7c4273796a22..d2ecaeac3e52 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
@@ -13,6 +13,32 @@
 / {
 	model = "Raven";
 	compatible = "google,gs101-raven", "google,gs101";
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
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>;
+	};
 };
 
 &acpm_ipc {
@@ -47,3 +73,15 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg11_meter {
+	channel@14 {
+		reg = <S2MPG10_METER_LDO4>;
+		label = "vdd2_uwb";
+	};
+
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "vdd3_uwb";
+	};
+};

-- 
2.56.1.987.g2ec0ab4260-goog

