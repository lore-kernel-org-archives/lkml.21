Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071466;
	b=o9ult5Yq5L1yIcLFJnE/Vtj7Kq7tm6AaBEtxbxcGxnW1GAasV+PApiKgIvRPJ1o2jO5v
	 EhAQX5MsKcA7i0ChGazVPUwCg/ipgNZYKQeZ5kzzQVnz3VQCDY1nnrOMaXPnjxyg0hTuo
	 +h3OdrGfUc8XjaSp+8rQ4OU4+t+YqKvUEzmM5/CCdoO8FT4qj8iqJg/8wDbjprk0s0GVV
	 aDBAquKIMa7zt2gSt8TGeWdbSGbBje5VTDTNLtVY9srxZa7qKHY6Vw8roNqy36g/AQVl6
	 JQLCwLAlmXfsAo7cv30/2pxiNKDyZhH9E4tkNr6rXAGnnTugBl7pXTVU50zIu5cnI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071466;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
	b=Co7ByBubS2VsRAXb+S/g3hrAR5/yuuvMwvKIM91uYyOa4DpmH473RQWa7lhNuE0rVmME
	 EVZ1s7wFi+EzmE2wFLEjMXpeJBvURoASLLG+FjBkOEpskgH2qXLjD8+9JSle353xRSNiA
	 ps890TfE4p4q7ruBlvCEpYpiWQHNNewAwtIkxnrxLr2vbANBBpiqJCm3/dwz54qGxCOWi
	 wE2I6bDkqMSzhAnB0fl8PqL2udLpEyEISFSQJbn5sUwvNVTLEOvkDGX/Fi1L4+qRJGDv4
	 XWA5NQjOsS1sQtwn/elDrjjobUm0PJRMwkhKzRbb+1Qqf8ya6f0bYWBjvjdzIxX0NFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC98960A260D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC98960A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso15203775e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:31:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071464; x=1797676264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
        b=CeKnazGyBBs1itjbsxajGzQicqxdzN2MuJCMbUyS1uhkCsBBjoivyavRQ1E+ZlUtH/
         GCjF0zZ1x4HffJ/yg70Rkkpdj/68V/6noPfUai3KVTy5z3spjrLkBDt4T0inYNJW9Rgb
         DPp/sfHEIvameTtd2ZKSbHyWV/n5/g/6sUuYXuJOwnCDk4ld9+R9Dh5jdgHmoeQ7Y8qY
         RN+XokT0PhgW4VRh2OW0+JhYh8ydamBdk8v0xp0joGgpu90RAOgRatymwEOWH02/LHVI
         RMwAd9l7hgod0xO/4M7nnNCwEc4VTdyk6VnkqGXL97sBfCaYbnksz4f/MENd6TSHGx2u
         9GAw==
X-Forwarded-Encrypted: i=1; AL+hErEgDUDIvhQy4CXPV7JsUhSX8Kh/6GFU329t7zNi8iPBhKYmdRwVbBlBk8KytrOSMNl2GciEXeeuPz3joYM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IwHvIcxYTll8PDZoRZilyrBIGLrJTj/oqVwsQsGaz6PYQyx7L
	F3dz6sWqRovZzdr+0Hev84E30C50ytRmo9tUV/jKYur7fUhea+N/WGvN
X-Gm-Gg: AZFdTZfLk4Y/wefm9O593Tk7mBdZFaP9KfZuYCwaS6FIYzDv2ML1yoJ0Yj5B+xvDQOo
	mC29kHx1XDGfZVX1E3h7wW0kOrwxCkVNBbIFBqOUhLQUkOtloCPxK7DstHnVnY4+/jULmcZrrNk
	TSbrZcoSTXBO2VGKUhk3tBYVlNa2vzQR3SfIIb8Sc3uDX4o8E29WoHIZd8hA5lluRLzgUdCxzQ4
	75J8y1PjzAPqPVXBmhGWlYGKM7tAj+EsUkcLsGdrw3bA6iB6aPM7onrClbtQSJApv5ZdOLqPV7I
	+j2nkbf5Bi0ESfsnRlsxFOWYys5NTfbFN4LS9X1zMbczUkrhCSG8iV07Z/12Y2wn/3D97btw5hD
	HXSiaBdk1X7yxFxBZxZ4yvs6Bw60GgwUg3jjBzYgwJq/7pXIerPYFbZy84cKwb81YnNiyUzwzuB
	7i1zZ6BFTV9zHxLHHAHHCEyaFiEaGZSH5kkG1hX0ReyBnRTPjOdOuqHKdYQyDuqY4QpRABGMg5p
	wd5GVsUvRo5aO36Sq9TPbBSmSKxUSGe0rDA4kK2+j9MbF97j+izXflQ9vc4i+Rn+7/NQ+LmVHZd
	5D3jXpKufg1ENt58t4DMgDRfM2vBzzSC3Yw8m8z/iWj2viG+pA2aVae7icEXIopWufQEpnKjvaf
	EcEkinDnNZ8lXsZ/INpU3gXmO
X-Received: by 2002:a05:600c:4e56:b0:4bc:3188:e24f with SMTP id 5b1f17b1804b1-4bc3688fc0fmr12167515e9.7.1797071464025;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sat, 12 Dec 2026 10:30:51 +0000
Message-ID: <20261212103055.170862-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..28c98ce13526 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1

