Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622806;
	b=lSugzkb0fRhb7mLL5BfO6otW1pYmFPXVt+iDZIYpXgJYbP4YcNbxteNxuDttPw7kMidc
	 YIFNkWa1mP9i+RFj31EhTOQ1Y5QA9QUI66F2fgoyGx/8WRASpmzzSy6cZoxlprLlB0M5A
	 Luj9uIha2AGloW8eEyX2go5IC/V0KFlKZFU0XeVZWufkC/Vw7LW/Sy6S6U4MjfjuRmj08
	 jVZX8FnnRYu1QqXFzdqKVYklFd5/n6p64WUSgR5NlbwKTTJgaHu5ZFSPxxl/s/WtVgy7h
	 ikd1h/g+7bhMHA+kR5/VeE9LmUY85xYAXk4VE3vHMUTLQo+XxplWlIm2sU9JNZWHZTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
	b=i6BExqHvCip3JDt/NWMALfi3rfFODbQZstoT/avZ6UAmcCsf7CgTN29Fj8ZyoYFMwNMC
	 Q/0JgLosizgSbRfdNGOIrIVCXDd0CXBySjdo2omeQ52HDyuhqkjw/ZZeMHAl/UAtoCa0G
	 /am4tX/OViPVahAKbydmC4/mPsXGHbsDKQzNhPpnqArrCngjur6HbYNKTKodGEXifXHmT
	 byEzi9Q3hXwhGeJk++uru/kko7h2cHWBboAMQy/W0vCixJhK/F8MUrgtPgWxBRv0poHYT
	 24rc8BAzboW3ID9bg09xVVyAvPbE8nxYUaWsTfSyPIxMamGd6xblOMlFo+AeuYhPSYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOGAAnYo;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09D11606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09D11606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xOGAAnYo
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38af265f23cso15482117eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622804; x=1799227604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
        b=xOGAAnYoaeUinAV/X2UbM079/NXzU5w8WwFc7J/4JMOHdOHihht3BJQPfOv3lTihTO
         ha9pzwJT97BlOBuuVu4aSgErpQaB/nBORe4TSZiFAqMidtciQxfmEkWkfz7ZTAPklHSN
         lNK8XmV79A56QYg7fYwYObmLOdIpKetflcrcwOpNcbu2rWe0hC2bW+hCpq5Dd7lWYIFf
         tpl18UZf1yL8NueCreeBbGcxnpiZQX951ocHnfTIfxuKhX6OlZ2Gh+PDEmuf90J1fLW0
         evaQ/Kb9PPmbqPfcmYxVM7sMq/hY1j49KtvAJPPHU5OkaciKvQP21GfKdjxC4/UmyvCj
         yPHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622804; x=1799227604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dDalPwnToI2jzsEdwI7tTT3WHogGrgFFeRsuLJGtR0I=;
        b=vGdKg5u0fRZ9Yagmq6AswbNUjQQgkt678/hWpXKrAdPWksrRJ7hTy6rDo/XwK2HT0n
         D8GsiWQ69NS7LiBnNXZFF3VeAWn/VS/B4Ljdd5dTR4sqVvsILZxrRDd3vZUG0RP+stqT
         EVj/7PGowS3hRoDNbR6sBGn+G8jQS4V4xBFz2N6XXTVokvvqLZp01R/0EdV/NTsOqy+O
         T6FoMho7wDNuf7qtWZwjPXt10MMXqX5SgYS6obZyiGnkIrBHhoLtYtI2VIAHMf3MRsVo
         KJ+/g3DpeJvj/nM/qpdXGRwA3AxsvReoQ7c77umLZAh1HE3owpi5wCegNZRRy0ajbWzW
         FJUg==
X-Forwarded-Encrypted: i=1; AL+hErHhX6g5J2MHq3B04O2KLsaohnDCVfAm3w7rvBxvqxp4ClMOny67l+lbvJpIRkNtl+Zw57P2SaKUalDe5FM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYhqe6h8qJAC8SdyrBLAWQ0i3YIy8+abQZ1jqnCksVm8i+UnaK
	BCv+3l4kCfNJ/WJxX9z9RMq9lazsFtrLDRgUcWHwcc8PXNY6rdpF+ac8
X-Gm-Gg: AZFdTZflG6Emb8xkcuMVyH+Fyl0+XfL+UPEFDFGL3uSdeRKrkSnyE7ktE6n3R4SyMsc
	whICqEW5+XgMUYYVuV5f4DSLQZsQaGR/KsT0l2PIhRJ+dOtTXwDB2bP+VfTt3iQSVjpSVONHi8i
	TS04ZFpQVgLTZZkgGByuBIYICw8Iugglu2EY8eQayBocgKkfu+ia1fF6TZxoo4Jlk63dsQUpFbw
	MFEbJxV40qf0NANG0tcVyAxZBzidu/aceSOvG+aUmZBD0MbtoSyD1PCjdRjDfd9Y2zRo9FYAWpr
	vh3Y75ssktAONBiDm6W6kY6LHnr0tTeTf35o0OdobPwbL9QP+Cz8Ln88A2YccxIkkNJ5JEX+3tv
	hQnpI5G0Ky+L3c8nck2ugc4ixGJBkPGg9+yYhCieJDNsS+fQcROKG7bKHw8SSpJbJwQwUpT+7Nj
	3ZzfHFaHu2sGrW5MSHcr8i4HWckoywb2PIQYgPdX4jQLTyAwpbFi98cPVX5Nmn5F1c3/rpuCCIF
	JB5KKAXQZjQTFULp+9dqw+JdtjVFv9DaKg6+ZCd6Pc0EJB/8dPYgFxn97KmY0MYf7PxWuHCaapZ
	3wQP9l5DBTEr3U/nyLfqwoO4fGdcFH5IYjnLwYEhwx83hBs+/Z/JBD93+MCkeQsRQpTVc65Bi2T
	i4PcDDekxerStTMyIKCGhjjJQ04+MMc+8EvBJ9XYHl6seDhLEfN251PvZr4Mqyf4uSwmJ0F5Iw2
	Oyui1P7ckmC85EOYw=
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr27436667eec.23.1798622803786;
        Wed, 30 Dec 2026 01:26:43 -0800 (PST)
Received: from mini.taild15e12.ts.net ([177.140.106.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59638068eec.20.2026.12.30.01.26.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:43 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] iio: gyro: bmg160: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:26:15 -0300
Message-ID: <20261230092615.60433-3-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230092615.60433-1-grondon@gmail.com>
References: <20261230092615.60433-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths.

Fixes: 22b46c45fb9b ("iio:gyro:bmg160 Gyro Sensor driver")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 4246042..98027b4 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -765,6 +765,7 @@ static int bmg160_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trigger_on) {
 		data->ev_enable_state = 0;
+		bmg160_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
@@ -932,6 +933,7 @@ static int bmg160_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trigger_on) {
 		data->motion_trigger_on = false;
+		bmg160_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
-- 
2.56.1

