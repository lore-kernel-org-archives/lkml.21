Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377027;
	b=xuA2x/NtfARB0AYcHdzMfbxVLID5wb7aoRFMNUpwUFkkYjfSbS6CbzrBvn8GZfT6h6mM
	 /b9jFPULuzHaZA6JDwG2FFONYOFwTNnIkvqxpLF2/EDo0cWG91YLvXrNKDameTc8fCKlS
	 5dXoZv08UBskhVZKsSCEq7X8U2kDWaIhxECgTg6XMy+Kbt3LGfvpNuvkUcujIS6K5FWVV
	 UaMgrAfQVEFY05MmY41HrYeUG3nAQzoRDlKuzI9+1DR6HxX2Ck5lQoMhVo8h0dJEHItvj
	 RmHvgZlZKAIDnP4FWaciBsFDDHLCPQtPJoKuilpzTEp2US9ydLPD7YSAAUax9W7eOLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
	b=PQ3vfbIq5BBIVR08ZlRe1YXgTcg+TxahjMjjMDGRlyPh40/ZgC8OMFcmpqYB8oI3+YMW
	 Sr4C9h4AUY6pbXl33y/6Vfvf4+crHEt4DWpf45Wp7tNpXfmnchcfBfFChIecweiKy9DIf
	 FWLfg0rO2aufSnkuwjVl7Ksazpob1fSXlmEtzHBzCVDrawnAHlqYjbxAvEKyMoCDac46c
	 Li1L1hqE2mtNnh8p0qvkRTw9ZTrY1mqdEYBrhhUqgBrz1KzSlMNNUrvY7DoV+ln6kqYTq
	 BRcqMKDCmZtFobTLViPtWT88qtomW/tn5+cB8OrtZyueRqdUwxHXIOPRbngJXI3bMAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIbaNKER;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBBAD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:23:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBBAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIbaNKER
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so11380375e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:23:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377024; x=1797981824; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
        b=kIbaNKERQFFry90DDQ0Lf41d4fXK7XXBsu2m+b4m/eXXuTKXuLSmSWfnApnzO577fF
         +9MjQl4JhnD4jGHRTcAqRK/hmZGSQzeUNiB6bXoZofZ0rq1PefmY6TGDL4ebwRoGvx8a
         BL5E7PV4C1IEyjCr7LaSL0ZBYmSo/ASBwLfss6SNPdDdpau+jHxpJdzvppOTjvKdH7y2
         TIQRhuO/zEP8F9OqDehaKea2HlxSKwgkfgk5bZ2QmQ3SBnm5UUH9SupFhaDW3iEWmEUh
         iG394ZqIxLIDsNl++mifm7RL/3KXAoPrsm+7dM0fY4jD0uLWt3ayI61SN7hgYAxwfAXd
         Udcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377024; x=1797981824;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CGiwTno9A8bLglwLcWtSpLwssp83Icw8DIyAaXb9oBo=;
        b=mt4OdguRlG3IZ7pyikp2DmB1bqb4XMw9LGW5FBhCmdevpQSWGXw34943LjpsAKq8xR
         Ai0e6QY5SdCGmlObiWQT2ylh/QQnIwqOaXMX2K5HZzO0BM4Y+oebduPmCWV62+m/mgsk
         pJVrF/xArAba9pqf2KITaeBvcp9Ugz3RNgO7j4mzl++D3YkZap6CrYs/KAH5vbEfO+aT
         CeRhO6hJA3RLXGU5frTuutF7yb09VxAcNPgITwA9AUZZFXEXHfHZGDAcJS3MkmlrmU9u
         NN3/FKfyW/oRJdbG+6Cp40h/F10aifsek8sUpEYAHW403v5LCAZh2ReLZ0WmMhBb9pae
         hMMw==
X-Forwarded-Encrypted: i=1; AL+hErHKitp98XmhrsIsm+Bk0Y5Em2z6YoHRDQ6SKYs/FQVuy10AcohTcl9ISlNJD+wL6q7LOyv4Bde0F40Awcc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL1/bGuz7SchNmcZapluxhOUNUsxpIuFEyZjTQ8l7UURrQJ4V4
	7i37IgUrOenun8G7L4m71g1XTgHFtG5l/WHelINU/egy+RQ0ZGXkTuzh
X-Gm-Gg: AZFdTZdUlc4AUN2TR/q80rmc8iwrUvNFgDnBksDT8wfCuhEocCRlUzeSG9ANsPIk8zf
	R43UavukYTBB6lb8biqI8iNYjUcPfrWaCOw9pSV7bI+0pq8U+5WKfCh58k6tGGwDb3dtwQYIqVE
	zwZJbHCyzN9Qxe3go15shuUqRaZmZzZWyNaX7TzjEowORnxVJxfSPHfNINkacgxtcWW8K2mqf8E
	qPpFZAA5zIAkxYTCNK7mWbZ4lOPBYWKKuTCtHzOWBSie56YCaD8Y3NOn2A1vh+FbKhhy24YpsVk
	MKgLoSgla/ugtS3MwIlj057vvsx3xEUmULze6p7ARCwnTNvrX9gATJPkGCiKZuMi4Pf4uJHIuYs
	6vJPnrVGbmoI7n4sG3lR3K4HOkL7suCoArQoPPBMZv4pQV05VHLWKVEsIVELQ0Zz/j7ihupmw9D
	zrd7t9vl8UvXFBxIvXz+YdHwvIn9fWA3MPZI3bWPHeNDGnaqgm3M+yVYjuLqFNB4n1A+kipPo3Y
	LW2D2XuS/m2YryGtkzmkGP6uvQzJWHB6zUhFqSINsgm1LeBqFrMfAGvU5RJ+EP60FCc2V3xuUx/
	5YXyxGPPV7+y0D1mkNjk8elqYLIexvl68AzVyeRgEtqmQxn6cXgRHQs2dI5zSmt+iR7AljYCePL
	I0S7PyXhbsZTNi+iEPdJOnAkOu0zDaCzFiQSCiCr+2wJ9hJr7+7l1yeAbVlATyPf8qnWTGTjnCn
	eLIg52RqOBT5AUfLJhhu/YSSqz
X-Received: by 2002:a05:600c:34cd:b0:4bc:450:d973 with SMTP id 5b1f17b1804b1-4bd936c6c12mr8453865e9.13.1797377024279;
        Tue, 15 Dec 2026 15:23:44 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:43 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the MateBook 16s
Date: Wed, 16 Dec 2026 00:23:36 +0100
Message-ID: <20261215232341.2420890-1-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The first patch fixes the charge thresholds that the huawei-wmi driver
reports on the Huawei MateBook 16s (CREF-XX) after the battery protection
has been turned off. The other patches add the missing EC features of this
model: the keyboard backlight, the speeds of both fans and the turbo mode.
The last one silences unknown EC events.

Everything is enabled by a DMI quirk for this model only, as I can't test
on others.

The series was tested with 7.4.0-rc5 on a MateBook 16s with an i7-12700H
and BIOS 1.25: on AC and on battery, after suspend (s2idle) and power-off,
and with unbinding and binding the driver.

Christoph Müllner (5):
  platform/x86: huawei-wmi: Fix stale charge thresholds on MateBook 16s
  platform/x86: huawei-wmi: Add keyboard backlight support for MateBook
    16s
  platform/x86: huawei-wmi: Add fan speed support for MateBook 16s
  platform/x86: huawei-wmi: Add platform profile support for MateBook
    16s
  platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s

 drivers/platform/x86/Kconfig      |   6 +-
 drivers/platform/x86/huawei-wmi.c | 372 +++++++++++++++++++++++++++++-
 2 files changed, 372 insertions(+), 6 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
-- 
2.56.1

