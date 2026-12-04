Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401367;
	b=45CrrxusUxZ2XxOfOYy07ZPjTrQZapTZCeb/GVF3M8zUkh/1MCgCdYEi1AkyXCxzztBr
	 IGSEDV4w4tf8gTeTZ6QJKHpIbhK0SWfGyrzQRp3rzSDcUPxUBJoXkRMvQy6iau0kv0CTb
	 SoZ47pqGvovbbgWnRgSqAaY3Bv2YcOtznEWf4ZmruTVWpbt9s6s2uchKSII6T+MSEflvZ
	 FE4Dg2jr+/UhCvhAT3VA2MIm23MoXf49WsWKkw8x7Or5b6Nhs0s340gCdPhq1D4lLnoBd
	 KiXZDBx/gZIze0JJh4LZ1844lqH/YoxjP4B2bYTYd9nulwsqqLtEJUYqpjTOok0Ktuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401367;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X1Hzhs8fYb1fQ1oUlgenfJRROOf7RMffeqTjveqBOaI=;
	b=CoUY08b+yvdn/GF7mTagtLJ+Ls4UqXNshqle4nKWmQJUJvvxufyCnjGGVkj+Kls56Oiy
	 NzJDN6UxkPfEsOcyzY5Ak59myscEcxlG6UK4zihgbL3tr12569MPK/9Dqd3JA/pIMAKcB
	 CidIujCRyvGH90gMk54oAH22m5c9seH4DWLEV0U/MSZ86X1Oo0G+yv1pFYTcugLeAE/FR
	 bTKBTPpoyK7/5pJT6eUSxcN/Hh6i3+42cDb9iK9WNe0lMTAcsMgk9J9+O33ZCI0K+tSK/
	 eyBWwlz43HSTFmOP9EmWOJXjvMG/6kov+rIjI1EYtdL39ZgVukingpeq70vvKgkllvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9wN9+3R;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC50606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC50606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q9wN9+3R
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso1370950eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 08:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401366; x=1797006166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1Hzhs8fYb1fQ1oUlgenfJRROOf7RMffeqTjveqBOaI=;
        b=q9wN9+3RnoRD/lFfjbjApjLGSiNZvLNgfe5QcCIt5V3YbvJJFx1AtlvHnr4AkZrluE
         914QEYz0bSAA6+bw6ay1o20Sh/OEmhlqfZ8RALIrAmUuXTuONnHDAgsZRzcJm5jUxAIA
         utuGGQn8BEZcpzDZIPMwZABIRyIHKYSmxJ5G7Scir1AkhYRiv1tfWJPJeXfnaruz3dxx
         Uqkc8dcO42OZaDqME+QkP47N0K9vYGApeEyWAt700X4ANVrh6YA1VmqMMxQdLg8NiZop
         i4d9hO9rnEhUhMhpCD3x0FjNzFF0GJeLymCMfZQ9vyyAIDrq+YhSKLY+/NnUuOVIeQx6
         tLnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401366; x=1797006166;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1Hzhs8fYb1fQ1oUlgenfJRROOf7RMffeqTjveqBOaI=;
        b=JxgpP+oa9lJFoxHSOz9L2b1+X+MBzo95ohwXHIROdCHbkj0tvMGY2JADVhgsZasiNo
         lX77oDujme16vD4F19+d5B+4+kEbSL2X0dKSoB+IwDFQuUKm1i4FC3SqmO1i3SgttL+x
         kIvPBl2wfsOCMeQjCBDKkKuC11GDErihD9imK16OABJZxsOoLTbb8ixQry4RI+fOXQQX
         vV++WIzzIxpkwUBQiRtA5cYnEPHUyFdUGjJ4nR2Q5usKWBjcY0tgXl13Dcj4/1hi3B2F
         SXRe2puASrQS1els1HrTDMnkUu/D/rft1/LixrNcAP89UFywaTDovTatlrlnfy2Z3/6c
         t/uw==
X-Forwarded-Encrypted: i=1; AL+hErHpmSSugXQjnonT6E16slxtSr8hTuwDOr7/7DjxPr4DQwRQhic/rqHwlzbn+dXeYBM6Naf3FZOtE9cuQP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT9l8l9cYjPoHMsuSsuZq4tpe1KNMmdJzjvX0NaljWg8SXZl9C
	Skx4ZouuHA739UYbs1ApBFKzsEBv251mIwudPv8O01f858Ofm0Tj7rIv
X-Gm-Gg: AZFdTZfEWcQaRI4HNJvn4/dDeAuwgQPVG4IYhWy6UDy/HzFCMRakHRTeLCWtgGriCol
	M0AwBFKWksEn44bc4g9CrOn1Yh/rdxQTjzrqyzhQ49oph0zhlQAd0AfeHeX4xPHKiL0kCjf9WfF
	aZWhI44G6rH3XtU4TFe4ttEXLMhdrHivylbGGvXmZtyoIm0XMvmVdrwnClJn6M9eu+OUVCf5XfS
	bcLj4KbkcTMD53jUxxcVOIdBb18ZKV/RDBLTEf8+GBCeXJAllYnsewbt3Xa3H7q4McMzq25rVY9
	sUpr/1ACamrbBXDBlP7Sr0CdbZWgV3tmCVOxPh9Eecmxyv9cLv0Rc3v8/t537/deMeka6Z/faX+
	yMZ8ztOoUjNdnsStl2sHzB0IGdMvcZWsPgIRxvPbJ8WUkN6To4uB2/Ys2P4l9Kqu8pz+GsV5gZb
	aV1LCigsW9r/qYPZEI5pFBaYNnclHyeqZeSbBQrp5fuHgp5/MU75tdGXt2n8vvwVdsGfzPf9pgT
	tfTXPaGCleTA83W0x7ALS/BXbNHpEAwMFGA6zKOxrz/SkIkT8Hs98fbBrPIxk15TbqMO7NKLRhy
	e5HBis26x8vRCAZ3M44kDtlUuWN39DmZd0JyDSHqWPvh4MnxoqR0EqFP9gHl44JywjMGIWdhXbF
	VqyLfu7lN4KrkqFEcNsaegXTRYv9+8s1Ym+XhvHdQzP3qcBb36K0+9i+dFfBg9ZXQUFmc2EL83P
	jFd1XhXf/3tIgyii6wHMplGjloWFEmr2pmx9Ot1uT0Sw==
X-Received: by 2002:a05:693c:8211:b0:386:b823:d6c0 with SMTP id 5a478bee46e88-38751fbefccmr2310601eec.4.1796401366114;
        Fri, 04 Dec 2026 08:22:46 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm11834807eec.11.2026.12.04.08.22.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:22:45 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v4 3/6] iio: proximity: sx9324: reject negative hysteresis values
Date: Fri,  4 Dec 2026 21:52:16 +0530
Message-ID: <20261204162221.923093-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204162221.923093-1-kapoorarnav43@gmail.com>
References: <20261204162221.923093-1-kapoorarnav43@gmail.com>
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

sx9324_write_hysteresis() copies the value into an unsigned int before
comparing it with the threshold, so a negative value becomes a large
one, passes the "val >= pthresh >> 2" check and sets the largest
hysteresis instead of being rejected. The comparison is done in
unsigned int, so this happens on both 32-bit and 64-bit architectures.

Return -EINVAL for negative values, before converting them.

Fixes: 4c18a890dff8 ("iio:proximity:sx9324: Add SX9324 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9324.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/sx9324.c b/drivers/iio/proximity/sx9324.c
index 3f2f15d237e9..ef217f055472 100644
--- a/drivers/iio/proximity/sx9324.c
+++ b/drivers/iio/proximity/sx9324.c
@@ -646,9 +646,14 @@ static int sx9324_write_thresh(struct sx_common_data *data,
 static int sx9324_write_hysteresis(struct sx_common_data *data,
 				   const struct iio_chan_spec *chan, int _val)
 {
-	unsigned int hyst, val = _val;
+	unsigned int hyst, val;
 	int ret, pthresh;
 
+	if (_val < 0)
+		return -EINVAL;
+
+	val = _val;
+
 	ret = sx9324_read_thresh(data, chan, &pthresh);
 	if (ret < 0)
 		return ret;
-- 
2.53.0

