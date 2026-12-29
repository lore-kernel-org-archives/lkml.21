Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526715;
	b=mYFpZrxrVHZ/eqEF53LOsXtZtvW296ab2X27wAtj7FrTBKwtPbOuzx3s73Lt5P68+fEb
	 IO8gIqAv3GNmMb4MJAkR3LSOTHDCj8eqP5+RSrCa7Ewv1D4v3ddmGH5IebnH0EelePKQo
	 qw8QoPv8iOOBHLX8W/p7IbaB0W9rRgq+g/F/IMNjikZz0s0i33ztelO+Hm5zxZTOTjtzt
	 +TDo+3NAHHm0NsK7D9QVDSREbIlJ7DqoSlkTLkDodW2LeE4iBudxs5GEilZOx86npAmCR
	 4VWMKs58UM47nGZlRukZMJiaa+M15i81+Qd/i+uJ7EGzOFOOJWYYmrTPu9F4HEjCsDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ATCV26Hd3CC+9gYCF8bE1YwkwMR9ie0dPY9pxKnHnRM=;
	b=p+nMYdCrBMwCRGCrNK+hknIpbJQm54tXaauUyAISbRA+oKiYVDhWpF52Gc3tisVu3U1E
	 dLMU5iwK9m8t3yy13nRJ5Fc6eQ6jg4gufAe2IdZEIC/SgBctbqvRNNNlFQihmQKVzzPtu
	 o1Ywms+4pV2XSip9dRmfPoK+c/Jn7alR7qeffbSpv+sy8TUnHAtqdNAaHZFbEhBJewzqn
	 0O/BEYhRhWUORq/EPXu8inUlVV5//5sh5LzJTj8VOObb/RPTGPQy7gpYNTcg53KDVPNeI
	 BG0wewACE68byo4Rb+Wxl3QN2rm75uL2xp6f3L2ag/1GQFMPKWIHq9IH9GX95+LbSAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VXe3sV/0";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2A6606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 06:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B2A6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VXe3sV/0
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso2556629a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:45:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526715; x=1799131515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ATCV26Hd3CC+9gYCF8bE1YwkwMR9ie0dPY9pxKnHnRM=;
        b=VXe3sV/0enTlZ+l8oozavHt/QmrFbx0m/HdlxqfxZ0OlTO4uv6PO9Vh1PLxn4zWA+K
         hVbQlQqWLGPCmYDG/LwEPNMN4okDKwnbd/x2kp7AiieziW5YfTg4tHIHyu8sgyJHwxwZ
         eM5Aa4+QcDyJSwBoacJ9ELnurdG/yBsEB3bsMyILS+2vyKnuj6FEVg70tarpoLZzt/cy
         WDFpNrIFG/HAfRf5zn/RtnQ+CLbkMt4uHio/UbSLz+l3Fp62vaWmABDomTTu51v2JuWd
         X34Qq9stb1Ejrl5TloHe+9F4Qecsvd4+Y0WDZNsiGXzPpDXZarjf5yGjnLHG06Tx+8Bp
         H16A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526715; x=1799131515;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATCV26Hd3CC+9gYCF8bE1YwkwMR9ie0dPY9pxKnHnRM=;
        b=bHM0uKOTTDI3ZmBxZyUuOPKDlFkiIkjpSJYwVemmhGCus41c5w0ulEUO2Wj8mYfWvE
         BSbArS5Aao6T/8NY757ZXRcnox5GJZUfreT9yh8wd6za3dE1Y8PbpXFy0GhVoDTFpSg9
         +xYBqXUkyiO8Fdk8A8B7aJSL7q3rjY03V27ttgwo5b0EqfrmehEcVC2gDG6OAh5moEMr
         GoW45uBaa0i4afXfuM9gOcR/Sc1Hw5hcEVIQVZoKpZd989vHudymu8Ev2wih4GG338vY
         e40oLw7EyBKGBaYg23o7d5Pdzr2aY/DSttIqLqosIn3nHzcl6AN/lBTp8pRot69lN5ox
         YiaQ==
X-Forwarded-Encrypted: i=1; AL+hErEcIOm/5vJyNq3lQe6CJwJGiCSE0UReAc8pa7huPBFeqdL7qyApiRHes/b06v9QAKp17uA74+AshWyuMig=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDM9hkf6w1heca1c5lhCeMFjohLFOzHK9qUSroJX1yrYjksYRS
	opoW5INLXlD3y6TuRiOJj3jzgcEpSJxB1ZqU3Xli2taeKFFRmwavHUo9
X-Gm-Gg: AZFdTZelHUyaiXS2s3WljMYME8KVQdaFpjdWxNmz1fMRiCnWgCXb3rFlTSFEUZXO1Ht
	b6BHfYciYehUqGFFhAjPPzb++NnCR6jrQtt7bhhsxh/8AEYt4Vc+K9Ig4Fx27SKex5MkIRF9hEt
	yGh8LaWsxUKTgyUm5lBkj2WGjFiRH/1n9A/PEr8g2Q3+9/IFpvRPZwU3k/jTRjn8Oeuy4GzvvmD
	dP97LoegMBvHu+WOsTtykYSptoTg3nGYDG5Am9mEjzwWnW4d4SuHiBBtU2L8sMGJ4ptG2NzzEJl
	hV6fgt0qvxxP95dGyTiGFqt+No99oqEFAD9HRYgsHbr1Auw9ixYyjVDI1Uu1X7+ZZDpiPmen/l4
	1f+A1ObbvwtV+lw6KPVsuFRqGY1eMMsxbN0nmUvyrsUxajhHv9q76Gov8QyvBWo5sWvLUUVu/2n
	LfkH2J0aCVTEg8/tPNeAf0frbcntvRnVacTYzDy9Iem74uqP73W6FAp/Dv+0zaI+qYv1VNwV1O0
	6mSQ3J4HQ02vlivR5Zyr3pz973CGQnOoAugcbFfzhQN82pV2VsgefWZ3GK651Dsjb52bV1xKRXn
	tUJKxuPrsuWq4WanGSq8XBjVDHqw6fE0g1o/tcbCJP+xWk1is8r+FpRvrYfsKEMzwnE=
X-Received: by 2002:a17:90b:1847:b0:3bb:9ff5:b5ec with SMTP id 98e67ed59e1d1-3bbbb453858mr18196078a91.23.1798526714829;
        Mon, 28 Dec 2026 22:45:14 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcaa9cb2bfsm4662209a91.3.2026.12.28.22.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:45:14 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] iio: accel: mma8452: fix unbalanced regulator disable in remove()
Date: Tue, 29 Dec 2026 13:45:08 +0700
Message-Id: <20261229064508.430672-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

mma8452_runtime_suspend() puts the device in standby and disables the
regulators. mma8452_remove() calls mma8452_standby() and
regulator_bulk_disable() unconditionally, which causes unbalanced
regulator disables and I2C access to an unpowered device when the
device is already runtime suspended.

Check pm_runtime_status_suspended() after pm_runtime_disable() and
only put the device in standby and disable the regulators if it was
still powered. With CONFIG_PM disabled, pm_runtime_status_suspended()
returns false so teardown remains unconditional.

Fixes: f6ff49b8a3b6 ("iio: accel: mma8452: add vdd/vddio regulator operation support")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Update Fixes tag to f6ff49b8a3b6 ("iio: accel: mma8452: add vdd/vddio
  regulator operation support") (Sashiko / Jonathan Cameron).
---
 drivers/iio/accel/mma8452.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/accel/mma8452.c b/drivers/iio/accel/mma8452.c
index fe62a903f0e2..2653b97e9f00 100644
--- a/drivers/iio/accel/mma8452.c
+++ b/drivers/iio/accel/mma8452.c
@@ -1717,16 +1717,18 @@ static void mma8452_remove(struct i2c_client *client)
 	iio_device_unregister(indio_dev);
 
 	pm_runtime_disable(dev);
-	pm_runtime_set_suspended(dev);
 
 	if (client->irq)
 		free_irq(client->irq, indio_dev);
 
 	iio_triggered_buffer_cleanup(indio_dev);
 	mma8452_trigger_cleanup(indio_dev);
-	mma8452_standby(iio_priv(indio_dev));
 
-	regulator_bulk_disable(ARRAY_SIZE(data->regs), data->regs);
+	if (!pm_runtime_status_suspended(dev)) {
+		mma8452_standby(iio_priv(indio_dev));
+		regulator_bulk_disable(ARRAY_SIZE(data->regs), data->regs);
+		pm_runtime_set_suspended(dev);
+	}
 }
 
 #ifdef CONFIG_PM
-- 
2.25.1

