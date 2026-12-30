Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624152;
	b=xNTcJjRgu3gqPWmpmiQIBiMcOLDQ/ohnUt+1LmSzLElK2WWCUTi6I4R6v7got2KMAH6N
	 DRDsmLrzYsTJD+m0QSpyH+GkPohacG2WEEmwQ9nS5NW4j/pyqaZEm0PcNQqUKE6W1XaUu
	 fZfVgjFCfx1kEWtMatgPK+Cj3nmZi8OslgO5VaB1J1K6XKNgGsbdrVw4vfF6mZOMwJoVn
	 eiWFZ5Fj7YjmJpZDYmYjmlh+HCGW+slIWoj4205UdBmtr4SgaDP7ZQK9GEG9C6CptEe4E
	 AN4dM3i6k90Jhv4TnlK58n/8u8Ebh8XJLkemnY0HA3w4k0if4gFdwbD7dxS9qPFthAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
	b=VSUJNcd9QKuhRh13SsCEIhjcrOLjrc2R/77R+111LtOxi7vj0hDGOfdGYcNB1Rkvwxfv
	 LEYFrJSoC+lbaYrzaK+OTfJP6RHfSQyesF3HgPdLOb5TSn3qZ566vOKV+24GDpUkK3eFL
	 jdmTK2Fg+ePmn9ibX7VIRWoeT9qMg40fDkGaXhpwE9lMm6gIpY1o+cl/Cs+3fCsHyCmbS
	 4Cvj5KStPWCdSzqs/qzuaDavxusOKWugFY6BM3kqRWc6Id6eWLyGAaN+WniLGyOa4bgTj
	 SuFOBbJULtTN7UWfNLWu6zZDuBZxRFte7Jn/bTYqKDv+Ksih6Sc8JPKi/UcYi4KMhDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5jneTtZ;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84025606A684
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84025606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B5jneTtZ
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38af265f23cso15508645eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624152; x=1799228952; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
        b=B5jneTtZYnxwWXEP1PudVLgGhCAxwMOjmdpvL4edgiP0IMgMFTq4gujbOOP2H5lXT1
         x0Es9v5nSKUVdSS8GF/Mp0bRs6I1OmAp/aVSfCRzRGXW2vC0FyKKqXX64E56smkYzXYR
         HVZOqR0hQDF/NGdLED5pDvMT1BGC6p7IxUpz+Afl9HNxfxVJelFuP0vvgRvqVfcB5nkL
         0MiKaKNyPVRcpRkH0ZZYscttjmedpYQumiKflP9y3M3SsyIfMXdzAw6vq4CHLm4hmQQJ
         bVvXyBrBBff9QnX9lYmYg6z2icjDt8NqYPKWLpzhivKSC9twAJREwKeVzMKZfTjkfMqJ
         KLMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624152; x=1799228952;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q83NkAXe/JRhVC198Uqzzpz74moTOt+jhkMmj58Hbx4=;
        b=ywmYhdLjM34Kr4GpXDVQ++sKFQD1fmtu6pSYHtUwxk6+oFDeGFdckXas/UQyEHxntV
         hlxkfmk/+UVmeJa57YMi2FzuYrmKwIBWa5nJ6/p3DAK2FRtcbFoj2TYprrMdFtJtqME5
         71sXXsHiOb5dlr9M6A5JH6y1T9HgWuTcxyZ2JjNzr23pOGFhaKDE3J3Y5kKi1pnYLihJ
         flzl5uvHGUyihiuW2ixmzWSJLr1sPDFTyltuOkFWoslzm1Opdt0iEMRRUyycc9KN7hmG
         dky5MYDWMPGtFcoAdGgV+6I57lUEoOWSi2+diLSaW1hAapTDpNHDTllU0b0LbDAm8LPQ
         J8NQ==
X-Forwarded-Encrypted: i=1; AL+hErHRSEDP5Z9/bsbcG59KjVzy7zryOPlrtHGM7Aj8m4ujX/2uXure3d+PD8CqgztgAiRnE0qnKQYzJDTQbok=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1X3dv3Lnwlyme/wbmRD74FaffL+/Y21Geb/OIi4xqiAw34WSU
	AsJgEI5xNI3+deRnKKJ7QR9uldr1hdTFVVsyDw4rGOHMJkMfxfeoCzbj
X-Gm-Gg: AZFdTZeT3dnYxNRf6P6F78U4Tjx9dOHMMj5PFbkAi7rP2kUhkEjdRY+wTzhvSMhgjpC
	xK90cmds4fmqaVfABUvKFtJtdeguJh1wpRjkQpBicMZjtjBzHIFT+RAnBHmSHmCcmCZgLmhF2jx
	rVx/ZLubBtuF3g7Y21/gPKp8lHC9lHYaaTbn7hRCkrmMfKd2Lsx8sl1fSv5QYLixKkX/0/yTtrz
	JiNn/lmbqjPSJtHgL2qfSJog35/iftmhsvQKLMbYaurNrP9UBXowYjA147iOqZWa0r7JLbqMUiX
	ek//OXWq358gkcebPbCZcF8yw3KlVZFwmU4A9kdnwgI+IyU2gjc22ye9OsWGV6QHOzdWGjeCav8
	80V3G+WTn32j6Qur0fsWWkhO+GCT1vYvBFQreLhep6D+IXph3bRVQfsylf1SiEbSuQmAYgsjtgc
	851ynyiIxr8zHF+WKEFSgmS2YG41V49bdQley2GJxjpNvaDuo2AEiQMUkoRVzLp58AU+HLW2sRp
	IH1v984RIq94IgLDcHXcCvWUrHcHnAQMf/kFe+c6cWI6xV+H446hmhJmRdkSkF/Lyu8b9oDFMTm
	nHCPhninUjil2NJkK/+JxgIpwKXa7iCOadrYAe8llnenqc7UjrS0v4L38OmQgdwljHWzlBQvVux
	f4aEI2b2a6tiLX99KiXvi1PTO5vehynbGgvUSh8Wy+FvRqpUoB1gBQTizGGouIw3Whi6QzIg3Qj
	VMs2TdzAiDl/aX9u7/Y5M=
X-Received: by 2002:a05:693c:a8cb:20b0:38d:24ee:596f with SMTP id 5a478bee46e88-38d24ee74bbmr17873001eec.29.1798624151493;
        Wed, 30 Dec 2026 01:49:11 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:11 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime suspend and resume
Date: Wed, 30 Dec 2026 06:48:54 -0300
Message-ID: <20261230094856.66025-2-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230094856.66025-1-grondon@gmail.com>
References: <20261230094856.66025-1-grondon@gmail.com>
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

kmx61_set_power_state() is called with data->lock held, and resumes the
device with pm_runtime_resume_and_get(). If an autosuspend has already
started by then, the runtime PM core waits for it to finish, but
kmx61_runtime_suspend() itself waits for data->lock, so neither makes
progress. Everything that needs the lock after that hangs as well.

The window is widest when reading one sensor while the other is still
powered, as kmx61_set_power_state() then writes the operating mode over
I2C before taking the runtime PM reference.

Do not wait for the lock in the runtime suspend callback. If it is taken,
return -EBUSY and update the last busy time, so that the runtime PM core
schedules another autosuspend.

Fixes: aff8609addd0 ("iio: imu: kmx61: Add PM runtime support")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index b181484..f7e44a9 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -1454,10 +1454,21 @@ static int kmx61_resume(struct device *dev)
 static int kmx61_runtime_suspend(struct device *dev)
 {
 	struct kmx61_data *data = i2c_get_clientdata(to_i2c_client(dev));
+	int ret;
 
-	guard(mutex)(&data->lock);
+	/*
+	 * The lock is held across pm_runtime_resume_and_get(), which waits for
+	 * a suspend in progress to finish, so do not wait for the lock here.
+	 */
+	if (!mutex_trylock(&data->lock)) {
+		pm_runtime_mark_last_busy(dev);
+		return -EBUSY;
+	}
+
+	ret = kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
+	mutex_unlock(&data->lock);
 
-	return kmx61_set_mode(data, KMX61_ALL_STBY, KMX61_ACC | KMX61_MAG, true);
+	return ret;
 }
 
 static int kmx61_runtime_resume(struct device *dev)
-- 
2.56.1

