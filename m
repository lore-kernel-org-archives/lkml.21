Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098728;
	b=PpkM5KeCaIAYD64AJ3j7fEzkVEK3DY+3+gxUVhdaT8ySeLXC7zuhmxwJFk7gggh8faWp
	 G8tVEfuRZ8LDehmV2gpjdvzAa0fgtTH2AGYfNYkz6sD3lah2QH5kfAKzbT+hlgC8AqpkN
	 Y2+/GEnpmmfcLt6xgQMmCZ09B1pBJw3jtUWX5s/RaHsuED/UaKUUipNtzZvqwDN917/Yv
	 GlD3bYAuUblghVAJOXMxK3ziPKVpja/8zein5UcuPc0q7hdHqCv10zuvb6kIdks/djSS8
	 cVPD7W4/W/zxeuvEySwrciFiIaJsar9L6R8OiJZGVUTSCOHF7NET7vw8J1blGDciJaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6xrxVqX2/Cv1+8+MciNI0LM+ChjounPFgWJ3zQw50gI=;
	b=Op5czQK3dlhcUk8p3MVC1l3QdSclurxuLBkJh8Kkxw9TIFpfn2/Y03RIxloFp5IjUQUn
	 c9fJpNQjgXmPuNSboCss1aESYRa6/mv2gaZ4+ln81sJx5jPjMR2HZ6a6V/4VPSPJZDjsf
	 Oegd+E4v/wTo759kioAr+mt36eLUuy39dUXHBL2orvEFb3sFtikK82dDVNR8ioJXaH5BK
	 jv+QovTbKscHtZSSCdHPoAPjZBDkVkHo6L3l4uJmWDqw7gWoCAJFEXz/WWRHjeOfXA2Op
	 gHMAVmqYHMJBHl+UCYxD2Vm6xbYyYxKq/qQtRLAId8ktYMRxNM8ia+THgFFbEVuRdvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uowNDKMR;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625A5606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 625A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uowNDKMR
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-89d6bd67045so5211342b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:18:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098728; x=1796703528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6xrxVqX2/Cv1+8+MciNI0LM+ChjounPFgWJ3zQw50gI=;
        b=uowNDKMRVahjZbS6viqA9xsUb60zJ8FvMIpeaFt95fZ5i6gIIZAfBykQ5i2Kg1z5s0
         oiW50PF1buLo/zCcxKahXC/Ty3okP3izya9jQ8cphnWspRExrutjTjivxrNi4we2MzOj
         32rZ1YxGydg3xlTL6sDiNa8+Sjy+Y05WHj7a6staM1OpJO5dZRhX2613e4vDS+kae/Ko
         g8G9z5kGJvTLwRD9jAYhNpQJfBaYdH3etlS1ShFju6X2djSEPXshnfVSQEFwK62nP/oE
         Bs6WNz+lb6erHB46HnAZghK7nm546HWsv8ThdkLw5q7RVW31/KrwaCd+szK4JlNyQcj2
         rxfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098728; x=1796703528;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6xrxVqX2/Cv1+8+MciNI0LM+ChjounPFgWJ3zQw50gI=;
        b=U2Gdx1QMzN53PvgvQklTZmxT74kFkS7jCNqV4YJID8aI7eKJphOQ5ecv22LNtZgXWg
         4oJhRZUa2jNqJfvQUgbJIHYpkKofAkhrS/0HQWcw43tOS7KJR56CrfKJgeb7kpZIINfR
         BmBOymVCzw3MJjzvumExB+UD/UhVgoaMLSVXQJW9sp4DZwgOwVlbBVYqsV0o4CETNUln
         2jXdMY7wC9jhmx26H377renrPNDq9RmBJJ5UgYJpq6LNa7SUelx3hpT0u59/EmPqMTxf
         O6j1zXhDyDXZjMmehaqrBW9hdjaWcmIk9e3iUyfINj2S3rAzttoFwYAMJLKFI+6+bFgq
         dwwQ==
X-Forwarded-Encrypted: i=1; AL+hErHXHWl8BdfywkN96mfBRpLcr9X8sZ/i6nsvmWzOJ1FSD6D6qEdAa6kpqn9IsJsXv35julQCstt+XfShXCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nuR6Wn6B+JDzN44ocfm7yQPXvyP/JKk3I/HF08BuqzI7E6Oro
	I+X7iEyAYARauRnVgsde+j7EgPVysfzjiVs5MPKHduPayp0ESUcsw1JbVOHJ1g==
X-Gm-Gg: AZFdTZfURcR3PTI19FFj1eBPXBFXC1wtMmi60frm+CQ0k6n7zQj16ja5kyS3P9+Crin
	qaqOxi1vHj/FPm1+fgon5a+i7r3HOXO5VcmOs1swVOhGbqk/AEbgh8jClSKgeuDNiAlxgTJr7t0
	KW21c/LUqwXfmDmTbezgSfahUXyGaGIoKhO057qXw14GNk/vLp3CTdf1g/da/zEQKkI0ROI7rlQ
	Ri6Kf/4F6EdpVa0a1Cfcs9kcFcP5cDfknJb1Q5D6C+kaVnLAMkU5lhankWFCv2IiLoJ+GYDcfZA
	MNER+MNDlL7dQMFomHbc3Iq98jImJcwqJwqk1JI/cQw6gg67XVaXVwPVbTEQ7a4aWIUKAQ9d9F+
	GRAVZX1oPU5e1QHrhFSNeEhvduX7MwbJHTO+h6ZQpUFIV+YCZ7ektRKNZvL1ylZZDcmW78RJM6E
	b4GvGysC0f+isAy5kx+5NU7/Uq+cK8MiNjOeQtlex3tEPx9Dx9fjgHWGwV4xd1FwTimM/IsEMgN
	CJGRIWLMjpuQjhgIhw40ceV78ZXyH9eQyLXh+4Sk8fUBRyCz7yF6LUUU8//iU/ih8oaHyAPD68S
	2GtEHH7HshLnaSkDCnMf3DG35xcXr2uW6bSWKrAovIMGjmaXTjl2nnRiv/gzoHC79RFe
X-Received: by 2002:a05:6a00:3d44:b0:8a0:5eff:ad5b with SMTP id d2e1a72fcca58-8c7ddfafeecmr26838068b3a.33.1796098727634;
        Mon, 30 Nov 2026 20:18:47 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5cc3:11a:1ac0:4dff:fe8b:4a69])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c86d821637sm19334317b3a.0.2026.11.30.20.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:18:47 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] Input: psxpad-spi - use devm_pm_runtime_enable()
Date: Tue,  1 Dec 2026 11:18:42 +0700
Message-Id: <20261201041842.3162217-1-congnt264@gmail.com>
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

psxpad_spi_probe() calls pm_runtime_enable(), but the driver has no
remove callback and nothing disables runtime PM on unbind. A later
probe of the same device then calls pm_runtime_enable() with the
disable depth already zero and warns about an unbalanced enable.

Use devm_pm_runtime_enable() so runtime PM is disabled on unbind, and
enable it before registering the input device so it is still enabled
when that device is closed on unbind.

Fixes: 8be193c7b1f4 ("Input: add support for PlayStation 1/2 joypads connected via SPI")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Enable runtime PM and set the driver data before input_register_device(),
  so runtime PM is still enabled when the input device is closed on
  unbind (Sashiko review of v1).

 drivers/input/joystick/psxpad-spi.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/input/joystick/psxpad-spi.c b/drivers/input/joystick/psxpad-spi.c
index a2b00e420e38..c97607dbdbfa 100644
--- a/drivers/input/joystick/psxpad-spi.c
+++ b/drivers/input/joystick/psxpad-spi.c
@@ -365,6 +365,12 @@ static int psxpad_spi_probe(struct spi_device *spi)
 	input_set_min_poll_interval(idev, 8);
 	input_set_max_poll_interval(idev, 32);
 
+	spi_set_drvdata(spi, pad);
+
+	err = devm_pm_runtime_enable(&spi->dev);
+	if (err)
+		return err;
+
 	/* register input poll device */
 	err = input_register_device(idev);
 	if (err) {
@@ -373,9 +379,6 @@ static int psxpad_spi_probe(struct spi_device *spi)
 		return err;
 	}
 
-	spi_set_drvdata(spi, pad);
-	pm_runtime_enable(&spi->dev);
-
 	return 0;
 }
 
-- 
2.25.1

