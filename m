Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677427;
	b=YH9JEzzBGGRhHMcSywucrMqgIbU4cXB6/BuaPvtcXsKUOen78ZWpa4PHvHzYjh/XF9uJ
	 BjrEdkgsT1KFGUhqya7rxQGHlLezOvmLWPC/ePvhtQKOHf/Y32nBPCVxbhzuIVJgBU6g0
	 KzyUExtKJ4DwRaaf/+MZuHJ7K4QG7ThQ3YneqwF7mJc8DbzGOLWkxTjZ61kBTj5n5DEnA
	 BimTkpaEJSBMgeLgp4yOPXavKfLTGAFwWg521gnQipe6NPNY+4Umx4mYs5gVD7QDIwDvq
	 soZNjDW/oITFvlRxgBCqdO74gEsBvk98uKKBgEYXoVf1bZ2bvLTGazkEw3MndLT4tvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677427;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=+KB6Qrz7/1ZemDqXFjQBKC+W+PCpVvnFKh820qAZTgM=;
	b=j4btrs/O+aq/vU1XorKCIeltXFiYE7Ry4yrr9vqiqUgOE/VYunMbtxGKXazBwSEJ1cYI
	 f1qJXR/COnqAo39YDxqb1qZoCTiXAlTdM0nvyq41C9GAvIFfrFBxeNY1n1HRUVWRhZ03F
	 GUwIfOt1jTjqvByF1DrPSc0/+vhq8+0/GUxNMx5dBQ19AsRcZTv+xlo8zntc7mgC7VYGB
	 EvMIwIaczB/s9Vcfd5BATV4MsLAlRudT5x1QwemThsklRPpwhHdYsOWlJlraRa+CZTM4L
	 iqgquutFFMBJnmuk7ptB8wjSMXliLuMoOgmVmLYIIeeXlcqhU+d+Knpfj9HbhRlGRGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SP1RqqBs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18ED0606A32F;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SP1RqqBs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797677426;
	b=tidvB1Vm0x5E9S/2ZAb+u7T55bNPjGEbouLVUuOyftwtZKszS1G+1j3vKojXC0FttUip
	 EKkIvOX2EEo1Es7vzYbYAZMZYJLO6n574IgNuFp3F4yE22UcyNGQG84Y4CkS3h/++lhCh
	 wNUtKvM4hNQAOrByd7j7oYOQMc/fJY+hM3r3LhRPmaohAb4HaO+RnW2RJViBa8RiGpXYP
	 wcGqv7LrLQy9Yo69loRnLVBogEUOlf1IgG/7LbtGdGD+hdrgCPqZFZ6YiX/6DO2L5YzyP
	 j0bBy4I9d3w+C4EZzgKqnHstwxJc6bkPDfgEkhNMYPrwok9OXwlfHJcDmvB/0w5OWWA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797677426;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=+KB6Qrz7/1ZemDqXFjQBKC+W+PCpVvnFKh820qAZTgM=;
	b=sPO6xgHfDAdOBqYrSvGfv/CoHsmyHHPSurPyOzB0wxy+MJ1boro4fjHtZcIe92ENfYqd
	 azyfiW127mEqb/pE/RtK1o2cZPExwfvEC8u5O4QJRpv6dfuvwl1HwsxRvfWtiy206OLBt
	 6sHrUxY9T9SWeVmHfCvVoIxXBli9GnUea0QitRvcfr53CcTgf/1GRe1f1OtMQawO3iebW
	 6q2O9JhAbNbrwxgu8hcK0vUK6SqHVbjq7eFz5yKMDV8pOrNs/Pq3aR5qolpFKvn5+yF4W
	 yZTIj54Mt/iDmBqniP+94pzCbAu1W8aoEgaRbzMO75HUJJyav3Dw4mT4YKr0pXBfCEA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3C0CB1F000D9;
	Sat, 19 Dec 2026 10:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797677426;
	bh=+KB6Qrz7/1ZemDqXFjQBKC+W+PCpVvnFKh820qAZTgM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=SP1RqqBs5s/BMpKCIKBNx3ZfQgSNxA2+W/s3vVJCdo3DmfJI6cXg+ORK+AUyckxs6
	 VGDQKSM3ncVz7KVIG7fTSa6dx2h4WZWowS0fi2XjJ3dGZQwzkBjj7QvYDns0CoLMW9
	 EIMHzUN7WQtI9QsXljSNTS2VZ3t6AaVw/pRL9MLZR95Xrv4JHi3QY7PCIrwwYhNpkc
	 yNWxAXAYAk70u8hzHwn4xVzEsOWnipgkqviGVCt7eFiurDI2/FDt4lI3j5jaAIy3ky
	 sbzVKahIc8z97qDQPjgk469VCY6oWPs9JPfHWCegLK6oulT+FQoQT4Kff37AGuTeSU
	 EyZ7TubxA0h4w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8EFD955810;
	Sat, 19 Dec 2026 10:50:25 +0000 (UTC)
From: Mayank Raut via B4 Relay <devnull+msingh2127.gmail.com@kernel.org>
Subject: [PATCH 0/2] irqchip/meson-gpio: Add Amlogic SC2 support
Date: Sat, 19 Dec 2026 10:50:06 +0000
Message-Id: <20261219-sc2-irqchip-v1-0-597cbd5e5f05@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAF5hJmsC/y2NSw7CMAxEr1J5jSUSPgWuglgkjiFmEYpdUKWqd
 ycBlm8082YGYxU2OHUzKL/F5FEquFUHlEO5MUqqDH7t9867Ixp5FH1SlgGT47TrOVHYHKAuBuW
 rTF/b+fJje8U709gUrRGDMUYNhXKLmixusfA04v+hh2X5AKXv3jqWAAAA
X-Change-ID: 20261219-sc2-irqchip-d1ed57edca38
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797677426; l=1156;
 i=msingh2127@gmail.com; s=20261216; h=from:subject:message-id;
 bh=z0G1jeyQsYMX4uDFwFV1NquO5PZ3sEoUTsLuLt/T0Jw=;
 b=RkdOqLIg8WXpWarMCZM91QYrpiSsQeLFoAHJowDjlBYN9ogLzTfV2tHs4Y6MA4def+OmL1/Yr
 QD5tGUdVhCqCoDHFe7qktSEMv/TbeVT2bXNwWvrI2FpC0yPTzo7qXvC
X-Developer-Key: i=msingh2127@gmail.com; a=ed25519;
 pk=ovdfAebwOSneWpC4XMCc7d3WfD6+yQ/WxX4HXjHzoWc=
X-Endpoint-Received: by B4 Relay for msingh2127@gmail.com/20261216 with
 auth_id=1898
X-Original-From: Mayank Raut <msingh2127@gmail.com>
Reply-To: msingh2127@gmail.com

The GPIO interrupt controller on Amlogic SC2 (S905X4) uses the S4
register layout but has 87 GPIO lines instead of 82. Add the SC2
compatible and reuse the S4 configuration with the SC2 line count.

This is part of the initial SC2 platform support. These two patches
apply independently of the other SC2 series.

Testing: Booted next-20261217 with the combined SC2 and thermal patches
on a Jio JMSC200A (S905X4) into Debian 13. The GPIO interrupt controller
probed. I did not test an external GPIO interrupt.

Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
builds, hardware tests and drafting these notes.

---
Mayank Raut (2):
      dt-bindings: interrupt-controller: amlogic,meson-gpio-intc: Add SC2
      irqchip/meson-gpio: Add support for Amlogic SC2

 .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml       | 1 +
 drivers/irqchip/irq-meson-gpio.c                                     | 5 +++++
 2 files changed, 6 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261219-sc2-irqchip-d1ed57edca38

Best regards,
--  
Mayank Raut <msingh2127@gmail.com>


