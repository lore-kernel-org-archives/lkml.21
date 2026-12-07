Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683298;
	b=Ccgy6atN+pN9yGvjWesij/DUj6oCmtfBIxpNpNH5lmRbgEDEYmg/ykjD4jh8WN8rPiYw
	 RuDkp/TA+oOx25dbUmfhR1ZOMAmXrSSr4NH5AsVA+h+cgV7VPKdNRn+xa9rbenPMY3H6U
	 HyZDsKyZMVqjL1vxLnRgP2W5nJyF4PvezhYUB0ZfbTnpkmzJJiYW9+JV5MsRNq4WWixq6
	 WXGK1pLjtyE7ckdsOD6FvpHydVTFALx94/xwY0t7xQU/tlCboh7jQ7DmR54RBM8lP+//x
	 QF9hXAu6mJTUt3egH2Caiot5iFgQDGaVztUUT7lt1CHGAoaa5G6P28QTxkvQW/kCRVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L0jA3vcf4bXo8GIPeuZ6rmrtfY78qmb3H33ZWOST/i8=;
	b=0elQRYAH3sS/HINqWr36LrMUOHMsSevy/VKb2sDT8F8rGpBp0nfjFGkWSpTdKo/jOUQ2
	 OrXW0oaU7Pe/VRW04HDAaEH4JE6YpzazEwWx3/QUwgzInSg66RnwngAqdlvlzEVljpZVF
	 OlAsGL2nXhsRMfuEBBxY7W/NMV2VVLmXGa9Q+GnDwcnd0N/PghrekMylCuvGSs+wrH8GV
	 W/0Xfn6/ALF2BMRuSGxsTSdlBl411WbtoLm19JVEUz3ILci4jhjkyr1zBshqeD1aC3vmz
	 IwY0sfcwADOq2oNpoABUA41j+7XnSyqSHMnFUzVVyaK67FkygOWheA2blv+urkrij8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dmy1AcDZ;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6E3606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dmy1AcDZ
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386d1859e1cso293747eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683297; x=1797288097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0jA3vcf4bXo8GIPeuZ6rmrtfY78qmb3H33ZWOST/i8=;
        b=Dmy1AcDZgKh1r7D9YvEF9ssrECMhS0UbLPfi9T92imIII9gFGC7QD7N46Zr0ugFWrf
         W1Ir3wjhOch6QOsD7U2TZPgvsw8lR85nWn0UC7g5mTAtTAhNUYWGGKDpdhB7VG8t0J02
         t54B06TA2oq7GMS9cj2/mO5erFR9O/ICPY8II6Y0ngD+wkGRT0UCytEDTPahwEtqd7eP
         pWuh6a0xQTCVPcbpZN1CPI4Cxig8GLMRXJI+YIr6JB/AxGKTND55+3F7zYC1jdqb5r2R
         CpmbbEdV2wMnToNh9qzvipxWtzedjtxKGu1pwmJnBPHupJ4kTV+xuq2peTwlyiXr2+xj
         C3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683297; x=1797288097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0jA3vcf4bXo8GIPeuZ6rmrtfY78qmb3H33ZWOST/i8=;
        b=aOj9mcn69CD5HjboiVjnOqoCrN9WD6qcpgMuCMXrzqKzil4E1uWoljKCtjYNhSVYWQ
         HEJnUT8QzjDz5bxaN5UGyceNc4DiVhr6IEvqF/JhNsK7711IyvtU4Ev0RW3th2MlvG5f
         vdT1b8KO0fliNMmGwqaCkFJM+0uih9hRuz/p+prfGKcUsLdfZUIR56iA3FKv+IH0Viua
         E36pULQbMlAEPf2XTgq+o4R3xz8OKON7+vlBLE/TmipmwqNvdwfOtVMZNY5/Lc0D2n98
         2us63AIyUXYZ6QTMBOCC7qO7U7ucuZTh8D2NPZsk/Dthbs9ZTbHDmHuYKkMdGV6RG7i5
         tkwQ==
X-Forwarded-Encrypted: i=1; AL+hErHJLCzpXyt4hnouTTByPmF2EHwKYnN98uGTaMHwjC+K679Q594pCTmN96ZQOxrXnmXbAU7akFKqHXg3DpY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnC7ahpXd5QC+BSicg2xa8pDXDFzPpNOXmPrhGJLK4Gb2L3RoP
	YzIvkDjQ/H3Kx5KITsewdOmaYg+tzyE7Dy+mb7yQ8Af2AduIhb27GwpEGoyeZDU/HKs=
X-Gm-Gg: AZFdTZcsKwVMH28DaBYlfgjWG09p/2dj1nO9DCluDotOlYYXsjQTAC9FQXWqOpKhUrb
	HWPsKYNMFB/8qzZVMMTFUnbwoPcX0Oki8IPGJfY/7nYYva6pR3sfrzVQ6IEbNTWIvYXKnIEFB6s
	pEFHA+sbAGhO9SrF4eoY24S+yIg4kJ/NjDVEdpvV569+Uwc0U0zto1OH+pVZsaoueCkMCvkjLhE
	8mJlmFYNl9gpjWDy9VTdzRoC4UnMWo7yQMToSY7JzxlKetw4hmx+WEZDkjegzOAuzbZqKZHHnwy
	/rkIomucDxsgDUroQ8x8bL2i0VhP+SDaWsQ0gkcsyNXOGMrLsxuHPVtOYidxMSTZ6L0dH+umC4M
	FPuC8+BWtCJaDQzkF0Xwyvg+XPrZrKJM3rEh7hfKiwgtaBIsxCaItrkif6HVrzCLrZOmRUDJNYI
	89wsQ8ehJlww4dOdxALYSUR4sJbdJVtQ4SNP7AGu1qnTQrv+BZ5T7QBkaKOPiwEMA73DSXWccs7
	B7ETg7jR5krEoxHnMTVlzpcepxuH7wrJ0op8tTSBTAeqX+70PdCReCJbSFM/vNMrCrcLbhIhbLv
	WklSxRCnkg/0/UiYBglCRZjuRrS1SWkqqyOvb3Tb9mlC6vRogJmktcL4ywKVYPGEdnlV1WR/e4J
	9inAZF7r7CUDJGDjVQ6R1XR2/qUnIev+kqLSmBHIhz96Dpa10NvDsk8f9I+XdOeuS4VZlWnvdD/
	NZ8cuWY3bllnGDXviqiFRzcZQFYkw2mdDWM6Wc85Rf7Q==
X-Received: by 2002:a05:693c:8942:20b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-389abcff854mr901604eec.4.1796683297305;
        Mon, 07 Dec 2026 14:41:37 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm43525727eec.6.2026.12.07.14.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:41:36 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: proximity: sx9500: fix raw reads after the trigger was in use
Date: Tue,  8 Dec 2026 04:11:22 +0530
Message-ID: <20261207224129.390760-1-kapoorarnav43@gmail.com>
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

sx9500_read_proximity() only reinitialises the completion at the end
of the read, after it has dropped the mutex, so a complete() that
arrives when no read is waiting is consumed by the next read, which
then returns old data without waiting for a conversion that includes
the channel it just enabled. This happens in two ways:

- The device trigger has no validate_device(), so another IIO device
  can use it. While it does, the CONVDONE interrupt stays enabled and
  the IRQ thread calls complete() for every conversion.
- A read interrupted by a signal returns, but a CONVDONE interrupt
  already raised can still complete the completion after the final
  reinit_completion().

Reinitialise the completion before enabling the CONVDONE interrupt
instead, as sx_common_read_proximity() now does for the other Semtech
drivers.

Fixes: 59bd0427c01c ("iio: sx9500: optimize power usage")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Same problem as the one fixed for sx_common in 1/6 of the series queued 
for the next cycle:
https://lore.kernel.org/all/20261204162221.923093-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1, checkpatch --strict clean); I don't have
SX9500 hardware.

 drivers/iio/proximity/sx9500.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/sx9500.c b/drivers/iio/proximity/sx9500.c
index 510def55b47f..a2dc879ccae7 100644
--- a/drivers/iio/proximity/sx9500.c
+++ b/drivers/iio/proximity/sx9500.c
@@ -311,6 +311,12 @@ static int sx9500_read_proximity(struct sx9500_data *data,
 	if (ret < 0)
 		goto out;
 
+	/*
+	 * Forget conversions that completed before this read, e.g. while the
+	 * trigger was in use, so that we wait for a fresh one.
+	 */
+	reinit_completion(&data->completion);
+
 	ret = sx9500_inc_data_rdy_users(data);
 	if (ret < 0)
 		goto out_dec_chan;
@@ -349,7 +355,6 @@ static int sx9500_read_proximity(struct sx9500_data *data,
 	sx9500_dec_chan_users(data, chan->channel);
 out:
 	mutex_unlock(&data->mutex);
-	reinit_completion(&data->completion);
 
 	return ret;
 }

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

