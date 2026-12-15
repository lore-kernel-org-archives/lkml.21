Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349469;
	b=wk14KA8Bp1DyvMo4IuWAxZwFxVopPnCLEx1d39H9se2yR5K4ZeW+5tPrIUNSgjG+0qS8
	 O+HC1tuCOGn9ZSB1FkxwtPMli1jrovvbwfFGEC8ma79JCYr3g/iyIeCoYlvSqQM6jVOOq
	 2vFV75xjI8JS6ZOpUDyydOEpBFnYQJHM1kxRfcnCU7XWurB9uep2s89NpyNgbJ+yFq66v
	 m2x4Mvf334QskhucWQoE0nG8UjcfPC7rvL4yNeXaFRE5mPfEHwgB6klp3wYcesWpDZE8t
	 39WFeWEuoX7/H9nvheJ4YLTLkiJJNV2JU+7eT+cnkPGYFXfsTYzCKtfZs2DbBpSSE5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
	b=emBfFLOPR6uvzhpGBxiozsJDhu0D3ki+3p8rI21FNjjcCHVQHhhSxcczdA5uVv3efvoC
	 57pnVhWN65S+Fs2y9TuN9dDE6HhI+ONRDqNUIxKlMY4aWStU9b0KnH6cTq/cGK9VROX38
	 /p8klCvRZXUc0syo+jZrVUuxqHe0HxcZGJbsLPVWGGBvA3dJ9/MNDnH6F73LCO+iFq2Fl
	 2DCX7beRvw1S+L6/BstY7f5JhhEeDac4J3RE/KDS8Z77j1Sn3n997nfXNoMfCImaR87X7
	 m/Sqy1Uoplc2Kt2SeXqTspVWIYKn30JTREjI72/37gvVjU/7j2AsK49r+eF1dwaE6Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8iJRejm;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743AE606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743AE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8iJRejm
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c554563b826so183060466b.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=f8iJRejmde4pt6FJs2jWx/RlgRmJVxs9eEmZE8qccx6VR+Pq3MmB32pIF8YgO58vY4
         gYY3RAYpjr0iLv0r+vOpJgaZceP2s26vUp7opdzx1tiQU1RBsoaPns3YV4rcAQBUqn3a
         0YskpvWQcUb/gh53/7t6PZrpcrrxHUTdkd0+e0INwOnscxT0xm0FqX3+cV4rTCFIQq3m
         G5GcfUcpw2HnC7jUZ7n60HlurT/l9IcLdhm6k7NB25GKB80uR/PoVaDqT5YK6Lb/GFnu
         M+VFKpKqswmUTkIAHDT1WVQmg6lGlLyu2hcGf9erjGC2noF7eAq9HkHb4hzOd19EkHWx
         dXPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=t6GPvenwJQnPCC8jarPtHwgLduKS8tRBlA4Xf79hSZ9fqFVW4y9vpsIojjjVyD4Gkj
         Fyb29qrGCUdmFGa2uTXIGsb7lae1sVVZNqPC4xwgQ5RPs0BwsFTAjfJKCqVGw+bitVoH
         IZnwq1Hl7uEuJH6gyd+dpmgm2WRE06+KL/CnrlVm/aoHY5ZImB105eWV1vvGs2LpV+Mw
         lz0W8gUMA3yWv9lCZEss+fdWCal4QNclsZ2Bjx4BlZuvauuRB/e0EL2+8Y9tjX7tPMOs
         lbRmJa1vG94ly9C3nPYFRfAyFoNd3+nBMvf4kIicA6Ii0Uribg2mK0yqZevXmgC5MEfY
         pkJQ==
X-Forwarded-Encrypted: i=1; AL+hErGcTqD0CW1pNy9k2zwFRJb8mOXdtPQLAebhpD/B6Z6XTOmPJ5aRXKHl9IUD6qT08Jzge1xZYb4cxKN2Zu0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cD4YDV1CX6e7uBSSXQKIZqzcduuBYLn7NAFohCaQimlkiZCQe
	seJYGnbbYDZT+xxrNTCj9RSqszxF4uQSJuJ51ipqKnasGx6HtbBR128kfh28lDpKeRU=
X-Gm-Gg: AZFdTZclnjv00J75BSLyfOVJH7U+C3zbUrP/kVZW/pg9GaFO7nXmMKKHMNokN8X9XK6
	LSpGqYRh2S/nT7M1rC4XvZXGO3QtFlZI2hIIwnzZsIgKf5Wb3jHMW5mdNWzmp88hPHqqal9+S80
	q5OLPAbTI/rA9Ljc9Nr3b1u0wl/L7lILp23u4A0rOdQJZIVLMYEUITGA3/0ARQtOG3uBTLv2oCp
	sd8smur1FyjovL9+9P0pnxJDiKtsMJ9VT8z8v3ztMYTd5cLaJXKFkBJcqbNf/bgObph1c34jBvc
	TDelOPZu3EuZLr8UqyXaqhYQI4kRsdlX+E+bNc0xKy29Ut5AcsPrbZqHTJdDEkPcl39J2AyXf+/
	ZmBzUmEfiaqKCNIl1M18KXBuGFqd80Q3Q6uzPJoouxkf6jI1Xc2DmIqsG+53ogtBIujyXMj+098
	Y3zGyIP3u+RYBauZOjtvoz84UJdTOkBLJjewFjLFc4VaYxmLP9LGiyQa6q8VSqeu/gF2yQgL5TC
	b3F3hlZ2ZguZowGymRkNhsGvPHX0tt5HjfsnbQX4KNzs7mtV5zQSdHfBLY8TtG+SCeXL81JXBdb
	dAGuzcDF9Q5kR9GiBZNzlycOgv8U/L6ICkjmA9shbvaV3x+V151Ip3D2oqXPJy9Oq6Oz+ySqJzQ
	k1SBS232GndZJ95YeoQJBBZBu9Eq2rAc9SAuR4ek=
X-Received: by 2002:a17:907:7813:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c564b36c68amr185150266b.10.1797349467919;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:15 +0000
Subject: [PATCH 05/11] mfd: sec: Add compatibles to s2mpg1x meter cells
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
Message-Id: <20261215-s2mpg1x-odpm-v1-5-4e28d6b77caf@linaro.org>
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

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver can
not find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.56.1.987.g2ec0ab4260-goog

