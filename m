Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969253;
	b=A71O1j5zsuD1JkphX/6aS7nq7Ih+5dZl4e0pCaubM3c8RX1IqGyDgV82cjBDewHGshzB
	 zmUMcAqnVZafFZZu6Dh94Hxf3tg+1U+WXRifT3ZhjHHBFDDtxx/pILYhQBFj6R0GLupAb
	 vP1Z3bNVUU1PhKeoWyBGC9IEzINMpvP5jXDtdzwM9VEaj5ErHQCYT7bqQBNiMwcm95L5W
	 CPifS2z03Um9Si7XYbX8K4FXbZ4/DGvOm27AAHMcnCgsSMz4Xq5zgd4cHI1lgHRGfFlla
	 nc2RlLpJIskVZG9dhag0qLdRCnGrbjxEhNL9IHP6+cXErlKB9NlzmPqqSkEeUdUGuoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qbRrln2qOO5afeY+PIgGIyhDFe+rSIVWkwa4TP+ZnF8=;
	b=2eaIjDxMwjqf/qBFlguJMmimxFbaIauKsVcA1RKJacuGkocOqhRM9JQnpmXZCS8/DLa4
	 Y+VcVg3k0D8PMa/HTPnHxSCzOxghouDf6kKpLPcUfNlOvTKnuWDmuidhO20QpoIzpUQwA
	 bTrw8UEPtR3v191FTtqG9zKSRBLA8LgNSY5U1gzLj3Gbcd3vxO9M+Hwi3y6DJRQaBDc5N
	 fF8S+CBV3Joux6ehnqUtKniixvx/d3ieHFM+d0Zgi7tkjoXTdmnpAcpIvINOV8kIrQkm/
	 YIOGKHG9j8QrsnTPAyR1I3s6aBEII7flDc92MwYFO9lF6NWSLCKEuK/Az3ibe4qsp2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrFS74ef;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09110606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09110606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrFS74ef
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f066274caeso3315525ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969252; x=1797574052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qbRrln2qOO5afeY+PIgGIyhDFe+rSIVWkwa4TP+ZnF8=;
        b=TrFS74effJOimN3AR7hDInaspLOzZ8RH303Ia1WqyLCRNGyOg9uTIcn4RIMt75C0r6
         tuJSNLrNewVriQQ/B7Q+HkHRLTZSs5KbI0u+58VrNLQspD7EEnqkYDSvaOczEB9Dy1Sq
         RuIhchfR3/KMW0rTABB1p0U+KAt1fU91Un2zSyHkOVwEZkb2mXXazbB52e2FUQHFBQOw
         QChAm/F8rB4SVwzHuQTudD3n90yMHJKb+cJZViZbPF2raauqANXUzAw7jKFEIYSZLofO
         virnYZx6N0lJTNovILjXjbwJc2Zg9/GFz7h6I21lXMFnUfI1xWBwCiWmhFHU2WeTOzPy
         snoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969252; x=1797574052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbRrln2qOO5afeY+PIgGIyhDFe+rSIVWkwa4TP+ZnF8=;
        b=Otuii3pbnzDlfXfvPy1ijqOqS3ZnnlBcGgXUqH00sNvD5cyf44AG+Fk/vcnglolcfN
         J9XNkxnaGOQSKKakQUDF3OMJQUqzcGvB5EOREKjAmjZxlKdHesgXpIpJk9ydoajDzuCM
         xMgOGOSqHVpM1d8cnLHGBgDoyW04HtDu8rkAmqgwvD/m6zXRBkGTVENxaTvupEgTE4xa
         ozY+ux7QzI9r2pbxMB+zObjr0s2JmKUdXVv8C34TUlsllSIG8RSzvTgvupEFH0Rzy72n
         d2ZTTJfQlKBQERTic0ku3GxvZliCToesY2GaxvE35GMH7lKFaI7FOK0/cmR4esCnG3PN
         vBiQ==
X-Forwarded-Encrypted: i=1; AL+hErE2Xy+invQm60krvOryCc+GLzdcxeYeCpuVnvycSKbjkd4fohHdRFsqIM60tasb86lxWxwnTxOlnkXXC5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7BggasQEirs2e6dC3BPjoFIiYgHkwM7nCvwEEHapJ0Jr7CzMn
	xwKhLN1p/43ii/LOewwtjhUQtEgUglqSi5pFg+ED/9WBz+DcIYlcZg8f
X-Gm-Gg: AZFdTZdz4TDOH5uVpDzHiSqhpKegfRsQ1Edph3klXAkDlKSTf0FFGAnpyWGb3rd8sdK
	y0+TEh7x8msMINeHg3PFXY5r+x3vJ9DBALHSIxbFD91+gQZ3ZHBZFn9E5AvexDKfwCynVWDAKSr
	BlUi/ONiREtVQT3eMLRAlGBUy42XmlVpw8K+ZieIb7c78jiSuYQn3DzpDmh+5XOF8XxXdrwa+tp
	ocxpiztG0THJVETBhm3o2m50ubSJG4RyPRiOnhuZM7Xcs4+STzyCUxPndjm2o7LSVR1DNVrtR6c
	5WbOThS2kzqwAMQzK5P4ZHCcnXVs7M4rBWipgOTsm7T5QkgaXL69jxL/uctnet7lTXX2TP0jYwY
	CZCUdxX6vALkfFK7rEU8InFqV2PomTtW/OFfmvx6HeiGf7VZF5iupmlwI/liJAzK7cnDCH6Oe5Q
	4ofR+IJ61dVkeNgYr4h94ALfoi0iDcuhKp+A18AdKuJ/sWRtLiK+JBPpWbuysTohgFQS+xKW4zC
	nP+GR+AT6vxUeluiXWX1leWQ3YFIv0EC4Wh+8ljWEvOpBZ4s6O0BoHEnGGIzuD4xIeQ/QvsGPMn
	E4e0W0lFJafulKtKtzmIQnN4D36FMmbaYjzR7L3F67W8hhoEOS4k9Iyi4711Dkp8z3Dr93aLj0v
	0BA==
X-Received: by 2002:a17:902:7890:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f47b7e94famr11243425ad.13.1796969252232;
        Thu, 10 Dec 2026 22:07:32 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:31 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 00/11] iio: adc: ti-ads1015: modernize resource management and driver setup.
Date: Fri, 11 Dec 2026 11:37:04 +0530
Message-Id: <20261211060715.22557-1-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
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

This series modernizes the ti-ads1015 driver by updating its runtime PM
handling, error handling, resource management, and register bitfield
operations.

This series builds on top of Stepan Ionichev's devm error path fix [1] and:

- Replaces SET_RUNTIME_PM_OPS() with DEFINE_RUNTIME_DEV_PM_OPS().
- Sorts the driver headers alphabetically.
- Returns -ENODATA when match data is missing.
- Uses a local device pointer in probe.
- Converts suitable error paths to dev_err_probe().
- Drops unnecessary '< 0' error checks for functions returning 0 or an
error.
- Converts mutex initialization to devm_mutex_init().
- Transitions runtime PM setup to devm_pm_runtime_set_active_enabled().
- Removes the unnecessary ads1015_set_power_state() helper and uses
runtime PM helpers directly at the call sites.
- Inlines the redundant ads1015_set_conv_mode() helper.
- Replaces custom shift macros with FIELD_PREP()/FIELD_GET().

[1] https://lore.kernel.org/all/20260529183708.17819-1-sozdayvek@gmail.com/

---

Changes in v7:
- Incorporated review feedback from v6 into the existing patches.

Changes in v6:
https://lore.kernel.org/linux-iio/20261109165139.30803-1-architanant5@gmail.com/

Archit Anant (11):
  iio: adc: ti-ads1015: use DEFINE_RUNTIME_DEV_PM_OPS()
  iio: adc: ti-ads1015: Sort headers alphabetically
  iio: adc: ti-ads1015: use local device pointer in probe
  iio: adc: ti-ads1015: return -ENODATA when match data is missing
  iio: adc: ti-ads1015: use dev_err_probe() for error handling
  iio: adc: ti-ads1015: Remove ads1015_set_power_state()
  iio: adc: ti-ads1015: drop unneeded < 0 error checks
  iio: adc: ti-ads1015: use devm_mutex_init()
  iio: adc: ti-ads1015: use managed runtime PM setup
  iio: adc: ti-ads1015: inline ads1015_set_conv_mode()
  iio: adc: ti-ads1015: Replace custom shift macros with FIELD_PREP/GET

 drivers/iio/adc/ti-ads1015.c | 229 ++++++++++++++++-------------------
 1 file changed, 107 insertions(+), 122 deletions(-)

-- 
2.39.5

