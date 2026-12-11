Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020864;
	b=4sSeUufHdZn2tUCdWWRgeB5/vbc/4+W8ChdbF5NVYTksSiTTgVqkm2/dhJnc5NpnCQF2
	 b1GRyw6lFIOfiWxUAKkXJmmv7RQ7/MGGDAI5e7hnS1QYwlU4pFdYUFQ+DjbrUd8m0WeZY
	 QdCGENjGaYrnQc7AN1oxSI9r+hsRpRknNdIqfuqv/IzGNrma63/YiuIqYMIdE10g22RS5
	 i7NgTM9r9rbFnTFwpXd95CvkVULUgardgQXrm9zlAo6ioVXG8NhtrQIPW8BTkHoce3wwY
	 oATWj/9xmU92oQjyP5SNXv7gBN9/0+jOXHkaId82fsPV8LBcpaIA3Y28EWL1KYOq6ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wd07Twuv2Hyu/WUCBu79k4RgXOmfpsFkzf7v3xWHTCo=;
	b=vAEwGGupj2NBBniTiBX1owZAeaaA5tE5Qugs1Y7/gHPOwbexzn7fUKCBgLed2aa2d2si
	 +XfLDYWH40q36D7coil+LLRwNhJZMs17EfAyPG8H6LBLvRq+gAOu6ETGd4fa13kGHBBVF
	 ZwOHHK32m0foCjrFGrQPEy/EyzM5mOzEGi68GaFgadPkzoNGPqMgW4Mo/dyCKlsi5Pr1G
	 VoqxFYE8+uOyNgA1a2Ch/mAVq9yBNLOQjystI++T2wl86emFScAioCJgXx/nozb7RyC7n
	 OQoHROVS0QZPzRIycZEeQELNlrZFdqbdbvj+o9PkGdY3basSw1+N+N53nq8F+xV7sOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUDaBBV+;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C38606A339
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71C38606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUDaBBV+
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386a2dc17adso146586eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020863; x=1797625663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wd07Twuv2Hyu/WUCBu79k4RgXOmfpsFkzf7v3xWHTCo=;
        b=CUDaBBV+dfaWipWlGs4qhy4kzXUbazcryMVCnFEjJgqhj7sPhAIIFz6lmqUjmNl37o
         WMMex34uIWqN8fzRtgvfep7fHTafDeVaYOgSu6YdEuZdiSLRZjZ1SSO1V1UCKWHHT91D
         GlBkYQMNf6yodnEiEKk7Pon8aGqkSp7wV/oV/NNksiO3x1+2wYhxFagr4fQEX6ORLRyt
         s6H/T96FyR86OhnVDKfKgZW5pr0MPet4jxjVlvFMtCpobCU+05zmGUwwoX8gSPm0PgTO
         pqeTrv02ddX5ZB4YhpvFCXN2sLYA/PQVTEUa4Bej8CzGYw4FG7XUa8bY/WKTFhKz/8DO
         BFtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020863; x=1797625663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wd07Twuv2Hyu/WUCBu79k4RgXOmfpsFkzf7v3xWHTCo=;
        b=iAx3VrD+HBhhki5q2ZgLpquI/J+RN9yqhZ0x/UN0ubGOvXyBC/CTx+7tkyrH0uv0Oy
         rXtFU5XyfaCDES0RKtPUFyqys13lyWi7U4gcGiVwD4AxThlgrcwVFXHCXTmPt89U8TzJ
         E7oNzDtph+Mk3Gt7LZGFFvN9pfAKtZqbh9QYOax8gdygt8WVjIMxSrhoyhOUl69d+i0p
         7FHOwfHVT2/0CfirqfAShs5CZ3cTXtgUxB2Ls+jYiZTPRcw7N/r7GmkVbk31muFJc9yC
         kADLWNFliyYgcoiyWEJNVr7ns+onHvavApVNXM2a9S4dlr6uWdAVOfbOv628xlZkKLw3
         n3CQ==
X-Forwarded-Encrypted: i=1; AL+hErGC8W+7t9I7C2cchYYgU0wWmNL25DP+HeMNR9UbQ/blLhTBEnb/GLTUkvBY40ZMlt1dgr98M50PyvbOtAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8PcJIid/pBQpEyhZv8s/KBYNGbPfVnvwePUpJ5wMMnhyJEYmn
	ZaErt+I8dSLix2Lgs6HZByS8eLnqVLz4bVCTLDrgUflwO0+c7cJcHjGU
X-Gm-Gg: AZFdTZc1csAWKe+yMLFnaERzSeX7T3WmMNhxJgoOEb7Xi1PAkRUf+bFNQZSk6SGJ2jU
	cu53iOisXMRSgfe5+eIScszIBSMRFX4v3jGFB8mFE0ih1Mre1kx0RnZ/44kuKUvIBSNDxDapghA
	9KX/FEH361vYt4rY9/u3ewoj1H+nbl7LjsjslCOqqckrKiWPaaoBjy66Xw0HcxZSjxjd0RWh3Jv
	TJ3Yq2jT6Gkv0wls8QdMrVwEg2pJi2VOAGjG/xyz1kj2GmWvRoOw3wuqvfdqolkYQSKLsU2Jpik
	6cz5D8ttuJVGc6bwJqflQtkAkEcu2rjQJTOYW9ioUFFoBKOP+pQQwgGJvm44g/axoKP3B19JPd8
	MmDy3vJ5TQKcjGxL9ZR7075+AcG2MMnu4VaGuMUh3/nsfUQrvaoONB3LP3Nas18+lOZmGBwOjH7
	n0/gTnhIwztKAGVbpIltwKSzYqstulXKDAYAxLG+5U6UA1ECGlCckmy9LhG8lZSemrNrofGQsqM
	etrUbNFVooiicy+2sWJ9+14HNz5xW8YdLDMcdz6u3avEsnHJI/eotU/Xrzya1/Whug1xAXbpu/Z
	KHzC/5QpFAidhLd3yd4xv1ZsL6GHEfyEGlR/x9UYS6mMLaO6f83cAhkk9srlyI03Z1aKyxy1+Iy
	hWkfHdNHZS0Bz4rxGlmfMCEmdjjpkVTL9ZB7/uR9cIE5kDEvE0CJi1mnjIbdu7OmrA/+9KV0Flb
	+q7K34pV5h5w0=
X-Received: by 2002:a05:693c:8804:20b0:386:a698:6755 with SMTP id 5a478bee46e88-389f455a065mr169127eec.0.1797020863315;
        Fri, 11 Dec 2026 12:27:43 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f38e86f6sm1062482eec.6.2026.12.11.12.27.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:42 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] iio: magnetometer: hmc5843: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 01:57:37 +0530
Message-ID: <20261211202737.72111-1-ayushkumar2.0ds@gmail.com>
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

hmc5843_read_raw() reads CONFIG_REG_A and shifts it right by
HMC5843_RATE_OFFSET to index regval_to_samp_freq[], without masking
the rate field (HMC5843_RATE_MASK, bits 4:2) first, so bits 7:5 of the
register stay in the index. On HMC5883L and HMC5983 bits 6:5 set the
number of samples averaged, and on HMC5983 bit 7 enables temperature
compensation. With any of them set, for example by firmware before the
driver probed, the index is 8 or more, past the end of the table, and
sysfs reports whatever follows it. A rate field of 7, which HMC5843 and
HMC5883L do not use, also reads one row past their 7-row tables.

The table is reached through a pointer in struct hmc5843_chip_info, so
UBSAN does not see the access.

Mask the rate field, and return -EINVAL for a rate the table does not
describe.

Found by running the driver's unmodified source on Linux and, as a
user-space process, on another OS against the same random register
contents, and comparing the two: the values read past the table
differed.

Tested on Linux 6.8 with a simulated chip, with and without the fix:
with bits 7:5 of CONFIG_REG_A set, sampling_frequency read values such
as -1461469528.020621, and now reads the 10 Hz the driver set at probe.
Not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: f326a5250611 ("staging:iio:hmc5843: Added regmap support")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/magnetometer/hmc5843_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/magnetometer/hmc5843_core.c b/drivers/iio/magnetometer/hmc5843_core.c
index fc16ebd31..537ef25ba 100644
--- a/drivers/iio/magnetometer/hmc5843_core.c
+++ b/drivers/iio/magnetometer/hmc5843_core.c
@@ -384,7 +384,9 @@ static int hmc5843_read_raw(struct iio_dev *indio_dev,
 		ret = regmap_read(data->regmap, HMC5843_CONFIG_REG_A, &rval);
 		if (ret < 0)
 			return ret;
-		rval >>= HMC5843_RATE_OFFSET;
+		rval = (rval & HMC5843_RATE_MASK) >> HMC5843_RATE_OFFSET;
+		if (rval >= data->variant->n_regval_to_samp_freq)
+			return -EINVAL;
 		*val = data->variant->regval_to_samp_freq[rval][0];
 		*val2 = data->variant->regval_to_samp_freq[rval][1];
 		return IIO_VAL_INT_PLUS_MICRO;
-- 
2.55.0

