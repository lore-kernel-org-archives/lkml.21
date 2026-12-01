Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118287;
	b=Ddek54aLNzSbTAiwdseVGbyR6htjhJIcoF2xIWm2vaw7W6h3JEDVkjR3QBSaBDmmGpos
	 K7CcMVCdsiFgVY/i0HdJZbEz5sVWq9dyltg/pGfxaUyarpMQq3oueC2vhnr9/s3c/wACo
	 KVm+lkC14A+erxpolMAXsyrbxscQ4T+F62ttyvE61hIco3oa4QdNVPqrv9jTTra7azBXU
	 aVdkPmgxN4nfkwiy4FXLzy5+oOrvKp4GwbUX4GQzZD4XBWE1+KAy2/+0cPNVOPOhpwUk7
	 Ombmr6eZC9ZXIcoRI2leM3wgrF19ZxZ+0nOV6KnPowJAzKwqwx9xekj5CN7fyUWjUjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=;
	b=s3Bma5MQjjXyr2B8U690ydpYq+4nstitblPZrkK3CrWWHa9ki2JKwQMx+pFsBytMyRhJ
	 3eYWBbY9OdAXsb555IodSMrP2A5DCPp/ZxAZ1YEv+e+QLWmxt5rNQ1d02EeIRFj0fphj0
	 cO9ew94tawF3O4rsyXd/d8NhpcnxGb97MgG9Z8HoV0l875WmOWEJYoYKC9xyEv8hyZoue
	 WIte6jMLJcUn4nkSxnGPL8LNWa0PCA8+5Rk8ulOCg+RQo/h/67ltBs7Lr+IFoRVwPwm19
	 3ILkVp+zhyGYCgqeLuT5iKZXKejw8YdO/2vDDEa4fFEPnVLDAMNPC/W4iZLowDjrHeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWfN5gSm;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B01606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B01606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BWfN5gSm
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so7391240a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118287; x=1796723087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=;
        b=BWfN5gSmZ55/dPveRYBon9cMs6ObB0T82qT2kFHN6y1trluTb8E7UgTF1wE0vET7JC
         1iF++ttY28ldeSqnnSNKz8E71h+Hzr4YP8MmInO1a6WUGpDcfq3Zc+hp/1moU7xRrcje
         pL2M4MwlEozpCcdW883G1kqMRopR94I3jRzNusUy/CCjOeeLJMQwlN1dOpNNrWhPAzFd
         UeBr3fMD+QiZx51mt1UANsPW3PWMs614KOXShxDp7jy6uh7uw+7elPks0CeCey974F2N
         ndSAHt39NUv+TKZQBgOpXPGezHiX98+mO2mYg9rw7fa2e2aogvjboI6ANHPEFUD0Oco5
         Xfrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118287; x=1796723087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Npj/TiHdhvzXZfVq3hj3LCEHtfqlSTy6EaSA1NfyM/k=;
        b=SNg9zKwFoP0I+MOeTGDuOqGNFxy4H5rv6LLvByGVXHkBJ9VURExm7R4hqW9deW8mEH
         +fw0YpLeLbFGcirsB3X3hhkRhiaajrkYhUB7DfgcWYU6o1lJ9Kx8Ec7Pc4YsNCrrRcho
         TVIZG9TJt+speFcM1KFRPA+g7Q6DoPDX8CU+oxtiiT/jufLbzP/C0OLQzyJJkys9yWkA
         q9wh7qjUcQv2eWz3eCTOWKTdpPRaTpUZAiVAezSNpkWrzHGHcHE3AQTZj6XNgZRtoKTQ
         r+Pb+vuUB1de6XOdPtU8yrq9dejie2sNxhQL8GMt6N9N0pylpzi8qUr9Ara7fDsR1v7E
         SXuw==
X-Forwarded-Encrypted: i=1; AL+hErE4uwixrQ3zA3dwoRoYqnJN0y9Mm9IYAOYR+8FhhrwfsPOTRynR9yGUPFQ3pllHU9TN+dZTAYUx2Mq+PAI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NTxZ0pohe+KAr2EUeyk1tKEz7wObidJcE/O5B/64UW69ZbdVn
	Jr59qDeBm67zlao5FPzaHe4iP8Z3ucJLHkL54U9uGfwhf3tVhyIgl8zV
X-Gm-Gg: AZFdTZfC/8Helux/5RENgyvTyT6zq6bGMxJKnSCf0CMMkhOQYlPC6a8SHPxx0SF7MKm
	G0b9P1oqDJ8bYwJsYxy1oW+OFi0hKtdGIzO23+r5Yp45gWLYyRcxMXbZx3QwoQtKO5qUqDdYiWa
	672ptj5Z54OcAf+jt+UKwVk6DLUMGeMqre+VyUKuU1EPI3eOZi6Kg6pEKkxoDL9CaQEAT1c8z7i
	rt9bYXPmUpLgtl4ro4k4UdTK8nAacs/1yYMod1zCvB3k8HU9u2YUYpAfHQYYVJkuCCfQopejh7l
	CNmcrfb/ZqQ00uaIOsI1B/5cbSRuJzU9eomOLgKqwPM+jnlp4iBgxATDWtYSc280zZwujvaiZw0
	rFn3T/hGDv/YoDqcGuQfP/feGPWtCnXyatKFP4xXKncwILNHg5iaC4Fun4Lf+ZX+IMLrl+lhP2g
	tQCH6QYfT5HmNrejPxRSUI5Z1eR8KUXdG/KoUlljUYj++z5fBf7NWXpmJVaLpX2e/drdTAmofGW
	LBK9i3TxdWX7fxyPWKz+ROQ8AsV8etqv/dwIHYhIhHLky0B+7U8VHTwnB7Z8GH0Lp1bknuY+iTL
	IjmY6pcjbitXX9Rq4shurGZe7LpnvAIDIhDISb/nZvh1ci3kVh/yIldQV29qGCSIbUogiYm4y98
	91SR/NoWt9FjvuvVpVs0EGOco3tXMpdO+Ju2q5DionCwq
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5029e13e8mr15770222a91.8.1796118286619;
        Tue, 01 Dec 2026 01:44:46 -0800 (PST)
Received: from phuc-desktop.. ([183.91.15.56])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm41309113a91.10.2026.12.01.01.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:44:46 -0800 (PST)
From: phucduc.bui@gmail.com
To: Mark Brown <broonie@kernel.org>,
	Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	bui duc phuc <phucduc.bui@gmail.com>
Subject: [PATCH v2 0/2] ASoC: stm32: spdifrx: Fix resource handling and startup
Date: Tue,  1 Dec 2026 16:43:41 +0700
Message-ID: <20261201094343.26675-1-phucduc.bui@gmail.com>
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

This series improves resource management and error handling in the
STM32 SPDIFRX driver.
It also ensures the clock is enabled before setting the substream
pointer.

Compile-tested only.

Link v1 : 
https://lore.kernel.org/all/20261127092345.12383-1-phucduc.bui@gmail.com/
Changes in v2: 
 - Drop "ASoC: stm32: spdifrx: Fix refcount on sync failure" from 
   the series.
 - Add Olivier's Reviewed-by tag.

Best regards,
Phuc

bui duc phuc (2):
  ASoC: stm32: spdifrx: Use devm helpers and drop remove callback
  ASoC: stm32: spdifrx: Enable clock before setting substream

 sound/soc/stm/stm32_spdifrx.c | 79 ++++++++++-------------------------
 1 file changed, 23 insertions(+), 56 deletions(-)

-- 
2.43.0

