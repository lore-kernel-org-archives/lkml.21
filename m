Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624163;
	b=xdD1hVJ6NUUx8HIZEopwJILIP6bmjMCCMZWz94Cm5kLNWmlt8cZQt7b+8IJ5YsfefXA0
	 ydgT4gf5j1jEyRAonC9L7EXkEJUxkq243JkJchsvux81IniLEfhRsS8c40HTW00Ld9A7B
	 rDREFSHmZoew97UeAiAh2V/6M5UXw1P86t0HAOqLfsBwA+quIPnQmm428wzL3kfwOW67B
	 mBEy8IzkJ3fUyUAtUAx9EYkOCfQ5T04Dfy54EIYn+EPrQCLbxTp+yY3Qdy/6GPw25mUfj
	 GVDzmeinPiAXooZ6JiX3PgfccwzIeLcreN3MNHnkGm08LYe3RluBUOsRQi9uzcr0MzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
	b=MRdnbj0O/ubO0bjmHA/uYhPoEBinn+CG1Sop/h+cH1nAYjFzZ9gLA8AV6O94OeQkgfJi
	 0uVVPhJLex8bZD7SNqDaXf8yqcfNFydBChdrgplSWxT7GdqM3HrdhQDC6jln9+476WLrG
	 f33ChC8vNROXdOf2hZAaM++L+0MsltuaRnu9LaTuPKMTDzmZPgsTexYfx8UJecZkNBMzb
	 XosS/4MugppEH1i8AudeAbcoE497OAEsNbO0mGFPU3vorr2DCZHzWS67F+jaDu11EQ2Qk
	 a/x1j8jZrdPgCqriiH6uTQ3XkJ1Efb3c/Rvlz2wLohxjGwkRXxo7DLMqvAXPkRqFFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4Ub58yU;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FD71606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FD71606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I4Ub58yU
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso2754861eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624162; x=1799228962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
        b=I4Ub58yUN1znXUtlmFvZc+lTKqsyk3x2bwjgVptfNtXU8OBExMwsiEi31wR30/Rteq
         dmltlfiRQ5nA8/WEU0YCdrTzK3osPqQJi99xr6OLLXXb2yvOLeOlVG0WH/EDXbbY24pk
         +OV4ev+sTpAiMnUQoonZO5o78H2xqRm4RFZ2D7jycoYrVj2do6kQ6+QrwIiRYSOmw0h/
         GdK9hvt6z8HlWzw6t1duKHZeP4GRgJ4vqBHX//jBnAEVCQTW3TA4jAhPTan/T6tqCmST
         TrWrGxQztDfdMGCXKfAQq0gKei2pDkNASrqqQKrXdUKRIYZsufphcZoVQXFQO42y0UhI
         QBtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624162; x=1799228962;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rUFbvIN/csKTWJXGn8qNg540ie4VMhRkSBCUAzxBg/U=;
        b=MzEDmqsAJ9wyMIa00UhE88JBhDoYjMz2GqIFuyIvhoLls9wqJLf8AansP6YSbfs0md
         qH0lFaZYqQmWTwl+NN6GFakiTDmo9o7dSsGzDEuPAizysUeNIzvgn8ijrAE9AeGlMKaQ
         8ptlDyuVOUM7iqCFGAJp2kF5ro+yFzJG31BAMfQUPtD0I5MMsLCU8kGIb8n4t1X+82W+
         m+opN1WiCVyhqN0Lw2TcVVYwMv3PrfLYikBn+qx8KmeWa5gGAx6wyogI770TZEeFbHUU
         n/pZWgPhkwa1XgWQAV5OCY9aa7PdXgb76Yq/lKSxKg0Vz92E1ZrpiT815QnJsqFnkz3+
         HLMA==
X-Forwarded-Encrypted: i=1; AL+hErFmDBKDc7I7vl6Pamd6drHkSRhDTH5FfMJW4fehurk1WxAmQqJI4yu2YKPkRZgPD5RKUsk2dzsN87rvF+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYXA1dS7RpAfeeF1tum7JVGE1mHRp9EO781V/9jq2gWii+0uZy
	7K2IqKsYbIO/c22G41dIHFU0eHU63Zn0im01MeDxz6xSYmXoahwxMXNrPEQkbemAT9M=
X-Gm-Gg: AZFdTZfSuPso1+Za8TlS/wn4Ak9DDve+YpqNSo5N2t2oG1yRNu2TkBux7aN2NlvvBaT
	vEx/HMZYaIypo/3QY7+xTJK45i1InDai5257+Ff3Eiu6fPk3ho1tFeCXSZh9uGNC9GQdPyVrLpB
	QTkxAj5fD3QCJrsWXjsHeimQxvN4xxmBNJCrBO6vz1iDIyhULHYGAIjluFJiKIgFWI4wlL19nJV
	pWaKpn5Jz7Oz3B0KkXOVy+m9dC7dI/1kEXIz7zrnCyhhNixQN8kEynQfJBaekigwzGdw8h5KCCI
	79dy+BpcUCXZQqbDDpk8t0IbpdQFEy8ZkL2VmriNLetkZDNAXrLb34p5kooHQGjP7Ovv2q1+j6X
	hjK3rk+imfdtxlNCSKMGDvtxWsYYEfx4VjO7JHzd3qhOgvd57DofSFP9yPvCDwdWXi0vxEI3TuP
	JsAUmOvcEz7ldI1eLbTVabJN9azy27ZUVCeRa/GUy8HsZAIQcNfD7YRFoDA+NEDI3sKPoRKpLVB
	wLAICB7rEDO8se/uYtqYANTh/DGrLjeMKPuZMpU4i3mbe9trJbhtzcvm/okVf+YvikExdVk7kLf
	ZPJXkWXg2xvNpWCnByk44LKok78geUnqpk2kh3YXu5hmPwUw35lUke6GH9BMVYBPjRa/XWZtMVu
	OzQmZ0QkCp7oqiO5QlqDSA4tZPPu20Ha58mb040f7sQHy4Ojrnjr9w7Dtnbv1keyHqUb2rkHG3F
	z9s7rg7dGtol7ljr+jPhA=
X-Received: by 2002:a05:693c:87d4:10b0:38d:32e6:865e with SMTP id 5a478bee46e88-38d32e68c68mr15631481eec.24.1798624162026;
        Wed, 30 Dec 2026 01:49:22 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:21 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 3/3] iio: imu: kmx61: fix runtime PM leak when event and trigger overlap
Date: Wed, 30 Dec 2026 06:48:56 -0300
Message-ID: <20261230094856.66025-4-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths. This also clears acc_ps
while the accelerometer is still in use, as a raw read already does. That
is fine, because acc_ps only decides what to power up on a resume or when
another user comes in, and the remaining reference keeps the device from
suspending until then.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 591881f..1326397 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -941,6 +941,7 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
+		kmx61_set_power_state(data, false, KMX61_ACC);
 		return ret;
 	}
 
@@ -1013,6 +1014,7 @@ static int kmx61_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trig_on) {
 		data->motion_trig_on = false;
+		kmx61_set_power_state(data, false, KMX61_ACC);
 		return ret;
 	}
 
-- 
2.56.1

