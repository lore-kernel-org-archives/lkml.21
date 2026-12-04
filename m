Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401715;
	b=Yd9fbXXKEVxzEIhBWiQIdo32AHC4IdG35CpsgIzIMZQk6wHyAUvBF7H2f2MUHAmnlGx+
	 D1xUOPzEgQkzIzHy8J/IZyd7caGMR3utxqZRGEnLzKbudY5rMxedHLp9Xr8iP/CcliaYH
	 2xuSJgydiCIOegi+EQwydQsj/HQ3Z9QeIIOFoUjlMSfrHXsbIXLUrxqkqT1GPXEi0d//3
	 Ob9ZJavOXVW8729cVYXYLOqsISoEAve+07k6E2Eo+Pxy+cXIHH3S90Hg/dp9G2AuczPQR
	 td8bzl6lUpTpG5yG8gqqa0U8X4mmn09la88tafPVqqqE6bTnhFlEOhNPDYxQuQmkGag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Up0BjY3tuOCx7btM8Io08fYSfHpqQMxd73o//OmfIs=;
	b=5SdnWzLTXE9rZcfLHQrxOvj7U1j6Ps8AYOHtafISR6zuodKDwYMaPEuKI8jeFmcjLPxp
	 z+uWKf4IQbTcD0ojglr3mRfGTjLpIyOdrw3TNVAw2eLm6HkoUvYTEqkUf9r4spAQyRbvd
	 Zp4FnVY/rCyjuedFpU6D+BriEfhTcH+9eA/T/WYAy/C9tsqF7KdoxbQW08bIH24LMk43P
	 q6ySzn5UILP+8XoqO/gAszImB4jRTowtwCzo/itj86icU/FJYk8yCon+OSmGkTAPYNZzx
	 ukP2+QZqw+zeooeTqmbGqwNWRqlrawNmZX0suLo7YNJ/+RARencvQZFl88Az6VufAJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=refOUZ+3;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00AB606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:28:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A00AB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=refOUZ+3
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so1613421eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401714; x=1797006514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Up0BjY3tuOCx7btM8Io08fYSfHpqQMxd73o//OmfIs=;
        b=refOUZ+3ERSw54j6zhCQbiyBB7gNjB3pE/aeUyU33yFXdoVepLV0xZZxq8INSv9ENP
         uGdXK+/KteoYrvXnJjMKy7DZNPRRRN3AhSMDTfg2QaUCMgSdLtKvX4t1abpax5OeSbwt
         l8bSqZCjGc/bjWoGS/QV/eH0v/pf3dEN1EMq6K0epR+sCQq4t3kev5ALdSXxrysy/eWe
         Bocoha1ZyoJoEiJSCszVF/9QNiYYrHK6pEWek4oz6ioSVyEtLsTrqGexvkQwbL9+k/hn
         /OTBL5FLbG/CKmjdsNVzC0qWLjDPXHz1qbZXKL19jq3xUkG8I9ZHEeoRad9/msKAPbGU
         aw2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401714; x=1797006514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Up0BjY3tuOCx7btM8Io08fYSfHpqQMxd73o//OmfIs=;
        b=wHnpIJMTXDA0rU3yRF2YUrImYOTHzOYT++MfYk2nLdWLh7oKHjKvjsu0EsOvTByD3y
         oNJw2VmpXLEI8jaIokQQScM4r/lsZon7MIkHXkrZKoPaWOH/vud5Bp9G6AyVnKDxCnVf
         8R4h8ujXFQbes3qdIub4aoa60wYBKD7amLdaIITVjAy0XQILS0jvEVH4hldVSOaneDvD
         wXWZ/sFueUtdMkgwK+ThtFK0YpcGz4s7vE56cb2czmyVPS5dGQ1rLHoAivc6G/sdQHdu
         hzYkkiBbBrr308Cz7fWNFMvKbFVZnq2iYeE+K7uifK2z8BNhhZGOK1I5ByRZYZQ8fpOq
         vgvg==
X-Forwarded-Encrypted: i=1; AL+hErEi9lQ+fZPwUGGshZCLf+EQIlRYvqOdoniq84a+UC1wdGPVWFr6u4qYPPBqI97sC/Cu2deeCPdNAyh/LY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmPYgrwTJ80qVmzcyIY1tKb0+vu2Ol1YXHM+gT5O457Su2l891
	Py/KadrDKIA/kHB2uj6Hz/K28CxH0dJUr+mK4Mo3HgSPkZ4WtGQNwz18
X-Gm-Gg: AZFdTZeflKw5tCv8Ka+40XSGG5w2P4CdxA5fifUp4n7OHveTCm70LfrUU87OUSb0x3q
	Mn4dD6zTay6yNLFOrzuQ9Cvnca0FZJ2vCJICTmXCoX+1u9d17kTmRJqQR59BLizEZaJjSQr/e8p
	pqJuhixdYtKW7UA0VU4HeL4yUqmUyQzp+WRYlanNRzmNKysrQ2SWnjAXK5r8DA7/JYCjU+hpMRM
	GsaqHxCKsFQh8k0MdULm9M2VJZHEDnE2IOXIMjW6HO8j266Nsk4ck0XICvTjKkwMAIjoAJNcnXe
	SQ7hmAkzA/dpMrO+eav7U/mkzLYBXrJ8U3ps65INxO8TQ/INLE+35WFbuieFZSknvN6OqTTKnqf
	SDkZG4J21OrY9SKt8fQgsDxGIrU7uYyC8Xi797sG2gQKwq4u36PURfFVjueX8rHelVqek7YngS4
	58mvDOnGyteqTaH5K4J0g8RxZLLRIpuk8Vd+DaXezy2Z6J7vc7zbebDsVdmKmojQja0YwlPre+u
	/MgnpDxTPtpn5su2j+kZcInF3d3BQOAOSMp6Jf4670zCgBF8HqYNc1zuG9V5c49iiUhZ+KaG3Ei
	h4wE5vE2KaCbxwQInPn6lzfB8MA2Kb5uE0MDZneAXMj35er4zyMx8EMhWvtcrmGHr+qHpLM/XmT
	IkkbNzDyIuXLkIXBU3xI0E+35m6DgnlsHWgfOIDloRzCxu4ul6GKzZFl5AJr/ixCG3YMmKJVXGQ
	lVjPx0QTrecT8G5T0WeWihy5p2YcbYtrYOwtwp0+/Q2A==
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr3012914eec.13.1796401713478;
        Fri, 04 Dec 2026 08:28:33 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm9815193eec.8.2026.12.04.08.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:28:33 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Yasin Lee <yasin.lee.x@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v3 3/6] iio: proximity: hx9023s: re-enable interrupts on resume for events
Date: Fri,  4 Dec 2026 21:58:00 +0530
Message-ID: <20261204162808.923774-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162808.923774-1-kapoorarnav43@gmail.com>
References: <20261204162808.923774-1-kapoorarnav43@gmail.com>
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

The chip interrupts are enabled at probe (INTERRUPT_CFG = 0xff in the
register defaults) and stay enabled while only threshold events are in
use. hx9023s_suspend() disables them, but hx9023s_resume() re-enables
them only if the data-ready trigger is enabled. With events enabled and
no buffer running, the interrupts therefore stay off after the first
suspend/resume cycle and no proximity event is reported any more, until
a buffer is started.

Re-enable the interrupts on resume if any event is enabled as well.

Fixes: 60df548277b7 ("iio: proximity: Add driver support for TYHX's HX9023S capacitive proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/hx9023s.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/hx9023s.c b/drivers/iio/proximity/hx9023s.c
index 75873a09e5fe..ad1944bf6f6d 100644
--- a/drivers/iio/proximity/hx9023s.c
+++ b/drivers/iio/proximity/hx9023s.c
@@ -1198,7 +1198,7 @@ static int hx9023s_resume(struct device *dev)
 	struct hx9023s_data *data = iio_priv(dev_get_drvdata(dev));
 
 	guard(mutex)(&data->mutex);
-	if (data->trigger_enabled)
+	if (data->trigger_enabled || data->chan_event)
 		hx9023s_interrupt_enable(data);
 
 	return 0;
-- 
2.53.0

