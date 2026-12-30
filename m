Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624158;
	b=0nhjL8o/WZxQjJus9tvlfL/SqxzGKdWYK7duSKWgQvDvFeMeph+oQDKSwVo/wHxkB2dF
	 CJeTQzqFEsjoMIb+K2FL6d/IIRFy9QQPJ35XC9m0hW1bXdOt41Gxp7eqk6w3GSFLItORN
	 MSzUjAsdf8aWp9YTdTpjrF31v1B5GTB16eRl/LR31LVMyg4qqO4321xBvyJLqx/5l1h7R
	 WtajCzItT73x+qDRIT8CCzqXHmWtYQi54IkvvFF/CoeQpm9wV1YujGklhA8CUIIxGpQpf
	 Xim4/OU/zx8ngNSQRb2LHidWhZpr3Pb5wdF+IPhF6cpf5XBjwHD2h5HFUlx6pgxKp6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
	b=IkWk2Pg/15oc2/uRYhFz/LNNVUysaHQ+JzAdssHqI5/018r5Yb4b2Er1L29xtUwyDIpK
	 3AW6y7aJWNZCojpE97Vcgn1tfIzr9aE42k4OemTQyBAkVCyF5IonFOa18hvLiy5LCBd/o
	 C4PKPKrogzneNj+hzoNKNuWeWGE3I/7T4R5gg/DbwYMXVBLKKrfwpudIGOmcTS4MVjJi5
	 jSa+kuJm9bU1xnHhjE8Oi9w4TaUFXa58nscQ1JzrrxYqmw+v/tqZPxdRpWQxW21Lew48m
	 ykIYVuTwOu2PGXqTPdD4mxf0G4UVVGjmjIs6yp+zPCb7P9/argIuTdPP8UaZrfzhyTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWzBtt+O;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48B3606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48B3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWzBtt+O
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so11040095eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798624157; x=1799228957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
        b=GWzBtt+OpnbU8kuum811kFFwnIm/YfsGZSycYSSk9im5HKIH3kWRaNaZqyzYLx6e3o
         AVgqv1wXe6v91IfKCqwUCGLXeOX1+YktpJYybDtu+bBJ7OdSeKrlLMXUp6wbExjUNzWJ
         WDLZrKKJjC0i7aZq7SbBjiqThZGRxpUOICN6Qrw8mr1ZdEBtU1uac5xseH6fLAYmTgZC
         MCrSPXZjse9oVxv+W5zRgApBz3N1yclTFfOuKTq/rckL+H5h3GSDdQfXmc8HL+JPbKXN
         8ccLVe6nsM/tYPoMwJcMQbXPmEb4MC4grVW40i7B/7ykVwT/FM8LMMpnVuWxR7qJC4MA
         Azpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798624157; x=1799228957;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wgBkUngTDV9e+ZoSWFTi4Jk7PIvkJJuSc87ar26EIEY=;
        b=lYW8dnC6Rgu2ZxQ1pXwbbEqgYNdmxbiioukIve3ECK/7bYHcrxkitMA2A1BaDJO8eH
         aW5oSpUQchMsdDrykMtj/ImCQM86kUZ3W9DfbjnHsCG1sDewOxT8zi4qzYM3o9F+ky/2
         Xm1pVL0DZy7ZwllhhLJ8i/7JnW6ncDrNShKGsdd7PFOupHgoO1TmXfQU0yeRhtmfkE8Y
         uUxK1nGl8e2xF7z86tTP9EXtEWiq9AxZvd+O/1p3Jw+T5xglf6NGIyS8nj926Rs80e5c
         ur5x+H/1kyHbr968ybpiC/yMURtLKEullPCAA7PceOQVCoeBp0fVmv646xThn70g7Dx2
         KA9Q==
X-Forwarded-Encrypted: i=1; AL+hErEL8xQgXMber5y+gRFDdVHKDuFFJfAfyFJu7hfUt1MzjMO40Ouj3dRsCPQKn7MUFiWpoB6ld1jK32nDkzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfHWoN8GGQoDkH/0GuX2Qtioz3z7+IQTX5rkW04/mnxYxjuTdQ
	LyiCUy6K8BR8f39la9o6w/CaEecrPowviKlrc5X+3dnwXmyYvPYyNzu8
X-Gm-Gg: AZFdTZfLWXAe+eR2NA1D7elxphI8hkGaZy9+JSrBUro/KFLmNR07SfxoVKQmIaNvDHg
	+PvuUKapbhBcYlHca9ObGEWU5m+45FhDE/MSFm6neZzojqy2s4Pf6udteysuHKKcUHhgIP/q0cN
	8eF8I1sRBO3n8aHujnoQrvpys92qWfdCpgnSZU6iSTocKO/JOIgvsEUFgrCBKv1v45jI5khIssj
	HzejxPti712SGO84oSDMaMD0dktALd/e1nf3U+66Dbyu8+awRyekQZkNPCOzqVGO4NwIHzWalwE
	bfI95orrQaGch8TmzZ6dpXkk0u8jqxJxb9nkf+jmBnQEq1g/7q6nf1nvkRee2U7Y1d+8w4s4Nvd
	Fpu3kFvE42txRBsDZhDtKBNibMnAbmt3O/h9Uvl/wxFm2zW5yC1bukF164zzR8PMCg2Ctzlqwl6
	do1elYYXAnq09NCirtP0e+Qz9+IcdzpBPTk8gNX0cNQ+UvTWarAZqO22FNb10qUR0V+5hDnkAmE
	XPM+T2K2RF4FvCaajAzeZPmPsb+/53NjWjlGn6Qd6PsaVT9argOSLV3BuziY+rTtNnZVNREnDKu
	coJNCuasWwPi1zggTWNUS1m3NFZU7macfTpk7IjdXu/nR13Tr2LyW1uTuyPAQhkERwq2aPzVlNP
	5c5PWYHAX9rSabYiNzhrAZQoHFRcOpDAt1Fy8D/7bj72A/Qu1uGov0p9A5gZF00jnEi2WS1hSbu
	0bLY54/ZwwovOqnmyRZ9Y=
X-Received: by 2002:a05:7300:dc11:b0:376:13e5:e8fe with SMTP id 5a478bee46e88-38b181e7552mr36158269eec.3.1798624156670;
        Wed, 30 Dec 2026 01:49:16 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:a5e1:a65:ffbb:b3fa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm60263673eec.27.2026.12.30.01.49.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 01:49:16 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/3] iio: imu: kmx61: take the lock before checking ev_enable_state
Date: Wed, 30 Dec 2026 06:48:55 -0300
Message-ID: <20261230094856.66025-3-grondon@gmail.com>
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

kmx61_write_event_config() compares the requested state against
data->ev_enable_state before acquiring data->lock. Each axis and direction
has its own event enable attribute, but all of them share ev_enable_state,
so two concurrent enables can both pass the check and then each take a
runtime PM reference.

Only one reference is dropped on disable, as further disables return
early, so the usage count never goes back to 0 and the device no longer
suspends.

Do the check with the lock held.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index f7e44a9..591881f 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -934,11 +934,11 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 	struct kmx61_data *data = kmx61_get_data(indio_dev);
 	int ret = 0;
 
+	guard(mutex)(&data->lock);
+
 	if (state == data->ev_enable_state)
 		return 0;
 
-	guard(mutex)(&data->lock);
-
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
 		return ret;
-- 
2.56.1

