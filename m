Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944498;
	b=YVtueCOQzWnB3lyGK1ZXmdyL7Cf+tRBNE8A5OSeSQ9x5bSF4reNTi4DOy6gf+hWFoNup
	 UDVTHywGl5cXJtiCStafLvr6hcGYR8HGW2kJwPNW83SlceX+0PT6PzfnBte9VUILGbxgA
	 WDwWZHOi7z126VXMupCjwaWxfhXmGbEx3jHwwafic/pjnw9NgQ+tGPJbVInbonDdt1eeI
	 ZJmdZXewa8C7Ms7AR6HuFeTDAZyO2zp30BMTESFsnMystnBlgAk8Yo1/tRWuIj5SY12GJ
	 Bso+z5dOyXJe3RGfPp+naVTqW27eUzcTglMcld8NKkjmL5TisEYow7OC6136HjTKodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944498;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
	b=D56iWABgOMiYrLw0cBxBfCqltNf9ssQ9FJJ/hZ8a4Dr5VKXVXNgvlwfYWlgbd4EOTj1D
	 C0NzyeQU3WnQvmmuLYpCyGH7sffdsZfPLc2DxpVF5a/fA26cLl3P6bjR3cmikW0yEGZkJ
	 hwdPJ0kP/wwEsgvpHQEqBlf0enU9/BmxNyFC5rbPIfWbE1n+Im3QNI4g1CFfFsHLJUvak
	 iSjS2w8Al7axn403McwJ1Fp8o8ItsykEbIDuebMaUiUL8mizJ0aMWo+8NHABPZ1z/XSVm
	 Y9bJc3GXx52w7QAugSsmxu6dZaB+Z7OrntsoXXtHG87TGxVTDCEy6pCgCsoUx5AhRBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9B360A2600
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9B360A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so77293855e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:28:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944496; x=1796549296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xCyrGLZ7uBMgfqYsuhVwwqqdTc5QBmD6WqO6H1biclI=;
        b=IuBk/y4apdhw4sNuZiMoY+oVLzBDf3POgfftrmjcTcP8xnNGG3IRIrK0HKxn1nzO1D
         gh7ls2iN100zaiXLTF5Nz/weP4Q4yR/OR95SmV9/aX5zTbj2uG1jJNElDovXmssHv5mF
         YIX8nRwiACBOTJtpSVeJMoG9wFbzpsQZ8C49CRccGJPHqWHNNQeGYuPjIqJasIy1oF3n
         0huZzqW7ov6gAmAEvcy8NBspsvvj6wlpi+rd4W9GMLLxJTptEA9Sx46BYHVlWHz9gI7p
         TMx8N6MH8uBEVG3Ug8mepQxu2X6PSJXEAw8BrdgQ+I5bk0yK8DfhnBL0psXQBZcGaaXm
         GWwg==
X-Forwarded-Encrypted: i=1; AL+hErH71VTkBSk4dBoNDor1JB9QJzWN6fc77PH+DrymhIa9HSbC2PQuI6I81v7rgFHqqDIbs4wTnhGP/LJFWJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Srku2Cp0oqRCrpiizFnpm/ru3xmUDFa1N4N1fpfiqc94+tdfE
	LvGsrH/WGszeGsvJJ5y2lWRZ6TdQDh0S2mofBcs6UTX4310f9oSblIk1
X-Gm-Gg: AZFdTZcTUxatKCJLCNvMss5oZdx5/od7mKaniJCQFatGgF6z2DNJBT+J6P/rktNxVF2
	h4kx1rBfACdlHWsole79JOJkAe6px+e1ebgXhcL6ArlZLkJL3nhR3A0yHUnL6k11M6wNRLj6Dvo
	AZhTPidWdrLaNv4i9uO4QZAPq13K2BtMzD6hrZXEeoKLtwP9xBtB3WdggKj4eqgZJrEEw8ftp47
	PxYkgSzAcbig1QdY9HteNg1suQMyk+mbRySQw3q70sumfZcFFly6Fbmmg65SceEJSHUVzQs9uHb
	b3e6Y1iBOS5bI/OwXdBrpLmh571dJA5dYBT81DRRt3Wye7ieGciidvxW4ZfQ5ktbMaVhDRisOo+
	GI4G+AViEwx7jp1cVRNrjUydCtFIsnJeu2dzHTQyv3tw/2H5fBO65FXkl2BPsGtyUl3T6xqBMEt
	mpDscbX3lIJnc0SxlkWRmy5ls7RIbQ9ydk/oUibX2vLIu1NpQh/WhyTequ9rmVSQ414/nfJx9TU
	ks4nHuFd67ZwWfXPMViKTLMagS0wPrYpP9iuV8uqxjcpn8eIU/0B93oUw9dRrb2qgfRWi7M3/JE
	NVFxqxxitz7bvf4uuLqg3CNOSI4iNY211wQdRuxjHrs1i1dgEHim9lOhrZzztypRtOlpOrIeNNB
	HkfwPrFCuDWBYWq6hKcOV1/7w
X-Received: by 2002:a05:600c:5249:b0:4bb:665c:a078 with SMTP id 5b1f17b1804b1-4bb8893a89bmr604758265e9.28.1795944496191;
        Sun, 29 Nov 2026 01:28:16 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:15 -0800 (PST)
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
Subject: [PATCH 6/9] arm64: dts: amlogic: khadas-vim4: enable the USB ports
Date: Sun, 29 Nov 2026 09:28:07 +0000
Message-ID: <20261129092810.146043-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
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

None of the USB ports of the Khadas VIM4 work. The USB controllers are
not enabled on this board, and the switch that feeds 5V to the two
type-A sockets is never turned on, so a plugged device gets no power.

The type-A sockets are on usb0 (USB 2 PHY 0), behind an on-board hub,
and can only be host. The USB-C port is usb1 (USB 2 PHY 1). It can also
be a device, which is not supported yet. The board takes its power from
that port and does not supply 5V on it, so a device there needs a
powered hub.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..31868a1b4d4f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -475,6 +475,20 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&usb0 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb1 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&usb2_phy0 {
+	phy-supply = <&vcc5v0_usb>;
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1

