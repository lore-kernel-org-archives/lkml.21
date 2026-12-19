Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677427;
	b=rFkWzVsRdxS74CGuhuDYoxOVl3venCdSmSVY8BS0bGTdBoJj8Kgbj2zgRB0+mFkmcUNV
	 SO6e2CQv40VsSUlmlT8TCdDHA4RKzsglICla+DVr/YhWsE61NWWx9jXoGqvmHg/P0+XtL
	 vF2rB3kK/kvfFYMdjjiNzrRGspT2lL6/LrfZ6s3rTxZgwb9DzjHQEhMR13yjkOw9OX2yW
	 KA0xmKxpWUj3ogU9XU3+SXIzh+VsnzReKDGGQkekPuJjjVmXhNg3HzF/L5TFWGnX+g8tL
	 ve2G+DFpLKSVmDGW2uI0iw7RqfyPo/BED4CoHKn+lHlb5jqOF5h/hEKUy+j8nxujkog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677427;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBHsFgD2MbWGPVsut96jzVuEhpvUfEE1l4a4oZHgSMM=;
	b=4nhZmeeQePNQJYVaPp4pcuOgCAg6v90Z7NkhIax9NYtMXUBQWInGQqjE4TeHkC0m8rLk
	 VOtadDLxASwcB31/n9VJZnXo0EayPpmOLcenWqgfwFt+GCaZy/I3Rzq7pvfLbQwgar15w
	 IZKJnt3br2WxGWoKX9gqamKXkWq5VxNmzzVNzpAaocoIBT7NUP2h94eJ3pMQLcJhV5P2z
	 y819E1a+JXCcKk4aWyPpY1PSGozh6gtNqe2VTmhvS3/AZUbWCoIqaB5lT/+rgtr9fElPi
	 s1uTaIw5fx6UKLtUSmKxGKJQMqvQteJFrWJ0LAwKTum9+3OA0UOXD9q0tzObwjKqnRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSfj5mps;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5844B606A334;
	Sat, 19 Dec 2026 10:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSfj5mps
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677427;
	b=e8w3f9Vv2k8FBetYPTSDUudc2qTWSuIazF6A5pSNsCXypH4MdsyPhCXVMhnI7m5jyfGn
	 yzgENzTtyUO+NTE87Y8GTR+OedXQ5bN2TOaQVkpCaJQFTW+I6T3BKuYdeJIo8DG/fRgEp
	 SyZXZUa/GOwh1jQmxF9wohLWPcwOIV1fLYDQdHjvho7W+Fz22gmSfaDKnHxsH7Ea68f6A
	 HWGdBLw9qBMRarEMSMWI71K1fhwjZNljQF9oGDhKBKCznSKlLb8YM94OpOH2aDfVuB4ne
	 +OS53uhwKnVNwzjCOxjO5/ntANGMW+urYW6XfaaJ5JYQPHou+K7C0UoW0wdotdSFFYw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677427;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GBHsFgD2MbWGPVsut96jzVuEhpvUfEE1l4a4oZHgSMM=;
	b=M7Ot80YaET2OwLQ4w/AbR0tN8BAForHFykLj6BMyrjc3PFftK1D+MdTXt3f4xjXTDF0B
	 g5DdUqa9ipdkM65P08PXKRLSZji/RFCcB8K8yFD4p2dTdBaqbrsVhwcesw6pJSKKEujMe
	 BpO8RCFTr8PvttYqjU7kiV5/XV9bQtZcE71+3k/QZLLqjq3f3Gc0SM7mTcmyCYH+Kdqpy
	 TszMxN28il7S/3Qi8xN2s6Ggr8vtT2C7usArWFFqF9iRrifhyWYKE+DSm1FkfjPq25n7V
	 DsYr4tqyRKsL4fmc3+TyBNiugTsPhgUMrCc+fPakQaO/MNI417YKS0bT3C9dKxo9HaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 845E91F000DB;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677427;
	bh=GBHsFgD2MbWGPVsut96jzVuEhpvUfEE1l4a4oZHgSMM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eSfj5mps18PIyvTOnxUFJfB8fmQoO8dtvVSS5vi9vwYmmeo1hADyQTsxT5ecv+KCk
	 9sHjFJYwk6AhB82lZru26GBCzqzqZ1/Rv0gJ73SoPzj9leZgNs1jAN7y6ETZ6o+8e4
	 2PJp3heBrP7uc9w1CumxOFiJF4pB0ZesPvRnp7U8ddeuFzTQecyNarJoTdyxotKhqi
	 w1PlEIoUyqHHupIK1Niaj0kOFUcpjMHYAd+OemwJvFFDoCxDXCrEmg0aIStTV2OzCv
	 +2QW0hLq0zqSI3DvY2QGrkEhW+k6rax2L2uCBCWACpsnTPFTi2i15c9EDLv+Tu25r0
	 G4hFP0o2XItrA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CE835581E;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 10:50:08 +0000
Subject: [PATCH 2/2] irqchip/meson-gpio: Add support for Amlogic SC2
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
Message-Id: <20261219-sc2-irqchip-v1-2-597cbd5e5f05@gmail.com>
References: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
In-Reply-To: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677426; l=1395;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=ihDelxdaC7JLcMHTOYzb+YQ3/EzJg7tTHzXXZ1dIVF0=;
 b=lvr9rm7GW9EQA0k/SB6+dfA8SMsOv0sAa34Hf9bPTJGGyGdoiuvh9KgGIEOadLQ5HfJa+X5Ii
 ebKhStj9sH5CYyw+ZJNYIVNR45+F0cRMNs+Fft+M6WCQjTFr3U+DLaF
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com
Content-Transfer-Encoding: 7bit

From: Mayank Raut <msingh2127@gmail.com>

The SC2 (S905X4) GPIO interrupt controller uses the S4 register layout
with 87 GPIO lines (S4: 82), matching the SC2 pin controller.

Signed-off-by: Mayank Raut <msingh2127@gmail.com>
---
 drivers/irqchip/irq-meson-gpio.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/irqchip/irq-meson-gpio.c b/drivers/irqchip/irq-meson-gpio.c
index e0329ef5e4a2..bad609a2aff3 100644
--- a/drivers/irqchip/irq-meson-gpio.c
+++ b/drivers/irqchip/irq-meson-gpio.c
@@ -200,6 +200,10 @@ static const struct meson_gpio_irq_params s4_params = {
 	INIT_MESON_S4_COMMON_DATA(82)
 };
 
+static const struct meson_gpio_irq_params sc2_params = {
+	INIT_MESON_S4_COMMON_DATA(87)
+};
+
 static const struct meson_gpio_irq_params s6_params = {
 	INIT_MESON_S4_COMMON_DATA(100)
 };
@@ -226,6 +230,7 @@ static const struct of_device_id meson_irq_gpio_matches[] __maybe_unused = {
 	{ .compatible = "amlogic,meson-sm1-gpio-intc", .data = &sm1_params },
 	{ .compatible = "amlogic,meson-a1-gpio-intc", .data = &a1_params },
 	{ .compatible = "amlogic,meson-s4-gpio-intc", .data = &s4_params },
+	{ .compatible = "amlogic,meson-sc2-gpio-intc", .data = &sc2_params },
 	{ .compatible = "amlogic,a4-gpio-ao-intc", .data = &a4_ao_params },
 	{ .compatible = "amlogic,a4-gpio-intc", .data = &a4_params },
 	{ .compatible = "amlogic,a5-gpio-intc", .data = &a5_params },

-- 
2.43.0


