Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287912;
	b=hrRPSUQDIzEJontuxii0fw8NZNvZDc8ik398U/dT+wsHo4CKgvF4pmkJdyrHHT77mxFC
	 L0xRT6b4WEpxNNRO3iWruhIMKe+u/FsOoRAI6ZTiOoXSgYIIYaKpNqR610ysNK0tnZtVp
	 hjUWP7aSDWfvYQqlUSbTHDdnYLGQkTD4qOJ7NNUpjdPPTm/vbFAcBh8u5tPY9ghyArymf
	 5H/0vWWGsBoKHb8AgoL0y+6fZgbsOMLNcExdOAuaAlmYrc5O8l9GTCBfE9zki3ULrnl4y
	 3RSWFBNKC1s7r1yHIAWCGE7RP9JSjGRdlEibEo3qp/tyMFPAS6oa7lxVDtJeaYNLtOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
	b=TfgeAtOM1aEk8MnPjwKotDfrksdhh6zfoorQ35VLkNUsylXQi5m6+MX9a/xlyyB+uiso
	 cqnEazf5RDFYtjiwp8UfqbWcQAB+6/uypEPSgG7+xn3qpFPet5elwdFjrZRDYhlclHBhj
	 QNYyVGb3WhEGwWaZsFdWfylMTl/bamIk2R1rlUWlrjWdVTgwKHjCE7av1Q0g2tzmx3AwF
	 qcgjams4wNguAb3TnygD25jPytYatTAs/xygXSXJT16cnFvuc7Gaxkc7R9hHtN5TsmE5d
	 db6EwTV97uJ0nR/rneliH3f+thT9MKy5JVLBzkb+i8asmm4k4djIAmZ00z+JkVjnW4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QG+xSOpA;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B2A0606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B2A0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QG+xSOpA
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so129582055e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796287910; x=1796892710; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
        b=QG+xSOpA96zTFL0T1oCJxkq3sqH29I6qbyykevuLNfI+gxpojtE+cMdMlG6tHTYHaZ
         LwE6dB1wu5YvicSZ03eN7za4ZBe/nYqj3vpw4ncLK3+M69Crx9p1P741FjflvQaRGtTu
         IJ6SHNd71gomiOt1hI23atCOOEi4TCleTKPBE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287910; x=1796892710;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eH9fEIIWFfSNtv3D41dIGLGngG/JNJPelZO5HeTwr10=;
        b=VRpCjw4KV/R/BnzMZh1uqFATVA5QFCF61JGW05MgqfVBL9MrL7n3jBGVzBYjx8vSQi
         2dreAAY6+9CXibhDNnklXmnicq1WKF3WSI730QWuvGVgYWD3Cc+IR+ryTM7g0h4rXZ61
         kFDNfDowNBOX3i4Mn+d/bLnsz+laO624Ks94fRyYIvM8RrILXuFSOGYAANzEBPkKuMtm
         jFRFMOBI89Ag8SOYPPMRIXDwrBdWfcq42MXAhdg+hAQdlV5xSmvvQnAISdibenxFOY6B
         7vWg46iOWSRJcSFTbmf0T7+Si5ojAsOX2ExmSL3D68QKKSUgQ4ZXdT4zTnLQZfsn7dqJ
         XiaA==
X-Forwarded-Encrypted: i=1; AL+hErEVEAu5YwUZBEx5JGzYyztcTi51o4hJ2WsS49i6z/syFiuHPdA/hSnILMtJ18NK5Bp7gHivr/BidE6UYjs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PPRfUPzKzOATVxgeeE2CPI1kRL+KywgCZBcbDO+xl6rBVKtCC
	UJkcOHpqqS/dz/IJhRUTbO5U+iA3BrqrPt6ZRiq5bhLe65QY4Xw6hDwHVOD8BvLEfek=
X-Gm-Gg: AZFdTZf3svJiSt8BeTsTW+WWy3fVrEd1l0muM9yfDOZ+tgD3JqOG+j52AJxKGe6d3Pv
	GXUI+1Ot0WJNCJxtJ+CAnWlKbAbgwjKGN55LEB7+GR8f6CXQ3BW1lcgNQQn7l6vO2nQKB2SBi7f
	NIKGfoLU9a69VT8glsSszHZUyfEauH6Gl190KgV9S2aXSlafaQU3pdmk6SK9Dnc+AVhv+NkcpcC
	KD6car9CsRzO2dUo05TJVi0r3GItvbo6qfzwVs7MuvtkIAtkNC77M63YD89PwE1iXW6N1VKFo/1
	sTcNg2lRbtGmmQx5TpO2irA/dNO5gfy/S6B0zJFshPG5XMGjyE8qn624Zx5OqEdKowMdhGxDefS
	9OvOVAvLsPgw5JaIpqACpfLHjvvaSNRf98MwWa5X4GuZsl/H7Xuv6MnN4gKWXhZ6SanLGBdkoGX
	rVZEy224m2wKqcdsx6/yOyHAJNEeaYBt/6Z5937UJsXAohH9VwLHCqHdWm/p3HFiP7eA537ihaE
	OwzODDbpOSqaxTPmauGOBB2YMTUg65k5x1xGoxRad4btJ54Xxt7VZ4U5y6UH0WGEDbDtFwZ0E8N
	qFWRBijl1Fcs7J+UG3xMNJo3c9TIhWrDkgzJ2BF0EzNbUNY7dY3WYYYb6BKgBGUHdLT8yCEB/nv
	AWFCuVSrBMA==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:aa4f:c027 with SMTP id 5b1f17b1804b1-4bbca9a47f9mr203333315e9.0.1796287910462;
        Thu, 03 Dec 2026 00:51:50 -0800 (PST)
Received: from localhost (dynamic-2a00-1028-8382-0206-0000-0000-0000-0a68.ipv6.o2.cz. [2a00:1028:8382:206::a68])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm62650705e9.2.2026.12.03.00.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:51:49 -0800 (PST)
From: =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
Subject: [PATCH v3 0/5] ASoC: pcm179x: Add support for pcm1795 and pcm1796
Date: Thu, 03 Dec 2026 09:51:27 +0100
Message-Id: <20261203-work-v3-0-e8a96f1c44e8@amarulasolutions.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOwQ7CIBAFf6XhLGaB0lpP/ofxAAgWtcVAi5qm/
 y5UD8bE40tmZndCQXurA9oWE/I62mBdnwZbFUi1oj9pbI9pIwq0IgAU352/4Bq4oSAroJsSJfT
 mtbGPJbM/vHcY5VmrIbuZaG0YnH8udyLJ3E8yEgzYgOZMqpoxYnaiE368iuCu45C+CmvlOpTrk
 X75pPr4NPkNK0E2nHMj5R9/nucXVw5LCPUAAAA=
X-Change-ID: 20261002-work-705f20b60284
To: Peter Rosin <peda@lysator.liu.se>, 
 =?utf-8?q?Martin_Povi=C5=A1er?= <povik+lin@cutebit.org>, 
 Lars-Peter Clausen <lars@metafoo.de>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Shenghao Ding <shenghao-ding@ti.com>, 
 Kevin Lu <kevin-lu@ti.com>, Baojun Xu <baojun.xu@ti.com>, 
 Sen Wang <sen@ti.com>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev, linux-sound@vger.kernel.org, 
 patches@opensource.cirrus.com, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-amarula@amarulasolutions.com, 
 Michael Trimarchi <michael@amarulasolutions.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 =?utf-8?q?Roman_Smr=C5=BE?= <roman@amarulasolutions.com>
X-Mailer: b4 0.16.0

This adds support for the PCM1795 and the PCM1796 to the pcm179x driver.

The PCM1795 is register compatible with the PCM1792A, but it encodes two
of the register 18 FMT[2:0] values differently, so the format encoding is
described with a per-codec table instead of the width switches. Only the
PCM1795 has real 32-bit formats; on the PCM1792A and the PCM1796 a 32-bit
container keeps the 24-bit code, as it always has. Left-justified, which
the driver accepted but never programmed, is added on the way.

This series is based on a work done in 2016 by my collegue:
https://lore.kernel.org/all/20160311232856.GC27257@panicking/

---
Changes in v3:
- Fixed entries in pcm179x_spi_ids.
- Use the same FORMATS list for all variants.
- Removed no longer needed startup callback previously used to apply the constraint.
- Removed no longer used format field from pcm179x_model struct.
- Added missing left justified 32-bit format for pcm1795.
- Link to v2: https://patch.msgid.link/20261016-work-v2-0-9340b9555fbb@amarulasolutions.com

Changes in v2:
- Added missing entry to spi_ids.
- Added SND_SOC_POSSIBLE_DAIFMT_LEFT_J as supported format.
- Updated description of devicetree bindings commit.
- Link to v1: https://patch.msgid.link/20261002-work-v1-0-f0e53bc7331f@amarulasolutions.com

To: Peter Rosin <peda@lysator.liu.se>
To: Martin Povišer <povik+lin@cutebit.org>
To: Lars-Peter Clausen <lars@metafoo.de>
To: Nuno Sá <nuno.sa@analog.com>
To: Liam Girdwood <lgirdwood@gmail.com>
To: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Shenghao Ding <shenghao-ding@ti.com>
To: Kevin Lu <kevin-lu@ti.com>
To: Baojun Xu <baojun.xu@ti.com>
To: Sen Wang <sen@ti.com>
To: Jaroslav Kysela <perex@perex.cz>
To: Takashi Iwai <tiwai@suse.com>
Cc: asahi@lists.linux.dev
Cc: linux-sound@vger.kernel.org
Cc: patches@opensource.cirrus.com
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Michael Trimarchi (1):
      ASoC: dt-bindings: Add ti,pcm1795 and ti,pcm1796

Roman Smrž (4):
      ASoC: pcm179x: Refactor regmap value lookup
      ASoC: pcm179x: Add left-justified formats for pcm1792a
      ASoC: pcm179x: Add compatible string for pcm1796 and spi_ids entry
      ASoC: pcm179x: Add support for pcm1975

 .../devicetree/bindings/sound/trivial-codec.yaml   |   2 +
 sound/soc/codecs/pcm179x-i2c.c                     |   2 +
 sound/soc/codecs/pcm179x-spi.c                     |   4 +
 sound/soc/codecs/pcm179x.c                         | 103 ++++++++++++++-------
 sound/soc/codecs/pcm179x.h                         |  10 +-
 5 files changed, 88 insertions(+), 33 deletions(-)
---
base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
change-id: 20261002-work-705f20b60284

Best regards,
--  
Roman Smrž <roman@amarulasolutions.com>

