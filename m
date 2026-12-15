Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339863;
	b=126q3gZu3EuEGs+w5DWTXlG+FOUY9PPdAerx7TqJAfv+Zq8scNvgFX6Jgwp+C7VfCq5H
	 N8JDrCiDkgFaPsm2anvoApurzz8ToJIVDbCEe2yfe9FPtZ3XpfuQJOzV43cCvQNbQZJoS
	 6lp1zAHvEnV1qAP8tw52pvKX80FlPkwgjH8K4AmWyE4glKKPU+i0zcs/3uODVsouEr4ue
	 s4aZmT3n+0i+F4/WmHKhnSl2FT7FLn299u/PAU36TmGiiqIwWevBthewxA/0MEDNbsTHT
	 EJQk2H5q2DEXYe+idyiw7CHf+yfiuG5XPu/QO+Vcqbc6aDJ4oAUNptG5PB04uysmatw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
	b=hAAfhKgW7QbqKVHkN9v98tB4kF5VlWbWxD4C2rKSOJ6JDCnj8Hzqvm6KBTYkwcmDEJcO
	 mBY3/SPYd/H3OpiIoSqmf+GCvHKEiiGGfnxRytg0JozuWOGTiZTM2V1HZQ0BVxkbdriNQ
	 lmfSPGiaUe0ODFDt3WU6Pp5u0N6o4xXbnqutfc8ZmsOvNbI4phwEzsq4vdn+I8Fzxl0dM
	 DTZ8arEuslSj06wn6zZguZTA66CuEert7uOGx5Bjaw7oshPkk8+LuBTWpDXmwbflszvyt
	 5iVU+M4PzmXPlEN/5DKT/JbS4LbRm6aecrK6e6/uijwTN/7zlXxkcfeq808gA+dBntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik7y0+wF;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B46BD606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B46BD606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ik7y0+wF
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso334897a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339862; x=1797944662; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
        b=ik7y0+wFMte289HjH7fW9xlDQoDfKFaaOVbnAdB3SbZFRb3Pnoc4jYOQL6NC/v1iuE
         YVmFyOOl00D25XYWXbbZeQp10BJ9ZOwaKLrMVBrL7qcCiSx9GgYteGjse17gaqvh1OAw
         YiQ1IqiQ4+CdoqHwX2JhxWwg0g93CDwsR9rZMIj69U00w08UWMs6/Zal8GcltmHd9F9e
         vcnqDyjdfrM8jcIqH+e/2ez+8ma3pYrxY3M85Utm4EnUX4FamsDFgTXs6GUUgDpa6Jv/
         2alLP88Kru66MOdQfAlUsm+ldn+OMUsY+LPzO0hWBIvkmbC/jut7F3iVvtgDcecGd2b1
         bQUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339862; x=1797944662;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m5MNzfxYAe0ARc1G3+IPscUfIZBS6CsdkKTa9R+zEOk=;
        b=AhpZgGNfqpUf92AO3+yNhD8BQg3KPOVtRriyOmVH2bIm530ML5bmjEIFILInOZHNFY
         MMdjv4m5uzPtzmZjrClcAyS0KAokoIxiaQlyBlY3GsalDbBBHTYtT4/4M5oty+werk9K
         nYaKqw5i2R4JjbnYuZlNxOKQhl6i08vfkFlrmKBe9fd8CwjL+ZfPfXoJPnvxnrpfIgWY
         XbGb6nD58naFM4tQ5+P13mR87Mw1YnhAH4ThPZNU1QAJi97tiuszwHReedCWeJyLdlXC
         xMAw5bPYok+dH/f8sQNMVYbC06cV+0SYfXG/phwLdpjDctrRAL26GvWSWwoF3+LNVvNU
         j/Rw==
X-Forwarded-Encrypted: i=1; AL+hErHIJYUFhNlOJtubWBDcuK3XCeHxT4C6sd27ZrHl1MrPQA045ipGIc46QvmncSZBeGyZwbMHDdhYPOK0TSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9GX/8NSnAtMtVuXOmBBjxaroD4LhARhhKq27hM5ZZMR4KKrBa
	ddwo39QeHhVquRjnGep0RttqXwA/Z4lsNjzIFm6OObrQ2L9Os/6LZ7Ew
X-Gm-Gg: AZFdTZdDOalrVZb2WmTxKlGv9fPlRJ5EJ712KK+0E4+MlC1JaGj+4EwqAOXBJNE8+nO
	cMDk/60e7ob28TNLEN+bVAqeu5UvWMEVuxgqNBxoFuwesZQRz1UlHHT1q8LcIKleimmcwixmI9Y
	+9k68jYkY74p1Eu80w9T0ufTaQ9fOS3Vw8tQqJKLCxl3CcWl/NSE3gUVRf7Y6pRIKZ0BO6u4WJT
	8uuaJ6aVtGEdayp0jxPpxOp++FkECi6tNstd5eoK9nkevhRNYl24KQ/E2Ao6vqorZXrQ4fPUfgJ
	/4htEaDa7BgOmZTg49eTTuQmdsj9mWkvFRnedLIESpi/tiDrR+RPtrQ17kIS8PtR47HoXOHdv6/
	tynlb5wGwyQK5z1lcxlHo4Qw6lbKnKyNRf6bHGpkEY6kTeUL7+FwT4x2QOmaWLnS+SdBIL8TI6O
	13CM4HlvF2FIgFdaPGpk8aBdJ439iUNXapIGjzqOrf2MslH7bL/UcD8jhG4HAod5Wi71lpM58rM
	T+QQudFZr++uKWmp3LR9f56xprPjVwwm8qcVACK9DXa2bdyaAFrf7jnabFLfwFxqcRUrfMEgDzl
	iadOICcAVIwek48tV7U69ynFHdw9NzCXgN/5bMzLPdXIgW2QJvmW87waCeJBHu2tZZk+Uw==
X-Received: by 2002:a17:90b:5903:b0:3b4:d312:8fb4 with SMTP id 98e67ed59e1d1-3b9313be383mr1994750a91.43.1797339861153;
        Tue, 15 Dec 2026 05:04:21 -0800 (PST)
Received: from Vicious.localdomain ([103.37.82.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e13sm3931458a91.5.2026.12.15.05.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:04:20 -0800 (PST)
From: Ashmit Kumar <work.ashmitkumar@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	David Lechner <dlechner@baylibre.com>,
	Dan Carpenter <error27@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Ashmit Kumar <work.ashmitkumar@gmail.com>
Subject: [PATCH v3 0/2] staging: iio: addac: adt7316-spi: Fix DMA-unsafe SPI transfers
Date: Tue, 15 Dec 2026 13:03:44 +0000
Message-ID: <20261215130347.3369-1-work.ashmitkumar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
References: <20261212120144.6836-1-work.ashmitkumar@gmail.com>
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

This 2-patch v3 series fixes DMA-unsafe stack-allocated SPI buffers in
adt7316-spi.c and removes the remaining spi_write_then_read() call in
favor of a per-device DMA-safe buffer.

Changes in v3:
- Split the change into two logically isolated patches:
  1. Fix DMA-unsafe stack buffers in spi_write() using a per-device
     struct adt7316_spi_state with devm_kzalloc(), IIO_DMA_MINALIGN,
     and a per-device mutex (keeping Suggested-by: Andy Shevchenko on
     this patch).
  2. Replace the remaining spi_write_then_read() call with
     spi_sync_transfer() and explain why rx_buf is cacheline-aligned.
- Drop the unrelated #include <linux/interrupt.h> reordering.
- Add the missing blank line after st->spi = spi_dev in probe.

Ashmit Kumar (2):
  staging: iio: addac: adt7316-spi: Fix DMA-unsafe stack buffers in SPI
    transfers
  staging: iio: addac: adt7316-spi: Replace spi_write_then_read() with
    spi_sync_transfer()

 drivers/staging/iio/addac/adt7316-spi.c | 87 ++++++++++++++++++-------
 1 file changed, 64 insertions(+), 23 deletions(-)

-- 
2.43.0

