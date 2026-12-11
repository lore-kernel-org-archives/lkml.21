Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020657;
	b=rLb3o2dYUA/jrs8BIpWcgL35hPT+XPchaJnRLl+CUiSQ1bxgqj9ZG6NL3M0ME4f24LCa
	 uvuUIj8daVvN4z3+YvIdKf3OfFMofx7iQH3gvlTkUkQ2NlCmfUZIVtdyCT5TjwQCMzKGQ
	 wBwA5raDQvXO5KMi4O3MqYsb6LSirIlFo4UekipJdNjRnH4vdQgcA5vZzh55zYVEVLWHU
	 lM8gpjX7/Z6JY13bHWBLhbkZ4G94JC8HRl4dtL6EH/A96D9b5joE+ZXHJU5dL3zpaGvIb
	 COCXiezk34NCKHPT4lIfTrNQuyHKIQyBDP7dMeb9EHv32W6bz+PNxE01hslq/ClyPVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p+YGQyUAA5gu8fpXfrrPYJUOnH3QIf1Y6X63Tpivn/E=;
	b=cYl0vdOKvUPeLEJHgVl7JZfSB0A5YLmSOLMLPedRnL5/Qa8yW59GchZ6+WgrbVUBSpuk
	 rOxS9j+CCtVmNqcFxXCmxDxJnSgr42rwLd7OfYxey6v/8Z4p3Oxw/vQcpO+KJgnDCCcok
	 /ksJo/rTvzPwC/YDzw845DvmZ5+akTM5PrLU2PhKDHdxyx0PK5T/AGzCoMZwVBecVgrp3
	 N+P2q7wTUet0dZAfIxyNPUSAZz/eIzXoVq7f5iuParUysmNJ72XMAr9WdA+58gQmjwKM5
	 ppdqIuPzm8l+Gdaxgh9u0RLiVHXTcm+VY2jRDtp59oCuKXWR47aFfGD745H5+1udILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPg3SnJ4;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3F9606A69B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 20:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3F9606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPg3SnJ4
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874e580e2cso233869eec.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020655; x=1797625455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+YGQyUAA5gu8fpXfrrPYJUOnH3QIf1Y6X63Tpivn/E=;
        b=EPg3SnJ45Qs6fAXXcUBrLm2LNLfKTQ2fxtEP4C5q2GLUmFdQL4t8jr972QQLWXdIZA
         25aNo3f5YOH1TUJmWVbofmyTnAqEyhq3gK9EJWUF6kAJ/eXVefGfcIgJL5wO2s+7JGWH
         KvFpWy18Nu7mxBh+NINmYkafie0hnj/DPdROmSNuSIa8z8/eUPVBhT18sRUmQ5JPIadO
         B0NFm+GYzGFJNwbyd9BKn+5lgbaxV/+NdbQZu4J4xPp1sqk6EbTKVWj7U8MR7mD9r1vX
         aamEQEpHLxmcAuveT/wt0zPMHRyDvr7yoWyBupRA2huF5Gy/6qsmUhHGomWua4I15dgp
         wqmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020655; x=1797625455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+YGQyUAA5gu8fpXfrrPYJUOnH3QIf1Y6X63Tpivn/E=;
        b=RgxSULjJ6Uplo5r+pfXEta8WoCZfALo6+Sh7Gl4ndaeCKIU7OcJFsdCSIQEziCcfvv
         QaNPJt8CYvv//Egk3NoTKLk8BWQ046xs0gJw407JQdqcwcUdjrKUoHVqcg8fCBJtE12+
         gUUp810CLHkOcAePbeCGA/TS8Kv2l7hyyriA7PIUCrV6bD2NHv4l51HPbwixYWioRpoE
         zm0VYAzTqloe1t82XtO+22nm4Al8MOYhMpnYh94jfi8fIC7NrrYzShZDZzE8Q3LAW54w
         bVqNsn0f4Vu3LoiNAKTOVddNyAT25bQ6DNcSyKyOkNHlAiL9rXMni8SlkEaAKSFaRHkg
         H6bA==
X-Forwarded-Encrypted: i=1; AL+hErGukncxrjrKL9TWNqRuTXoJCScDXHS+/9Y1ORerYLQJhEBlwhdlajH4JCjq0kugPY8f6GJHXDMh2Lw4St0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ToQ5lfmxRhltjjW3esT16W8/KFx+tICQKpqIUMmnULR3cMB0F
	qd/U1TBYdRBwGd5nP1f1/Njl1/KohJ6S8jHeobDmJN9b9VPvrrXvkbTRISFotxOvtrk=
X-Gm-Gg: AZFdTZdO4f/07yyullZ9JVIDgQ5uYiv/1PKejVi/JvANY9VGTRVfFqJNW8MXv3Jya0k
	nE0yA+hqkx2+h6yehBFUKCmlaDWQUwcMriCM6SF9HikjU9UE9ndHh47QuwxZM6IdthiLhz+v5E2
	pVgw3lxMNDdwyrFDLGOmvgot1z61OUlpU4NCRSzd6LOXXJl2XbHgmXIVt6+B01TBkr57YBX8q5T
	ndn+79igFkcdYGxDVBo73o6t9QcG5JcanOyKYF0PWR6xXp6uevuf4dS4F4FvmQOj3yqX6/Q5Fhd
	Dm6UWtjvl8OKpmH+zV3ixizstoH7zeomVI7TgU6IbEPAlQZHWI5DATVlTaHYugEtcxJc+10QELp
	QrVtXucHl3f0w7iNukxGx3CtyhkH+OLdLcIDfFQ4aDBr5zAauLRPCZqAZ6l4doG9zwCS6YL88UX
	F0ZZkIGVZ9t5TM6aSDcKZFnW2rGdAAziLj7JWDzLZaGE0T9BuN/Nu9ij9bRuRnSXX0mn8d304nc
	UzpJ1STzfeubAcnk1KBfSuz8PC4mM1Abh3kG/QG1HmNX0EoqfZZn1n8eBAK6gRuyZb0monyFZMp
	46M3NJPwsJJ9dYpUSdx77N9kG5gR/chU/27k/2YX9fs6qY9QAv/tRquOCeO40Vl3YdithWmVQn3
	geGuG+7nZO+7llGE4QF6HajDmPYRRbw+AII53YYlvZwMvj5BF5/IEeWbpXZakUP6boE17u692zV
	JnHusr8HBJP0vOzTBV4EPHRziltEsCkBQ=
X-Received: by 2002:a05:7301:f02:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389ea6230bdmr2752029eec.1.1797020655052;
        Fri, 11 Dec 2026 12:24:15 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f39137a0sm678826eec.11.2026.12.11.12.24.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:24:14 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH 1/2] iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 01:53:26 +0530
Message-ID: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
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

Found by running the driver against random register contents with
UBSAN enabled.

Tested on Linux 6.8 with a simulated chip, with and without the fix: the
file now fails with -EINVAL and UBSAN stays quiet. Not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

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

