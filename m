Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573246;
	b=wka//1SZ6e15USn4Qay4eJJrMe0WYL9x3ai5Li/76QGc63R75PAHXl9+v/z3/XUAZV94
	 PSeWijJJLfDmdSDQ4H/PH2JOCCrS+YjdMjuS4Y1+WQwevHqJ6ZAVM/v/B0WuLPHcqqT7n
	 lNatiQ+3nw65qoVzzKzJ/BOf0yQwQZVShDSGJ7/s3k1l3FYp+qQmjqJx1oSPASf6zvZwq
	 kWEKPmUN+BrkLM4LM5DLd/qvcoZMcYzCAJ0eGQOHWeyQI4/hJ1QFk/YdDlEUKrgTrnzjR
	 z5USrJ6FdzfH4nQI/IEoigIzaf1qenB3ce4jcW6zIlKKoRe0cvuM/gagtttwc9yJlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
	b=1369eGpQwf7hSXDMdpkVvJFD30jqVkrC6vd2OYBbYQa2GL09W/pCTiYYujEQyX5dlrFg
	 SUtTxjInZbrmAhOXDiIDDOfGAB0gdBPrIlflALZ5wg3BEl2A5NO5uyitBHA0kTpvKM9Ea
	 Z13QD+xPwDMTfbqQDA3aq4kDSz+VUfzCeV53qh9iEQqarZo26yHTz2x4F1Y1Ff+yoBbxz
	 6Ds4igkIAdyIvZtOCtbrPFZSrae6SzzBvyQnP/TukTCzff9CjscH/Qv1pMTBAQQiKDtUi
	 Pu8Y85G/fj0s/OiahSdikUIwHN4Ba/zp2dEGJe414Nt4vEoipl3K1emWizRhZKAYwZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6oUDHd+;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87993606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87993606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6oUDHd+
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5e3f5d4b7so537787c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573245; x=1797178045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
        b=S6oUDHd+HxTS+Uv/wCkrHDq+Smtb4q4Yo5JmoopQozuV9TFE/PQcvbGMFbTRA/Qs+m
         O1U4zLjy30P7mW1ndS2xUFFQF4f/r+CZc37jIaahVprViaQmiYfvtWdcR0g5uA2np+f6
         p5Jrm21DaK8mw6wi90VP/12tcNQfoccis0VvBR4LY0qOkeVoJ9kPCNcqaWnOVoOEpZ+F
         3Rue+xLv7FembKAH5xCqv6c3FkeWIRVTQwLtSu7ys9pFLnTZP3+JEC6UxJbayGzL98IU
         TLO+PqRzWYyKdTFKHb9HDevMYA1Hf0AInGFc4JgLQGqhU3dVNXVU5C8qm/Q1BYpoCgL9
         4UVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573245; x=1797178045;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oWeHAQs+2LYsmRYgbGKlwWMYIV0u1bSAc/gHF1QWBH4=;
        b=uO0hTCNMaEf26FeCYvTe3K7s7OoSgr40j2XbyiPxT4LzRM0jDrSUNyqXn76uC5OVgg
         0Gax4nTlyJC4rArShNuEOlKhhps/90P4dTEoQzAeru/tWhjsrmeFdlL1zTYqvCcwqBpJ
         PMOSiD8YVcx8udnx3MmHt+BkyYAKjULYu3wKZGZ0u8qze5GdiWAxe786IAjw1TXMzKY4
         YFPRg8DQVrNyhD+N5EmhWxN1ZiqUQQiWpB1G88aKEyuXFB5UX3ZLnWM+TbgHPyzMF4zr
         967IJT9MUEVKI3SljNTPMyMxZ+HGfBHyXURvrqWcyE9Laq9H5/FHXta0cuI9YBCwBav8
         65DA==
X-Forwarded-Encrypted: i=1; AL+hErFq3xsjD8+hagEqxWT8UyGxpqlU5lwQOxf/kw3a3kv6SFHM2xT1OHeoninWJtAV25k+uazM9ecqlk/h9d4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/R8LKBd/tmToJ61m8RZwayPhLgXoQb9b/RPHUE1UKNvhQB6At
	5lFpGRgDhrFyNcz2K+26g/st9V+l9EuEiH3KtB9vWATj3AlAhr4jdi9XtMnYOS8nO4128Q==
X-Gm-Gg: AZFdTZe0ewFtblSZrMR2dbj53jgBQnoWt06gND74l+xIgKibzlkMT77w3gA2R6RX518
	fGNpk2SWTqRWPlSMyS5FWv6BUg5aqT8mQZZa3Q1oPKZ2VMXy7LY8aB4XyqZHLOZv+cQNusFmW9+
	SbvBbNEi5Gvct8VAao3G5j0aHxE72EzosC4sPIeUVyfudbEZK+1RQquj04G0ju3ghPMJkAccq+I
	SbQ9CDQk4/+foHRZHY1iCYKXKCqMeyZ5QHE6pOEC0cNK1YjUK6zriiM/M0+fi6UBHzUQwQ4oJ8H
	jx5YVZqGu4K3LwgiO49i425johF0b7TLq9zzgufAkRVsNEaLT8JjkKajekJYsX3qvECNFuUXDSz
	5SAvMa5kF+oYaoH82yhmvYnjQ6uHjus0CaPResGe00sG6CirSrxDeBKMKjds5VXhFaFpxBWrJfa
	C/poP7cwKr1l50lmZaMj9PMlCeHYXOMDQ2NjU14Tmd3jS8zyyExp/t8aiz7T2fb3X5Vg/nIgKJs
	0N3ao4+bFyZjg9bK/AWXLt1X1WHxwjSm2Xu+cRrRyNRgF1SQiP1ETwVM5eIO/B4JSoPHURk7TrK
	cF/z4teZ6xUADxO0FlSVU4aorG/mXFSKRDeqTzVV1j/AeA7tfjasaqjevHm7cfLAzAhC1IwBHvh
	fNIY0l80cXblYPQLfPPYwT/CQFQpu0LNqKSNmdPUT4sYL9En0r8eVSFSXupTGoMLOYkj2Ubr6K5
	DDbtGsK5BRxvSD9DNh80UL8OwHhqd67A23C5Lmsa36mA==
X-Received: by 2002:a05:7022:1718:b0:1b5:b7c8:2607 with SMTP id a92af1059eb24-1b5d70fe51dmr7986377c88.15.1796573245012;
        Sun, 06 Dec 2026 08:07:25 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm30491798c88.8.2026.12.06.08.07.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:07:24 -0800 (PST)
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
Subject: [PATCH v2 0/3] iio: proximity: sx93xx: reject fractional event values
Date: Sun,  6 Dec 2026 21:37:15 +0530
Message-ID: <20261206160718.219937-1-kapoorarnav43@gmail.com>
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

sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
event values (threshold, period, hysteresis) are integers and read back
as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
is stored as 1 and -0.999999 is accepted as 0. Each patch returns
-ERANGE for a non-zero val2, once at the top of the callback, so it
covers every event value and not only the hysteresis.

This is the follow-up Jonathan suggested on v3 of the gain/threshold
series:
https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/

Changes in v2:
- Return -ERANGE instead of -EINVAL, and test val2 != 0 (Andy)
- Rebase on the current iio testing branch
- Link to v1: https://lore.kernel.org/all/20261204163201.924347-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
don't have SX93xx hardware.

Arnav Kapoor (3):
  iio: proximity: sx9310: reject fractional event values
  iio: proximity: sx9324: reject fractional event values
  iio: proximity: sx9360: reject fractional event values

 drivers/iio/proximity/sx9310.c | 4 ++++
 drivers/iio/proximity/sx9324.c | 4 ++++
 drivers/iio/proximity/sx9360.c | 4 ++++
 3 files changed, 12 insertions(+)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

