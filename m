Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712355;
	b=ztglEaDujDQR1I8JJrCiJ1ebXAkYI4hRZRtAZGRWwWz+s20w+gKneK3jjq7EacsRv/bS
	 okdM3Z+brop9wkayqnEbJ/e2hKXUqqZL3i70SUedfbUS9NffoyNX/TJpVSwqthWbDrhhy
	 fTriaaPkVqlysmFL4LxYnuz58EXtHJ4h63brFq8VWRIbmQJ8cJHee3bL3vV2hH3F3XcSp
	 F1AjtmQ6NaLJRi5bNqQvbtYHri+ID1+Q3mzAD3wXjKIjm5wluac36U7E5zmDYha3fKvF3
	 q4Clq6/65QeAOehdzPWYaMgvCDyYRCYuvI2zCKGPsyCm81KKlsrff5S4VyCVN2+pOWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712355;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
	b=hCU3vaIcO4rpxBVp/VPZkFLaGyccQ2+E2FrR59twc7AjveyjZZ6H2ROxp/Ie+4jZ5F3s
	 FDUKTz8hmi1pGEKIud5cO3NU8Jmw1/GSpBudSA1lQV6YDgUYR25G6KarI6LVAXSKDsSIE
	 e8uPubDi9iFGIeDGy4nHZuvW5pm60fKwdDRp+iak2v+kdkmc9EQqSk8a0hf5vePy9Ho6b
	 /XySASnO5ofyqbxFce5miFmSFbf+YhTKAprisj7/WO5eSCO+nv40Q6BkcZYtw0/P/6yUF
	 uYXM/Eun7vav3pDpXZISEQEHGUJ17cylEAPi1kWCExVA/G6bnO00G961MVqglvrbqCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTNqBWh1;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F26D3606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F26D3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTNqBWh1
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so26102355e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797712353; x=1798317153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=MTNqBWh1MLQGnN6iZFoWYKmcFuhoKgCPYVMidxid6TQuzleqJKEwQtLdXL2ClVL6bD
         rAGbwnPBmMFDE15vVKMfrk0toyXsoModLnYR5RwsOlCkeAZgI0UtPgcF3gbkcr77AxB/
         bvbr73UrZiNgwawZMKj1cCwyj1Szd8wanCyPQ+el5u0ZEPTFdCe1LfGfLt7S0l8d6YB0
         fvZelPsDcnJ/PJg+omgpunQyvyKltUdf6OPhUhCOJp9mxVcy1Lu67kTI9AhiUbHYL2eQ
         9u9UWeZEKJ+1VKC2gqy5XNrgwe8DBsupSbixES/qzWrYCN7HjRFcsWdATvzc/9ZW9Coo
         ewbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797712353; x=1798317153;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x8HTr+OLqisDVUCuLZF9u3eeY2h0ebhR6i5eS2huO2Q=;
        b=bjRX1kJzLORfwE3OwclLDW/jRKAvtGWbiuJ0H2NLyFt/csksQEDjenr/wC1P8b0Kex
         EW5/4VOVJL5q1cb7bjv9N7ztnCwwmEBUPlExeZLtjjA4UpDWtJGOAibhHGeyC8r8g9Mo
         KIsSFuHabKoHYUOsdr1VNRPFfNMtIcZeO7fIa4PdogafscEWZBsvs3IVU+ra0rXKApr0
         /kkvdXt8uBudYHbRP49t4RDVXdUS1/m6lTnpmapHLvAnwCw1eIThoKwr/RqkYuBDEcv6
         4YkgJoBJrXJ9SRC9LWb3nWHeax7X7Om4oxhiZLwHxMI8y4kPunTK83J8mRjNO3TfE+T8
         J59w==
X-Forwarded-Encrypted: i=1; AL+hErH0HamwUbMgk1StUQFPEVXMZC7ikwgk6b0/AqY/oc5VuYIWgT6Q93lyqV7MCpdpiwmW/TVwFHTmF3SwSYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG09PerLxZ7km39KY8Xms+3AFxjibD6firGD5SW0YFtTNXDhCsE
	+qDgPA8izdwhRpBldbC3/ZYbV88T6Y/z5o0yg990DNgGNGGy+dWE97FM
X-Gm-Gg: AZFdTZdRkvAO5TzG0Oj/EwzZvbmWCRdlDyPS1FTlqGzchQUfS+kgOrEuxa7pZnrn0jI
	o6CCJ72LE6CY8h5jmeGwKZijBYXeLQpNVEDsM5xbjUycZDwJWeaOlBZXDB3jCZo40PbnbCWgRi4
	51Q+oCQvUT+fDMLzudgb39mVLULioOifiVMWf/W9/IaCI4V0cMrE7q3+9fT7KhhqjKuC+D0hUiW
	xLbIkPBGzLMB13u8jMKjS9Kknag9Oia5xyjS2xUCA5dYF9ALrEgPcEu92s3WEWZcecy/r+WY2rx
	dSzGCw03TbYV+8s6OfTkQ5Z9yK+BG6n+vWosWhlJudGNmeZY5jJ3X4A5MaIBKz9xKWU8377Q8j8
	PWz2irgP1TX9Zr+08bJKIya+cYbxgbzQirOfyAefpCLfHkNDmGHsXQgcpFg0nXoN6LIgq0MBmPO
	oXLloTYAY0DmjnB9Y8NIt4k55POknJpSyk5jDuOM4NCMpNOlHiRoRYAAB8D/jjTKlWfa9UiXDng
	lDDpHNytiMd0t6d3jkBs6vBrTuNus7km/iHvS9IDJA7ajgQLAIYrXvj4xNjoi+4Rk5K80gnMyYZ
	VorGAzjjgNv1zDGjZ06VP2VFLnAXhARjkFV2bc60KAmeLhTP/3YJNBWJyNKxkxUtqzuY7EGHcL6
	+gHO5aZ9CKC9OsieZ95eMACixkEridw/93H6FFDT5chQ=
X-Received: by 2002:a05:600c:a085:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bdb256837fmr46497355e9.22.1797712353074;
        Sat, 19 Dec 2026 12:32:33 -0800 (PST)
Received: from localhost.localdomain (253.81.4.85.dynamic.cust.swisscom.net. [85.4.81.253])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a8f0sm59082095e9.12.2026.12.19.12.32.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:32:32 -0800 (PST)
From: Alexander Sverdlin <alexander.sverdlin@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Alexander Sverdlin <alexander.sverdlin@gmail.com>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Subject: [PATCH 0/6] Add Allwinner A100/A133 audio codec support
Date: Sat, 19 Dec 2026 21:32:03 +0100
Message-ID: <20261219203215.343285-1-alexander.sverdlin@gmail.com>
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

This series adds support for the audio codec embedded in the Allwinner A100
and A133 SoCs and enables it on the Baijie HelperBoard A133.

The codec contains its own playback and capture FIFOs, so the driver
registers a single component with two DAIs, the FIFO interface and the
analog codec, which a simple-audio-card links together. It supports
playback at 8 kHz to 192 kHz and capture at 8 kHz to 48 kHz, the headphone
output, the line output, both microphone inputs, runtime PM and the DAC/ADC
high-pass filters. Jack detection and the DRC block are not supported yet.

The line output can be wired single-ended or as a differential pair. In
single-ended mode the line out volume and mute controls only act on
LINEOUTLP, while LINEOUTLN keeps carrying the unattenuated, inverted
signal, which matters for boards using both pins. The HelperBoard A133 sums
both pins at its speaker amplifier input, so its speaker volume has to be
set with the DAC volume.

Patches 1 and 3 are for the ASoC tree. Patch 2 is for the sunxi clk tree
and is independent of the other patches. Patches 4-6 are for the sunxi tree
and depend on the binding in patch 1.

Tested on the Baijie HelperBoard A133: playback through the headphones and
the speaker, and capture from both onboard and headset microphones.

Alexander Sverdlin (6):
  ASoC: dt-bindings: Add Allwinner A100 audio codec
  clk: sunxi-ng: a100: Allow audio codec clocks to set parent rate
  ASoC: sunxi: Add Allwinner A100 audio codec driver
  arm64: dts: allwinner: a100: Add audio codec node
  arm64: dts: allwinner: a133: helperboard: Enable audio
  arm64: defconfig: Enable Allwinner A100 audio codec as module

 .../sound/allwinner,sun50i-a100-codec.yaml    | 125 +++
 .../arm64/boot/dts/allwinner/sun50i-a100.dtsi |  29 +
 .../sun50i-a133-helperboard-core.dtsi         |   5 +
 .../dts/allwinner/sun50i-a133-helperboard.dts |  31 +
 arch/arm64/configs/defconfig                  |   1 +
 drivers/clk/sunxi-ng/ccu-sun50i-a100.c        |   4 +-
 sound/soc/sunxi/Kconfig                       |  12 +
 sound/soc/sunxi/Makefile                      |   1 +
 sound/soc/sunxi/sun50i-a100-codec.c           | 816 ++++++++++++++++++
 9 files changed, 1022 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/allwinner,sun50i-a100-codec.yaml
 create mode 100644 sound/soc/sunxi/sun50i-a100-codec.c


base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
-- 
2.56.1

