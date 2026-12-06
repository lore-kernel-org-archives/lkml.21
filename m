Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573919;
	b=JJ67SDCsV9MSjiKgyQy9kbDw2iyzwrQA5C2wRxgiaNXsZOaZ8a+e2E+7taiKgoYKCaD4
	 IS7ACaGq7oIVYmp6CfJN1K0xm4J/O2hPT86O8ln5yZ48jH2/UFt6ImjCmuNxRuQmtVykn
	 diHRQ6FP1MZlaOrkw4Mnnki3/Q5D4CpjFBDdBMYVcWMpimHNHTJ1c9S5Bx2PUaK9joMOW
	 XYjUJlOQ0OVNO0cTOF/sBUT2yR/GJlMpGnP8dLLREX6N3bjXp+EGWi/Oh0lnN+lhfbLKz
	 Nr053h8hxKc1ZfzfUnbOA8DYDB5NZamp7kjXkcSYKd6HNx73S11WUpcJ6J1N7DmehWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
	b=tLUNfdTnSyoThSF2K2GF2zlCy5yY1KK+qUl6oTZ0reCdDawcm/bjqxzRfcIjwl8VkdHu
	 ram0zMnq3jwtb+1lRG18VFURKj7QvkelsrjyseL/qXGp70MFYqp27INx+vhyKYeQ1ByMV
	 0mJEV5pxm61EFpyJKNWwLXLJy1fhuJbw/d8gRG1YWTW/CXdj2WrCb5wqLuqERUQrImIPE
	 4fkDOJtTs6A9gd+SYLSghjQusrPYQT7DXweP532TxKrJD1W+cKvNgHM3bE1iXoaeqmywZ
	 esqDUEOPBGfvQa3CjWoNDSQ+jKD1flsvhNQ88mtl99LnTu48qsQYuFMKw/gb5yllyuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjcAuCtI;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B8B606A33C
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B8B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sjcAuCtI
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386c336eab8so4326345eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573919; x=1797178719; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
        b=sjcAuCtIldPwYUZKmFt+p586iLYX1ScL5fH07//UAmAWTHM1SU6fr3bLLfMxar6hHX
         oYeBVCXxLeXD8JMOA7d3opAt6VoTyf6ABT52L/zWjyIA/0wB4w3WuX1SffFVCLpumCnm
         X33tHXIiRAnSDV0GEVecI43Mh5jRnScsYK4whoriEpToopU4KoQBtVNB60DNOIQc7tiT
         bqc9gRFfij+bJibqkEdW60OMwY1fwduDPT+9KwJ4oTBO9qVF8V1t4NtrP0wCM7Xp4dtN
         PiYt7xGs8ZBpdiMk32Lw/j+Be9Fc6c3E/8rP4kx+O52TiuLkd9kf32vmNFz1VVmZQV5u
         eKhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573919; x=1797178719;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
        b=ObE9pe/DTaRQy/rr6xN0FlD3LoCZpzrIDexzH6UMJq+C09fg9oLTrJAaC8HQ4K1nMK
         3D1Xqi7IcSSJVPZRVd/JpSqE559Wdk88EcNgZk8lTrLIL4G+e0e7Mw9wWwwWLr/qizVo
         eqU5Nc/FckRSfqpczeiAiVoWxgaozMqxQgUb9PI1GHkMMbqnBfqXPXzITZVUc9Fwfcg8
         yChPuZ1rh/Y/yt2A8aPkfpQt6eyY9k9sUrQKc89AvgNkM6+SO3syZMxKpjeuY9dcPXFf
         WWkqEj1LC9dWS+KJV+OaHU+Wesz5jfydV/V37wyQKGnR4YDc7rxrqZ61cRzjW+bthTsp
         SO0Q==
X-Forwarded-Encrypted: i=1; AL+hErG/9Uyk2ONZ9y2ShjVKTYc76HO276LXA4LFPcVB4d+lZe3SHI/tdzKtI1f3UUEAIEm8Zg8RN4x0mhDeC+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwB0n9zvsKqmjGUyzx1uWuN83C7aGSQU5E4g+q5rgVF0gjk1X3
	Gbs2dnfYxwuiwV1tU6GXwiVk63GiEHkK0oZoljFgsOkOiPRY/rfrja+W
X-Gm-Gg: AZFdTZc9pJrMdUnE14aHKYw7t6ZtYbeVeXy3Y1QONJ9YtWnMPRRMQshp6e8xSiEg10k
	UhEWY0C5e/KLofI68WhvWnOQu/GRIvUEHtqOvTFNXNbUUk6VRRRjUAyeB2gz2Z1kzDz1ao58SbD
	hUkhfiqOXyo3BdJs/ASt1gZYyWqimmI7vPrMcgv23fcYB1sx4Td5t2wm95BaD9SSRnVB2WvIpJg
	Q2v8KQCcBoWqPGK36eHbyMiHkdusjqsOHPtyVHA2yRA0h0l3hCBzxH8fPXiKnkTkzYUpz0xE3cP
	2naEP+HfDx5fgecEVsKA1Py08slpFd+7Npfrz0O/nGq1MDh5KauRTsMJeiY8W0w5NenfV9hbM5+
	rK9ID6RyZ/wxDFj4IbN7jrfs3wNbQfY+IXNqPtOpTMWGT4UdVoX3rEXOvbxo2/QaRIQqBb/t5WN
	DeGpL6Y5so8aFD5EtkljX4mKIijxPkhwrJ5SbnBDrj8BvqqmVT/iwB2Pza9N+E4lNbhpDtCjA02
	7IDxvA1TTWAP/ky665VVWSqOwxQkByIWIC3DmyD8VfHV590LdNYSehbP1v/CRFsSB4nw0lyCLej
	YWgYRVqX+BTT0yZKJbDUAgMjmdqTutErG0jjBru7RY72FNjz1U93qGSKmd6jgindWEJp5AM9Uv7
	rwT+I0RO7jm15M6EkFhWGJPNwrD6/HR9r6JNt04SlNl0vbOnsbhyM+yZfRiNl9TTOZ1e2DVkjde
	SzMqPj7XHcqAYibzDcIp4b3OgqU2WNV3QW7nX4YIzG4QM=
X-Received: by 2002:a05:7300:dc10:b0:384:a3c5:35b8 with SMTP id 5a478bee46e88-38742cf7d1amr15003919eec.8.1796573918777;
        Sun, 06 Dec 2026 08:18:38 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35902339eec.3.2026.12.06.08.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:18:38 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] iio: proximity: sx9360: reject fractional event values
Date: Sun,  6 Dec 2026 21:47:50 +0530
Message-ID: <20261206161819.300987-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206161819.300987-1-kapoorarnav43@gmail.com>
References: <20261206161819.300987-1-kapoorarnav43@gmail.com>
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

sx9360_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index b50bdc293934..c2bbb9d0599d 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -599,6 +599,10 @@ static int sx9360_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9360_write_thresh(data, val);
-- 
2.53.0

