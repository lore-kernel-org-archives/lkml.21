Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154169;
	b=MmA5nBUGr3Y7eFzsU8/mnejjQbcxncPzOyQIGqd1dF8WiPtsnjuqeNnk2GCzEu8w9SOk
	 etxcKEUsrhD5ei9Z5Ia6AVLJQEvhTFmT7m6wRZkWh4jUwS+UF/h5/2uUwsrqapqghQs0p
	 YADc2vcNblhKIbYExExN45H+tq29TRSUoY2Xw+RQ4PXQWIZ4tVUpS09qcBMJftixJ45J8
	 2UfKkdRUlWgMPFG8zWUIGE773SW4Cqd+awNjKtcVLr5zUFyQ2Nq7FCl5SDtXQaRS7gOjU
	 lGKk2NPOb4j1bB2kBa7QstRzIczlS/1zwqBorFMxxX4TEDWJUvllMbW1deYfDpPscjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
	b=Q1rrDPJxkTEHETG5wCOwVZyvGk9OLLMZoiTW3/BWee59EixxDobc9NU/vqweOGO6bLIt
	 eXv52wOJI3rKBdeFFjAG9VJ3qajcmrQ6N8pfYEw+TajAYAT4IWnescNVrQ1jR6B32h4Fm
	 aL3mm44Kxy8ThfSkUu14ywoMVhi9NRCQAmfKy4t1LkjygpZyHn9dbXxipgJsivPFKRoVM
	 5dAXcc3BCYjGeueISkn7cU5CQCqXEZSum1xVPC7erTQUWjALDb/mi15vl/XHKdfJq9HVq
	 vOxQT2LkBn0B6FREHVZateZablzltEZdOXXmgrpeOE/9L2nOLyzt/FRoHKtLEIYKYIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saRVD4BZ;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E73E2606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 19:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E73E2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=saRVD4BZ
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso94914095e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796154166; x=1796758966; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=saRVD4BZ4i6LN5JhJPStRD+AZAKeaZPRwyNbF/yfrvv+HPBZvz5zEHMhhL2StAfTqZ
         9nFF5wMuufwRlwFHQpGRurcHMWE6l6ge+shkWogfhl5JD5ur8eAfzhFLXrBpKELmjyQR
         +kZ8zdQ22WkEG8Z/cRBXVacMsOfQUnHOp/Nq8DEk18aoGHIxCkvtJJAT2nlOzIRlff2S
         kYXA7F47bsaw/XZ0oijCGf5bz48efIKNKmCaJ1mI4i9tK7P5vuF2xGlzolL6vj9fPLJn
         iRM9JMVdxJmYYg7BQ4s1vbunNK3LwNFXHrMC7xpo7jPYfJMHwm7Y8N91XxtXWe8LbxXt
         NjFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796154166; x=1796758966;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pgy/LqViivjz+vBeamFRAxJjrlPLa2NnrUA8TY0Ipuo=;
        b=WgznMSG5NROStvDgzb2+Vpe4KBYw1vXUZTv9ADMFlbMVtlmAA9EdOcYdiu34EvY86O
         woWgjsoM6mFEV26T6fCt4/GBOa0akrs2Xk+xljjOMSUoiNcTZHIzjoFUUQTACsPPEUWS
         LP1cHCLwM42f0DAe1s41BaKubypwf63fQeRgAF0HmmVva6rQfj5o8GKeU6eGOMa8Q52o
         cDxUa7HB33LwPzca9YOdYYBXfenvjqH2kxNYiM12qO/TjioKVzNs6OXEeoO8iSSWFW2V
         01Mo0Wns4OOE0XDeKHfF/dOQsqc/SxVgsPe0T23kiDFlkZ13jfFLV1yoU7EuC1XBn1UT
         WC8w==
X-Gm-Message-State: APuU4Z/B9gATuyXwwFmyhJPSXnPlyaIwC1e6SEc8j6AkF6xQ0GyobxSL
	MXpduBxGtkT6DDSuiKCfK0gg2Rn0bqgMkrZG4Masyz4Wsj3h9TvgRV1s
X-Gm-Gg: AZFdTZfanOn7Gv8DIg95O42ZrTKoH/nkcpW7Xq5DLz3aTs1RNZYMnHjEfR0a80LoGd7
	8ynFqOcNQbGRbdQpGxIYDfUiwa3T3oEhmWnmXUKGF9Dr+o7KLJN6Faw7BMzJJU4Na7Xc2UTP6v7
	m60nhh4VTuevLZsO2OkrfcQPPWD/OOGbwoG3Hteoqfv/ijU3onVgQwATn9KkPd6C3/STOGZJx3Y
	hTZgrNcmmmeoakleaAREUy4NCRZwrPXmqvpMxi5eFg+pZt69onwAlW6GqkjcGu1RgctplxHSkxC
	t/UGNetGvtCMA52+7Ipth2Pnf3Em++yXRUpS4asAo1glmnoHnICaehWzAAkwDFdAi0JK1dW4BrD
	o0FaI9BpRWm8uDXumkT2s3zxHv+IFcoJ+jLmIStssywJbuhdKFl8jj/7pi7/r38Pb7uuvzbJeeR
	l/eAwthnNFIrIzrlHyyDzJIEP//WPd/oBNzZAiTMWYH4GtFFwLBGYzcuaMJLeyfjFYu0ZOOAYzX
	vrk3bKBmGOeIJF8ZEXb12fDx54Igp/+VYR+WDvVWC1kxXhw1RpbtcGy0yWTL2Paw6uxlK+ZPPTv
	j+nYzca4hJlVdTpGvVRgowCK0aOA54LIqeUkTrFFtFGnpfGUCR1VPM1Y6yZ0punKfsjyEehHpbK
	QCmGc+Y2SRwzq64Y=
X-Received: by 2002:a05:600c:34d3:b0:4bb:c483:ecb2 with SMTP id 5b1f17b1804b1-4bbc483ee3emr177618165e9.2.1796154166217;
        Tue, 01 Dec 2026 11:42:46 -0800 (PST)
Received: from zeus.unificl3slsbnxe8mz.com (212.71.14.70.adsl.dyn.edpnet.net. [212.71.14.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865b1sm1056160715e9.5.2026.12.01.11.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:42:45 -0800 (PST)
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Tue, 01 Dec 2026 20:40:51 +0100
Subject: [PATCH v7 1/3] soc: bcm2835: raspberrypi-firmware: Add PMIC ADC
 property tag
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
Message-Id: <20261201-hwmon-da9091-v7-1-cfe7a426f645@gmail.com>
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
In-Reply-To: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stefan Wahren <wahrenst@gmx.net>, Guenter Roeck <linux@roeck-us.net>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
 linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>, 
 Sander Speetjens <sander.speetjens@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1334;
 i=sander.speetjens@gmail.com; h=from:subject:message-id;
 bh=/iUxca9FTu0bgiQQeq8SBVCAGFP6lu621MvCErbuE0Y=;
 b=kA0DAAoBeM14RQwFyGcByyZiAGsPIzSjVL6Id61J8eU+GtmMGTlMYAnO4nScpKchTpkjucpSJ
 okCMwQAAQoAHRYhBFZSSosAGhHD7slRAXjNeEUMBchnBQJrDyM0AAoJEHjNeEUMBchngtIP/2A2
 wjGXNGaEMYw5XAxHitCmwEoM4GGCBO2pG6BjOBdjhtiR+Aw80mfF0FJpO1y2OjmIqIjhDU0fhf2
 UEzF4Z5RnRIi7oFdEhwiXFIOTMsoOrpWx+R27GGohabCf+XzQEWCO9Y/azVGjAI2XAoAbWqMZy9
 vZ7Ku9fZaee6ilYi4zm2NbdHHThs9jKlV4nbS4nQXTuIYr6S4sO4PoQRX9aKPDOF96Hodx4Pt2S
 veEmNV+W+YS7I/wwtY/QA/se30pOtIp1SB2jkUcH4c3S1k8DPg1MAROYGy/5JdrUdwS05J3obsJ
 WeSSt2GS38oGEiJndlJu0uNf5DvVS7X3p9VUBOYEisY335Xjp2xV3RhayQDuzynH6/noLCedqiF
 QUCwnDEzCC6xTzO094dF+Sh4157hF0peH3lSC0j4XZztE7l1kLADtMmDRNfhOAxJHlx27AKwWuZ
 +kIpdoFUzJ7+uAYUZYV6DCvvJs7Y6/zPUPUMyDMP4HTu/eX9Y4YKctTUZ3PtZNOC7XY4Y+mDIR4
 rWvlMwnuaxo63AtzyQjV5bHDJ8W5nzaY7cXHsP6oXgf5co6VZeeJbP1DwiekVmnLkG/nHSSYr1k
 U0FQ8p+bUvZvqvrYFvBNDSFA6gXlPZxRj1x7/Zp5CYGX/pFoPv0/GHsnqA6sqGsd3j5jegl6KLv
 oiYzD
X-Developer-Key: i=sander.speetjens@gmail.com; a=openpgp;
 fpr=56524A8B001A11C3EEC9510178CD78450C05C867

Add RPI_FIRMWARE_GET_PMIC_ADC (0x0003009f) to the firmware property
tag enum.

Recent Raspberry Pi firmware exposes a structured mailbox property
that returns PMIC ADC readings (voltages, currents and temperatures)
in binary form[1]. This is required by the upcoming hwmon driver for the
DA9091 PMIC on Raspberry Pi 5.

[1] https://forums.raspberrypi.com/viewtopic.php?p=2391319
Signed-off-by: Sander Speetjens <sander.speetjens@gmail.com>
---
 include/soc/bcm2835/raspberrypi-firmware.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/soc/bcm2835/raspberrypi-firmware.h b/include/soc/bcm2835/raspberrypi-firmware.h
index 20141eb2cb67..90d7b66b96e3 100644
--- a/include/soc/bcm2835/raspberrypi-firmware.h
+++ b/include/soc/bcm2835/raspberrypi-firmware.h
@@ -84,6 +84,7 @@ enum rpi_firmware_property_tag {
 	RPI_FIRMWARE_GET_REBOOT_FLAGS =                       0x00030064,
 	RPI_FIRMWARE_NOTIFY_DISPLAY_DONE =                    0x00030066,
 	RPI_FIRMWARE_GET_RTC_REG =                            0x00030087,
+	RPI_FIRMWARE_GET_PMIC_ADC =                           0x0003009f,
 	RPI_FIRMWARE_SET_CLOCK_STATE =                        0x00038001,
 	RPI_FIRMWARE_SET_CLOCK_RATE =                         0x00038002,
 	RPI_FIRMWARE_SET_VOLTAGE =                            0x00038003,

-- 
2.56.1

