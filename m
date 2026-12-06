Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580066;
	b=P9sAq2JGTOR0izwa/Ki6ibxVj/nY/Pa+Cz4P07tBQ81t2kntkd1FLIb2lV76e/XwPhrR
	 2T21CSWqaHoKXOrpqg5G58iEjJ/5Y246yj3c/MZMfHfZn2gbnKzB2eMdYFn4HApux5f52
	 TW3YbpyO+o5otMaKduJKyoVTLtCltPDGkDVFw+8wjZu05/JBsf+G9umTan69qarI5NIO7
	 uuKCX/wea0f6VgkKMni8LY2w7LTrBYIT0kV6K1JP/a3iL5Z5CiwW7+o9CkLkSpk+2yymY
	 Rv14Fb6EXhJLt9UCVtVno6xZtq20fsxYkxv8nafUzgLOdoWTtt9YcdEqxIW98BZ2zzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VVPK9KmyChDQ0h7T4qm3pd4KWCulFBv8KZP8vlMUt0U=;
	b=ym4dSRRq4t+BqlmVqokhJz81boDq3ddSX0Hi+XTmreokwasxqkh/AeLRKiqA0KdWczeT
	 G2dpCXXrmoDCALkO8S5dt0aQuDQDEJzSgJHhM2ng5RuW5JXgdOWCFcYmL8Vpi4e8I8jcJ
	 QbjQSotFUpPE6bx1mhfqonMAoDPaywCzgFij7pdAOF6M4vNyDX1cAfofnMC2AGuGaFQuF
	 IxiI57Pm/lQ5pHvuVqpIJexezpQiNqKu8HDSQJcBEfM3Qn3zR5WRO8luZdAQfyJcnALHs
	 i3xUbHO76xY4P8cACBOqJQtvha8QyN5vyt4p9lVNVm/uRTPYZZIQ0oy9xhxaNn2pw7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xy3KgZEB;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6E5606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xy3KgZEB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso4301335eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796580065; x=1797184865; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVPK9KmyChDQ0h7T4qm3pd4KWCulFBv8KZP8vlMUt0U=;
        b=xy3KgZEBAc79pS/BQyBHA0jr2GczEPY6IESRvo8d5NrmqSHL9MIvmdZ/HCxpr1VC5J
         xA2hNNigOK5tOGoo+wgpITJn7E16w4lDus0Pf7Zu7iOoNscBR44IUWX3uOydkxDA5Rk1
         4EvBkob1dGXlvJ175iddCd8zPyMeDGJsfD9PZEMeHN99fX6YtbAZVzzCqnX9KSBIDx3U
         1472Zc/hKWCOEqbr+F9jUtZxXI7NfU8MuYpJXihS37vBS0tvitKO8QnLKREnm57YavFX
         rggXb1LoodOFJ39TUzgMSZby0rauoPsRjWx18dXmAKDA8IxN6Zgua5CO7S9R1HzXcVb7
         BNWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796580065; x=1797184865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVPK9KmyChDQ0h7T4qm3pd4KWCulFBv8KZP8vlMUt0U=;
        b=NVXNcBwwSFG4xIBrf2CGCRs+P8G7n2tL0JpbL3g/qDnAVW64ZPEUL8mjyrnNulvedE
         jIwWT61XgCKtjsiHUUC44/61ZiETHdLhQQTPwGGuAXCdtfz2BmfReGSyKKdTQ5bppoqb
         YPhxNae6SMjC2IgviYmKw8UaKZZPyLxubBhw7AID+ylQlPYQpKYrv+j52e3g49z1SLrU
         yun8KnHcHNHi1l/GHoY9tU/WGu0Lzuc+PBVeCvmKKF/eDu2NqL8gEkEf6rzZhchpipw7
         fD2OcCoNGs7iTaAw3QKtJnxmh+jZgDWNqFNnoZUoRb+xjdoax8dek1/qr2BY+mSeLKzv
         pm/w==
X-Forwarded-Encrypted: i=1; AL+hErFjAHoiITNMQ1qIqFXbPVXplkJ07AQGg3E+Gwhcnq2u9/RLXI1/wFCCInlSxlDbqfYaIU/1GBLTDTXWuoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+bSSXzjJrQ37ooY+pUMXenxZ9EzUROqm344LJZyX/GMCDzSkC
	UNa6EwLKIOo2SOR8DtdBV9IsNKUV3Sg/oVN4e54JlBCo/LmfmVMziJYq
X-Gm-Gg: AZFdTZcY+YZ/aVveJk3JoLU/ec+TE1tsnKxfpPDK6yyf2LuElzJLyfxBXX+quiUMjzM
	zFq7VG3sjYOGr3ulFqJrSJz+qPHPhDDUKrHwUPlW19Hy8ObqHs5MICB/RXtZyRLzJyKxIWaUutf
	UFx18BrJm3Jbj1tQ4MMBDv7TRshj/gZ2CrDW6mS9VzhAQ8XREl+pALLYTYCgu9m8f7xNG81Y099
	JmyUFnohLwDf1Jx3dLZVNk5KkNFuB5oBO3Pdv0z3k9FMJra19rx7RCCG3EBKqqLAA2vJUcjASSQ
	gTTBNHySUI0oaj103ksaux0rJ0m4MLUd7B7hgZARFULz0ylVj7919ajkAk97A87NiEu/vIC2A0h
	Q3IwQ1kyKsGlUSYU1BoPukg2SjFBUTFRIAcwUvKtZa5N6ZnJHSxzqehk7eXdAIUQGIcqHYAIZx8
	/aWHbDGgqhse+AezCAhPTWkxo0MgtCNr3ICApWjZJpONDvU4uNxls/nyszHJAvzlbVnwODgW/QW
	WoJr9pGxjiSFFWJOfE5iIWo/gWek0W2KjOlTk0fnZNGhKChtupnAMwosqjienLBfOEykzzSr+kt
	egdF7oh/kVvfA96q3loPbEG4JpklK6l+2iU3Ig==
X-Received: by 2002:a05:7300:2d06:b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-387521bed53mr11901787eec.23.1796580064637;
        Sun, 06 Dec 2026 10:01:04 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm36023443eec.25.2026.12.06.10.01.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:01:04 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v5 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 15:00:56 -0300
Message-ID: <20261206180058.4148-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
References: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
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

Changes in v5:
- Move the nouveau_nv50_head_kunit module naming in tests/Makefile into patch 1/2.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 425 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

