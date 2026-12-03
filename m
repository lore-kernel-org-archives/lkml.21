Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291173;
	b=2kyT4xZK42HAw2TLO7Hw/zZZcMp/PMrZ0ddPxYqG/CXls1l9EKHRhd0Pk2bhC4Hu5Ap+
	 l9yU+MnR4K512v5weffFEP4X90FFGLsi0kVBwGFHH6kIl8bVtkJNKdxu5pfbtVhXKxdqN
	 jMih4WnzkLF0dajMaH03UjHpI7kZ2/vS8Fm4E74jmv5V42EViUNTp5XZoe8+3a5RcSRDX
	 RgswZqV08ck1laIrLTOzQIVwW3OZIO53xTxPXPIxN4Hhvjm9JJXyNo+GNXP2WvMSkVSl/
	 QgeDDQUaCTmJE2WeI6m+taXpWBP5t9aMTdnyph8KvVfMIQTkHef+I25tmfYAmquzPWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F6AMuzbA9U+DFvpowY8CI4uh1ew18Z+9qYuXX0ycpZc=;
	b=sW2dvyMHDkUqLQd7WoJ26Pp0D47tDnJjedVgrG0W64yk5eLXgt8NImopBI+rk+kvX2h4
	 6MjWDhzdaxsutuFg40rb6HXu3vOxR8U27B/YO2CWnYPjFvso99/3xXfS4eCiV9btNALf3
	 U0YpZaUC5Y3BkJ8d9RtlBX7LRWZ2JYzAz962//ythQCv/kkLlgQNYzKhqKsr1FmBggznk
	 w5XI+2dpTNGN3JqqfYvYHlsLNebdwMKxH9A2t1HwJOaFSbIDSWi3AFanh58F6obzEa4gT
	 GMwI1udfzF8XCY3p+XUgYTzhdt+yUk/NbZZk8tJ8aTuV3ibWl2rMqRL1Tw8wD+mVarA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6u7Y3Hc;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B33A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B33A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6u7Y3Hc
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb75699c7cso5477484a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:46:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796291172; x=1796895972; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F6AMuzbA9U+DFvpowY8CI4uh1ew18Z+9qYuXX0ycpZc=;
        b=X6u7Y3HcBX4Rn6AdJeK2m6WkjK9U/Iush2xEFhMhriKBuQsI5Sx4I66SMgTmvokBCg
         ADvl2WxXQGBbdgG5gwOkYClLUxre8Ggf6QGPB7XvXGRcye9chjP5UHCgBHpRZ20cq36r
         WhjT5zakzQyNYXzKll92obB4xdykQsyINBENUKGn/ZUCI7CSHW59VfUX8nTxQ3dufX8c
         gZzEb/ib5465lOLe5CG7Xz+gSAEJYxCc6y0hiSdkz6FJsj5n3PeUG6anjRDDv8BM8rxb
         QrPlNwV8h6hkuMmwGlRS0jI53PyhPWsJNaaAG5G556Jxa7t+sGdtdG++qeseGSvzlOXU
         Ot+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796291172; x=1796895972;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6AMuzbA9U+DFvpowY8CI4uh1ew18Z+9qYuXX0ycpZc=;
        b=Uddf5GZHJ+tdmADqcrBRxNg9zeLvL9uWck7+y6fypl6SHB39EbOTF4pEi14HJhCb1Y
         kgux4ad2EYNpS/vPgN1Mt+/OUSNq5Lg2sCBKUoor4za4DGnxuXiVXf/fEgLM9rjau17Q
         OpK/8CtyJa4ybfcByjpwlM6sYC24nGXl9oTgx6fyomDPAvO7LYTYdqf2tzsiIEYzydnZ
         SlJSPfXs5pesb3wnsH1IHv8a3seaNLxmcZ5slVKTaFtaIcC29yw2YIhSTcMWMQNKop5r
         YiYkq1e3sIaMpSTtJetfbgsmEc2Cu6QSMIhiKGR1Da+VgN6r6TR3QXrGNJ7ePbl2RvdC
         cFLg==
X-Forwarded-Encrypted: i=1; AL+hErH3PgeJClBw8QJ59xI7qczG58mprlVxiJZrcvMZmig5IfWlFXQIogcQlWncrECMi8q+xTvOrj807z8bz/s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6rVBtTVkhPeQiS2SUUMGcP3PLbct5evCL3jCjTdXWUuJjG/Lf
	lgXQjWtjY1K/YVv+paYhrTzF4RDnEpYtrOPTPLNAzr9vM2ST5RLpoh/b
X-Gm-Gg: AZFdTZfBFvT/819rOxEtT3sm81BjQFpx+cAV9EYXEAe/wA+S23/XwADw6ZRY/tmF6uz
	3tVZgzib32rlLLQsPNMS8UGe+PBhrIXnuCGqTx4TFIBLB8xd0VKmEPY1Bb/AtiIuDJUJq/LZxd9
	zU08HAKdA15/Ta168VP9Mjc3P9PBEaetzDnthsVuZtoVFrL/DmZP5v8KP4EFvP46V+geIdHbqI6
	PT8qlFW12NINylIATBDQEIKkMz4VTxk96sYYjoWauotnHYvisBP/XmLDRqqoHy5U939TQ+Y3MN0
	eYhryOMQWiv0totbVsqOB4SjxPgl0r85T15bB0IFoUYX71gcJxBKcMp/3VqbXWSl/rvaX1Ak/bR
	5RxLtFhBbuMfoWb+6akvi7SGqXpsK9TtFY2iMyYDV8NyMspvYKKYboZocQW+xlJL1swMRRiMrJo
	BxU6XBsBKg4thK8poUFd/4vJkMZaZ8SeI7A76xfUTrQfXZDqK5r9wNPJmXFVZV0MK6FnTFHkR10
	GuwtXqudJoiWEAUE56FBH1JSphW4te7QlBI6Q+Wp0oc9cQabAP4MvEX2Cio0iODze1W0SZqK4ec
	xyK3SBwMLilvVibKWSqH/Txu7rCGB3ePZ0elijvq+qFLwR3L5nzDdMDtP6yQy5yGhhn6N//p1JJ
	BvzMN+7cRvJxw5vScv0VaZdx9dnn+RR4oUDHE1NGiygWy
X-Received: by 2002:a17:90b:1d4d:b0:3b4:ca86:8bc4 with SMTP id 98e67ed59e1d1-3b4ca868c1emr32952587a91.46.1796291172300;
        Thu, 03 Dec 2026 01:46:12 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14875158a12.20.2026.12.03.01.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:46:11 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Syed Saba Kareem <syed.sabakareem@amd.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	wangdicheng <wangdicheng@kylinos.cn>,
	Chris Bainbridge <chris.bainbridge@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH 0/5] ASoC: amd: Use devm_pm_runtime_enable()
Date: Thu,  3 Dec 2026 16:45:53 +0700
Message-ID: <20261203094558.26423-1-phucduc.bui@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: bui duc phuc <phucduc.bui@gmail.com>

Hi all,

This series converts AMD DMA drivers to use devm_pm_runtime_enable()
instead of pm_runtime_enable(), allowing the explicit remove callbacks
to be removed.

Compile-tested only.

Best regards,
Phuc

bui duc phuc (5):
  ASoC: amd: ps: Use devm_pm_runtime_enable()
  ASoC: amd: raven: Use devm_pm_runtime_enable()
  ASoC: amd: renoir: Use devm_pm_runtime_enable()
  ASoC: amd: vangogh: Use devm_pm_runtime_enable()
  ASoC: amd: yc: Use devm_pm_runtime_enable()

 sound/soc/amd/ps/ps-pdm-dma.c         | 8 +-------
 sound/soc/amd/ps/ps-sdw-dma.c         | 8 +-------
 sound/soc/amd/raven/acp3x-pcm-dma.c   | 8 +-------
 sound/soc/amd/renoir/acp3x-pdm-dma.c  | 8 +-------
 sound/soc/amd/vangogh/acp5x-pcm-dma.c | 8 +-------
 sound/soc/amd/yc/acp6x-pdm-dma.c      | 8 +-------
 6 files changed, 6 insertions(+), 42 deletions(-)

-- 
2.43.0

