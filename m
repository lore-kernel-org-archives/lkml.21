Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586478;
	b=4m4mNnfOUealcucP5bIkKMrEr5g7nVmivf6CZyWcZXtGfampvpIR0zGsmfdtMs7RLHO3
	 cVVEU6fwHpV32q8W+I9IeTHQUXODL5JoPS5lSHAGOD1Xzs4A2L7+KiZSmSQQ2WYvUa7bJ
	 tGzmXsyaAzF2FQftYx+jolaDSpIKhYQSy/NQm1Z4dpWd622g+2CYrxA365bc23RFk6NZr
	 F5aGE+f0XsfbJEr3KDUat2+ulT21dtcJPPPl3RS6PeUc+7UsEz8W7R22NZ+lO35olF0iz
	 Hj3aqIYf9SwzcJINxj+fgwcyNxTJ3CUAvjF2bQyaj3LU68BISOdPMtZao93jrk+Tqrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RdZdCaINz/2XyM0ZHuEJrJ5HNDVWk4aXn9ugv4NhGhw=;
	b=I1at178woBdzmh+nKwhsSazRG0mAl0KeIiEkl/wAekGEz0esCPn4K4qoWXvNo8zSAU+0
	 +5SrwraONaVbQoukNvxjDb8kYd39CGddQjkZvVgdw+YXf4rhnjoC7JDJtFBMHI3FxOOi+
	 8tc+INoTwaMiGYyCv6HxMhQuh7O2OvzMRaGu5x6qlNoesF9AhSwHw6Cfnu74a/bRJvWj+
	 CszguImWNqA9CItORO3RTleBdMEBFQr1nzfdNgenIz77sUCPxC9sB93diVfXrjhWsH+i6
	 MD+AKIvGDunXagTKPNg06m4oXvagsDdeA9O8wJ6Q0y81mzdZg3CpoSfWBYH8QkapuhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbu6n1IW;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87C7606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87C7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbu6n1IW
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f156d4b91cso2423393f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586476; x=1799191276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RdZdCaINz/2XyM0ZHuEJrJ5HNDVWk4aXn9ugv4NhGhw=;
        b=rbu6n1IWxXPgnPkGOuFRC4Oeedcbj/s8kIM2v6jBp7jXGiMI5f6i0Zx05vSR4qZ5lM
         9+iHldkfNu963wOw0sXdfxL3TrQRHe/E+fY+AK9o43rkuMi1ye1l7FiciNePtIR5jxyT
         w1Yb0OiWtDRONv13Ip30EZnyMSj3XqhBqDPhS9uI2tUlamKpJtt8zK0jdC7UmgztHqpp
         eeG0+cZlKmsRbBafVk0pxe6gMc0itSOSNeiKacK0urUUyeT3/6ZzZ+soECccAVH6fXyM
         9ZrcKuM8/97t3Xq2rZpaoNqx6mvXR/tp2+oGbkCc40VozYsxRuX+KBTvLpzH4I2JzJUj
         +Wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586476; x=1799191276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdZdCaINz/2XyM0ZHuEJrJ5HNDVWk4aXn9ugv4NhGhw=;
        b=YrgE1/d+Zf0GfZiSfoNMO7M9FnHnbbsLRBYbRQS23QfXoGWg4539u5F0F3e94/foPD
         vrKquajhY8Q+s2Q9idSC6kIeuK9hGl/cLdZ4roWIyIaDIsqhd/ihxHVYYAqa/yItkzI3
         Mqof/TSs0Cojs3sFGraiwJIqVJ/iXH+i5O9PZGwXuSPjQmlkWUuQVZOjkCO78AnYq1Vj
         C/MPxb9AUHOdJ6qMKA21X38+9TgHR/iQlMLPabKWgKwMviwE0gVdnVDsco2OlTlaX6LO
         Ip0RjiQoW8t+tvXXDhw7NmLUDt/l6zsRk8qX/O5sLs94W1sB8ZmsYG5Hl2YoYDE9Z6aq
         s1cQ==
X-Forwarded-Encrypted: i=1; AL+hErHp91PWwNA7/djZ3VSQO9rLI2Wo15browQlaiUBrEojWXf44NXR0dYBxfJwIKobYIJ0RSLVvwjWlWn0DoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj51H71cJm6jYGDQRQn37On1WKegZp2Tv48u8oP2XYhvEyJGyz
	o1IKf7PKDAAxaduRjT0LEoi1WUDNhz3pCZN0k4S98sFUBPIMHrYcIJIzFb305N35
X-Gm-Gg: AZFdTZc/h8cDNilg8OQCYmM7VlOMaYlR4T8YSVw7Fx8Enxe3FV3QPy0+Ef+MqOvvKO/
	gbBP0KyCEsoOxCJM/Y4jD1Yr3QzxLH0LQC2C41fg47v0e0Uy5zqbcbLQyG9Tyg0uE7MvrJKOm3g
	WTJ60xfdN5dk4h+8UyfCS/F4Du9K0/o3IMCpESFKIa+D9jTsQMto+9Gx2c7ZAGacUKYAF48iC2L
	BbVrL9VixZUHjk0lIO28B32AChzFBaGgsoJQlyyonsoxpY3Mz2wq4yF/CNMHiItpP2BTS3EkzTu
	xi6pgp4HjnEgeC341VyzhGRb6q6K6V94TT7A7aDy2Qk2h+9Pl7AbB1zPG2yIMNATblcfjVjkLJ/
	zgzsP+rFiP93Dnu0S0J7JDDsWICDdVU8xa4TUafH97wyjYuy+VEztBrqzzQUWpYw1Fy9PJ8hPeh
	ckbA0HPn9ggox2ZhYsiPh4gwGg6FZbd0Q23TKYJVA8o2ukwHg4BufanCvDLY/2beE81RImbkn48
	4yEg4Hf0/3OkC0mcqTrCzWh11Iai/mhyeRdCzoSgNA9zHLmYzYeFHIBbbcWig5crDz1jla50vuC
	mrd9NApBcmg0lOVjmJapXIrGu3ZROfeSD0CCGJcVpPv5IsK/tOrM8KaDZSwPMj6k
X-Received: by 2002:a05:6000:601:b0:4f1:6ddc:e1f3 with SMTP id ffacd0b85a97d-4f17c32eeadmr359842f8f.25.1798586476167;
        Tue, 29 Dec 2026 15:21:16 -0800 (PST)
Received: from localhost.localdomain ([196.235.239.71])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm43610032f8f.28.2026.12.29.15.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:21:15 -0800 (PST)
From: Salah Triki <salah.triki@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Salah Triki <salah.triki@gmail.com>
Subject: [PATCH] iio: adc: hi8435: propagate SPI read errors before decoding values
Date: Wed, 30 Dec 2026 00:21:06 +0100
Message-ID: <20261229232106.42575-1-salah.triki@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Avoid writing uninitialized data into *val when spi_write_then_read() fails
in hi8435_readw() and hi8435_readl(), and return the error code directly.

Fixes: 72aa29ce0a59 ("iio: adc: hi8435: Holt HI-8435 threshold detector")
Signed-off-by: Salah Triki <salah.triki@gmail.com>
---
 drivers/iio/adc/hi8435.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/hi8435.c b/drivers/iio/adc/hi8435.c
index 9fa63de4b9ca..c0c07db412dc 100644
--- a/drivers/iio/adc/hi8435.c
+++ b/drivers/iio/adc/hi8435.c
@@ -62,9 +62,12 @@ static int hi8435_readw(struct hi8435_priv *priv, u8 reg, u16 *val)
 
 	reg |= HI8435_READ_OPCODE;
 	ret = spi_write_then_read(priv->spi, &reg, 1, &be_val, 2);
+	if (ret < 0)
+		return ret;
+
 	*val = be16_to_cpu(be_val);
 
-	return ret;
+	return 0;
 }
 
 static int hi8435_readl(struct hi8435_priv *priv, u8 reg, u32 *val)
@@ -74,9 +77,12 @@ static int hi8435_readl(struct hi8435_priv *priv, u8 reg, u32 *val)
 
 	reg |= HI8435_READ_OPCODE;
 	ret = spi_write_then_read(priv->spi, &reg, 1, &be_val, 4);
+	if (ret < 0)
+		return ret;
+
 	*val = be32_to_cpu(be_val);
 
-	return ret;
+	return 0;
 }
 
 static int hi8435_writeb(struct hi8435_priv *priv, u8 reg, u8 val)
-- 
2.43.0

