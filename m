Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093101;
	b=WqYDvYO+K49jmxt2D9Cb5r3ffYPIgl2Bqz3gESKGc1pBf0VIJ1Yjq9thkBYREfNgum/B
	 DrOsTFso4hjPFY/eb7skpPsgKnNHctgGxOc9siASaZE1SJ6I8RcZSY747JAmbyWkJylFq
	 vS+8nDsxT1PoHeEAtfkFd2x6iY3Y3M/sVVV/Skk2e526eeHnSBrUqgkRwzR5KxsnMhj8Z
	 ExV7tlbO3XtWgh2GAMBSuvOwVWjbdTruXnR1QnRf3ChFTVvbT7PwLxpYKO/YtNYxLo8p1
	 FtoJdanqQ7Z9hkwDGAQC6aNih/lJaoFEYV4YP8/E+I+cqZOqh2gHDK2DeX71ZjKit0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y5l57ekLuC5ABesOeu2eIwr8yGwLQI5SJXV9jt22m8s=;
	b=Y7CARzPfBBKnPhLZWbuBufGW6if0NZd1DSmb3JiCu5Hxl2/BoFQ9o3oFAACNVZsUH76J
	 IlnD0fiM2ekK/2xmv/j2ZaIiOGyIZq15W91Fe4ALjq5M6S1HXWdIamQxWWYjpJbociSJ3
	 DOBUoQTeiuWVtVNNi7KCvw8PFAg53OxJlN1+M5+YIMiCf2OrPN0v+W9Ll2bwnntPyIPzf
	 rgg9623xUR2N1IzWJx33PD7rBRwh6jiEtDmWrhbmPuTBUdPIOa8VQmt69JlcsB4xj1MID
	 aNyjw2uzY8tg9vD/FZgQZik2czDMBNqt+7oBsiH3QC/3PIX4pgjwGmK79VA15fDzHiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTlyKsB8;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01FD606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01FD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTlyKsB8
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bb5afa736so274034eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093100; x=1797697900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5l57ekLuC5ABesOeu2eIwr8yGwLQI5SJXV9jt22m8s=;
        b=nTlyKsB8V9v99z0jKwYKm3n/vxVBv0k7pLa1hK/AGOERWoggktWvNHHryonSIOnmAA
         JjnpYdkmrNUim8CruKRSB/ClEcpiOsaN7SZpZu7/WqGqLzpwJf57GcPfoQdryWRBrnEm
         YWwfx0WRUKF5t2t1E/SBO7nh2jiIGMX+3iUD5n2NiOGegoR9v8BNbQ7anglBelJMb1Fx
         9o6/LtyQDRW1wp7HkPwXDaOR+Ufrm50Xet1ZhegRKGHj02oTsxr8rFAatSTkYvzRqTzv
         HUM6CYPGCYHWqDzelmG6BnawpOUjlDua767ikpaTkA80mvSNXlzrJwPqoZqby2zAoeyh
         H2Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093100; x=1797697900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y5l57ekLuC5ABesOeu2eIwr8yGwLQI5SJXV9jt22m8s=;
        b=N/YFSMzBy5Ur7rhB+7Ju6j3cmI5OHf2V3XPXfIiDYEEtdEOZrKnl9m5uPsTwfKuAnQ
         2LD00hNoxwD8GRwJhzFMvbkM/izMYC2pvUiEaXNcHeGG3nSOI2C6NLufHC/OtpAeTvej
         t5DeBSmaxPkaqRU4KrHht38uHmUhZ2Vu0z5Vcn2VimF45nkcAR3UEFmfSzFcbfFQlyic
         WU2nN0a97+DTNE4ryTvONeJWlsJUhiVvaPUWBN+kMSk+hXZLy5hx3DUphjfh6dlXwVJ/
         pErWjDB2VYEpffyk57VtEW5H8jUhym7VDnDiL5secvN6DjblzZSbDeLB+3HCnSPwhrI9
         43eQ==
X-Forwarded-Encrypted: i=1; AL+hErFgTa0CQUZz4584A4TBwsE+guzpQ2VEMWWaSn0vzZty+BD4chMTxCEsyG7s8VvzroFrnXAmrGufy3CW0+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWblNPQH83nVnRLVlbrRPY3jaE1TogOiBCXOcu/MsN/a9IgE6v
	EiQq6cSYuf7XSPsFfKL3AN0FMIo4FsfzYIvs/rK9odAN6At1aJHjl5e8
X-Gm-Gg: AZFdTZcBsGaz/fWNSStBA2madmaSv1jHbrGfC+Jkj8mdeUQCkxQlTAYp4+Nxc11j9h8
	vuihM3wURh2FbsgXRW7PznAvO1Hs4wyYAg6bs9LxiqK8tt+kvFDwW66oBcDAkrIu4Y24Vw2MU6B
	+Z4LTFLvkUQ/JVIWs+CUnt7Tx9VsQBUUZqGwqlfKIavjkYOT2y6H5YjjYQ9F8NjmatuBb+MmYu5
	SZSpJGvf4V7p2LrxXx59da3xtb+ZEv2kB+2cOgvQOo0V13Xq+sCGe9aQ1IoZ5Nl8JUYEx6kktNK
	QXpaTjNCb00TzTlRv18Uju7cRYPCrp/4n8Npq/shEgUlfB9MLhJQWJW8xZEiAZfHkr4uKc2yBmr
	H9bMiM/JH9/WqO9dVUhQecUsF8g4MB4PVxGaFB+T0cDxmRAP2KapOQuzFGvoADjaBfe/GC1zzKa
	ie/KgI7MdKEzx8pYb3B4aPwfdC0DZ9fHfiwYOsZYRQZe3/eQ62+NzIj6A+CqVwu5Yzv2PvlkE5D
	0EntQt3ksY4PPt6aFK4oTOgCjqvDSbpUpg10sx1zOq3PRx8qmaz/BWMR8I81DjkojFoMPDwY3Jw
	vtQ3d8BuBQ/AtW2JTiQx4OcsT6oodYqv9n5EpWZ/p76DmYzrCTCTr0Gtj08OWSYs+eReVNKehcz
	MUEkC1HXkvkZw7CEjYWbtTuDXuQkGKmgQZNkUirse1QRzLdWF37SjI2A6F9Zdz5fIBAcgVoE8rs
	5cK5deuCNL
X-Received: by 2002:a05:7301:78c:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389ea3ee7b8mr5999259eec.0.1797093099909;
        Sat, 12 Dec 2026 08:31:39 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:28:50e6:2c29:34:4d10:561f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7d6sm8558267eec.5.2026.12.12.08.31.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 08:31:39 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH v2 1/2] iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 22:00:49 +0530
Message-ID: <20261212163050.98529-2-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
References: <20261212163050.98529-1-ayushkumar2.0ds@gmail.com>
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

tmp006_read_raw() takes the conversion-rate field CR (bits 11:9 of the
configuration register, which probe reads from the chip) and uses it to
index tmp006_freqs[], a table of five rows. The field is three bits
wide, and the datasheet (SBOS518E, section 8.3.3) names CR settings 101,
110 and 111 as low-power modes, so a chip left in one of them, for
example by firmware before the driver probed, sends a read of
sampling_frequency past the end of the table:

  UBSAN: array-index-out-of-bounds in drivers/iio/temperature/tmp006.c:114:22
  index 7 is out of range for type 'int [5][2]'

and sysfs reports whatever follows the table.

Return -EINVAL for a rate the table does not describe.

Fixes: e5a639421821 ("iio: Add tmp006 IR temperature sensor")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/temperature/tmp006.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/temperature/tmp006.c b/drivers/iio/temperature/tmp006.c
index d9f6449ec..d9ba83f40 100644
--- a/drivers/iio/temperature/tmp006.c
+++ b/drivers/iio/temperature/tmp006.c
@@ -122,6 +122,8 @@ static int tmp006_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		cr = (data->config & TMP006_CONFIG_CR_MASK)
 			>> TMP006_CONFIG_CR_SHIFT;
+		if (cr >= ARRAY_SIZE(tmp006_freqs))
+			return -EINVAL;
 		*val = tmp006_freqs[cr][0];
 		*val2 = tmp006_freqs[cr][1];
 		return IIO_VAL_INT_PLUS_MICRO;
-- 
2.55.0

