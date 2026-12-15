Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349470;
	b=rucm5nqvw5gcp6syjCA/cxQanORcQ18HIZWiG2XyfJOw1pPuCeNFEVyslboIhsdsgFQD
	 KC1zr4C6IXXVC7X6BTShkALjoZMiA/4C/zI/b43NIwr6BMpz8vxXmEQ6mEx6eAdGN9heu
	 WYPOgb1jEKA1tUGfJp/XX8Jlzjk8PBrs6hHtfJRQKAprNrLpO8oqSWVndITR6xw/LgiJa
	 BTEfX0QkR1eox+ekOXykoVa9fcIeOFZhp1/3YRqPPNoD18xGZ6DElnz3ycwj8arz1KHVl
	 4Du74kMOLeG+7DeVcCiOnL8dGeOtQUc9XUdypeG43Zce2kiMcLPltycrU6Ag71OdKbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
	b=sI4e8/yCkwk7T3DovlbDYnu2YAjjZ82WxF1aRysW9yz5f9vuRK5fQ6Mm7qZOUdd+u0T7
	 HdRNu2fxKe/P8S0C8skc01EKefJj4JYeqDw19QFJk3xQMjZYHnYmHcZWm4ucarsUCXEsO
	 bvNIihf5/pZEKo/s/KQyyPJrL9CFSXnxiPGdSYk3pKuVTD2b1RYUaWbm94H+1zfC5MQpx
	 xmQL8SUu0G6iLW8y5yPsoBaatdfi34VN73KGZKAiqk31OBObOYc7urFKbLuJ99YppAzhS
	 VPrsTTpHiDNuwM5/M2eTv6maJRc85jRUkmS5ZBcvPBhB0pgUP47sAKQCyEy5b67jnLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4ZfzteZ;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CEB760A2604
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CEB760A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K4ZfzteZ
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso172060066b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=K4ZfzteZtCGhfEDaWBmfyVM/3YEOu31yMjkGla24Ly8uXbM05I8xf+u7+dHPKiyV25
         HRKJsqCw7kdwpYCoK4c+ZM3C6a58WAMV2k4ZR1wVhO1ahiQdhyu5hb5JFWfWpGkFeGvx
         TYPz7L5C6MKsg4RRdEzp0zBA033nQIcx3Zmq503HHuGqrvha3rMJqUrftMo53GtOiejl
         ArvgbpJhezi69bB/CGdPA7WDG+1t3yq0Ie07kL+jkdZNAYcMQxjcfqfqNB25WGR1LTSm
         KVkJECgL8riy5gTstir8yJOGgYZv8t6h0oIybvCoyWpMhliTLS4qPIDRGwpH5Bpu4n14
         zOVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ECsGyyHzIkHQtt8gXUCKBm9gHmDLnx8ILMtfI/HYdQ=;
        b=GmIAjQTxWM2VBhkIbHZOfncHv+9qyeUX/B+wM8srCR0bdF9eSpSSz92qFQ7UwX9CLQ
         MYe+eOLVUfKT2OJGg6sRG8epNLkJKQ8atNbeOL4XSQN9m0EKSqDCdEOH6CaAiVRE9W37
         rEZ0jlY19Y7Ba8pmQdGUgKcpWkp2SwzbdWmS432Zrw8NBnazNEtyMCD9BjdhbZ9J4jGm
         P4+Xj+K7PZZK/G9ai9nqOBLX6W3PcEBJ5nYT/NR9Ex25HEUK1IzMRBpLv/dI1UycsPvV
         00d2AkvRBiCG0VXN8iOFPl90SFLh3MGYmbVzy7PtC2UVg+cpOaoDLTUKfA/zkfYC6s/K
         jpjA==
X-Forwarded-Encrypted: i=1; AL+hErE2+0Da0crD1DPMO0aa70nxdo5lIzrZMStxmTgFf05u7uHd0uNTsMEvzMVALyS9thVTH7JijeOc67DjPS0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMPh8ZdMyOVvhonrlTTaVMve7aL117Kwb5bIlwxc/L37tPPADy
	Zmek7VkeMlv23ikvhjYFNsxkkW6yDIZNJ2Eu1fvpxJyEsxJfbG+ootJVLQN+zkrq+jY=
X-Gm-Gg: AZFdTZd6E+VDxOxKCtO2czL/BMk0WCnEGLDAZ9WIp+Hwm2duWiPAzFphUfds4ktqVpB
	gPk7Nms84igKlu8I3pGzhEWGQF/18qlyrz4Jq48T5I9xSVUf/blkEj/8uiVnqwR8vxC+M4Y4Pb/
	D5pLZDsJggnFuA/W3SaXH7JTkAB+8n7EQ67zL+zX5hv4ql9isZACA0jOx0CjNKf/sfFcz+DXdAQ
	UTRN0vjk1zjySUAc1x2nD1BP1ahHRp/tU3MUoahhXcp3C7zvKWoMNMa+TrR7PJtcnctZIXJAkoc
	zJ83IS+/IncTQDvJHFKwW1xArlEZW/lnQEgN7KzFY/CxCVZk+cJx6cd+LU6yENxnUXw8IUsErCl
	l2Zl97NHCWwuYQDAXSfhf5k42UpuHl3HRxZJgZZCzzdpPKjnAx+nityqiJohIj2jAxXtmv1VGQN
	x05v/j11kj4tCzvDGiAjHyfEpT1+KtvtCWzytpm2Wu1ktYnV4VUzpfwSmSpnyWIJIf0I5EChSnv
	GbArywMKdfG4OZolp2FVieeL7lNkQURdy9mZAhHBe+GKkBtzMr/x4DPc+GXDW0FabpeYHNgWIE3
	v5KfuscsAMxb/wq7Aa4AJxn1UMno1mikFrFyqudIYHGnXXwCmRaiNu9mskZqbeuAmAUZv/OFBR/
	qvBnJH9ib/MVRCSn86eH4UmpNGYmh8dyba/JLK40=
X-Received: by 2002:a17:907:c389:b0:c52:5860:b90a with SMTP id a640c23a62f3a-c55f39d6a90mr771888166b.49.1797349468495;
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:16 +0000
Subject: [PATCH 06/11] iio: ABI: add power, current and energy attributes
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
Message-Id: <20261215-s2mpg1x-odpm-v1-6-4e28d6b77caf@linaro.org>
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

in_powerY_scale, in_energyY_scale,
in_currentY_sampling_frequency_available, the label attributes, and the
indexed buffer scan-element attributes for current, power and energy
channels are missing from the ABI documentation. Existing drivers create
the scale and label attributes, ad74413r creates
in_currentY_sampling_frequency_available, and buffered multi-channel
power monitors create the indexed scan-element attributes too.

Add them next to the entries they belong to.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 Documentation/ABI/testing/sysfs-bus-iio | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-bus-iio b/Documentation/ABI/testing/sysfs-bus-iio
index 83eb616862ea..3652afe64ebb 100644
--- a/Documentation/ABI/testing/sysfs-bus-iio
+++ b/Documentation/ABI/testing/sysfs-bus-iio
@@ -112,6 +112,7 @@ Description:
 		a sampling_frequency of 0 is defined to stop sampling.
 
 What:		/sys/bus/iio/devices/iio:deviceX/sampling_frequency_available
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_intensity_sampling_frequency_available
 What:		/sys/bus/iio/devices/iio:deviceX/in_proximity_sampling_frequency_available
 What:		/sys/.../iio:deviceX/buffer/sampling_frequency_available
@@ -503,6 +504,8 @@ What:		/sys/bus/iio/devices/iio:deviceX/in_accel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_accel_peak_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_anglvel_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_energy_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_scale
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_distance_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_scale
 What:		/sys/bus/iio/devices/iio:deviceX/in_magn_x_scale
@@ -1525,6 +1528,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_en
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_en
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_en
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_en
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_en
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_en
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_en
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1544,6 +1550,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_type
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_type
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_type
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_type
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_type
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_type
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_type
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -1605,6 +1614,9 @@ What:		/sys/.../iio:deviceX/bufferY/in_pressureY_index
 What:		/sys/.../iio:deviceX/bufferY/in_pressure_index
 What:		/sys/.../iio:deviceX/bufferY/in_rot_quaternion_index
 What:		/sys/.../iio:deviceX/bufferY/in_proximity_index
+What:		/sys/.../iio:deviceX/bufferY/in_currentY_index
+What:		/sys/.../iio:deviceX/bufferY/in_powerY_index
+What:		/sys/.../iio:deviceX/bufferY/in_energyY_index
 KernelVersion:	5.11
 Contact:	linux-iio@vger.kernel.org
 Description:
@@ -2190,6 +2202,9 @@ Description:
 		Raw counter device counters direction for channel Y.
 
 What:		/sys/bus/iio/devices/iio:deviceX/in_altcurrentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_currentY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_energyY_label
+What:		/sys/bus/iio/devices/iio:deviceX/in_powerY_label
 What:		/sys/bus/iio/devices/iio:deviceX/in_voltageY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_altcurrentY_label
 What:		/sys/bus/iio/devices/iio:deviceX/out_voltageY_label

-- 
2.56.1.987.g2ec0ab4260-goog

