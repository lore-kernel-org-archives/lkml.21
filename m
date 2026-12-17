Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546851;
	b=Lb6Qsk0Z8LUx4EJ0eeQOqrpjJQY5Wef8jKkxRq8AlE3TRvtwnm/ZF73ExGGASicvk/Jn
	 Ta5YIijOmaRpw67mWLNS3+Bxc4AzYTDBafIJV7rMmpt4fF5YP0a97aOV2xZscwz50NCce
	 UFkJ8QPg4CJxJph9Wqdvn4NT/CmFPHbtPT2p7m3fF73CBDiu5ZUCoZVj6wqVRqv0notNp
	 R3KLJ2hHR7T6P470DJKur3Mcmu0MOxXuGjpOZIAevvVM+QHskeel3yZNG2RE8Mt9w9ciB
	 274PQlFMHgJuKg8wA2m5pvTcU8HfarGmrbWFYjhPBhLL5K60sGn5kcvJqNCMKFLaU9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
	b=sj0kMmbFTg2adutZGLvJMQ49LGqaeBLjMC1tBySp5KJCV4oxTTGvqSWlBSktyh/9uQAr
	 DoBe63LQ/Km3nfk28IHjU+pw8VhkTdYFoyxDCL2u7E7Z05is7gflmmSUMRLB1gCJyNvc1
	 +F9U7V5nCzehC5xGFKLVvJIOlsasyA9eA96LEZjsyYVn53rFwZZPjSZ6khFm70NziSnHu
	 g/hjItLAMk2yvHBWJt3tLy5o3zXYjehQzERP79VgwWuTxfA3XrSoH7FvQRK9Uhb39vjE9
	 Go/wbT17eyGqenyV++8hIVG2fWJNisUvB+l54wJTScSwJvGYcb8p9gwrDKvYzxuO8uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oHKbjDMn;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393EA606A6A0
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:34:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 393EA606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oHKbjDMn
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5235be7be9so191222766b.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546849; x=1798151649; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=oHKbjDMnY0fDYY5WXKA1PK/n3ARDDJeI6WPxdw1aIlLQwZeNcUYeFxI/bajFBL71Ok
         91CxMg+EJDDZX/OQfedUPl26aXlImxBoiE28yQwqgdDSSSg3Q1HFm/T/qd+FaqGIQ6al
         Y5m4ccWrsTrrKN1xV2sd4RGfWO2d4WirJYC7oqHIAWXLe+Pkw4V4lh8ctasQP1ok+Nyt
         aUTaAU9064Ao74PW+AADsFDcChEMlXqzMuHFMDypxWfk1C0pCeNqJH5oADi+F9g3DkQL
         io23ACLGqXxloWG0lpuFdNlwUxX21rWlndCr18AojIoUn8j341PvtYTHaWi6cZolHhMf
         pRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546849; x=1798151649;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+9u3z18JBWHTaZdMFV44obS1Wa7EPdee15+E2BN0FXU=;
        b=zmljq2mw3Z9DKBZvci1z2r5zH6rQZN5b5lw7v0iZ1lmCStZ/1Y36W7I4U0gCot+obI
         V3MopCCVXqAxN14ghOR0EpNHi9DdXDYBjUpEVa4/YIS076BWVveim4YLw6P0bL4s37i0
         YUiyWncg144w2ZzECpsZvRM5FJNHe8y9U1TrmnjrX2+hzwWu0antcMR9BjzUP8P/uiEX
         NB2jVR48/Cu2UM1bisiF8odp4FV4O6pvOnBDO80eFXe20xp41GpJdojaTnY/IDl6MVT0
         Ymj1l2hEE3gqQ5EZZOUvUNhRia0UTLq9vHT8v3s5QyumEIcVuqoCUmDthb+6aoyeGcq6
         V4xg==
X-Forwarded-Encrypted: i=1; AL+hErFI4RcL4orvNhPsBfH4STOqVitCr119BuFWJa7RwxUh4ETlWBB2GNLfYGdiax2nYhqLhG8jNgdGFH1Mu8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uELzCDC6I5otuDXlnaxFEXeqlJN85jwdaTzMuR46GNxdOMkNDQz
	j+kdd1AxgvP9qAPy9KbIjikuUQm0tHXPWlhzKX9UbBzO1zmstmLsBUhTMqEBqVKGIqk=
X-Gm-Gg: AZFdTZf7WVGO04miureSz2hOlJGDZ4My02Ucfd1dkPhv5mvjWlOjEkZ+NvVBJyMFeVi
	5Dxu17sy9YNzTMfsRsBc5GqyClKUnxi53JvJj7BWh3lAhw/w4dgu2Up4qnGkX3KeXHkUwbgQMB/
	ZZSEBbKYTf8nPEXzeac00bhOvBBlWK+qhWS2s8/FwfJoihd1cOoExq+K21tK4u/pBN6AX7c9u4q
	QZYuT3erCc/w+hvK4E2JenBvdAuHATH7KpM1zEfuh88TaIhpFCRmwfXRCQnOW3k1OKbwj6AngtH
	6khk7JlCOgezGw+MygxKBj3KQmoMYTjwHFZ+aplAEjK6OQbakjDQotPKcB9Trn5jEUAB2sxSDjh
	PJLXEZ7FslD21hhXfeIllLTVgGqL4mG8wigyIjaQpHWsja32da+UFR+r9DhaeHR/XGX6Wg/3hiw
	g6yEATNnKe9YMv14A4OPiKguqGCrT/cRcQb5LyL8KZXpWk72e9f0tnEIBjgoyVJllohYtBhesg8
	EU7zyVO8dzP1qgPvMVNI/KdmQX1DHnvx5rVkz6dt488fEiVzw3VeiOgQI/kR3h6CAGRODxkcWVZ
	uHNTBJccyAtPa/omD3SlclTCWyhB9T7QQQ8uyYQOQxA+CW9AP2t79LBmeZ3h/9pvDthfK47PLmy
	QOzhDli97uxeFpX+fdK1s22O0Y32HCeunMSzR50g=
X-Received: by 2002:a17:906:4796:b0:c56:9055:25d7 with SMTP id a640c23a62f3a-c56bf84189dmr12718866b.15.1797546849684;
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:09 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:05 +0000
Subject: [PATCH v2 04/18] mfd: sec: Add compatibles to s2mpg1x meter cells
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
Message-Id: <20261217-s2mpg1x-odpm-v2-4-662d53412758@linaro.org>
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

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver cannot
find the measurement channels described in DT.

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
2.98.0.rc1.299.g237ac43ce3-goog

