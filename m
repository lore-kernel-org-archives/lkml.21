Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137826;
	b=cLDA0x5IhkHT7qkgA/IKGH2x0zzj33Uw4foBnGXlY8hxirVrquO8XHYv3rWZkLt8EVBI
	 aK3Yb8mX/A8pydcmlc9XDJCZO5eiRk3oJ0NSIvQFbpsatRZhimjXOaixuShUSXech28HW
	 vl5vXThZ7n28888B5zGo8R7lu+zgfxBTT7lmy6nw6uHixI5sm1kyAMvGIp7loBkRafW0P
	 D55ccDL7l4v3+0dAxKc5rwkhRJaQuAkq6mz5ooZQf8YYQAOk5Z7qa8mV9SiJUyaJfgWPN
	 TInX8kI0f+pcm67ZhueZfituZk48e5mUFid1MIpT8Sam9mgNs8I0+UooeIzEKYr1qNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
	b=dJRe27K5A1a53b9qb8D/CMxhZhKDPT2fIKHkAqEXalauD7as8cKyEozfV81cfiG/H5lh
	 k100R90wEsXkcE4UmkvKnSpGMGb6jNhuymcxJnJ9C4e/bt+7ooWuCft+uw0JNT3p4IW5J
	 QAIBFzbkr4AqFi5/hLWV6UF0jBs0BvOg6W012TINTzTVd0nNjvv7/95kqdbvKzvr8Ev48
	 0wasFkdzBAbVA1LRjPVo7rar5CezvhEyOIa2eXAx6/Ivnut19zImYk4hKyW540XVIT9pC
	 Rwm7KSrpNIVIYRyv69KBrkvWfSma4lHPRDT0k5reGtTeLzJ6kUCqAWkzRU3imWvWuPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkBYsGAh;
	arc=none smtp.remote-ip=74.125.231.137
Received: from mail-oo2-f9.google.com (mail-oo2-f9.google.com [74.125.231.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1452606A684
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1452606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkBYsGAh
Received: by mail-oo2-f9.google.com with SMTP id 46e09a7af769-866c38f15cbso52426a34.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137818; x=1798742618; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
        b=nkBYsGAh4FKIa+LwlViTa6fKLlwyJEOSFIQ19WmvQUr4gIWn0Rx3RtdyV4K4sGgd+6
         bI3iF91/31VpfN+4GEcRFDSlcEHfm4g90YVe4rGcsPcCE7njcwm+FPyzNqVfEc9HhVo/
         oNflJxsb8fcaamlPiv57rLU4hSJUcysdCCJVDaxkwcwO5nEqxi7vz86Yfq9rpwnSoMBU
         78HpJ/GUTw/kh7EiLL/jXPw0E6QFZF25U7ErNrZ7QrsfAP8CHOdkCujMOV4uvDN/Tbeu
         OxRrjJ/SrJkQdOfenNrOITncRF02N4LSVAcBd7/CpNdPuLh0sinnKaR8nTyImYLpxGFX
         kXOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137818; x=1798742618;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/vhjV1TP4Fy9dQedkpEgUlVvEwTC6KeaK2vEgtWsbCo=;
        b=ZTql8xbJxjBTOGeXtMOxnjQKE/a7VSudRdizFl94tuQ+TdGFpCVoHFgNMNSTowhVSQ
         otJB4YnvdA0p25WVys8h7K6myGtAHfcyvApy44DCNlNYRuh4I2yFTZjM8L2cP0T6ojyG
         eiE1N1pT1qVtFVw7ihpEpOoeifpH2ciXXUJbH638AxT3huI2GZXtXnvpoAe2zvgGahv9
         rFp4u3LmltnLCtOZQyHjxSnnPtZbsUt/pbWum3ndalc5+LIHUlrM0UiQ0t2pzLbDoPTl
         V0HX3Cq9aj2o70+H6e41jpcQpPIow/7OXXVCTnDoJAXMPoJ2OQNT0vKZLkT66mjJIEWe
         3dew==
X-Forwarded-Encrypted: i=1; AL+hErHWJYXoLx9BmJkrl0XZ0agtR1y2OgaPJoB9ixn0QiVzgFsRNtvT73T5AXejRWlFrcK3gLQt5cza65Ovg1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv3aik24YRMm21botG46ugNFW1MMYnL68qAAM0Yv31OcMSHOeJ
	8yldSQTvnC532gsE4eLWPtgnIhAUFj4xT4MbNdd2WQTB+b8Nl0wo64I5
X-Gm-Gg: AZFdTZd4w/0ANQLZLQ1SkC/gkhLfW6fy/MUoAuy7eXmOoo2wJbbq835RjM7kHuN+Nbj
	wDoweiJlgszwiaO/tPayg8VrAW+fKgve8TDUAvp1WGU9ACMYqNSlJqE6qSna7XRtqH6w6bLRx0g
	f9UwKkPDbp7X9kDyebxVk4ecd6urvXf0SDfO+g7gY8fE+95i3HC2yHfN96j59ynMM3og6NCUiqK
	CPOT3d0tVWtgqdLxucglMK0wCEMAxlBUCnrHE5ohzed5kAtDieR+C+kjEJhiSsV5VXpSbRWQboW
	JzE6doePrTULeZTvAtZGALUpK4JJ/FQLnShj/V1kaDUvuDmLyHsm1idpoXZYeYvkjdNCTDTmlZj
	py+bwT7NuN9C+GVMsAGJ0QrJ+uYCE6sILeGdpELkISDr1FWrjOQBXJlfDEUU/uS8fAFG5aQaoiJ
	YOYsa2vwo2m4CIsa43phaRmt8642aDKlFy8TRZKn3jBNx8v4QMvRbt78ASnc5rG4sJgxVL9iHVL
	cQYwaWau7eEJITvCpL3d/CBisw/FKTUct8s1oxb7gkuA2Mok0osRneRyxpXDKKmsuQaLvyYCAxp
	YY/sd7NpmiMU2TlxbXl42C+/vrHFm7vZO48j/PT63BZ4t4H3coOmPwAYPMmyzJnuqZaTDN8EBnx
	JIg==
X-Received: by 2002:a05:6830:680b:b0:866:746f:ea8e with SMTP id 46e09a7af769-86683fe0727mr5429039a34.5.1798137817865;
        Thu, 24 Dec 2026 10:43:37 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:36 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [PATCH v2 0/4] wifi: mt76: mt7663s: fix system suspend with WoWLAN
Date: Thu, 24 Dec 2026 12:43:32 -0600
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/5XNSw6CMBAA0Ks0s2YMrchv5T0Mi0JHmARa0gGiI
 dzdiCdw+zZvB6HIJFCrHSJtLBw81MokCrrB+p6QHdQKTGpyrXWFsY0roQw0uuBxnWWJZCf2PU5
 LkaM4DiirzOQdttZcXWFsUZYZJArmSE9+ndujSRQMLEuI7zPf9Fd/j9HlX8+mMcW0yinXWXrTt
 rr3k+Xx0oUJmuM4PqvRsbnmAAAA
X-Change-ID: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1995;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=yt44eqIz0gYepypJlnr0ennsosFIGZuVGP8zxIP99Xo=;
 b=V9JMJyrFowMuOPW6+WgxeIZWoZRilA7Xw1jmgf3xv9hiB91ZTLafiXIYd715tC0BLGoUfYuAR
 jrOZh8K/IJSCyFAyVfYls2J9gvC//VVpvHGXjtveN9u9k9gLwZvqGb6
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

On the MT7663 SDIO Wi-Fi module of the Amazon Fire TV Stick (3rd
generation, MT8695), suspending with WoWLAN either crashes (patch 1) or
hangs on resume (patches 2 and 3). Patch 4 restarts a worker that stays
stopped after the first resume.

Patch 1 touches all SDIO drivers and patch 3 also mt7663u; only mt7663s
was tested.

Tested with 7.4-rc7: four WoWLAN suspends of 1 to 2.5 minutes, three of
them started under traffic, all woke up on a magic packet.

This series was developed with the help of an LLM.

Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Changes in v2:
- Patch 2: unpark the TX worker with the others, before taking the chip
  back (Lorenzo).
- Patch 3: clear MT76_STATE_SUSPEND only where the suspend can fail, and
  check it only with the mutex held (Lorenzo). Set pm.suspended on
  mt7663s, as taking the mutex would otherwise wake the chip up.
- Add Lorenzo's Reviewed-by to patches 1 and 4.
- Rebase onto the current mt76 tree.
- Link to v1: https://lore.kernel.org/r/20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com

---
Ryan Brue (4):
      wifi: mt76: sdio: initialize the wait queue for all SDIO drivers
      wifi: mt76: mt7663s: park the TX worker across suspend
      wifi: mt76: mt7615: keep the rate and stats works off a suspended chip
      wifi: mt76: mt7663s: re-enable the stat worker on resume

 drivers/net/wireless/mediatek/mt76/mt7615/main.c     |  6 +++++-
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c     | 20 ++++++++++++++++----
 drivers/net/wireless/mediatek/mt76/mt7615/usb_sdio.c |  6 ++++--
 drivers/net/wireless/mediatek/mt76/mt7921/init.c     |  2 --
 drivers/net/wireless/mediatek/mt76/sdio.c            |  2 ++
 5 files changed, 27 insertions(+), 9 deletions(-)
---
base-commit: b0ffe3371ff338fd83774abd412bf7fa66740f37
change-id: 20261119-rbrue-sheldon-upstreaming-mt76-sdio-suspend-ba23d72a7884

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

