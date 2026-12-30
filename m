Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608114;
	b=PdhyQF31aW9vZTQzOau3XV9yEel1vFv45VeDdTaUcVlg2ukE0yLJyHqvHs3N4MZwsfi4
	 03hKxwTojD8VxQThtH30XVqS+kgP6eYAZmnyOn39618yEh66IxUzj6EoqntcjtlcAsPBB
	 fKAb/qKujq1lOyEdxIofdApITrqlBWQxFWOUCAUYwrZGrKyj818vtlt5/ldp5okcimWpN
	 FhUIOG40/dJYqC2O3nfwp9jIdAjK1VNzPE5evHGwPfjS5QgnS2H2J5J9QEFwjHvsruX0f
	 2pZ7ywy6C+D055YTr5h7zAkaDePVIl/Gx1gsYHTgvqqz64CZEmxx3t8miEf6s6cHtiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7NKCI+EOHWLJ3/9mAmHytz2DCHOWhGT+mqBJyX3TZ4=;
	b=2EeHIs8uxlkiTyt2u366izjE/qNQC12tTi8Ddgp5e+EJ9qSwJ5+9H8yEXyEt3l3C7m1A
	 Y0+IhOzKY+5kDUkkcsY+sxORmuxkFpqlYsXFq1FLizFC0JcsAOJIcVao3Z/zTbR5uEkrH
	 gqIn7yJNENj4zWCMDBFcP4HNyi7zW7ACoEHmTTu9s93SRE3zVf92qE+i5E0WNU4LJRO3h
	 1/richYnbVhFIM9mSbHdg60QEWSJ4qGXMe3nd4+7Cc4vP6jGcbRzVtofER80FBitxSOr0
	 lxhQzeBvzzf//yQX0mYw1wxlP4VVU8OnzAC6+AiTTCFz+3Y/R3uA7qZC5Vd8IsEk++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvkbpaF8;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BAE606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BAE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvkbpaF8
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866146dc791so5332501a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608113; x=1799212913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7NKCI+EOHWLJ3/9mAmHytz2DCHOWhGT+mqBJyX3TZ4=;
        b=YvkbpaF8ZVFXXYOe1TzI5WxMFutJ41suQiU2Hoj6XP2dUlU5iFKrklxa3ZdXhROuOG
         i+NHGdtYA6TK223XKpdb7x30FDftJuyesgcFu1pU7zUsMXUa7Ts4D7txnsD+m33GbeLE
         o+ct24GVPbED6oyvvwKGyhGO7zhFb95l6Ed42A2LQTZrX0Zp/3Hq3eAztB2hI0osyH6D
         DjdqMzTLeKvoV+U1WjJOYduYOW8GO4a+hHEguRvaQfA9OAmK7qnx6bF7JXHL0SBR8TWa
         Plx79vKbq416sHWVqtKHMDIfdsaeZDdkQ/XlvWnHVvxb36xfOaPpCpAle4ONtLOb8C/P
         zjNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608113; x=1799212913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7NKCI+EOHWLJ3/9mAmHytz2DCHOWhGT+mqBJyX3TZ4=;
        b=se0hc0tbSjsPJC5hIbp3pdZjZ2gpmAVY/gK4ECgg9SEciuxuIdMu6VcEWspSIbZx+q
         uBHiieZjmrTyKrhv9af5Y6YxnFOSlxEYHpzi9vs7RvSYu2LSZfMHNvWhSBecn5f6Yto8
         VBOe3kYmu+bG2K6rajPkw0wm98GGxQ3zRUvumBjXf5DF+xm9wTptHkc2d4A+QvWBp8w9
         wUnFmK9pPfYhz39Ycms9WXfyRI815D/XBB32BEMynwBMhwMVADsRowI4WL9Aw+UktyQI
         0If/Pt6q6DoT232spnmr+OtycdNd4Xd/D4LcMVsttp9j7SkDpK6QVViQNQ4zLfNICTuJ
         3r2A==
X-Forwarded-Encrypted: i=1; AL+hErEpEJGceeYBGI6CYhoI4WRcZs0OpinuYB5HiFHZll7K6bRu6CsbD6GDRFOhIuEPFXBAB7OT4nOiFkHqIYA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnLXgYeinh45ca9O0Xy3CnA+VBrVHXfpBlmxK9LkJXcJap4rLd
	HSye9clg83tdhtYRXvXslMiNL0etvSHLt45vf9OXMAzRzJ5XtgeIH8iq
X-Gm-Gg: AZFdTZdQGxnziLDpLiMBk3hAWEvlfwPl0GKVBC3lQXwkAcv/drIXxczjSQ4QFdzMFHh
	s0PGWbhUEHa1yEd620fuPO3BR/dhyV4+s1UZeaN5ABjkiO0ukMsBkM09sYkn7koetMxoZdnQUQF
	lvj9LY2K0rGFvEwlnVwXzvsKnEAD1j8Y/Ijyb2R7FQgSXeIP2J//GOwoIEsMkNosPjRiNZgv/dh
	6XdXh+IWGJSXEKGfV82Vp9qrSUbw2g3TpfKdocorTy46RPNMFO7RTKwiuNBiBSgFiITO7dSt+eH
	y37NPUBYS/kP5pDkGHmfAX36dle8yS+u5gixWIwN8BggAk5Fs0at1QHlb4QivwPDtQIwTuy5Ohj
	FxzPMyIjNmVVwYU302ZoW4DYQ67KNpUZTrQED3jJqJrzMiXR4TOMKH3JI6mgJ95gLPyNSzs8xJQ
	iKugsWOG/1Peqm44G7wK5SHe54Fs+Ov0SXgg8TXC5XHdOGrjzKSH4Zp/Y/upb55zNnUA24FKDA1
	eK2nGFbhH0i8iMBPpc8vkI6QA2wynN2VgL04AeVTV9Z5GXluSsxA1MCRWXIostNHD2gY6m8OEEx
	ABbwThoZDsy6oiPamJUTkC7Heg4ENkqvEsWnZoDRn4gc9imMhR6EEb+TDNGNI2fjTKtxpgtz1LD
	obHikfam+G3kw6rpeSRWqyUjiEXJb48aF9LLkN8lyJFRGrKnCyEAF7sAUlWTW3/Mza2Hs1pCdeI
	AtKpk/79ru6orm
X-Received: by 2002:a05:6830:268b:b0:866:60c1:d1fd with SMTP id 46e09a7af769-8667b64447emr17846701a34.33.1798608113674;
        Tue, 29 Dec 2026 21:21:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm32576098a34.17.2026.12.29.21.21.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:21:53 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Crt Mori <cmo@melexis.com>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/2] iio: light: pa12203001: Disable runtime PM on registration failure
Date: Wed, 30 Dec 2026 05:21:41 +0000
Message-ID: <20261230052143.663096-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052143.663096-4-oss.patchbox@gmail.com>
References: <20261230052143.663096-4-oss.patchbox@gmail.com>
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

When iio_device_register() fails, probe powers the chip down but leaves
runtime PM enabled. The next probe then fails, because
pm_runtime_set_active() returns -EAGAIN while runtime PM is enabled.

Disable runtime PM and mark the device suspended first, as remove() does.

Fixes: 8ab6abfca09c ("iio: light: Add support for TXC PA12 als and proximity sensor")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/iio/light/pa12203001.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/pa12203001.c b/drivers/iio/light/pa12203001.c
index c0f4db8d95f7..657889ecb998 100644
--- a/drivers/iio/light/pa12203001.c
+++ b/drivers/iio/light/pa12203001.c
@@ -379,10 +379,13 @@ static int pa12203001_probe(struct i2c_client *client)
 
 	ret = iio_device_register(indio_dev);
 	if (ret < 0)
-		goto out_err;
+		goto out_disable_pm;
 
 	return 0;
 
+out_disable_pm:
+	pm_runtime_disable(&client->dev);
+	pm_runtime_set_suspended(&client->dev);
 out_err:
 	pa12203001_power_chip(indio_dev, PA12203001_CHIP_DISABLE);
 	return ret;
-- 
2.56.1

