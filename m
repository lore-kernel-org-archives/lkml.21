Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619028;
	b=sZbdGcw2f7D3nJUbkybT70f38KfBK79ap+v/xzc+OWIaaTUnSTv51l/6dMN+HuIC/9d0
	 Kqmjf/5FjlwrJMC+3D0K8BD/2Sw+k8nKr9QQG8bPhUJpUqf/705yt570reRFec0toFUkQ
	 /5qYtvJTYrHDUl3uNGv1KpSokrAP2f3AlBAVCW7vGmU9KmDa+ICK+d+rsoSUhoekiG8+A
	 T3nqS/EUpJTKP93HEFky/SUAAK2xtuQ4wJd8/SHLnvqwNKwq8eYSwNyU2gDlaTEGDevaq
	 1nH6+wa3G2H9hsL7pYysB8e3g38nfqDpw2F3bW3lYAGYuTN2GhJBsFKL0MlBPasGsZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=;
	b=N9iuQBaKlcpaVNosMX91/yVdn27hHfuKYkRBoPQK5EfFWijik3ZRmQi0/DYB07tk450W
	 IQvwK8ZSxXbKy44/PMWlKZ48Tuui+VtAxqi5GhKNaosqpfenUfGcXV9JSuyuF7yOGAFkn
	 IMFD5L93a97DFjm7nDe2wi04fypIQD5yLcw85XeJ1PxzKpNvUfPZcH7ibcKhxrT8pMn6i
	 m45AZCMU0IJbZwWlOIpK64ufEoo0124Clo6bXR8izPl20y4tY2TWuq5WL8bo/w17g1GBH
	 EPFCv6AfZ4xJzyd+AQwvvN8wu88y19rCRlbESHZhUiZ7IaC6+YqmmMdQO+sdDt3KXbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl39vL54;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 102A7606A69F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 102A7606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl39vL54
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso45710305e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619026; x=1799223826; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=;
        b=Pl39vL548PwPShWwfvOzwYCtW8Z/J+VSZkPiq3/2YrrKUDDqAMFDdHe2m85xWI9n/W
         bgutH7cmGl24CfBTGWUdmNmv17wqKQh+hfmU8h+OJW40xH4LRAMkN6+5MkdA5zuRbU5g
         XQOLW1LsN55UY9LpWLfwAx2bDBezvAjjsMwUUZTJcI86qu0FjbtN0r821WYlwEFEUqY+
         bXwW4Gm05W5oAdoxGIlukTDzIXqw1jXeTaLsHiMGe00e2IqeKmM8H6imP5BZ9R8UMXEP
         6WM562q1wZT3gIDQVWl/IWojPK94jbdPIKASTYVjWoGa3/s5oC3a7nxrFiqBn4OGZPoK
         1ueg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619026; x=1799223826;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hatxQBx+wWupw1FVr/uPi1oM1pNwLw7o8VKi8OwBLwQ=;
        b=0XIf7pMlFQ+UB+wI4P2YQ2ePOnlhAdmCzFZs9pjUm/aknmrKnBFgfmFwd/wKu2ETmp
         Jy4fCy8nfhT3lE2SylN04cmidq+lm8zy2NUP7dHVsM3A+Ek3ikechIeHnd8UW6Fjl7s5
         I4ktlD1sSMRIOPqovcSNY9luj/87pTCS/HNwAf7tpKYpu7WgkPRqkO9KjBYJ1002+zYW
         IPFS3M+DWPvTI36qBG6TVcqdf/+yzYXU5aCFtcC3XEiK71lztWCz1VZudGepdV/kbGky
         Q45MYv+gFHKKwqMdew82N0+5xSrGtaX+SozSESvSu06ETTb4396I7wojECRUz9wqcu7o
         9Okw==
X-Forwarded-Encrypted: i=1; AL+hErFMkZZQ/IyoHwpFFHwKnmvcxwrvVDvGj/TOctNQPQf5L55Q1Ze/wmqwL4uLLvSyXgYNXr6Y9igSnpXNMtw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAo+YZ2C+wm4UPuuDl+UNse+qEtLZk9kDpPeXn/5dYfjLfuM2G
	sQ4yW/zcZ2kZJo3EXrY7xd860McWRxIhKuSGty7y+42/zvgSNW6xwqfVK7Tm5HvFT0g=
X-Gm-Gg: AZFdTZdg5k4GirbxTWv4t/bHGxM3+2jlmcR8S1quyB5EhMG0cs6A7YFJf+oxg8gVBi3
	MQ97fjf0blcJZ5mUTb8ku4qu909dFyxmSMzEgXG2zv5DvpQXjJQxgK7UWSu8Jy8vwXJJsoByN3k
	nd4eBitnvIRcuqBvDl9x7M9PsAzBxHXxI/VCPKwJiQ8mKQwgACLf0OKVRJHEBNrq7nfpVmwCPNL
	sXbhT9ZIICCUviVKZVJL017lfO/H+qk6dPqZfLDa+AO8jVZFI5sqG+1tmLpvugpkzy6mcmRPRYS
	C+spI5WW+hBmOpZ0RRbv5iY2QdMjCfaGYiNREG5Sdq6A0eJ0uY7zl+AYN2/x4st4QEImuuVjWTE
	4R6FI9KWy+FDnaTZGM6XU6f35mNjT5tgwCzelPp/60YB4CvZRCnNios/5XCdvUKr5jpSrgvHtVj
	zzgHsNFexE4e+CIoiWdAi9nXWPw8qlQ7twjcYD4cO/eB28sR+sB1VjxvH+emwTHm7ARlWnu/eEA
	/NKtS6XNhmn9kqCAYTkagc3bjuAyMTMeEprAKfrentCGXufCzR2oclj2AK35a/8c0tuZY6ulXzj
	HirpZjqKe0zjyZS9i41+e/HAK5BuHpZVQBCkPaCsOuftjDhZ
X-Received: by 2002:a05:600c:468a:b0:4bd:8d8c:26cf with SMTP id 5b1f17b1804b1-4bdcf8b771cmr443170545e9.8.1798619026233;
        Wed, 30 Dec 2026 00:23:46 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:45 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Date: Wed, 30 Dec 2026 09:23:30 +0100
Subject: [PATCH v5 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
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
Message-Id: <20261230-magicsee-c400-plus-v5-3-6e6472dd33ee@gmail.com>
References: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
In-Reply-To: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2

Add device tree for the Magicsee C400 Plus, an Amlogic S912 (GXM)
based TV box.

- Ethernet uses the internal PHY in RMII mode.
- The SD card detect GPIO is unreliable (electrical noise on the CD
  signal), so broken-cd is used to poll for card presence instead
  of relying on hotplug detection.
- Bluetooth (QCA9377) is attached to UART_A with RTS/CTS.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d8..18feee7a4d68 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -76,6 +76,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-p271.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-xiaomi-mibox4.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-gt1-ultimate.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-khadas-vim2.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-gxm-magicsee-c400-plus.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-mecool-kiii-pro.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-minix-neo-u9h.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-nexbox-a1.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
new file mode 100644
index 000000000000..bad9e112975d
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
@@ -0,0 +1,40 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/dts-v1/;
+
+#include "meson-gxm.dtsi"
+#include "meson-gx-p23x-q20x.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+
+/ {
+	compatible = "magicsee,c400-plus", "amlogic,s912", "amlogic,meson-gxm";
+	model = "Magicsee C400 Plus";
+};
+
+&ethmac {
+	phy-mode = "rmii";
+	phy-handle = <&internal_phy>;
+};
+
+&sd_emmc_b {
+	/delete-property/ cd-gpios;
+	/*
+	 * The card-detect GPIO is unreliable on this board (electrical noise
+	 * on the CD signal causes the card to be missed at boot), so poll for
+	 * card presence instead of relying on hotplug detection.
+	 */
+	broken-cd;
+};
+
+&uart_A {
+	status = "okay";
+	pinctrl-0 = <&uart_a_pins>, <&uart_a_cts_rts_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	bluetooth {
+		compatible = "qcom,qca9377-bt";
+		enable-gpios = <&gpio GPIOX_17 GPIO_ACTIVE_HIGH>;
+		max-speed = <2000000>;
+		clocks = <&wifi32k>;
+	};
+};

-- 
2.98.0

