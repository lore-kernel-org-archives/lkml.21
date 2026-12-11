Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020871;
	b=TivuV5H10tnDaTgd1BaTi9mAgmo6F1SXwI3bpAj2EzhnjmfoIz1J77xhLLRXbuBB6VjF
	 4I/2e6sRRgNfYn0ArUmhiVmjDZDjHCy2P4RrPleV2wMvGAp5rds1lekUasibn0OCSU23p
	 h38UJ7DQCYJMd4i9HicfsJ3fkyPrBBtl4le7s6REsZukKWb0eGzNczBFI6XiFtjsp02+w
	 CYwa7CVVOhqMbTmQKZR3p+g08zjXtLdjEJAUHX+XOAdMD3to34xWZTXQdq7UpS10fvE+Y
	 nrVL5W9MEDvh9hbXV2GTv5qfSlV7RL6zYisPrksoz3nnPdGONm+dq7QVUt7XWXZ5hwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=az1j9WIGwOxBR+QfKjJTZJBhJ5Iyuv1r2qc8TaEvmH8=;
	b=0Vaf8FTeARpSJvGBJUAMXw/w1EbBJO+9qJx7G4EhNOSePok+iWIsAkl13fckbbvCCb4R
	 4wUEMxjrCvtxJQ9H+w4W05hgZoBs8LEoXsQHlfjAw9ttKpFoXlfahNLcXJrjlCeTjsr/S
	 UDdGnJJgHgeCd5ayC7RqOfF83mulMCVvYQO2mgjuVLKDBpcL5XO4uz06H27umTCyYVbXN
	 LBY9Pf8lCauYwX5dNoDi/ZDCv4uBSileY0SKZpCaj2MTtzMbPseQNV/DA9A3ftpHCnwC1
	 zT5Pz++5cxDMywLCLimBcCrWTOkG37y7R1+7pNGzG9+gyVlj1AlelwVy/A9PH16NZpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGfkKNll;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9189D606A330
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9189D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGfkKNll
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1397a4855beso250945c88.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020871; x=1797625671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=az1j9WIGwOxBR+QfKjJTZJBhJ5Iyuv1r2qc8TaEvmH8=;
        b=RGfkKNllkDWV1Vy5pY3HgNnGEE4iPG9jcW7clqgVwpSoRRGAYbUmj8JmYsdf59u8GE
         7xsi2k9RP24wVsElRJNHdWGbIi/C3HzuarcpoF4kwcAFF7A/zMVp2yuc2ZQVIeXvAR/z
         Zw6nzwnn8TmNSdU6wNBLxwRT/GG3lEzlfcgC/IYPMsbY5sOa/wZw3OgS2qPjrfxsdC9E
         LYS1ioMCg3GTHGJyJikGwNHZhi1sVdUraU9AQh1KFR227DU64VKriJUnEroP5Czsdu/e
         Am8QjYxHhBwV89TDdVHYQHLynpmRU10fnDQsilzPJGy80YVsw7dTXvRyvEB1I5H+j6ff
         nJbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020871; x=1797625671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=az1j9WIGwOxBR+QfKjJTZJBhJ5Iyuv1r2qc8TaEvmH8=;
        b=x+KzkY26mNrcHHBVV7SyCEcW2Fa4pdTgLO8jh2x13PJVOOjLmivObp/FEaztQKXAWw
         Rom3G98Y3yI1lWVbH4gH7v5YItVtquKjFxoi/o8XVMNCLA901anmBa7pg2xK3XEU7jhP
         18QzuocYRIZiAcKsUwPph6owDO4vLTMo0JDVY/XnLbWicEHU1kD2+9WMI5HvbQSqTf6+
         AKsm+YK2e+ezWZhfNyiZud4nYHhdrxpumvKVf/OaxEg1A9U2j8kJXBxYUQTQwd7Pb9oT
         lB5EOSEkjb2HVJGwj4P9hhcJ0c7cpmTPnp9SXsxV6ieJhVqf7D34TUjs6sI7rq5IkN4G
         Hf1g==
X-Forwarded-Encrypted: i=1; AL+hErHd7eWs0ulDw3beYCHI4zHNno1EyR5Bs9BDbxws7rJzcA8U4KK21JLn/i8EoQq/sdRmXVoXVkL0aRwYLE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPto2LKNVyoB9Z4n3P7wFgMygs4qXJfPQpybITFqNZKZTFXRT9
	ZP4nCCSXHC8wMy62fxeLwtNhpEbIkJoxTLJ6JWdxDBOY5Si0imER1Hm+
X-Gm-Gg: AZFdTZfj/O+JUNqM/CzvhEgad77OtlrvgUpQa75sQy6jnsJ4ci08sU2wIyARjptT/du
	MhOcXVA66K2XhRM6IqdVcywZ9wy4yoXBNhgsLqljuS67B/PyuoZh4cpQbGX7rGUuRclPsrSxmDq
	q8FMnvzLfte/TZY5/UpP0Hl666Ri4yKATjfA3j//oG/ECpR8hBjpbe/SQv1ShbUcoWSXlja+0z/
	FyXllxI/fUT7jhGzZXfRRwQSxNd/jOg+D17+4/4Ih+S5MoHdZd4xZbXfdO+oZOwBB/pIrZh4UXE
	3KSqWrl1+jBWMtKpvnkh6dqKdoZ3BE3ZWVq5qDTBuAybCf/MbzHp/H/s68xJAdiY5C6ICYa1p5u
	rE0SWm5EXjbQPIkjsEk7SFzo9WzOvLGgsXKF1YuF3HjFdU1drE6yYn/uV58/FrTsGia1j8J955P
	Cor+PfhRtnZ5AMWo1vMHnSvWp5Kd2/JDLKvVKgcDavoMQRpCJI2UoohSOcG2EUwiOSyiegDBZzQ
	SkZZXRWHj6g/iK/hTqzi3+uodaKTICMzD6zPBfJzoki+uti0N014T+JTJ+kDl8jYBBFUPU+gl3I
	o6WJ+nYxt1uYDMEf6808OhJovvUS3fqTce7RQE1zq9xYMA8BRUoZsVbNn+4KCGxmDKIi8OXLbaX
	TbNwtJ+dAqpd9UdfDu9QeL7zaiIYGVukc4TVCeMxrciTxfpBV4W5P43eUVPJjNUfTdsRAVkFvN2
	RO3WNoaUrFGEo=
X-Received: by 2002:a05:7300:828a:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389f47d1e9bmr125499eec.1.1797020870438;
        Fri, 11 Dec 2026 12:27:50 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f391737fsm1033362eec.13.2026.12.11.12.27.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:50 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: lucas.p.stankus@gmail.com,
	jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] iio: accel: adxl313: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 01:57:43 +0530
Message-ID: <20261211202743.72134-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

adxl313_read_raw() subtracts ADXL313_RATE_BASE (6) from the 4-bit rate
field of BW_RATE and uses the result to index adxl313_odr_freqs[],
whose first row is rate code 6. A chip whose rate code is 0 to 5 sends
a read of sampling_frequency before the start of the table (6.8 line
numbers):

  UBSAN: array-index-out-of-bounds in drivers/iio/accel/adxl313_core.c:291:27
  index -3 is out of range for type 'int [10][2]'

and sysfs reports whatever precedes it.

Return -EINVAL for a rate code below the table.

Found by running the driver against random register contents with
UBSAN enabled.

Tested on Linux 6.8 with a simulated chip, with and without the fix:
the file now fails with -EINVAL for those rate codes and UBSAN stays
quiet. Not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: 636d44633039 ("iio: accel: Add driver support for ADXL313")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/accel/adxl313_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/adxl313_core.c b/drivers/iio/accel/adxl313_core.c
index 6dc918c4a..d9483f57d 100644
--- a/drivers/iio/accel/adxl313_core.c
+++ b/drivers/iio/accel/adxl313_core.c
@@ -648,6 +648,8 @@ static int adxl313_read_raw(struct iio_dev *indio_dev,
 			return ret;
 
 		ret = FIELD_GET(ADXL313_RATE_MSK, regval) - ADXL313_RATE_BASE;
+		if (ret < 0)
+			return -EINVAL;
 		*val = adxl313_odr_freqs[ret][0];
 		*val2 = adxl313_odr_freqs[ret][1];
 		return IIO_VAL_INT_PLUS_MICRO;
-- 
2.55.0

