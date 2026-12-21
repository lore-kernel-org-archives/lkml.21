Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834142;
	b=VR/GhVlddr3bBLHTRb49iM2v3FTKpfmf56nLvNmAKWJj+yuRw0d9xQ/mhz6bX029o6gs
	 PMpCQ+XhMCIIii8hymZbCwrk1u1OFxfRVR//t3XtAd1J8s6pD5On70dkERttSPvNDiuPg
	 uppgdR7wPpLhfWLa1pBRoLUpnNIVaXBy3YQ7pnFiXzagoGjQOayRtj1CWAdyeobnvdz44
	 6Dm85bS+EZTLd5z1r6pynPJLCeLDj5ahBPi903SdDHB12KmBQnQhPyDgvZUz5Bzox/i/C
	 9bqJ0z/A27n/Son/VHdRUUW7H9dPtcxzveuem37ggcwq5eCk2fggvW/xWTDmFigvhNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
	b=MDj1YuDoGosa4KttB/IRUpokjTr68BAc2MAb2PNeiY0/KA+cu0YPuiRTQbCCtj2tMJ3P
	 qHw8MYoPmpQTfz2KTHoRebHYflZIygLiP55u8bqVJFE6wTy+KIgsus5RiKZr7c1eKN+kH
	 yfF6rqZ3qxVPvVh8xfYf5QU6joQtj1bhEmgoEkR1mLTpOuVqvSibs7tvzJZE3LWzFjqHc
	 uhlqI+G97LCxv6frwWxWrJrByGEzYWvasDB/hl6zHUJuamWdyCKPRDybnl5/fPhqLx4n9
	 kj4KS7MHaPbv+Wy7mWTIKVV/yiV5l2LvzrrkqbWU+cyWgb8zDEzg8HE8yrMWLD1BITQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP2jQsFB;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FDB606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FDB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gP2jQsFB
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so29058475e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834140; x=1798438940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
        b=gP2jQsFBLg2dZyvLT/bNBN9F+cUj0JYRBPVsPxR5Ej6bIb65DBwluXvo73D9gqkKID
         ZCn2T/JAOnijdp4YKiYNnc36UCd6XopSna0Bj2UXG6+n2RdkRDkDeehlz2Ppu9+ZPhf3
         uTbZBiSHc4QzX73KEXf+slk8n+rZL41q8X9ahUwXhgmDs273WhsPGRM7Ih0G4jKgVv0R
         CbTq6F5Ib1PxwJ4RcabPiWjYEQBxWCO4jrkgn3lzN5yd6exDdVsaInRcK8msgseVVD3L
         k13XrW5kqa7zo5C4iYOJU0kRcHFYDfYgsxlJ6F39GJ/VsZ5Jey6lwzmbCxvvyssq9Hsl
         c9dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834140; x=1798438940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+jiBwqSE35j+kabKHeYqd/6AWDABVfwokTxqr41mzU=;
        b=y0IkDHoHf1/XVq169FcoosMmnaOxFshUOOzehTJRyOa7tbkFneEcL/bAjFVgdrjqYB
         3Bq9BYrEUHRIPis6bxNxKnd4nG8XPMxeTT1hfBNSk8C0MQo3Suo3sE4dGC/m97jeklgM
         yn2HMwgqLw2UxsZeoQtIF42rF49EtHJwjj4B+2acLclc6eAxMNr1VIVKKcmbMoZgj0S0
         esEM84qEPJCSl2N6yoa81+lbsiiI6j1sZ1vNc+WxX2ybVbzCisUZZRttcP56fuOGUUgN
         MTNpRIqldjPLA2FvUhHzpV+ZQxpN4ZBxHKN7wJPZs9G83clUpJEyt8oaf/aXkT8vvzI5
         GhhQ==
X-Forwarded-Encrypted: i=1; AL+hErG6nSmsYSg0YUAcBtE+MhkZJopAWnKTpfdIwbE1mcsW6knPccP9SF8sBy9q8m/8qVDsOB+/3JHN7t0qZqM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHFujqXPPBKjA2GDUCqI7kXldiBIdHDW/gkxma5bbThd1RDojW
	L+x0a2VpztgmzRkqxgzBjEMMaeMyqO3DjvV7epJvVGeiDCK5/JnaTOXg
X-Gm-Gg: AZFdTZeOVWyol1H8a0hEIa1N6mAb4vRb7IdaCQ0MXGpDHjM2nuVbarBxDezT5Ab4E7t
	W4YQYnyoQ4bca/XPD8of1L8oF/PZEWdbb+lOi4RFdZsiAJTcmRtxgUOgUTl6OcDMg0xHNcU9IYi
	bHor1n/cffvb7pL8iS2R8UZ7XMLSgh/jF959AODDXAluFibc3ocCZm2tQNx/TbaiuCmtSvRFish
	T0Fy/iNrdKR0vUBjiZ75MOodygAKbA4j0gnfyXKL7F3tvqb0qSRrb36iJoa65mpcYXB3XKXhT7a
	nDSaASOILHkd91bUewSmCoGqSLriaCwghvNUaZ/Pmsu8YQsF2UnGip95v8ibAO785QwuJwabHsK
	SEKYtogL9Spvya+XtXAFkhsbXwgDwfGJKu8WziziJn1ytSRuAhC4PWVJNzntJnlwbTiMiZtVMp/
	KysM+a0fqVTrHz811OTQcTSbpPoeCE9koA0O7buFQ7hUm9eQOfAGEXDGhXY1lgHHfCj0VIjYuzB
	PuSA+X1LLT6+A8l3w6+2sr1BvtihBzEFdrj8q4lcRqip0tNhIaS6AtHhPzx51clNxt3W+eTDpnt
	twySnt9qQzIgCfb5nG7TQm/0G0j21PDjQ8+GcURJx9K1McYQzHltyxJQziw3Ky1S/S1L/N5hfpI
	0CBp7wV9/z2doP+9EBS/yHDJm6+HWJiDhgSORUnt8JdwE1np9dwH19r0IJxanjg==
X-Received: by 2002:a05:600c:4f84:b0:4bd:c354:3892 with SMTP id 5b1f17b1804b1-4bdc3543c3amr19550585e9.2.1797834140116;
        Sun, 20 Dec 2026 22:22:20 -0800 (PST)
Received: from hermes-agent.lan (0.red-80-29-142.dynamicip.rima-tde.net. [80.29.142.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed191sm178584335e9.9.2026.12.20.22.22.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:19 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: "Rafael J . Wysocki" <rafael@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH v2 0/3] nvme-pci: hibernation fixes
Date: Mon, 21 Dec 2026 06:22:00 +0000
Message-ID: <20261221062203.33513-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Found while making hibernation work on a Surface Pro 11 (X1E80100, WD
SN740, DRAM-less).

- 1: allocate the HMB with NOIO in the reset work (new, needed by 2).
- 2: free the HMB on freeze/poweroff instead of re-enabling a stale one
  with Memory Return after restore. Found by reading; no failure
  reproduced.
- 3: quirk for this drive on this machine: no normal shutdown in the
  boot kernel before the jump to the image. With the shutdown the
  platform reset itself in 16 of 69 restores; 0 of 102 without it.

Changes since v1, all from the Sashiko review:
- the shutdown skip is a quirk and restarts the queues
- the HMB is freed after the controller is disabled, without Set
  Features
- new patch 1
- order changed: HMB first
- notifier under CONFIG_PM_SLEEP (W=1 warning with CONFIG_PM_SLEEP=n,
  reported by the kernel test robot on v1)

v1: https://lore.kernel.org/r/20261220075435.1269722-1-ramonjesusmiranda@gmail.com

Tested as a backport on a 7.3.9 based kernel. Builds with W=1 on
next-20261218. nvme-7.5 does not have NVME_QUIRK_APST_BUF_512 yet, so
patch 3 conflicts there in nvme.h (context only).

Written with the help of an AI coding assistant (Claude); I reviewed
the changes and the results.

Ramon Jesus Miranda (3):
  nvme-pci: allocate the host memory buffer with NOIO in the reset work
  nvme-pci: free the host memory buffer on hibernation
  nvme-pci: add a quirk to skip the shutdown before a hibernation
    restore

 drivers/nvme/host/nvme.h |   8 +++
 drivers/nvme/host/pci.c  | 107 ++++++++++++++++++++++++++++++++++++++-
 2 files changed, 113 insertions(+), 2 deletions(-)


base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
-- 
2.43.0

