Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641825;
	b=41pKZf1og5r6XpV7u21msaIZDIuglG46rlsb0p6swNRKxNMq+zrSmV3O1LSIevQuY+GH
	 OUhPx6DW10yMPPvihEA3CnSnMFq+VxOURyVqxpgORGBvw/BR0kCgaQW01iunQN0UIAAon
	 Sgd65nrE1Zx+9gyb8pHR/zK1x7gZ6aVL82qkB+wydbyji5hHLWVBxme95YjTt9aLRJ4dw
	 aJmH36Dk/k8H91b6PXxaTsnxxW+mtwkG4vE2jAJldcEM1k+E32WIaGUqMwuVmm4lk/GaH
	 k9lIqta/Zc6TP8XCppaj/WDhhcT0dkRKTBMNuxAzxTKGolRY/hB4q+6ZX7B71kC2woQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lEwZDw1P/1vVYWdiOzGcx0Tn8PAlv5o6XKfsTowFhyY=;
	b=Xz53YE1TxpLi7tu0yxRbywniW9aIVI/juMxqkRnk3d9Etv/jwFPBl2k0X7caRVRnBiYE
	 gM/xJurawagCCQTQN4VYcJ/oBkHBw/6pjzuJKPrMy2Bdc56e1CSi9Z5zzg/Ffl3Pzei3j
	 1KcwlOd05ph83ThED8shRShqavx+J+5uFZDqUXHSUPsXOWudVMQB5BbG1Uiu+0ZqyxFQH
	 ne2j5sxJ3HhurjzUJEdyq2nYDzMQzzuitURhzlmRvOfUlO2+YGgjfnXRW49GS81+36+Qz
	 Lo7d5NYx3awztnAav9t7ddnmZpBuL6XA829cUU963rbOQhd2zu5xb9ne+MOhwhWT01w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhxUiuLb;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13464606A686
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13464606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhxUiuLb
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so3354178f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641823; x=1799246623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lEwZDw1P/1vVYWdiOzGcx0Tn8PAlv5o6XKfsTowFhyY=;
        b=OhxUiuLbUT5oqGcCl/IY720tmBySubhc1Y/QTuYTX653Pc58uApfHX464jPumdsVX6
         MuHDuwOazrQ7zZjkWRz5HigJK6OfY4/Hh0pIJrbLraCDUZCmDqBcLaV+stI0PE80NpiX
         So/TAyeRcmqY8CNI2+1JjchoAjbmg5MMT1+Rlxmv1itidQyH0aP8vqqgtrSIePGjbyH4
         l1vIQRrAhxn6kgTSp9K2X8bFkuxnzhn4TIIhArddmPMLj5W9Qxd9I+aNARa+VuPxwg9H
         H2Kjvl04zIAKMonUse6krAdP4h96nI/afk5SzLWujHUIrWgauJo09Wvo4IvJAWaQWCJP
         pQ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641823; x=1799246623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lEwZDw1P/1vVYWdiOzGcx0Tn8PAlv5o6XKfsTowFhyY=;
        b=YjXH+Ke3Zcj46H2cRu/MWELitSJoawRBgS9ahnwQeVvV+mlkLxRhD+7S8Uztwotng7
         +hpanLAo/QaShs58CBxfLFBag4aCBrHkL7Axse2WIZmk12q5dksYqnh6pNzI0GRoN6Ki
         XsCKwJw8+27IVnr7m0FRZ3IxJF1ATXdCis0DhJKVPX804jNo8ih39c3xEO6KB1XY38oR
         CG3tb4/oFY15kdJc3y0Zq+MH6GMimZ5o6WmhzAcdWWf0KWQHpqp3GiajYPx1N0GzUG19
         aZaVTBdX+vEj6/MRSpu03HSa7TAJfe76+ygHsSxLAQIUpILxYhcIAwEiFPZRXcTnGD9m
         EG9A==
X-Forwarded-Encrypted: i=1; AL+hErHAZGhLVbTIBVA/QC1mN8PJ6Cvs0u/OwmK+mz2P51V8NerUzN2hCaOLbkBFewk8zrg05zY6Zn9wMLexXFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8oNqiPaT2eKbx1m6NkMc51Z7KmNhySmrH/tHPjnyYL7f89UZX
	Tf7vz23NkmEyeueVVK8PCvnkEV8P2FkaOD8WTHMu3hU8vL9/8fL5W9YR
X-Gm-Gg: AZFdTZdQckbrYeArU0bZu+bzmMCZARRH7KexNa1pHrz0o+6mtJXMIJSQnhv3ztBt5gC
	zaynW/GvpGlkWn46w2Pj1W6fbiZWjhcW+eMkcDSlb3cIelGrYQh3QaB8Kpvj2ALchIudaqE4iN/
	SXgTaWnNJ6gjonkfMBSpUha8LZF+G+aIKED7Ro3RS5qk5IZPz38FJ5//nkrNMqHE1HU4MTllWBv
	XLarNI0/tggzHc37hKqkKnO5jhhpJ/XrZG2QHt8Fa0DuPuxX69D95zrXS8mKJ8zOUi75Xl/3AaY
	/m/xWcOOjyI4GbCm0vP1ovpsCfsmzY2AU/gAJTQii3u75EnrVSK8DU8uFugtqAP61yARlKGc+Gw
	VNDLrKYZfPguhGN15RoxbcCmoJEuO3fFep5/ibIJGvDUfrGfq5D2X9UmCbDl6q2Ki7pJtyYZTsQ
	Xt2bMkxvJ/jQwiYwR5GFhBAhYdHAArxOQCWR0Huijac9vPkppxDSVgNUiOBT8buY5CgyT21aeGV
	/gii3p9KFCATEBAQL+zuPysUu+yPef9T4/+O29KwDfk8k4jx/c3zo4bNy6j4OhiFU3Q8UK7K+cj
	XhC3HzOPRv8kziLEyeiy60GELU9OtzcDpHr2L1xzui97gN7fyorlJQ4Z2w==
X-Received: by 2002:a05:6000:2407:b0:4f1:4ee7:431c with SMTP id ffacd0b85a97d-4f14ee7438dmr30493438f8f.43.1798641823382;
        Wed, 30 Dec 2026 06:43:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm65321046f8f.27.2026.12.30.06.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:43:42 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: Luka Gejak <luka.gejak@linux.dev>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH rtw-next v3 0/2] wifi: rtw88: beacons lost next to a neighbour and to TIM updates
Date: Wed, 30 Dec 2026 15:43:39 +0100
Message-ID: <20261230144342.3746453-1-mehmet.fide@gmail.com>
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

v2 was one patch [1]. Luka's review [2] asked for the beacon airtime in
the CSA guard, now in 1/2, and pointed at the TIM update, which costs
beacons on rtw-next already; 2/2 holds it back.

Changes in v3:
- 1: CSA guard from the airtime of the downloaded beacon (Luka)
- new 2: the TIM download waits for the guard of the CSA downloads
  (Luka)

Changes in v2:
- hold capped at a quarter of the interval, 0x064 during a scan
- CSA guard is the hold plus 1.8 ms instead of 5 ms

[1] https://lore.kernel.org/linux-wireless/20261207090431.3520796-1-mehmet.fide@gmail.com/
[2] https://lore.kernel.org/linux-wireless/179691495059.971568.5205298597462487538.rtw-tbtt-review@linux.dev/

Mehmet Fide (2):
  wifi: rtw88: raise the TBTT hold time while beaconing
  wifi: rtw88: keep the TIM download clear of the TBTT

 drivers/net/wireless/realtek/rtw88/fw.c       | 61 ++++++++++++++-----
 drivers/net/wireless/realtek/rtw88/mac80211.c |  8 ++-
 drivers/net/wireless/realtek/rtw88/main.c     | 32 +++++++++-
 drivers/net/wireless/realtek/rtw88/main.h     |  5 +-
 drivers/net/wireless/realtek/rtw88/reg.h      |  4 ++
 5 files changed, 90 insertions(+), 20 deletions(-)


base-commit: ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
-- 
2.56.0

