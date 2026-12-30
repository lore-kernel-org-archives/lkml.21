Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622800;
	b=yLuuN3fadDwPNYJbG+wmNAwsb/dU8yZoWF0UbWXa7lmdbMSzY6eGhK3om09LZuX4Z3lT
	 rH12xNTHDTncsf3r0h9lmytKBaUOG2tiazgwKvvsedTAtciHn3VlYEZjC5ZBkozaHCKpS
	 LY3GBojCejZXCQwPr8lYIObhlnuUgDCxoErzExIeCsgptLx3Jfnte+wEx3kcJCdZN382y
	 BOROk7qIQR49B6tHFbXHs+rpZuEgGSqUq/El12Ds6fqnbJWKWzqRQPqxBVNRWUTaaeHws
	 Vg28cftQ1o53HIFVpVuo5cJBB1UIMCyqOE2a8GA+bIoiOasu8AKhbn3t/4td+Jc8yPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
	b=qRXumm7dO2vuIYEaMPl5IicDFrSpiRBQdvoE4ycFOSM+/7jVmc/f8dTYLUFMGlj/roif
	 OecCQ2Tzt8s1O7gdkicsTYOXvpboT0XfHwJo4xTQornuA0G2hyUH3xSstTk9JwkWnETMM
	 QXJ7rfaWHkvSx2fmZuZ4wzMT0XKQCu9ZVMPF++QFEhgecHdkOoV6Dw6BMgxOMawFu6Uo7
	 m8bulfPoRt0jAZbNZK59LnW1jkZqg1qAun1CsaxlGkrJJpFdFKELnn/XW8X4Jbd/xDBKs
	 8z9zBAVmYY0AGBlrGiLy1ezl4cf32Ddv9MgLlj/z83utMOIU0RNr8OAfUrErJNuNNSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAXfXsPO;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A5E606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:26:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A5E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rAXfXsPO
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38ab8092b33so10737735eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622799; x=1799227599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
        b=rAXfXsPOwFvPzw9GKgF9k2C3PmO5kB/b5NFY845GYZVBfC0GWTLAO18Pi62IgxtixX
         F4r+SnPmEA/bH3Qul6V086p3cm6WB3FZKV71CYMuft9O3IjjiG8U+sr26z9D7dLDdJYz
         1kON3GNHm7/lH3RUq8hbZPGT1cor6oTcrDPXHr0iTDOMAKaEuJuedny2ZM/32IOK00pI
         wNPxbbX9lRd9OyjzQSIJXQJOiT+kNjp7ICS3YzEFnoAeWKnGfANfzcz99m2wfwQhw5Y2
         GNUecNHtStHrOQ9C8cEzIbEQ7mp5WdgeSbDGaoKIeDOxHn3jVkFmsGmTv/MJ/HAfiDMI
         BsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622799; x=1799227599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A5I3cBjn7QTlPE0OKlmkkvgNwu7F3ZWas7u+u6RC0YM=;
        b=H774MF0s6bU3RePsqQG1HGdvGEYzLduK9GQ4h5nbl/DbrUZO0nV49Clw5QFXwGVegG
         VRXuV7EFu6QRmKf/Yq3jdzJdndFGPZuIksX3jXgFSCKB0qzsvaOPCZFTLSor4NPTugLK
         2Uoeec6Xv7LIz09sD25PLwhwMny303RRiRywS+ReslF95mGd+TjXEUZAVN+wSyb2x0gt
         1S5ElHzl7Ib5ZrRVKVGMV3g6PGa7XsalYstE/MQD6eyWF2zypgU4Qo/yItvNhzkMzEJy
         yT71SVJ6pOhGQVOO3+0etPmHR3El0xKrl+zRwf8b9KQzTNCGgecitwmXH2hrT3CmVEII
         wbHQ==
X-Forwarded-Encrypted: i=1; AL+hErFPBGuC7IaUJP6s13xJXYNNi7TgmyV7Au2IIOWFLaqFsejxqQAX/lIJPEcWwzNLEAfyDmQYDY9tICyhuSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGp4rrmTr2lOK9S2FO4r6eLWrmQcpQsiapyEeCtjo9hpRuNbilI
	YSQ0sQbztPuRh2+K7l/VY1+v6hgLxOsNOgmg3U6D0Lq35/pVaXddu70E
X-Gm-Gg: AZFdTZf6gEcJOcuKoxsogj35TdQHBayJ/VwX8/o34V47eWCDEewcw7ZDZupht7VGxVT
	Vn9/4+4lZEb1lWlZ0j/2oz6rpMj80gKxjXDzplvmZTvnDhIHzK2WCXreSWutnom0H5u28t0Kw6e
	TrIzeh1BhrxgpDHSCvQNbYxE6G1oGzKiPq4NQPB8izELJhS8b339q/+Z/bvIe1tn/urvnfsZkxv
	LxNIK0Y7aovtJencvhg1CfvMujxenvJPeg6AypYlRyvrWKCHLACS/bePFpjQhxeomOIqYO90mir
	+8GCrMXC2sw9q9EtetjM6y8+YkQpHZET5ogzCye6mbvel5NBwXgwf852ZfrfB62spSjwYJ4OvKN
	0H5fED+y27sQEWxrGac5D3qedpcnmOdIdYKZlBd3bMDCYr8nrGTz7uxFVT1ckInVCtz6aFk1qAu
	YhzC9OrAjrDOOfoftD/Fxtv/Mdb5UHXxr4YLfny0heYQNHlAzbgNOz2r9ftv+unv0/lX/CZu9rt
	XKUPwkNVLVgKYfF0W6+tH+mzmzBJTECRADq+xNommHe4hG9WkPiRjnuwnTmo4WcUhApXbu+4Ac8
	oKrV0RE9nZZxFu95Oqej0U+si6YIJntIBY5Aa0eVisWAUJkQVjaESSI2lNlLGau2rUebmr/e2Fk
	DUunA79ofFvo6pVWgTLd7k77NCuHa4hXIucWuhtSFYvzdQdszM7YoSb+G8TnDi+azDq4Ls1iFzM
	1ChEuH2nrwUiWbPdk=
X-Received: by 2002:a05:7300:d507:b0:38a:1ad7:f51e with SMTP id 5a478bee46e88-38b145b4e78mr38537141eec.0.1798622799091;
        Wed, 30 Dec 2026 01:26:39 -0800 (PST)
Received: from mini.taild15e12.ts.net ([177.140.106.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm59638068eec.20.2026.12.30.01.26.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:26:38 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] iio: accel: kxcjk-1013: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:26:14 -0300
Message-ID: <20261230092615.60433-2-grondon@gmail.com>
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

Fixes: b4b491c0832e ("iio: accel: kxcjk-1013: Support thresholds")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/accel/kxcjk-1013.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/kxcjk-1013.c b/drivers/iio/accel/kxcjk-1013.c
index 0f49f5a..62e2ad4 100644
--- a/drivers/iio/accel/kxcjk-1013.c
+++ b/drivers/iio/accel/kxcjk-1013.c
@@ -1038,6 +1038,7 @@ static int kxcjk1013_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trigger_on) {
 		data->ev_enable_state = 0;
+		kxcjk1013_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
@@ -1229,6 +1230,7 @@ static int kxcjk1013_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trigger_on) {
 		data->motion_trigger_on = false;
+		kxcjk1013_set_power_state(data, false);
 		mutex_unlock(&data->mutex);
 		return 0;
 	}
-- 
2.56.1

