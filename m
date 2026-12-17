Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546862;
	b=4PKFucQNj4N6cm2OLHcdRiddvHe84WqLPm62sPdd70bNapnuC6d9behbamGF0TPMq5hx
	 bKen1srh4mvxru8hUx6H5rvJoNpwoa8/hUr3nlv+kT4XyOdjhzfv0I0vzjpoXTnWGFHfU
	 5KTjG8ZP5G05ZG+aKauIdiu6i/KgPFxSOvIrGIPxY17o3H+cIx2D8c08CYAP7urWm+0qB
	 eSpSTe3I16lAN2sdA7bIBdzfg8R3J3+96CKERIVQUGAEEG5FPPrOn22gH3Fhft42S9iFe
	 vA3SnEYwx398mHzfWlfxocLacxexqIKe2lpzYsei9fAXANAA9xUJephkGQ75s0Ze6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
	b=sFMRFIQaS9mbTQqDvAI8e+CfNX3Zh3zAERfRx+JvCVpuhTpGqIv634d/okUwYw42Sqw9
	 VRcOy0sJUsxtMZ9h/RMFOgqj4uMVsIy5n7wfV0LRDyD3/1ET776yWInsH2NnLTkBk9RoY
	 vYRm4o+Bsi4L21boGL0b31HuMzrK4Dx5oBsOcoOYuY89EAhOmme3vukEc9EQMaU3NSMtT
	 cAzG4Ie8BHqtm0ygwnepH51NOUxmxasq74KDdy8V5yTUCJCGSgfW0dX0X1WiIszvigSSM
	 fB3qq17s6oWNaLCKC9hDez3/StxH5e1l6WArTDUzDEik2+T55bUib4pfzBNQZzyQHBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="WiIkkMU/";
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A9C660A381E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A9C660A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WiIkkMU/
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c56ac34384bso160305466b.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546861; x=1798151661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=WiIkkMU/1vPbddZpISGTS/on8QZbkxSrdr367JibnX9+nBd+MndwevRxdVmIRl4tL4
         hWHIssBAjG+knriV6zMkKSX434Y9SiPs53DKp12ApD5Y25cEjhFNvqk0ZvKTBwCVG/E6
         bTFSR2gmYrx4jlTuxI6oN8BFV2j2GHx+A1ydjgLGdIkeIyaEBRFRKnWm4aPV/xAXx8zZ
         yBH6oVxzBK0WliGIOKnCZKy7XbpV4C00jwq2tY0x7La5RejijxErJyI57dGPXuojWijr
         7inWJHezFpSLn2bLHfU7WNv4i0X8uNsaW6aEAaM/GSmUGLaiSWNXod6P5d8PvzCK/xKD
         o1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546861; x=1798151661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=jAHZ+/wCpxT1hKJ4lz+PJS09WwTcsnWyTaQLm1t9yg3FnPGiSHB6jnSpqhCzq5aF5x
         E4doo3EHGuNC6SuaxlmyX6a4UMRxGHKmnZpJhgtZYs6BZuCdEFC/YeDzJKooaheQDTP6
         6F2slrFUzons/t5pPaBLsZuog0EgHUsxoro1uMcHFaudIW6AlC4M+9T0PzPDy+Ufj30r
         bxSVEyt5F4w+7zqlEG3Z132w3758zU+PJXqW2PLVRC9J7FxVe04hXcVfkSMv74C85u+F
         Z8TNyGP1XM22bEWt0s+YJ7hojI6saSHSerQC5Gi83MLTL3BZSMEDxXC3UORJydZOLDHF
         Braw==
X-Forwarded-Encrypted: i=1; AL+hErFvTGYRomlU9aBujQ+nhsQh9lT5RTFODRqV4GZ8dk4ut4yK/URuvHio0AahODVQLwRIk0bf+qOH7i40euk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Ks1pyUUjF4d6CSG2HqVNMlPz74vopEBNpM4fJ5NODJGzyHEN
	WB/hKHakVLO/oFeHG+mWEYbbLaM7bwCH25DRCDsmuAAw0w3keQAjlQpsNX9BvSRvVTs=
X-Gm-Gg: AZFdTZeZf5zpiOYQlQ7LFvIrZlilZZsdKSEuiP+BgXWRM9XsrDXXMzHTMzMApb8VGJR
	S4YnPYElsFkH4drceQQh/uc+ZdqcfbjYGBmkOV9i5+QPSTHOZfGEs/3xjiPGSbkMpletssTgaew
	LGMAsRaJg5qT4cQUGCzxzgY4f7ly6beOh+niIdrXr80xbiAKbffZbTJGhvxtDxLhdnCJxNocMlr
	Sq7TOJrq+EouZgH/10fR2OYi4WA5wmSTsl/UF2nIO8R86D4COU2KZVQjwZOBQYgw0qEeIwBS9PI
	bqxZUZtUehjqmTNkTYyEhyr+i4MOFzt2gedmMf1NTelm/DkNAuA+lujw6rcunFPi/wssucrbMtd
	eHjkEi6YK6fGSvxilWRHFhHIY5CNc9iOQCui05mxOXr7Wgami/8WZ3CCafzvfy3Yh4TngklD9SW
	eznexu5w+K8KCJycJxYntdAbRsg3s4UEBMohSVL9MI7+7CtUnAbbbF8YDx0ToKKpeoQOE5pKPCB
	dsj39SIEzpAc1vg+TZszG3FCNegeJ+FzRw1dvRr3Ho6+bxr9hUOTEhIG1ADgXvqr3aXiMbes7zj
	Yg4okqPuYtRSNWilq6nFsGqnB02yuoV+npcDe2eIxt0cyEteo3IZeTMA1x3zRTPLQgH8WT16L4g
	1nrpD8VLivdz+WiKTbXJu146Md6WtQoG9bvZF438=
X-Received: by 2002:a17:907:948e:b0:c55:a79d:3ffe with SMTP id a640c23a62f3a-c56a36db3bemr244543866b.27.1797546860886;
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:17 +0000
Subject: [PATCH v2 16/18] arm64: dts: exynos: gs101-pixel-common: add
 s2mpg10 power hwmon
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
Message-Id: <20261217-s2mpg1x-odpm-v2-16-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.98.0.rc1.299.g237ac43ce3-goog

