Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914730;
	b=SB/wDfUE/Okw/5m4TLCwQ7kuiy0vTCoDCSDGw3Wqv97/VYvAiLr7wHsU7jZGg1DyQQ0h
	 FKGltdnFKBvdFIRvZJghvEpwvWCPcS7LEzP4mIHAudLKExnhaVlnux9zpa2qDHpE/wiUZ
	 zZPIe6fcATdm+0Pj46B1Aen9g3kg0NDu4mJ85fJAVSicOYv5PhG97CcN6xR+qYeopb26J
	 PnqCOkNJBwhBxA3+IiKCFEyskqwOLfQq5xBnhLWzLtbAey5751OdB21fDHwUyjbgiKcsG
	 pkK7ffU/AGFARUEUkuUi4KodB910xByjgq1DsnD6duV1iXmIntzHPi7nGEk5DXPGTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
	b=AJip1h4ONnzjhQBoUgzpP4yTMyMZ8Mdn2ase6A9+l5Uxjpqw2ll3l8WqHISK7ZnzMOuC
	 Fn7t6qKMrqPETXgkTpN6fxYQi2pAdWV4tw/0wcmvwzMKFSSo0EIgpG45ZWsDUk7EhV+DR
	 kF0EGp66saDuIo91JXAU8eqxC2cgqSOnxGnqozKk4ep4JP79B7YuPe1ssHTdusWtUPHfF
	 Om3knmVgMp1UlU1iWuC2ze3Z9ynIBVCJiG7pET3yeEfLGFcL/dgVtghrfHXYxGBybs96X
	 l5i7kxAoHgS7zVQ4px1VOhBcBDe6keV+hSGatBTv1lgOKnzdkufR1lllvDiz71udwjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d9CnZBOz;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D10460A3836
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D10460A3836
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d9CnZBOz
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so15620965e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914729; x=1797519529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=d9CnZBOzZt9lp9AfQQT/0fIFJxSSChc/8dh0hVvkCVupsITVNUAjdtKnmCPaZ0C8b3
         b9ZmorbfLgYSufnljdGX74yheyK+BhjbxFfPn9qaTcU0ZHJg3KN33t22ys3NrzJYWdw+
         Ev8JrkEZTPlvyWGnRantAfRyHzL0MzBz6hyPA9WqJxz99rY8t6D4jbPU5+6t0Qk5CvK+
         rriRiK9taJPgQK2OtwFYbX8iy9Vbk/RVEIV7bMpPeIe2X/27wha8teBWv0Ko4WplDrpF
         umNgGtAYJiQq1XJosDL8rzABzTZJ4qksuMx73ffRy/U3EksvnrESsAmFIfM60Gkh1z7/
         +hJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914729; x=1797519529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cSP2vK2fsW9W6k0F3HJQVM4kL/jA+vK+TP42GrJKUnk=;
        b=emASlwtDH1G0zfgqA4c6S5MjNMExOxh1wGwCzeyXnA0fMgv/udXp+dC166b092UQ42
         PSrNTQQdE9atyMj92EuNLNqnFl6FpA65/czuWM0AWtopIdSpAv6Vvtg3vAYXzBAdUJGI
         uiFhWXot7is/ePkrCymZDtSANJMq/wu6FZzfkckahzjdPcTCpfzEwYu/zmZmPx9oe5kG
         xIK9hiRdH2XIyAic11uLgU1udHdz5VIcEIsY24ciVaqkbMtARg4s6KXXMwpHzg9lZ0Bh
         /xbmAXf8CFbaD/co24/QA3dEYhMNMEbXtSAmnbr/XrPqoOWFQWqOe4fz5WdwemYT+DCA
         WnNw==
X-Forwarded-Encrypted: i=1; AL+hErHAhwV/LJ//ca0P8BFf7j2PPInHYx+hJoSRepDI3OEIXEd36Ii0Hdbaa/LUjyduYoX1Wcfp50YN/yzCGkk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YkrqBApGfhFLBi1g9Du5J1JmKpEAEwatNfHxIzy4GbkGKgteU
	xt7DoQzmO9MfA5aLhqoQ9OwThzWZRba63sdbK7BsqgX1YbxZg/Ttz5DvTW3ltBErx0o=
X-Gm-Gg: AZFdTZel48+kGmzvac/nMBxRIktjA/2mmztEcBsccD0WjecdEtFZY5ss9bvD/ZOmrH3
	9MpPeYPOdVXEgQXaPgdkrCxeRRiQWB+NUGgu2nuDus5OkSLv+SQpMk5z49Eif+pJLopVJI1r0jG
	v0fMtDJa+wZvTn0Zrw7N54oUAztr8q2U67j7kKxZ4hlXJ2poBhcviQ2WbfI4iKQi43/H9SgiSUb
	fslWXCD0O1tYbzDZ67G8U1cV3qqZR6SlHrmZ+8drUsyNY0ucL2Yty20zXXmVuIsS33iiEVa4cgN
	QdTwhUpyxrvmnoZLP3CWpXZA7YWvBDavZdW1veZwqfqHKwfW/VSu4vhDnemJsprME1TAbsApTsE
	YHc+q5wfwC+aD9UNQ7JZSz+xU6mn70li/md5q2UYcsQwV4rbeanJcB2SY5kCn3s0C4a8cxcAMD4
	k86E3jAIg5Lelor4Z2X+c5D19ErI3VOptVrsf6C4zzszHuJc8pnhiRXvr0eJbtHo7vR8L2aKoTh
	iG1hBDTAFUjaymaqIKifBT0rahv4gEn2j4dlfO+5p49Xh/KBFSfIUWsOLLDxR8r/Kss2R/3Z0Cn
	MwzY/QMmhQi1lN+2d07mIrxqFMh+OOUsf2NrJ9kpBEnqUjKqnJApTun2xuVHx4ZszRcb4IdtQe2
	hedSkp7d5oOiXv4T+p3fNrDcKR9zeUujAy0Oo
X-Received: by 2002:a05:600c:4694:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bc0ed24d49mr116870415e9.14.1796914728944;
        Thu, 10 Dec 2026 06:58:48 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:48 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:38 +0100
Subject: [PATCH v2 2/3] arm64: dts: amlogic: s7: add the PLL clock
 controller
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
Message-Id: <20261210-upstream-s7-clk-dt-v2-2-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

Add the PLL clock controller of the Amlogic S7 SoC family. The fixed,
GP0, HIFI0 and HIFI1 PLLs share one SCMI reference clock; the HDMI PLL
has its own.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 69dec312e7d6..79bfa03ced9d 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -7,6 +7,7 @@
 #include <dt-bindings/interrupt-controller/arm-gic.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
+#include <dt-bindings/clock/amlogic,s7-pll-clkc.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
 #include "amlogic-s7-scmi-clk.h"
 
@@ -161,6 +162,22 @@ apb: bus@fe000000 {
 			#size-cells = <2>;
 			ranges = <0x0 0x0 0x0 0xfe000000 0x0 0x480000>;
 
+			clkc_pll: clock-controller@8000 {
+				compatible = "amlogic,s7-pll-clkc";
+				reg = <0x0 0x8000 0x0 0x1e8>;
+				#clock-cells = <1>;
+				clocks = <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_TOP_PLL_OSC>,
+					 <&scmi_clk CLKID_SCMI_HDMI_PLL_OSC>;
+				clock-names = "fix",
+					      "gp0",
+					      "hifi0",
+					      "hifi1",
+					      "hdmi";
+			};
+
 			uart_b: serial@7a000 {
 				compatible = "amlogic,s7-uart",
 					     "amlogic,meson-s4-uart";

-- 
2.56.1

