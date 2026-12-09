Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798772;
	b=Z/61hcriFIHzwUubcJiskk9UNl8sAQlZcCcV1TbiP/YNFSHbIHgQwgjOcWxmJij4xSmT
	 zmaVEbi3hfLqywfXnaq0C0X86sP0B0vbKjgDHpaMcVVUdW6YtHSmC/XHRLWROKmzRgP6I
	 LcPKTHAgI0mdQD4PAWDZAS4vdreyintM4rgkymQwYWhzfKBTKFzdGAyuMVzAlQPEUiayJ
	 z8m8Pj1M1kBbEtOOCw1F+4HQkuiJDPZlLuOXZHOV0JWMo5VTD6KMmS3WQpLiTHX/DFE9M
	 H+0LJyXtTrPlee3wZn64R2c41LgPDIXT6/YpGjGjOEMnPSsctvqlOUmvclk4xCMKWmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
	b=DsacycCu6Smvz7uIlzdg7y/sADKZ3RYZGdSB85asi5ZbaZaGKBGyPwthMEh6vlCbR+JY
	 H+bYNkeLmj1PZrSdBz562qhZZfRyCzFCLhmGKrus94FDa7DsRoYcCyCzQBzOyjer+dIXz
	 vUgjidDtEbsEZsdZ4eA3yHw4L/cMxvp/DsfwADkGN/xca0OVnv1122GGt8fvIA5wUnqzf
	 RuQcm9Klxl+cpyXeB7ocjWFy7NyZstTQBA8ut4sQO33G6OCu4gvodo7+tPsEaImAYcB3Z
	 FjBJ6lNV/znMeJk/VG3loPtpT4CT5araryI5TqfyGC8tjUQBc00Ul9OXZt+9Ct3pvcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TUD+DeB8;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1138E606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1138E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=TUD+DeB8
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso922289b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796798770; x=1797403570; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
        b=TUD+DeB8t51sKb8R2UpDiJPrDP54XI80B+Gsa7FpHptZH8bqxj93fq7FROO6qIRgbl
         UyNH57gy1+EMsZnQIWPQYj8tvCrTSESd5y8PqzGCmJW8Zeg9/7/EAY9uPtUBh4B6JsP5
         AYnfkyhtAMzWxc/Pb54Pc87/gXW7z8Q3ZawDY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798770; x=1797403570;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sF0Ojh1lHtZZ6yG1MDfnQ8mM9vyr978/7p1HcZjwMvs=;
        b=KGUuSziRcIhFmpeo4cmxD3R6GRbn229zlXQwJ+Ewo+4PkKECdMa2BFfolJ6/0wmeVY
         FiRcF1EInBLQbAuzwq3HRnRsTrST+7B6vLAEJ9AO7brTrnQBZBjA8ohwGkeWx6sMaSe/
         D66WYdpw53PZmGObbziLxEcRLi219/DmDO4Ii+heAynuo9G1Inp7hPryIfmNYJpaKWJV
         gsnoPlZSJFRvUPnR4HwrFWFKW7HabJEBjEEj2RzVbhCHic6Lf+DxqYIsKT7/xAKiI3i/
         tbqO2W265P1NSOUlZU6UNb7xzYsHd1AMrsqJwZDf2siFsBosvg1AywgFvLP5UvO66Y2g
         UCdw==
X-Forwarded-Encrypted: i=1; AL+hErHEC/kcyZdX6PtOEFSrkCiqfSVp4RI/8ETiUzmXxzxuqss9QWe9Rd4xrGgHenTWe/UUKMIOFelL+O5O55M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkepphVC7LA+Z4NqDy/WGjlYCI0va1JYBBko3Gn0nXuHL2Q2tk
	mdgZIw3XJE4ACH1HqZC7cj+qjWMJFxgz9KajtBD2IESdjGivFmpOktdMJlTvime6Nw==
X-Gm-Gg: AZFdTZeha3AJWhIqSWdP93dn6osoGe7fMTe867KflU9gEZXQKcpd+RDLLpNwbsdXGW6
	6PiVYwNSAuwQ5zCb0048ym1txEcGcehPJ6MRTwW8+L+/NytS9I31fMyJTWxEw1ADXRDnaYfxqOs
	LlpSCuoiNAZqF6+KwXK2KUeYmzeF8Y5bK2Gi7dRi05PYJ0+Fo/6xQ5Q3Sou6SI39Sai3A3Esdni
	NyO0fo4T7PJFAdHF4EFTVx+dfOL/SfXESWiaVC78c4lig3vzp4QYCySEJs9BDFWss200MCBT00W
	w+lgvKB+TY6s8Rch29Snt0iRC4RfeSjL9Hi4157JewA72VHLtJ/TVjEeIbyI4XFw5eLF7+FMI/u
	AKlo9N1HXXCFHhYhDTtQPUu7nLCs1owmS8s/RADSo6GW2iCXPRqPQt6MZ4rqHtqSAL2LJ1kBFrh
	J7HRsfUYlgqLfrSPwhUHfnMl/IDUbmBMKhk7NThhuzA1gUICK+7EXEr8RjemBARSTZEjj/Npxm5
	iPXsVIga+/7J6Qmaz37YS8jc3vE/ykT4YAnEzzGYxMPb/dOIlK4RkdkpRjOgUrUuFSg+UtZT/pW
	pgl/oBFbHA6AJ9BI7qOtmgOicXYk5cGHSRW3S08NZXIv4uiXckxqhZNwskhKtHtKj5G74nJy+z7
	eGkMHyTKczwxo0wgO
X-Received: by 2002:a17:90b:2cc6:b0:3a6:e159:a229 with SMTP id 98e67ed59e1d1-3b84c0c97f7mr4207515a91.49.1796798770428;
        Tue, 08 Dec 2026 22:46:10 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5cc0sm9035575ad.38.2026.12.08.22.46.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:46:10 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	Yosry Ahmed <yosry@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Barry Song <baohua@kernel.org>
Cc: Brian Geffon <bgeffon@google.com>,
	Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Xueyuan Chen <xueyuan.chen21@gmail.com>,
	Xueyuan Chen <xueyuan.chen@vivo.com>,
	Nanzhe Zhao <nzzhao@126.com>,
	Chris Wiseman <chriswiseman@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [RFC PATCH v4 0/5] zsmalloc: replace shrinker with deferred compaction
Date: Wed,  9 Dec 2026 15:45:37 +0900
Message-ID: <20261209064551.1637354-1-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This is a follow-up to Chris's shrinker removal patch [1] and Barry's
Pixel 6 fragmentation numbers [2].

Removing the shrinker avoids mid-swap compaction stalls, but without
any automatic compaction we risk regressing memory footprint on systems
that do not run a userspace compaction daemon, and on systems that do
proactive swap-out without hitting memory pressure (no shrinker
triggers).

Replace shrinker callbacks (now removed) with deferred threshold-based
compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
configure or disable it).

Link: https://lore.kernel.org/linux-kernel/18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com [1]
Link: https://lore.kernel.org/linux-kernel/CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com [2]

v3 -> v4:
-- addressed Sashiko's review comments
-- what's still under consideration is zsmalloc threshold sysfs knob,
   routing it through zram sysfs knob for the time being

Chris Wiseman (1):
  mm/zsmalloc: remove shrinker

Sergey Senozhatsky (4):
  zsmalloc: introduce lockless zs_class_can_compact()
  zsmalloc: add deferred threshold compaction
  zram: add compact_threshold sysfs attribute
  zsmalloc: back off deferred compaction on no-op runs

 Documentation/ABI/testing/sysfs-block-zram  |   9 +
 Documentation/admin-guide/blockdev/zram.rst |   2 +
 drivers/block/zram/zram_drv.c               |  39 +++++
 drivers/block/zram/zram_drv.h               |   1 +
 include/linux/zsmalloc.h                    |   3 +
 mm/zsmalloc.c                               | 173 +++++++++++++-------
 6 files changed, 172 insertions(+), 55 deletions(-)

--
2.56.1.987.g2ec0ab4260-goog

