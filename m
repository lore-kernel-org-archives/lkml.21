Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619055;
	b=DwHLqWwxXGDw7jZNUjldypabOkrfDblTuDF1oynjVBFrPmv0vCT7f3EZw/32jM0/WPeT
	 abLXpv3A3CuFAgjCof+NhMjEvFtBYxRjyUs5FEWZtM77FLSz2XhdNq2gCvrC1n47ax7mx
	 IcowOWK0OM0aCULzSQuMCVSv1lTFa6owyVubanXi/HKGFfs+sUi+1lB4FW0dioWksC0Ts
	 /ILJQlqrX15yXvSrRXzEUhjGjmluBd2KumF/h36JA7NSg6gku6WSt3jTqh+1Hy7/yfoZu
	 VacA5LkqOiJ+2CIPxOcfhSuyUSSqMaK6ForW0+5wjuvkYWomjqOyVH2iRERi0a+yNGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
	b=4hOB9Q1QsLAcwOc2QP856C/MlO4WSK45UNucjhtp/6Ldwz7DkC5jJykmxU0duR7lLg73
	 2sLFSR0gu+laEUdO96eA8qo23pMmkA2XSIiF4BFjyAs2NfZMpdLVniWmG1OI8eZvg3pua
	 SbPBLlFzBv20Qxk8aeeBuamiWAMsnwVLp4Y+iE70jEhVy8SUtyao2BGnlXBpEfake3GNf
	 Tknsk57JyWnWQfQ7vEBZpgHzIFq6UOVDcdm0A4AtABNJV8V3gV6INIAIIFTTZ8XsA3jMu
	 YcVyeOaFGPyCrXhqivPz+dOnzjM43RKTTQ87U8CehD9+peXDK+qgBiGOAFkH0L3qZwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P59Rf5yF;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B7FA606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 08:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B7FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P59Rf5yF
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f775b08c86so38503875ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619055; x=1799223855; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
        b=P59Rf5yF+moYcYM4vT2Wz9pqC5SUA/2e/61id4YUMGSFCarOxerHwHuy2c6h4bLRR2
         W+qy+UcLdLMqETBfa0/s11ajmxyTA+RTldnpzwZFhnQtILzKoZsoH6l4X1bSOkqbu25F
         jgQzkR5vylocSShJNhrLj0nrdPr0J05ryCpP3JaqWy+qF0f6nP88vOU0PDmd5oDDhJfd
         LiMHdpSfCI89XCffifV+KuvkwDr1QoqFNLSACQpOqBRsU5/nph7Va41auPQN5sH/Ls09
         yKKle0VBsIa6m0aSZoMPGZeXfhCCscQLbAIKIc+JfigmWVgUtAYpWQPYqSjBtPs18aMQ
         y5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619055; x=1799223855;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5UEcykyQx5gULqATNJzLGhjRZuSHLz8EGvzmso6ChVw=;
        b=T7lzUlUDt++gdwJZnlnTIcWAG1YY3wg/i2j/iwW6NR5HSEyvgIZDs+jDq4pbbU9RRI
         tA168UDAY1p09aOv/sP9uxSnm6SU5WtnCfz9FqD+8+1PyeJBx/ZakLtWrX/YrFX7CYnb
         XLkisaDt2FvdYP7jdsZGy4Z0MsBwoWOGYlz1hc9+M7om2XFP8uGt6r/2DPbMMYesIJ6v
         EB5IixIz5AWB9OWPVC+qXtngv4lKICmyXpp8LwVKCvooOSWhenGPgcIQPJJvAGoF8+8k
         QOQoVlQl9toWkhPtABlNP83bGJtjmteFIQIKpBity2CsNr8sv2zmc9O7yc9OBpytssVd
         tr6g==
X-Forwarded-Encrypted: i=1; AL+hErEW7WsmIEZUW2WiNNFyNtpxGqy5vPOiQ9SfI3V6N1CL3UpikESCTR4NN7CY1F4BACrhDYaYZCTmwAL2IeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy+Ykxsoz7vX9e1aBPht2TVvCrrm5K6lfLZVP0bdp5fy6xUaz3
	LmNbqEmreLl6kzcoyHVO8kpzfAr0itfUwvFnft/umGWppze5nazjx6oZ
X-Gm-Gg: AZFdTZditRV1waL1AncpTShzN9PVKQBkUYjfeOEBaVUS35TXN4q/ifX/0/mIamPqCPW
	gFaUYgfHs/MRK3kXinVQN4zfg49TUI2SvAW4qnBlfxKAhChF49N+NaW5xnWcbDkEUxtB7mTrqk0
	ciGxyzRPV0xqOiy1NGgN9Mn5CfosWNukKDR1/uAbLHkb2hXaixeHkj7po/VDL4f8BvAw3gpLXKd
	wBJ7F0hObrO+hsPxvrxwLdpunf3HPKyEwSzC+NhYJI1zG14U3XHsVqQOzdMefVzXfXizDkQICLC
	BZtCjeVTloAA1R//VoRvKyZarVFbrneeyCKkr8XKC6lLlIfIRYM17zx0a1DXEzriCHTC4jMH1gs
	SnejU+5zm6RCZXjx09uuzb9HPZHYxuNbiia0MNSpvP9+HCX7ZiCuYpz7KLwJAZjT7RcyMcPPuDk
	H0EbqOOPjU/CZPFql3+yjLHFWDDMhb3QA8AsPKxl/XeraIIIMlSHz2NSimf3nk5YCgl2+SdRr3u
	ZxwHFhM1/+4SIAIDtKEXng7rWzuX+m4SjSMoKyrOjJgBt+dNY+z22kL8lsJJzFED7erocgIvrbY
	Gz/eFNUOuUp/XTaIoC6MbKbFgYxMh0QbJzKUdhqj4Ff3uJc6N6xMQqpbtDYshKMAQhj0Ak4gwqW
	1x1EiNSVIcAgjrz/3zG9SOQ==
X-Received: by 2002:a17:902:f687:b0:2f1:95c8:a70c with SMTP id d9443c01a7336-2f77237ad7emr184088425ad.17.1798619054489;
        Wed, 30 Dec 2026 00:24:14 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 0/12] iio: bmi088/bmg160: add trigger support and configure interrupt pins
Date: Wed, 30 Dec 2026 16:23:21 +0800
Message-ID: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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
Content-Transfer-Encoding: 8bit

This series adds triggered buffer support to the BMI088 accelerometer and
extends both the BMI088 accelerometer and BMG160 gyroscope drivers to
support either interrupt pin, configurable active-high/active-low
polarity, and open-drain output.

For BMI088, patches 1-2 update the DT binding for edge-triggered
interrupts and document drive-open-drain.  Patches 3-6 clean up runtime PM
on probe failure, add data-ready trigger and triggered buffer support, and
handle INT1/INT2 selection, trigger polarity and open-drain configuration.

For BMG160, patches 7-9 update the DT binding for falling-edge interrupts,
interrupt-names and drive-open-drain.  Patches 10-12 factor out trigger
setup, add INT1/INT2 selection, and parse trigger polarity and open-drain
configuration.

The drivers keep the existing behavior when interrupt-names is absent
(INT1).  Both drivers were compile-tested for arm64 with W=1, the series
passes checkpatch --strict, and dt_binding_check passes for both bindings.

Jun Yan (12):
  dt-bindings: iio: accel: bosch,bmi088: fix interrupt trigger type
  dt-bindings: iio: accel: bosch,bmi088: document drive-open-drain
  iio: accel: bmi088: clean up runtime PM on probe failure
  iio: accel: bmi088: add data-ready trigger support
  iio: accel: bmi088: support INT1/INT2 interrupt pins
  iio: accel: bmi088: support interrupt trigger type and open-drain
  dt-bindings: iio: gyroscope: bosch,bmg160: allow falling-edge
    interrupts
  dt-bindings: iio: gyroscope: bosch,bmg160: document interrupt-names
  dt-bindings: iio: gyroscope: bosch,bmg160: document drive-open-drain
  iio: gyro: bmg160: move trigger setup into a helper
  iio: gyro: bmg160: add INT1/INT2 interrupt pin support
  iio: gyro: bmg160: support interrupt trigger type and open-drain

 .../bindings/iio/accel/bosch,bmi088.yaml      |  13 +-
 .../bindings/iio/gyroscope/bosch,bmg160.yaml  |  20 +-
 drivers/iio/accel/bmi088-accel-core.c         | 267 +++++++++++++++++-
 drivers/iio/gyro/bmg160_core.c                | 234 +++++++++++----
 4 files changed, 466 insertions(+), 68 deletions(-)

-- 
2.56.1

