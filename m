Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302057;
	b=OxGL4IqomLM8jltMhjajWhwTEB0gVjbttKthQr+AUuaHczGAX+6MGSdf5qcftCaYN6zL
	 JZ921EZ+SHbvpEIlDsgx7M3ruRqknYFuZphiz8cpvu3WrjXZrDne4JLAZFywBzFglDB9A
	 IdZUZajq0SbstqRAzZMJNfshQGOvbZPTI/o4kE9QIeGE31lVejmZDtDvRRJM/Yj2B/c0k
	 r6Z40Yd8BWvjFl6MHjuhHWM/Qmx0o+XeNFlN1Js2bh4VDrojmzGnr1SK1b8U9t706ZvXh
	 lIyzJCPQfuCselXw/mxAmsjPCz0irIplmevEvP69NrB//APynAefk0VV6jrgMyCwVsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
	b=iq+1v6/3TgLuT8mnC9rm39AHIvJkF4mukwq4351uJHXndx6WBIjs8sPX8CbHHHVOXU8b
	 Ix85Oa+X8u/1EJiGLwLPb6o9Pnii/xiK3dvh+88MYJHurGgdBpRhqkX31dYTH+uppBJ5u
	 RRROgpIHKf7NBV9w5jQGWn/qzqtAS892NkKy7ZJl5a79QVlsCtxwAqCXKXt3pJpRDlqwl
	 hj10rQze+Mvt78FpbHX7BDOHGgK96O3780jfj6H9K5ABZPrOrSpzMzQk++iDU6SIfriT7
	 QzDVDQbU6iKbN4S/ZlkZzK7uxLNh4e8D/PmXhBYZa49TFMbytJF8YF7r84qyp/21c7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylG8DQKH;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5975A606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5975A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylG8DQKH
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so114004785e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302056; x=1796906856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
        b=ylG8DQKHX+NLHy/SjyAZ8/ROREcI5gJfFC9/0du94ieb4LUAfQKqTROFoF59Lr/HxE
         wc9E5wsB94kbMuUSNtU+UoEa2NfgQvx2qdmo8og3VNRVmNRewm8XAJI9M6np/bXSeY89
         ENwbfJA+Pv6z20fE0iLqAJjvzbti2uEUxXwylepR7wP7Vfmi3TgbNWmLabw5WHa8/wLI
         EumT8DUGv+kgyKNr3odruYrazjeydSYp4rPuwohKHuPVX1gcyPykF8A1I3/JcW9opNSF
         aHPEc5LkE0+j4TbaARaL7OPTM9OeTdIwwZXNelFOReMYSm4boaKZubNMLntSIWdj4Hr3
         PujA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302056; x=1796906856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
        b=uPcdbD7tCrrjixqPfu/Zvv+w76ltZ3dJS5LjbzJi3a8Pe0B9U93BlaiGkd0MRJLMFG
         td5Ob37sT71ZdGw87QS8RbdaYpmFnkxDPg8bOR+FHGHefBuOgQUPm0tdx7qEvy8JAHjn
         YZ/0oxAnxUDyo9zG2tMnYyp7GHfGMCNQ1E6iJWDksvp97Hiwnob628hqsOwkKRjoXPb+
         AOBfVohkZZbpMl1LXagqGZs9U8/Bxgn9kfM3GnQ0UoPgOOK6sK9/Ayai8BC3BhUgYyRG
         lsa7e1l32FdSH4MhZK43Ddyl3dxbiXqcCuRMvJNBcptU0WFbNVAe5tK7EzuNRE/m88iY
         50cw==
X-Forwarded-Encrypted: i=1; AL+hErEk/eOPG/n0Xsu4SmKTYpCvAXdxk3A5L/FwN7RjsVidoKGgfHivmjZKSHDnC3KdNVdElKilpoG6k3ZF/c0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XqfS5tzCItZQC6J4zmiKHikJ/pZmtcRTnk0Y0DTmrdHzElina
	GxiCBlzO8FwMlp9lVDS5fDwzGxC1D8UrbJoySjl/owZ+Bpqd1JUv3lmG
X-Gm-Gg: AZFdTZdakXDTgirReKYoQjjtj5p6dQZeyRq4bZxKjCO/0mRnSCvffD6Kcvo+W7o3WB4
	JXe/whcG3ScbfFniJPWJMPHs6eqXxfghfV1XlGep5RCVcIUTTV1G6XCo4KnKrluljnl1MFwckZI
	RUrn1549Agtlz7BWxsURMjtmD52SKinOMhDwoMhAiphlohBRSKbUawu7AvIjLUNTVX6LgSLTaLQ
	l/QwNG2kYIIYtyknpQcbRUtPCc32M7lZ4Z3EXF9Dn04tZVrdb9jGex4iL6MK35v04M+mHorIBqm
	4KYQKdIoNJpKi4Wge+p4LW9htkGotspDxaIi2dWQhne5V4nMyNMMub1XMpOqt5wgLNFihrb6984
	rhsTz9a52pnZBOmhCLCza/0RVcnmewauscBJs1dljmlcnSvBmzZu4lXTL542399LCjJuQhk/hd3
	BY45YeuVaaOFbrR5AtO4ayOfTC/js7Cylf9ty7sRZ553HB5T1BZa6qPbJPWQ0n/hiBN4biP6pg2
	1cUraEVBq4WjPXkLg2lKT2KUeYmT3gRAE/NN6RJZtNqBaYwcNH05JdZNpx7JuRvrsBGrWrjMFG+
	HLLZcCSvUCvUBd/yKX62dyj35iHAeC0pD5Y=
X-Received: by 2002:a05:600c:a08b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bb88922ca4mr798907885e9.14.1796302055607;
        Thu, 03 Dec 2026 04:47:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 0/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 13:47:26 +0100
Message-ID: <20261203124733.2101884-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The NAU8810 needs an internal master clock of 256 * fs, which the driver
can only divide from MCLK. With 25 MHz from the AM62 AUDIO_EXT_REFCLK1,
48 kHz and 44.1 kHz both play at 48.8 kHz.

This series lets the driver take MCLK and make the system clock with
its PLL, along the lines of the nau8822 changes, with two differences.
PLL_EN stays with the PLL supply widget, so the problem fixed for
nau8822 by commit 390cdd61a947 ("ASoC: nau8822: reprogram PLL after it
has been disabled") cannot occur. And the PLL is not switched off while
it is programmed, as in commit aeca8a329502 ("ASoC: nau8822: Add
operation for internal PLL off and on"): the NAU8810 datasheet does not
ask for it.

Tested on a Verdin AM62 with simple-audio-card and mclk-fs = <256>, on
6.12.120 with the series backported, also with lockdep: playback from
8 to 48 kHz and capture at 8, 44.1 and 48 kHz run within 0.2 % of the
rate, and a board without mclk-fs keeps the old behaviour.

Mehmet Fide (7):
  ASoC: dt-bindings: nau8810: Add MCLK clock
  ASoC: nau8810: move nau8810_set_sysclk()
  ASoC: nau8810: set NAU8810_REFIMP_80K only once
  ASoC: nau8810: Lower debug print priority
  ASoC: nau8810: Do not configure the PLL if freq_out is zero
  ASoC: nau8810: Don't reconfigure PLL to the same values
  ASoC: nau8810: add MCLK support

 .../bindings/sound/nuvoton,nau8810.yaml       | 51 +++++++++++
 .../bindings/sound/trivial-codec.yaml         |  3 -
 sound/soc/codecs/nau8810.c                    | 87 +++++++++++++++----
 sound/soc/codecs/nau8810.h                    |  3 +
 4 files changed, 126 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml


base-commit: b5b604242c1cc418d202d29d73fe8ec2db833a03
-- 
2.56.0

