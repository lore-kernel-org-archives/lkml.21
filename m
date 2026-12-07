Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683334;
	b=sUle9YKnQWB8xdx3fo01mhE7/ivKVs+IQxmMBHKA/yCWfJsQVHCntu/c/wAwZ/Ym1Zmh
	 yGn9KIOVzVssy/oI4krzKzuOUiRc6KPE8cU4UbWa4wW2xCS2vXT53xNUqbJf8IgaxUnI1
	 m+WjKjuEQJPqrfet2O6Iwspoec51ewVl5N0UP4mhVah2/V/Y5EbYkIEAtwA4tGw3gTv1t
	 oSlDqtK5OKnUqeZe+XdVZpFAp+DXaH978f47AQmFjT/JSSUHLa8BNJg38/FYXApZbJ0re
	 dlEQa9EHpZ/7ZeLvTJTetjUtHv6d1ZeJzIfjF00GLfVhCcvHRT/dqDzf2kQYed1lJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p3EvTYcTUYfoIvWtrp+u9wOrtw0uii+mE8eQIWbKaCg=;
	b=lR2jXd0E3j0dpKSv+/U5nkRyk0SyMTeM0IHql37Bj45jMlEig8tlL18ygU0KhNgmN3L7
	 C06Krjhzwv+q8+iAEoiNyzdjS6Oqd09CHKyXXUm9rUcyeMavxrju9I5f5z/XHDLYF8Aid
	 uuGYHTxoa8gOSQTafA/nA7UIs0OB38iiwraQ2oBHgkR5kOE0kv39YHFbkZvCHRxyE+SFX
	 aRLD4pTebonn596IicBzCG+hhrkZ7N/kAwvwmEOUMVWnwW3lvyiQ/dB9TSCzOeFZYgQLv
	 bY7/yW9Gz2lUJz3H8pPgsJd3fMgoBUfWUTADZ1lsH/3P/7IxWTtxL8WUup2+mxdK2Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0H1bn0Tg;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E8C7606A338
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E8C7606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0H1bn0Tg
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f9938cso4502952c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683333; x=1797288133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3EvTYcTUYfoIvWtrp+u9wOrtw0uii+mE8eQIWbKaCg=;
        b=0H1bn0TgeKraJ00hqF9uAhbgRankWvi69ugGFGmlceSeEsFnxDWFDCDLChZXLW7JvV
         rxmp9A2f8WeP61zF6cKA8dYKcN/tlCOVi2F27Nfjgq/o7Ch6W6n0vuDMTBPWTwbk6ZzH
         6ldIgQ5Gv2bNIS4l2m1pdnwdjftPvXy8BldY9sdtHzlV5to0nCVeX/wR0dVoht9clRc3
         IPorJYj294lnV2FLmQ0NLDZKx1I2FENI1PCnCzmQ8r5EpJUhCnT5ZKA54Smqlui7oFpM
         yv+nMBIX8+wFeQbE2cbwzbM6sajyskD5qYzeOROHAgFb6fAMN3jz+8m+lOiKpBjLt0UD
         /zSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683333; x=1797288133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3EvTYcTUYfoIvWtrp+u9wOrtw0uii+mE8eQIWbKaCg=;
        b=Hj10fGbP9ekqtBDgPEoJSzbGLdUzBiIKFNxSgx6G6d5YcFeHEyS7sOdjI+tqEaYrLo
         95LqnvO+hAh2c5/XkSNToSxCyR82cDcfqzkFznv5jdcIW3SP9Y0f/YDMfAXitlvS9qex
         fyxxeMgqTgro/4/m5QlXfVPHrTOwKBJICFkmC+fPhw07kc/rMH1YYYtFpB6WNzF3WaDL
         LWWIhJM7Uw2pdTRaCSejcMAzZxAqII84xr7s3pWPKBoegLWNvqShQcF0fe+Dj/60Pv84
         GHEHvwnOlQS9Jj87d8wCabJ4uiKYS8h2tiaOwv6o/PN6fKBp7h48fcgvegB3N1XpoUsI
         s0BQ==
X-Forwarded-Encrypted: i=1; AL+hErHpYSxDuRmXB66d/UQzFk11GhsJ/1uQopMWbop+hrdUE8pCav0HvF1bZdKFtUIdyqtEoy7TwcAN87iOJts=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VfEwXF52JdZz6NcMLHHbD2L2VdymIWWtn5SaHYKHBvZxwlrzL
	HmFCG8y6dp8w/KNXMbnqw+++WLUKBbgQU03JVcxsdCC51hWakPF3NpPL
X-Gm-Gg: AZFdTZc77IILSzWE9EDF5IJiKF6Ur+7D/bskvVVnITZbyBVHpZRH65iL1404SRunDvD
	hSVjL23Xk78Zv45s6EjY8borIXOHVCg6ymR9wvtKouyqpBPQ61tXIBFA4yi2jdw8ge6E5kv4Uhu
	3r59COiGIHWY5vnH4XwbIoZv/UmefTFTZitO2X8Xke677ujf88TN5zS1PUOHjCDzRSBvkXZ0ab4
	g56VJHCm/3HROXKc/FPebgHaNS1BEgrxcJg4QZlf6LiAxXGyN8b5+lopOz8p27qBjSujb6gHlyz
	7S45FeTMOdkpgfGywItodboqfTFvao2J+g9mawkFktOf2Nem1eGFpVQ05P1aW+vCT1ZcCNm7wQO
	k2Trlgu5W+4VakyjrZfuaseWjuXeIoCsB5MYNBTSPOraAvWSWn3sCz8NRP2r2ft/F2ecQ6sYc4u
	4oL3gB+ewNvbzhYGfHTLyGqjO0gsLqVMnK/7M9eHEad+ePcX7xeZoerT87jJmQ2Eh4vV7ub8ObT
	AUp7eUXPvUPR1EPK6tcczv2/2wWMgK5coGvbNJ+IbsQqEF8DOry65NmCRNWjxq6xE1Pty7dpYIZ
	Qa/sPoIsC7fQozs8HiQO58vsp7CpB/oBqdt7GygNbK9xKhfkJwoQ5BTjVkj2w7swMF8D9Ydg2dp
	IPDbDT3eT7MGUeuqALXhJhQqV/7uQ7cesXFnerwdSk+RkqqtU0ca/kJ4yf1NKG3sOZUP/tcs/mO
	8lcd8+7rU2zfc0ggukd9/rVKd6FmKKlv+AfI/Mg3bS4w==
X-Received: by 2002:a05:701b:4246:10b0:144:e535:3ef6 with SMTP id a92af1059eb24-1b5d7271b40mr12120986c88.41.1796683333043;
        Mon, 07 Dec 2026 14:42:13 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm37943686c88.7.2026.12.07.14.42.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:42:12 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: proximity: aw96103: reject fractional event values
Date: Tue,  8 Dec 2026 04:12:01 +0530
Message-ID: <20261207224205.390948-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

aw96103_write_event_val() ignores val2. The threshold, debounce period
and hysteresis are all integers and are read back as IIO_VAL_INT, but
the core parses writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5
is silently stored as 1 and -0.999999 is taken as 0.

Return -EINVAL when val2 is not zero. The sx9310, sx9324 and sx9360
drivers got the same check.

Fixes: 07b241262dca ("iio: proximity: aw96103: Add support for aw96103/aw96105 proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Same check as the sx93xx fix Jonathan applied, but returning -EINVAL,
since he'd rather not see -ERANGE used for this across the tree:
https://lore.kernel.org/all/20261206160718.219937-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1, checkpatch --strict clean); I don't have
AW96103 hardware.

 drivers/iio/proximity/aw96103.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/aw96103.c b/drivers/iio/proximity/aw96103.c
index 2ab92fac9a0e..d6e1d892b313 100644
--- a/drivers/iio/proximity/aw96103.c
+++ b/drivers/iio/proximity/aw96103.c
@@ -396,6 +396,10 @@ static int aw96103_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -EINVAL;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return regmap_write(aw96103->regmap,

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

